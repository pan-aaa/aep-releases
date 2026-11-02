# -*- coding: utf-8 -*-
"""桌面壳冷/热启动与卡片编排（spec 用户故事 14，实现决策 §2）。

规则：冷启动优先恢复持久化卡片，失败/缺失回默认卡片集并标注原因；
Unity 失败桌面仍可用（降级不黑屏）；卡片增删重排有界。
"""
import unittest

from seam.core import Event, MigrationSeam
from seam.tests.helpers import FakeClock

DOMAIN = "desktop_shell"
DEFAULT_CARDS = ["music", "nav"]
MAX_CARDS = 12


def ev(type_, payload, seq, ts=10_000):
    return Event(DOMAIN, type_, payload, ts_ms=ts, seq=seq)


class DesktopShellTest(unittest.TestCase):
    def setUp(self):
        self.seam = MigrationSeam(vehicle="ep32", clock_ms=FakeClock(10_000))
        self.m = self.seam._machines[DOMAIN]

    def feed(self, *events):
        for e in events:
            v = self.seam.on_event(e)
            self.assertIs(v.value, "accepted", f"{e} -> {v}")

    def test_cold_start_restores_cards(self):
        """正向：冷启动恢复持久化卡片。"""
        self.feed(ev("boot", {"mode": "cold", "restored_cards": ["nav", "music", "phone"]}, 1))
        snap = self.m.snapshot()
        self.assertEqual(snap["cards"], ["nav", "music", "phone"])
        self.assertEqual(snap["restore_source"], "persisted")
        self.assertTrue(snap["launcher_ok"])

    def test_cold_start_without_restore_uses_default(self):
        """异常：冷启动无持久化 → 默认卡片集，原因可观测。"""
        self.feed(ev("boot", {"mode": "cold", "restored_cards": None}, 1))
        snap = self.m.snapshot()
        self.assertEqual(snap["cards"], DEFAULT_CARDS)
        self.assertEqual(snap["restore_source"], "default")
        self.assertEqual(snap["reason"], "restore_missing")

    def test_hot_start_keeps_cards(self):
        """正向：热启动保留当前卡片。"""
        self.feed(ev("boot", {"mode": "cold", "restored_cards": ["music"]}, 1))
        self.feed(ev("boot", {"mode": "hot"}, 2))
        self.assertEqual(self.m.snapshot()["cards"], ["music"])

    def test_unity_failure_degrades_but_usable(self):
        """异常：Unity 失败 → 桌面仍可用（降级，不黑屏）。"""
        self.feed(ev("boot", {"mode": "cold", "restored_cards": ["music"]}, 1))
        self.feed(ev("unity_failed", {}, 2))
        snap = self.m.snapshot()
        self.assertTrue(snap["launcher_ok"])
        self.assertEqual(snap["reason"], "unity_failed")
        self.assertTrue(snap["degraded"])

    def test_card_add_remove_bounded(self):
        """卡片增删：remove 生效；add 有界（不超过 MAX_CARDS）。"""
        self.feed(ev("boot", {"mode": "cold", "restored_cards": ["music"]}, 1))
        self.feed(ev("card_op", {"op": "add", "card": "weather"}, 2))
        self.assertEqual(self.m.snapshot()["cards"], ["music", "weather"])
        self.feed(ev("card_op", {"op": "remove", "card": "music"}, 3))
        self.assertEqual(self.m.snapshot()["cards"], ["weather"])
        for i in range(MAX_CARDS + 3):
            self.feed(ev("card_op", {"op": "add", "card": f"c{i}"}, 4 + i))
        self.assertLessEqual(len(self.m.snapshot()["cards"]), MAX_CARDS)


if __name__ == "__main__":
    unittest.main()
