# -*- coding: utf-8 -*-
"""应用框/窗口生命周期状态机。

行为契约（spec §2）：窗口生命周期由接缝协调；关闭/创建失败后焦点恢复
桌面并回收；键盘遮挡可恢复；未知动作不引起状态漂移。
"""
from __future__ import annotations

from seam.core import DomainMachine, Event

ACTIONS = {"open", "fullscreen", "exit", "close"}


class AppWindowMachine(DomainMachine):
    domain = "app_window"

    def __init__(self, ctx):
        super().__init__(ctx)
        self.reset()

    def reset(self, reason: str | None = None) -> None:
        self._window = "closed"
        self._focus = "desktop"
        self._occluded = False
        self._reason = reason or ""

    def on_event(self, event: Event) -> None:
        p = event.payload
        if event.type == "create_failed":
            self._window, self._focus, self._reason = "closed", "desktop", "create_failed"
        elif event.type == "keyboard":
            self._occluded = bool(p.get("occluded"))
        elif event.type == "window":
            action = p.get("action")
            if action == "open":
                self._window, self._focus, self._reason = "open", "app_frame", ""
            elif action == "fullscreen":
                if self._window in ("open", "fullscreen"):
                    self._window, self._reason = "fullscreen", ""
            elif action == "exit":
                if self._window == "fullscreen":
                    self._window, self._reason = "open", ""
            elif action == "close":
                self._window, self._focus, self._reason = "closed", "desktop", ""
            # 未知动作：安全忽略，状态不漂移

    def snapshot(self) -> dict:
        return {
            "available": True,
            "app_window": self._window,
            "focus_owner": self._focus,
            "occluded": self._occluded,
            "recoverable": True,
            "reason": self._reason,
        }
