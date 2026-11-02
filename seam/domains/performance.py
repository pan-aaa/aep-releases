# -*- coding: utf-8 -*-
"""性能预算状态机。

行为契约（spec 验收门槛）：首帧/掉帧超预算触发动画降级信号；预算为
L1 常量，L2 基线测量后冻结；回滚复位。
"""
from __future__ import annotations

from seam.core import DomainMachine, Event

FIRST_FRAME_BUDGET_MS = 2_000  # L1 预算；L2 实测后冻结
DROPPED_FRAME_BUDGET = 30      # 掉帧累计阈值


class PerformanceMachine(DomainMachine):
    domain = "performance"

    def __init__(self, ctx):
        super().__init__(ctx)
        self.reset()

    def reset(self, reason: str | None = None) -> None:
        self._first_frame_ms: int | None = None
        self._dropped_total = 0
        self._reason = reason or ""

    def on_event(self, event: Event) -> None:
        if event.type == "first_frame":
            self._first_frame_ms = int(event.payload.get("ms", 0))
            if self._first_frame_ms > FIRST_FRAME_BUDGET_MS:
                self._reason = "first_frame_over_budget"
            elif self._dropped_total <= DROPPED_FRAME_BUDGET:
                self._reason = ""
        elif event.type == "frame":
            self._dropped_total += int(event.payload.get("dropped", 0))
            if self._dropped_total > DROPPED_FRAME_BUDGET:
                self._reason = "dropped_frames_over_budget"
            elif self._first_frame_ms is None or self._first_frame_ms <= FIRST_FRAME_BUDGET_MS:
                self._reason = ""

    def snapshot(self) -> dict:
        first_frame_ok = (self._first_frame_ms is None
                          or self._first_frame_ms <= FIRST_FRAME_BUDGET_MS)
        frames_ok = self._dropped_total <= DROPPED_FRAME_BUDGET
        within = first_frame_ok and frames_ok
        return {
            "available": True,
            "within_budget": within,
            "first_frame_ms": self._first_frame_ms,
            "dropped_total": self._dropped_total,
            "degrade_animation": not within,
            "reason": "" if within else self._reason,
        }
