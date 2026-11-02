# -*- coding: utf-8 -*-
"""分屏布局状态机。

行为契约（spec §2）：进入分屏需地图就绪；拖动比例钳制在边界内；
广播丢失/地图未就绪降级单窗；退出清除比例，无残留。
"""
from __future__ import annotations

from seam.core import DomainMachine, Event

RATIO_MIN = 0.2
RATIO_MAX = 0.8
DEFAULT_RATIO = 0.5


class SplitScreenMachine(DomainMachine):
    domain = "split_screen"

    def __init__(self, ctx):
        super().__init__(ctx)
        self.reset()

    def reset(self, reason: str | None = None) -> None:
        self._mode = "single"
        self._ratio: float | None = None
        self._reason = reason or ""

    def on_event(self, event: Event) -> None:
        p = event.payload
        if event.type == "split_enter":
            if bool(p.get("map_ready")):
                self._mode, self._ratio, self._reason = "split", DEFAULT_RATIO, ""
            else:
                self._mode, self._ratio, self._reason = "single", None, "map_not_ready"
        elif event.type == "divider_drag":
            if self._mode == "split":
                self._ratio = min(RATIO_MAX, max(RATIO_MIN, float(p.get("ratio", DEFAULT_RATIO))))
        elif event.type == "broadcast_lost":
            if self._mode == "split":
                self._mode, self._reason = "degraded", "broadcast_lost"
        elif event.type == "split_exit":
            self._mode, self._ratio, self._reason = "single", None, ""

    def snapshot(self) -> dict:
        return {
            "available": True,
            "mode": self._mode,
            "ratio": self._ratio,
            "reason": self._reason,
        }
