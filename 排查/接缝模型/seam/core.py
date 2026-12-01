# -*- coding: utf-8 -*-
"""统一接缝（spec §统一接缝与数据契约）的 L1 参考实现。

职责：接收 OEM 事件与能力状态，做接缝级信封校验（去重/顺序/时间戳），
按车型能力与功能开关门控后分发给各功能域状态机，输出稳定状态快照，
并提供可观测日志与回滚。

设计约束（源自 spec）：
- 未知、过期、权限不足时返回安全的不可用状态（安全默认）。
- 事件去重、顺序保证、时间戳校验，防导航线残留/媒体回退/焦点漂移。
- 统一能力查询与车型配置，禁止以资源文件名推断车型能力。
- 日志不记录敏感用户数据（只记录判定与原因，不落 payload 字段值）。
- 功能开关可关闭，rollback() 恢复 EP32 原车行为。
"""
from __future__ import annotations

from collections import deque
from dataclasses import dataclass, field
from enum import Enum
from typing import Callable, Iterable, Mapping

STALE_AFTER_MS = 5_000   # 事件时间戳早于该窗长的判定为过期
FUTURE_SKEW_MS = 1_000   # 事件时间戳超前的容忍时钟偏差


class Verdict(Enum):
    ACCEPTED = "accepted"
    DUPLICATE = "duplicate"
    OUT_OF_ORDER = "out_of_order"
    STALE = "stale"
    FUTURE = "future"
    UNKNOWN_DOMAIN = "unknown_domain"
    CAPABILITY_DENIED = "capability_denied"
    SWITCH_OFF = "switch_off"


@dataclass(frozen=True)
class Event:
    domain: str
    type: str
    payload: Mapping = field(default_factory=dict)
    ts_ms: int = 0
    seq: int = 0


class EventLog:
    """有界、可观测日志。条目只含判定元数据，绝不落 payload 值。"""

    def __init__(self, cap: int = 200):
        self._entries: deque = deque(maxlen=cap)

    def add(self, ts_ms: int, domain: str, event_type: str, verdict: Verdict, note: str = "") -> None:
        self._entries.append(_LogEntry(ts_ms, domain, event_type, verdict.value, note))

    @property
    def entries(self) -> Iterable["_LogEntry"]:
        return tuple(self._entries)


@dataclass(frozen=True)
class _LogEntry:
    ts_ms: int
    domain: str
    event_type: str
    verdict: str
    note: str

    def __str__(self) -> str:
        return f"ts={self.ts_ms} domain={self.domain} event={self.event_type} verdict={self.verdict} note={self.note}"


class CapabilityRegistry:
    """车型→能力 的显式配置表。未知车型/未知能力一律拒绝（安全默认，fail-closed）。"""

    def __init__(self, table: Mapping[str, Mapping[str, bool]] | None = None):
        self._table = dict(table or {})

    def has(self, vehicle: str, capability: str) -> bool:
        return bool(self._table.get(vehicle, {}).get(capability, False))


class FeatureSwitches:
    """逐域适配开关。L1 开发态默认全开；显式配置可逐域关闭；rollback 全关。"""

    def __init__(self, table: Mapping[str, bool] | None = None):
        self._table = dict(table or {})
        self._rolled_back = False

    def enabled(self, domain: str) -> bool:
        if self._rolled_back:
            return False
        return self._table.get(domain, True)

    def rollback_all(self) -> None:
        self._rolled_back = True

    @property
    def rolled_back(self) -> bool:
        return self._rolled_back


class DomainMachine:
    """功能域状态机基类：只消费通过接缝门控的事件，输出稳定状态切片。

    契约：构造即进入安全初始态（子类在 reset() 中定义）；
    reset(reason) 供接缝回滚时传入复位原因。
    """

    domain: str = ""

    def __init__(self, ctx: "MigrationSeam"):
        self.ctx = ctx
        self.reset()

    def reset(self, reason: str | None = None) -> None:  # pragma: no cover - 子类实现
        raise NotImplementedError

    def on_event(self, event: Event) -> None:  # pragma: no cover - 子类实现
        raise NotImplementedError

    def snapshot(self) -> dict:  # pragma: no cover - 子类实现
        raise NotImplementedError


STATE_VERSION = 1  # 接缝状态快照版本（spec：明确的状态版本与字段有效期）


