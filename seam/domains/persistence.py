# -*- coding: utf-8 -*-
"""持久化/恢复状态机。

行为契约（spec §6）：状态键带版本（VERSION）；当前版本加载、旧版本迁移、
损坏/迁移失败/首次启动/存储不可用/未来版本一律安全默认。
"""
from __future__ import annotations

from seam.core import DomainMachine

VERSION = 1


class StorageUnavailable:
    """存储不可用的哨兵输入（映射 MMKV/磁盘失败路径）。"""


class PersistenceMachine(DomainMachine):
    domain = "persistence"

    def __init__(self, ctx):
        super().__init__(ctx)
        self.reset()

    def reset(self, reason: str | None = None) -> None:
        self._restored = False
        self._data: dict = {}
        self._reason = reason or "not_restored"

    def restore(self, raw: object) -> None:
        if raw is None:
            self._restored, self._data, self._reason = False, {}, "first_start"
            return
        if isinstance(raw, StorageUnavailable):
            self._restored, self._data, self._reason = False, {}, "storage_unavailable"
            return
        if not isinstance(raw, dict):
            self._restored, self._data, self._reason = False, {}, "corrupt"
            return
        version = raw.get("version")
        if version == VERSION:
            data = raw.get("data")
            if isinstance(data, dict):
                self._restored, self._data, self._reason = True, dict(data), ""
            else:
                self._restored, self._data, self._reason = False, {}, "corrupt"
        elif version == 0:
            self._migrate_v0(raw)
        elif isinstance(version, int) and version > VERSION:
            self._restored, self._data, self._reason = False, {}, "future_version"
        else:
            self._restored, self._data, self._reason = False, {}, "corrupt"

    def _migrate_v0(self, raw: dict) -> None:
        cards = raw.get("cards")
        if isinstance(cards, list):
            self._restored = True
            self._data = {"cards": list(cards)}
            self._reason = ""
        else:
            self._restored, self._data, self._reason = False, {}, "migration_failed"

    def snapshot(self) -> dict:
        return {
            "available": True,
            "restored": self._restored,
            "version": VERSION,
            "data": dict(self._data),
            "reason": self._reason,
        }
