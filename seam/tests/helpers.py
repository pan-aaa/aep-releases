# -*- coding: utf-8 -*-
"""L1 测试公共件：受控时钟。"""
from __future__ import annotations


class FakeClock:
    """可控时钟（毫秒），供确定性测试。"""

    def __init__(self, now: int = 10_000):
        self.now = now

    def __call__(self) -> int:
        return self.now

    def set_now(self, now: int) -> None:
        self.now = now