class MigrationSeam:
    KNOWN_DOMAINS = (
        "desktop_shell", "sr_mode", "media", "app_window", "split_screen",
        "nav_nnp", "input", "animation", "persistence", "error_fallback",
        "performance",
    )

    def __init__(self, vehicle: str, capabilities: Mapping | None = None,
                 switches: Mapping[str, bool] | None = None,
                 clock_ms: Callable[[], int] | None = None,
                 log: EventLog | None = None):
        self.vehicle = vehicle
        self.capabilities = CapabilityRegistry(capabilities)
        self.switches = FeatureSwitches(switches)
        self._clock = clock_ms or (lambda: 0)
        self.log = log or EventLog()
        self._machines: dict[str, DomainMachine] = {}
        self._probes: dict[str, list] = {}
        self._last_seq: dict[str, int] = {}
        self._rollback = {"active": False, "reason": ""}
        self._install_builtin_machines()

    # ---- 组装 ----

    def _install_builtin_machines(self) -> None:
        """装配已实现的功能域状态机；未实现的域保持安全不可用快照。"""
        from seam import domains as domain_registry
        for name, machine_cls in domain_registry.REGISTRY.items():
            if name in self.KNOWN_DOMAINS:
                self._machines[name] = machine_cls(self)

    def register_probe(self, domain: str, sink: Callable[[Event], None]) -> None:
        """观测钩子：仅用于测试/调试，接收通过门控的原始事件。"""
        self._probes.setdefault(domain, []).append(sink)

    # ---- 事件入口（唯一接缝） ----

    def on_event(self, event: Event) -> Verdict:
        verdict = self._gate(event)
        self.log.add(event.ts_ms, event.domain, event.type, verdict)
        if verdict is not Verdict.ACCEPTED:
            return verdict
        machine = self._machines.get(event.domain)
        if machine is not None:
            machine.on_event(event)
        for probe in self._probes.get(event.domain, ()):
            probe(event)
        return verdict

    def _gate(self, event: Event) -> Verdict:
        if event.domain not in self.KNOWN_DOMAINS:
            return Verdict.UNKNOWN_DOMAIN
        if not self.capabilities.has(self.vehicle, event.domain):
            return Verdict.CAPABILITY_DENIED  # fail-closed：未配置即拒绝（spec 安全默认）
        if not self.switches.enabled(event.domain):
            return Verdict.SWITCH_OFF
        now = self._clock()
        if event.ts_ms > now + FUTURE_SKEW_MS:
            return Verdict.FUTURE
        if event.ts_ms < now - STALE_AFTER_MS:
            return Verdict.STALE
        last = self._last_seq.get(event.domain)
        if last is not None:
            if event.seq == last:
                return Verdict.DUPLICATE
            if event.seq < last:
                return Verdict.OUT_OF_ORDER
        self._last_seq[event.domain] = event.seq
        return Verdict.ACCEPTED

    def now_ms(self) -> int:
        """当前时钟（毫秒），供域状态机做新鲜度/超时判断。"""
        return self._clock()

    # ---- 状态出口（稳定快照） ----

    def state(self) -> dict:
        domains = {}
        for name in self.KNOWN_DOMAINS:
            machine = self._machines.get(name)
            domains[name] = machine.snapshot() if machine is not None else {
                "available": False, "reason": "not_installed",
            }
        return {
            "state_version": STATE_VERSION,
            "vehicle": self.vehicle,
            "domains": domains,
            "rollback": dict(self._rollback),
        }

    def tick(self, now_ms: int | None = None) -> None:
        """时钟推进：通知各域做新鲜度/超时检查（如导航线过期隐藏）。"""
        if now_ms is not None:
            setter = getattr(self._clock, "set_now", None)
            if callable(setter):
                setter(now_ms)
        for machine in self._machines.values():
            on_tick = getattr(machine, "on_tick", None)
            if callable(on_tick):
                on_tick(now_ms if now_ms is not None else self._clock())

    # ---- 回滚 ----

    def rollback(self, reason: str = "manual_rollback", domain: str | None = None) -> None:
        """适配失败恢复 EP32 原车行为：关闭开关、复位状态机、记录原因。"""
        self._rollback = {"active": True, "reason": reason}
        self.switches.rollback_all()
        for name, machine in self._machines.items():
            if domain is None or name == domain:
                machine.reset(reason="rolled_back")
        self.log.add(self._clock(), "seam", "rollback", Verdict.ACCEPTED, note=reason)
