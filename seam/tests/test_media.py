# -*- coding: utf-8 -*-
"""音乐卡片状态（spec 用户故事 6-8、13）。

规则：卡片状态由真实媒体会话能力决定；会话中断→空态且清空曲目（不残留）；
音源不可用/无曲目→可理解空态；按钮可用性由真实能力位决定；关闭后保持关闭。
"""
import unittest

from seam.core import Event, MigrationSeam
from seam.tests.helpers import FakeClock

DOMAIN = "media"


def ev(type_, payload, seq, ts=10_000):
    return Event(DOMAIN, type_, payload, ts_ms=ts, seq=seq)


class MediaHarness(unittest.TestCase):
    def setUp(self):
        self.seam = MigrationSeam(vehicle="ep32", clock_ms=FakeClock(10_000))
        self.m = self.seam._machines[DOMAIN]

    def feed(self, *events):
        for e in events:
            v = self.seam.on_event(e)
            self.assertIs(v.value, "accepted", f"{e} -> {v}")


class TestMediaCard(MediaHarness):
    def test_content_with_alive_session(self):
        """正向：蓝牙播放中 → content，曲目可见，按钮按能力位启用。"""
        self.feed(ev("session", {"source": "bt", "playing": True, "session_alive": True,
                                 "track": "song1", "can_prev": True, "can_next": True,
                                 "can_pause": True}, 1))
        snap = self.m.snapshot()
        self.assertEqual(snap["card_state"], "content")
        self.assertEqual(snap["track"], "song1")
        self.assertTrue(snap["buttons"]["play_pause"])
        self.assertTrue(snap["buttons"]["next"])

    def test_buttons_reflect_real_capability_only(self):
        """按钮不可用必须由真实能力决定：会话未提供的键一律禁用。"""
        self.feed(ev("session", {"source": "radio", "playing": True, "session_alive": True,
                                 "track": "fm", "can_prev": False, "can_next": False,
                                 "can_pause": False}, 1))
        snap = self.m.snapshot()
        self.assertEqual(snap["buttons"], {"play_pause": False, "prev": False, "next": False})

    def test_session_interrupt_clears_track(self):
        """异常：会话中断 → 空态、曲目清空（防残留）、按钮禁用。"""
        self.feed(
            ev("session", {"source": "bt", "playing": True, "session_alive": True,
                           "track": "song1", "can_prev": True, "can_next": True,
                           "can_pause": True}, 1),
            ev("session", {"source": "bt", "playing": False, "session_alive": False,
                           "track": "song1", "can_prev": False, "can_next": False,
                           "can_pause": False}, 2),
        )
        snap = self.m.snapshot()
        self.assertEqual(snap["card_state"], "empty")
        self.assertEqual(snap["reason"], "session_interrupted")
        self.assertEqual(snap["track"], "")
        self.assertFalse(any(snap["buttons"].values()))

    def test_no_source_is_empty_state(self):
        """异常：无媒体源 → 空态 no_source。"""
        self.feed(ev("session", {"source": "none", "playing": False, "session_alive": False,
                                 "track": "", "can_prev": False, "can_next": False,
                                 "can_pause": False}, 1))
        snap = self.m.snapshot()
        self.assertEqual(snap["card_state"], "empty")
        self.assertEqual(snap["reason"], "no_source")

    def test_usb_empty_track_is_empty_state(self):
        """异常：USB 为空（有会话无曲目）→ 空态 no_track。"""
        self.feed(ev("session", {"source": "usb", "playing": False, "session_alive": True,
                                 "track": "", "can_prev": False, "can_next": False,
                                 "can_pause": True}, 1))
        snap = self.m.snapshot()
        self.assertEqual(snap["card_state"], "empty")
        self.assertEqual(snap["reason"], "no_track")

    def test_close_card_stays_closed(self):
        """退出：关闭卡片后保持 closed，直到新会话重建。"""
        self.feed(
            ev("session", {"source": "bt", "playing": True, "session_alive": True,
                           "track": "song1", "can_prev": True, "can_next": True,
                           "can_pause": True}, 1),
            ev("close_card", {}, 2),
        )
        self.assertEqual(self.m.snapshot()["card_state"], "closed")
        self.feed(ev("session", {"source": "bt", "playing": True, "session_alive": True,
                                 "track": "song2", "can_prev": True, "can_next": True,
                                 "can_pause": True}, 3))
        self.assertEqual(self.m.snapshot()["card_state"], "content")
        self.assertEqual(self.m.snapshot()["track"], "song2")

    def test_unknown_source_is_unavailable(self):
        """异常：未知音源值 → unavailable（安全默认，不猜测）。"""
        self.feed(ev("session", {"source": "weird", "playing": True, "session_alive": True,
                                 "track": "song1", "can_prev": True, "can_next": True,
                                 "can_pause": True}, 1))
        snap = self.m.snapshot()
        self.assertEqual(snap["card_state"], "unavailable")
        self.assertEqual(snap["reason"], "unknown_source")


if __name__ == "__main__":
    unittest.main()
