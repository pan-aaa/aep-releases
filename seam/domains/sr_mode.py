# -*- coding: utf-8 -*-
"""SR 驾驶模式状态机。

行为契约（spec §3）：模式只由真实车辆信号驱动；缺失/未知显式不可用；
冷启动恢复仅接受合法持久化值。
"""
from __future__ import annotations

from seam.core import DomainMachine, Event

MODES = {"normal", "eco", "sport", "dantaban"}


class SrModeMachine(DomainMachine):
    domain = "sr_mode"

    def __init__(self, ctx):
        super().__init__(ctx)
        self.reset()

    def reset(self, reason: str | None = None) -> None:
        self._mode: str | None = None
        self._reason = reason or "no_signal"

    def on_event(self, event: Event) -> None:
        if event.type == "drive_mode":
            mode = event.payload.get("mode")
            if mode in MODES:
                self._mode, self._reason = mode, ""
            else:
                self._mode, self._reason = None, "unknown_signal"
        elif event.type == "signal_lost":
            self._mode, self._reason = None, "signal_missing"

    def restore(self, persisted: str | None) -> None:
        """冷启动恢复：合法持久化值才生效。"""
        if persisted in MODES:
            self._mode, self._reason = persisted, ""
        else:
            self._mode, self._reason = None, "restore_invalid"

    def snapshot(self) -> dict:
        return {"available": True, "mode": self._mode, "reason": self._reason}
