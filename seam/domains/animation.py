# -*- coding: utf-8 -*-
"""动画/转场状态机。

行为契约（spec §6）：转场按 id 幂等登记；快速重复点击不叠加不卡死；
中断清空全部；未知 id 防御性忽略。
"""
from __future__ import annotations

from seam.core import DomainMachine, Event


class AnimationMachine(DomainMachine):
    domain = "animation"

    def __init__(self, ctx):
        super().__init__(ctx)
        self.reset()

    def reset(self, reason: str | None = None) -> None:
        self._active: list[str] = []
        self._reason = reason or ""

    def on_event(self, event: Event) -> None:
        p = event.payload
        if event.type != "transition":
            return
        action = p.get("action")
        tid = p.get("id")
        if action == "start":
            if tid and tid not in self._active:
                self._active.append(tid)
            self._reason = ""
        elif action == "end":
            if tid in self._active:
                self._active.remove(tid)
            # 未知 id：防御性忽略
            self._reason = ""
        elif action == "interrupt":
            self._active.clear()
            self._reason = "interrupted"

    def snapshot(self) -> dict:
        return {
            "available": True,
            "busy": bool(self._active),
            "active": list(self._active),
            "reason": self._reason,
        }
