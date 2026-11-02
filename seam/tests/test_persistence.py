# -*- coding: utf-8 -*-
"""持久化/恢复（spec 实现决策 §6，用户故事 22）。

规则：状态键带版本；正确版本加载；旧版本迁移；损坏/迁移失败/首次启动/
存储不可用/未来版本 → 一律安全默认，不留脏状态。
"""
import unittest

from seam.core import MigrationSeam
from seam.tests.helpers import FakeClock
from seam.domains.persistence import StorageUnavailable, VERSION

DOMAIN = "persistence"


def blob(version, data):
    return {"version": version, "data": data}


class PersistenceTest(unittest.TestCase):
    def setUp(self):
        self.seam = MigrationSeam(vehicle="ep32", clock_ms=FakeClock(10_000))
        self.m = self.seam._machines[DOMAIN]

    def test_load_current_version(self):
        """正向：当前版本数据加载成功。"""
        self.m.restore(blob(VERSION, {"cards": ["music", "nav"]}))
        snap = self.m.snapshot()
        self.assertTrue(snap["restored"])
        self.assertEqual(snap["data"], {"cards": ["music", "nav"]})
        self.assertEqual(snap["reason"], "")

    def test_first_start_safe_default(self):
        """首次启动（无数据）→ 安全默认，reason=first_start。"""
        self.m.restore(None)
        snap = self.m.snapshot()
        self.assertFalse(snap["restored"])
        self.assertEqual(snap["reason"], "first_start")
        self.assertEqual(snap["data"], {})

    def test_corrupt_blob_safe_default(self):
        """异常：损坏数据（非 dict）→ 安全默认 reason=corrupt。"""
        self.m.restore("garbage")
        snap = self.m.snapshot()
        self.assertFalse(snap["restored"])
        self.assertEqual(snap["reason"], "corrupt")
        self.assertEqual(snap["data"], {})

    def test_old_version_migrates(self):
        """迁移：v0 {"cards": [...]} → v1 data 成功。"""
        self.m.restore({"version": 0, "cards": ["music"]})
        snap = self.m.snapshot()
        self.assertTrue(snap["restored"])
        self.assertEqual(snap["data"], {"cards": ["music"]})

    def test_migration_failure_safe_default(self):
        """异常：迁移失败（v0 结构非法）→ 安全默认 reason=migration_failed。"""
        self.m.restore({"version": 0, "cards": "not_a_list"})
        snap = self.m.snapshot()
        self.assertFalse(snap["restored"])
        self.assertEqual(snap["reason"], "migration_failed")

    def test_future_version_safe_default(self):
        """异常：未来版本（升级前旧包读到新数据）→ 安全默认。"""
        self.m.restore(blob(VERSION + 10, {"cards": []}))
        snap = self.m.snapshot()
        self.assertFalse(snap["restored"])
        self.assertEqual(snap["reason"], "future_version")

    def test_storage_unavailable_safe_default(self):
        """异常：存储不可用 → 安全默认 reason=storage_unavailable。"""
        self.m.restore(StorageUnavailable())
        snap = self.m.snapshot()
        self.assertFalse(snap["restored"])
        self.assertEqual(snap["reason"], "storage_unavailable")

    def test_data_must_be_dict(self):
        """异常：data 非法（非 dict）→ 安全默认 reason=corrupt。"""
        self.m.restore(blob(VERSION, ["not", "a", "dict"]))
        snap = self.m.snapshot()
        self.assertFalse(snap["restored"])
        self.assertEqual(snap["reason"], "corrupt")


if __name__ == "__main__":
    unittest.main()
