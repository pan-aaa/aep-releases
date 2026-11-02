# -*- coding: utf-8 -*-
"""桌面壳冷/热启动与卡片编排状态机。

行为契约（spec §2）：复用 Launcher/DockCard 生命周期；冷启动优先恢复
持久化卡片，缺失回默认卡片集；Unity 失败降级但桌面可用；卡片操作有界。
"""
from __future__ import annotations

from seam.core import DomainMachine, Event

DEFAULT_CARDS = ["music", "nav"]
MAX_CARDS = 12


class DesktopShellMachine(DomainMachine):
    domain = "desktop_shell"

    def __init__(self, ctx):
        super().__init__(ctx)
        self.reset()

    def reset(self, reason: str | None = None) -> None:
        self._cards: list[str] = []
        self._booted = False
        self._restore_source = ""
        self._degraded = False
        self._reason = reason or ""

    def on_event(self, event: Event) -> None:
        p = event.payload
        if event.type == "boot":
            if p.get("mode") == "hot":
                return  # 热启动保留当前卡片/状态
            self._booted = True
            self._degraded = False
            restored = p.get("restored_cards")
            if isinstance(restored, list) and restored:
                self._cards = [str(c) for c in restored][:MAX_CARDS]
                self._restore_source, self._reason = "persisted", ""
            else:
                self._cards = list(DEFAULT_CARDS)
                self._restore_source, self._reason = "default", "restore_missing"
        elif event.type == "unity_failed":
            self._degraded = True
            self._reason = "unity_failed"  # launcher_ok 保持 True
        elif event.type == "card_op":
            op, card = p.get("op"), p.get("card")
            if op == "add" and card and len(self._cards) < MAX_CARDS:
                if card not in self._cards:
                    self._cards.append(str(card))
            elif op == "remove" and card in self._cards:
                self._cards.remove(card)
            elif op == "reorder" and card in self._cards:
                self._cards.remove(card)
                self._cards.insert(0, str(card))

    def snapshot(self) -> dict:
        return {
            "available": True,
            "booted": self._booted,
            "launcher_ok": True,  # 降级路径保证桌面可用
            "cards": list(self._cards),
            "restore_source": self._restore_source,
            "degraded": self._degraded,
            "reason": self._reason,
        }
