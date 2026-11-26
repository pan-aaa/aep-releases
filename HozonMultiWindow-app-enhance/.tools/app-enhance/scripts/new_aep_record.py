#!/usr/bin/env python3
"""为已完成的 APK 创建不可覆盖的 AEP 构建记录。"""
from __future__ import annotations

import argparse
import hashlib
import json
from datetime import datetime
from pathlib import Path

TIME_FORMAT = '%Y-%m-%d %H:%M:%S'


def sha256(path: Path) -> str:
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--apk', type=Path, required=True,
                        help='已签名、待交付且名称为 <id>.apk 的 APK')
    parser.add_argument('--id', required=True, help='构建 ID，不含 .apk')
    parser.add_argument('--target', required=True, help='目标标识，例如 ep40-05.31.50')
    parser.add_argument('--build-time', required=True,
                        help='Asia/Shanghai 时间，格式 YYYY-MM-DD HH:mm:ss')
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()

    apk = args.apk.resolve()
    if not apk.is_file():
        parser.error('APK 不存在: ' + str(apk))
    if apk.name != args.id + '.apk':
        parser.error('APK 文件名必须为 <id>.apk，当前为: ' + apk.name)
    try:
        datetime.strptime(args.build_time, TIME_FORMAT)
    except ValueError as error:
        parser.error('build-time 格式无效: ' + str(error))
    output = args.output.resolve()
    output.parent.mkdir(parents=True, exist_ok=True)
    if output.exists():
        parser.error('构建记录已存在，不覆盖: ' + str(output))
    record = {
        'id': args.id,
        'target': args.target,
        'buildTime': args.build_time,
        'apk': apk.name,
        'sha256': sha256(apk),
        'filesize': apk.stat().st_size,
    }
    with output.open('x', encoding='utf-8') as stream:
        json.dump(record, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
    print(json.dumps(record, ensure_ascii=False))


if __name__ == '__main__':
    main()
