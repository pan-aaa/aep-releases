# -*- coding: utf-8 -*-
"""导航/NNP 导航线门控状态机（P0）。

数据接缝（候选，research/03）：车辆/导航服务 → INavInfoService/NavInfoServiceManager
→ TrafficLaneView/SplitGuidanceRoadLineFloatingCard → Surface/Window 承载。
本机是该链路在 L1 的行为契约：任何条件不满足即隐藏并给出原因，禁止伪造信号。
"""
from __future__ import annotations

from seam.core import DomainMachine, Event

NNP_STATES = {"active", "standby", "suspend", "fault", "takeover", "calibrating", "off"}
NNP_INACTIVE = {"off", "standby", "suspend"}
ROUTE_MAX_AGE_MS = 5_000  # 路线数据有效期；超期隐藏（对齐接缝 STALE_AFTER_MS 量级）


class NnpLineMachine(DomainMachine):
    domain = "nav_nnp"

    def __init__(self, ctx):
        super().__init__(ctx)
        self.reset()

    def reset(self, reason: str | None = None) -> None:
        self._service_bound = False
        self._surface_alive = False
        self._has_route = False
        self._route_ts: int | None = None
        self._nnp_state: str | None = None
        self._expired = False
        self._reason = reason or "no_data"

    def on_event(self, event: Event) -> None:
        p = event.payload
        if event.type == "service":
            self._service_bound = bool(p.get("bound"))
            if not self._service_bound:
                self._reason = "service_down"
        elif event.type == "surface":
            self._surface_alive = bool(p.get("alive"))
            if not self._surface_alive:
                self._reason = "surface_lost"
        elif event.type == "route":
            self._has_route = bool(p.get("has_route"))
            self._route_ts = event.ts_ms if self._has_route else None
            if self._has_route:
                self._expired = False  # 新鲜路线解除过期
            else:
                self._reason = "no_route"
        elif event.type == "nnp_state":
            state = p.get("state")
            self._nnp_state = state if state in NNP_STATES else "unknown"
            if state in NNP_INACTIVE:
                self._reason = "nnp_inactive"
            elif state == "fault":
                self._reason = "nnp_fault"
            elif state == "takeover":
                self._reason = "nnp_takeover"
            elif state == "calibrating":
                self._reason = "nnp_calibrating"
            elif state not in NNP_STATES:
                self._reason = "unknown_state"
        else:
            return
        self._expire_if_stale(self.ctx.now_ms())

    def on_tick(self, now_ms: int) -> None:
        self._expire_if_stale(now_ms)

    def _expire_if_stale(self, now_ms: int) -> None:
        if (self._has_route and self._route_ts is not None
                and now_ms - self._route_ts > ROUTE_MAX_AGE_MS):
            self._expired = True
            self._reason = "expired"

    def snapshot(self) -> dict:
        visible = (self._service_bound and self._surface_alive
                   and self._has_route and not self._expired
                   and self._nnp_state == "active")
        return {
            "available": True,
            "line_visible": visible,
            "reason": "" if visible else self._reason,
        }
