# -*- coding: utf-8 -*-
"""音乐卡片状态机。

数据入口（候选，research/02）：CarMediaManager/MediaSession 会话能力。
行为契约：卡片状态与按钮可用性只由真实会话能力决定；中断/无源/空曲目
给可理解空态并清空曲目；未知音源安全不可用。
"""
from __future__ import annotations

from seam.core import DomainMachine, Event

SOURCES = {"bt", "usb", "radio", "none"}
BUTTON_KEYS = ("play_pause", "prev", "next")


class MediaCardMachine(DomainMachine):
    domain = "media"

    def __init__(self, ctx):
        super().__init__(ctx)
        self.reset()

    def reset(self, reason: str | None = None) -> None:
        self._card_state = "unavailable"
        self._reason = reason or "no_session"
        self._track = ""
        self._buttons = {k: False for k in BUTTON_KEYS}

    def on_event(self, event: Event) -> None:
        if event.type == "close_card":
            self._card_state = "closed"
            self._reason = "closed_by_user"
            self._track = ""
            self._buttons = {k: False for k in BUTTON_KEYS}
            return
        if event.type != "session":
            return
        p = event.payload
        source = p.get("source")
        alive = bool(p.get("session_alive"))
        can = {
            "play_pause": bool(p.get("can_pause")),
            "prev": bool(p.get("can_prev")),
            "next": bool(p.get("can_next")),
        }

        if source not in SOURCES:
            self._card_state, self._reason = "unavailable", "unknown_source"
            self._track, self._buttons = "", {k: False for k in BUTTON_KEYS}
        elif source == "none" or not alive:
            self._card_state, self._reason = "empty", (
                "no_source" if source == "none" else "session_interrupted")
            self._track, self._buttons = "", {k: False for k in BUTTON_KEYS}
        elif not p.get("track"):
            self._card_state, self._reason = "empty", "no_track"
            self._track, self._buttons = "", {k: False for k in BUTTON_KEYS}
        else:
            self._card_state, self._reason = "content", ""
            self._track = str(p.get("track"))
            self._buttons = can

    def snapshot(self) -> dict:
        return {
            "available": True,
            "card_state": self._card_state,
            "track": self._track,
            "buttons": dict(self._buttons),
            "reason": self._reason,
        }
