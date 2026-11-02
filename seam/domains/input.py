# -*- coding: utf-8 -*-
"""输入/焦点状态机。

行为契约（spec §6）：捕获授予/拒绝、非法输入拒绝且不污染状态、
取消即释放并恢复焦点；按键记录有界。
"""
from __future__ import annotations

from collections import deque

from seam.core import DomainMachine, Event

ALLOWED_KEYS = {"up", "down", "left", "right", "enter", "back"}
KEY_HISTORY = 16


class InputMachine(DomainMachine):
    domain = "input"

    def __init__(self, ctx):
        super().__init__(ctx)
        self.reset()

    def reset(self, reason: str | None = None) -> None:
        self._capture = "released"
        self._keys: deque = deque(maxlen=KEY_HISTORY)
        self._reason = reason or ""

    def on_event(self, event: Event) -> None:
        p = event.payload
        if event.type == "input_capture":
            if bool(p.get("granted")):
                self._capture, self._reason = "captured", ""
            else:
                self._capture, self._reason = "released", "capture_denied"
        elif event.type == "key":
            if self._capture != "captured":
                self._reason = "not_captured"
            elif p.get("code") in ALLOWED_KEYS:
                self._keys.append(p["code"])
                self._reason = ""
            else:
                self._reason = "illegal_input"  # 状态不受污染
        elif event.type == "cancel":
            self._capture, self._reason = "released", "cancelled"

    def snapshot(self) -> dict:
        return {
            "available": True,
            "capture": self._capture,
            "accepted_keys": list(self._keys),
            "reason": self._reason,
        }
