#!/usr/bin/env python3
"""从本 skill 安装已编译的 ARM64 运行组件，不修改 Manifest 或宿主入口。"""
from __future__ import annotations

import argparse
import re
import shutil
import sys
from pathlib import Path

from aep_runtime import ABI, ENTRY, SMALI_FILE, bundle, check_elf, resolved, write_report


def choose_abi(decoded: Path, explicit: list[str] | None) -> None:
    actual = sorted({p.parent.name for p in (decoded / 'lib').glob('*/*.so')})
    if actual and actual != [ABI]:
        raise ValueError('当前分发仅支持 arm64-v8a；现有库 ABI: ' + ', '.join(actual))
    if explicit and set(explicit) != {ABI}:
        raise ValueError('--abi 仅支持 arm64-v8a')
    if not actual and not explicit:
        raise ValueError('原应用无 native 库，必须明确传入 --abi arm64-v8a 并由 AI 审查实际设备 ABI')


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--decoded', type=Path, required=True)
    parser.add_argument('--smali-dir', default='smali', help='decoded 下 smali 或 smali_classesN')
    parser.add_argument('--abi', choices=[ABI], action='append')
    parser.add_argument('--result', '--output', dest='result', type=Path)
    args = parser.parse_args()
    decoded = resolved(args.decoded)
    if not decoded.is_dir():
        parser.error('--decoded 必须是已存在的工作目录')
    if not re.fullmatch(r'smali(?:_classes(?:[2-9]|[1-9]\d+))?', args.smali_dir):
        parser.error('--smali-dir 必须是 smali 或 smali_classesN，不能是路径')
    choose_abi(decoded, args.abi)
    record, library, smali = bundle()
    target_smali = decoded / args.smali_dir / SMALI_FILE
    for existing in decoded.glob('smali*/' + SMALI_FILE.as_posix()):
        if existing != target_smali:
            raise ValueError('其他 DEX 目录已有运行组件，拒绝制造重复类: ' + str(existing))
    target_library = decoded / 'lib' / ABI / 'libaep.so'
    for source, target in ((smali, target_smali), (library, target_library)):
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source, target)
    write_report(dict(decoded=str(decoded), smali=str(target_smali), entry=ENTRY,
                      abis=[ABI], runtimeVersion=record['version'],
                      librarySha256={ABI: record['librarySha256']},
                      libraries={ABI: check_elf(target_library)},
                      smaliSha256=record['smaliSha256'], hostModified=False,
                      runtimeVerified=False,
                      nextStep='AI 手工审查并接入原本已注册的早期入口，重新构建、签名、检查最终 APK'),
                 args.result)


if __name__ == '__main__':
    try:
        main()
    except (ValueError, OSError) as error:
        print('运行组件安装失败: ' + str(error), file=sys.stderr)
        sys.exit(1)
