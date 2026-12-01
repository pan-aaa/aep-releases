# -*- coding: utf-8 -*-
"""导航/NNP 导航线门控状态机（P0）。

数据接缝（候选，research/03）：车辆/导航服务 → INavInfoService/NavInfoServiceManager
→ TrafficLaneView/SplitGuidanceRoadLineFloatingCard → Surface/Window 承载。
本机是该链路在 L1 的行为契约：任何条件不满足即隐藏并给出原因，禁止伪造信号。

原因不是"最后收到的事件"：快照按固定优先级从当前标志推导，
保证任何持续成立的隐藏条件都不会被后续事件掩盖。
"""
from __future__ import annotations

from seam.core import DomainMachine, Event

NNP_STATES = {"active", "standby", "suspend", "fault", "takeover", "calibrating", "off"}
ROUTE_MAX_AGE_MS = 5_000  # 路线数据有效期；超期隐藏（对齐接缝 STALE_AFTER_MS 量级）

# NNP 状态 → 隐藏原因映射表（可审计全集；"active" 映射空原因，可见性由快照统一判定）
EXIT_REASONS = {
    "active": "",
    "off": "nnp_inactive",
    "standby": "nnp_inactive",
    "suspend": "nnp_inactive",
    "fault": "nnp_fault",
    "takeover": "nnp_takeover",
    "calibrating": "nnp_calibrating",
}


class NnpLineMachine(DomainMachine):
    domain = "nav_nnp"

    def reset(self, reason: str | None = None) -> None:
        # None = 尚未收到该事件（与显式 False 区分，支撑 no_data 安全初始态）
        self._service_bound: bool | None = None
        self._surface_alive: bool | None = None
        self._has_route: bool | None = None
        self._route_ts: int | None = None
        self._nnp_state: str | None = None
        self._expired = False
        self._override_reason = reason  # 回滚等场景的显式复位原因

    def on_event(self, event: Event) -> None:
        p = event.payload
        if event.type == "service":
            self._service_bound = bool(p.get("bound"))
        elif event.type == "surface":
            self._surface_alive = bool(p.get("alive"))
        elif event.type == "route":
            self._has_route = bool(p.get("has_route"))
            self._route_ts = event.ts_ms if self._has_route else None
            if self._has_route:
                self._expired = False  # 新鲜路线解除过期
        elif event.type == "nnp_state":
            state = p.get("state")
            self._nnp_state = state if state in NNP_STATES else "unknown"
        else:
            return
        self._expire_if_stale(self.ctx.now_ms())

    def on_tick(self, now_ms: int) -> None:
        self._expire_if_stale(now_ms)

    def _expire_if_stale(self, now_ms: int) -> None:
        if (self._has_route and self._route_ts is not None
                and now_ms - self._route_ts > ROUTE_MAX_AGE_MS):
            self._expired = True

    def _current_reason(self) -> str:
        """隐藏原因全集（可审计）：按优先级从当前标志推导。"""
        if (self._service_bound is None and self._surface_alive is None
                and self._has_route is None and self._nnp_state is None):
            return "no_data"
        if self._service_bound is False:
            return "service_down"
        if self._surface_alive is False:
            return "surface_lost"
        if self._has_route is False:
            return "no_route"
        if self._expired:
            return "expired"
        if self._nnp_state is None:
            return "no_data"
        return EXIT_REASONS.get(self._nnp_state, "unknown_state")

    def snapshot(self) -> dict:
        visible = (self._service_bound and self._surface_alive
                   and self._has_route and not self._expired
                   and self._nnp_state == "active")
        if self._override_reason:
            reason = self._override_reason
        elif visible:
            reason = ""
        else:
            reason = self._current_reason()
        return {
            "available": True,
            "line_visible": visible,
            "reason": reason,
        }
