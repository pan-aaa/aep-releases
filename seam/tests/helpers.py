# -*- coding: utf-8 -*-
"""L1 测试公共件：受控时钟与能力配置。

接缝能力门控是 fail-closed（未配置即拒绝），因此测试显式授予
PERMISSIVE_CAPS（对 ep32 全域放行）；需要验证门控的用例自行传专用表。
"""
from __future__ import annotations

from seam.core import MigrationSeam


class FakeClock:
    """可控时钟（毫秒），供确定性测试。"""

    def __init__(self, now: int = 10_000):
        self.now = now

    def __call__(self) -> int:
        return self.now

    def set_now(self, now: int) -> None:
        self.now = now


PERMISSIVE_CAPS = {"ep32": {d: True for d in MigrationSeam.KNOWN_DOMAINS}}


def make_domain_seam():
    """域状态机测试的标准装配：ep32 + 全域能力授予 + 受控时钟。"""
    return MigrationSeam(vehicle="ep32", capabilities=PERMISSIVE_CAPS,
                         clock_ms=FakeClock(10_000))
