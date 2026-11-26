#!/usr/bin/env python3
"""检查最终签名 APK 的实际 DEX、入口与运行组件文件；不代表运行验收。"""
from __future__ import annotations

import argparse
import hashlib
import re
import struct
import sys
import tempfile
import zipfile
from pathlib import Path

from aep_runtime import (ABI, ENTRY, RUNTIME, DexTools, bundle, canonical_smali, check_elf,
                         executable, resolved, run, sha256, uncomment, write_report)

DEFAULT_METHOD = 'attachBaseContext(Landroid/content/Context;)V'
PROVIDER_METHOD = 'attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V'
FRAMEWORK_CONTEXTS = {'Landroid/app/Application;', 'Landroid/app/Activity;',
                      'Landroid/app/Service;', 'Landroid/content/ContextWrapper;'}


def has_context_ancestor(classes: dict[str, tuple[str, str]], owner: str) -> bool:
    seen = set()
    while owner in classes and owner not in seen:
        seen.add(owner)
        match = re.search(r'^\.super\s+(L[^;]+;)\s*$', classes[owner][0], re.M)
        if not match:
            return False
        owner = match[1]
    return owner in FRAMEWORK_CONTEXTS


def parse_entry(value: str) -> tuple[str, str]:
    if '->' not in value:
        value += '->' + DEFAULT_METHOD
    match = re.fullmatch(r'(L[^\s;]+;)->([^\s()]+\([^\s]*\)[^\s]+)', value)
    if not match:
        raise ValueError('--entry 需要 Lpkg/Class;->method(参数)返回类型；仅类名默认 attachBaseContext')
    return match[1], match[2]


def method_body(text: str, method: str) -> str:
    matches = list(re.finditer(r'^\.method([^\n]*?)\s' + re.escape(method)
                              + r'\s*\n(.*?)^\.end method\s*$', text, re.M | re.S))
    if len(matches) != 1:
        raise ValueError('指定入口方法缺失或重复: ' + method)
    if re.search(r'\b(?:static|abstract|native)\b', matches[0][1]):
        raise ValueError('入口必须是有方法体的实例方法: ' + method)
    return matches[0][2]


def check_entry(classes: dict[str, tuple[str, str]], value: str) -> dict:
    owner, method = parse_entry(value)
    entry = owner + '->' + method
    if owner not in classes:
        raise ValueError('最终 DEX 缺少入口类: ' + owner)
    text, dex = classes[owner]
    body = method_body(text, method)
    instructions = []
    labels = {}
    for original in body.splitlines():
        line = uncomment(original)
        if line.startswith(':'):
            labels[line.split()[0]] = len(instructions)
        elif line and not line.startswith('.'):
            instructions.append(line)
    calls = [i for i, line in enumerate(instructions) if ENTRY in line]
    if len(calls) != 1:
        raise ValueError('入口必须且只能有一次 initialize 调用: ' + entry)
    index = calls[0]
    if method not in (DEFAULT_METHOD, PROVIDER_METHOD, 'onCreate()V'):
        raise ValueError('无法机械确认自定义入口的最早 Context；请 AI 追溯 attachBaseContext、'
                         'Provider attachInfo 或已有 onCreate()V 的实际调用链: ' + entry)
    parameter = 'p0' if method == 'onCreate()V' else 'p1'
    expected_call = 'invoke-static {' + parameter + '}, ' + ENTRY
    if instructions[index] != expected_call:
        raise ValueError('initialize 必须直接使用入口的对应 Context: ' + entry)
    super_match = re.search(r'^\.super\s+(L[^;]+;)\s*$', text, re.M)
    superclass = super_match[1] if super_match else ''
    if method == DEFAULT_METHOD:
        expected_super = 'invoke-super {p0, p1}, ' + superclass + '->' + method
        if index != 1 or superclass not in FRAMEWORK_CONTEXTS or instructions[0] != expected_super:
            raise ValueError('attach 入口必须紧接 framework super 无条件 initialize；'
                             '自定义父类需 AI 追溯到最早 framework 基类后指定入口: ' + entry)
        placement = 'afterFrameworkSuper'
    elif method == PROVIDER_METHOD:
        if index != 0:
            raise ValueError('Provider attachInfo 的 initialize 必须位于首条指令，先于 super 与业务: ' + entry)
        placement = 'beforeProviderSuper'
    else:
        if not has_context_ancestor(classes, owner):
            raise ValueError('onCreate 的接收者没有可追溯的 framework Context 继承链: ' + entry)
        expected_super = 'invoke-super {p0}, ' + superclass + '->' + method
        if index != 0 and not (index == 1 and superclass in FRAMEWORK_CONTEXTS
                              and instructions[0] == expected_super):
            raise ValueError('onCreate 入口 initialize 前存在未审查指令/分支；只支持首条或紧接 framework super: ' + entry)
        placement = 'afterFrameworkSuper' if index == 1 else 'firstInstruction'
    for match in re.finditer(r'^\s*\.catch(?:all|\s+L[^;]+;)\s+\{\s*(:\w+)\s*\.\.\s*(:\w+)\s*\}', body, re.M):
        start, end = (labels.get(name) for name in match.groups())
        if start is None or end is None:
            raise ValueError('入口异常表标签缺失: ' + entry)
        if start <= index < end:
            raise ValueError('initialize 处于宿主 catch 区间: ' + entry)
    return dict(entry=entry, dex=dex, verified=True, instructionIndex=index, placement=placement,
                frameworkSuper=instructions[0] if placement == 'afterFrameworkSuper' else None,
                prefixEvidence=instructions[:index + 1], notInHostCatch=True,
                beforeHostInitialization=True)


def signature(apk: Path, signer: Path) -> dict:
    output = run(signer, 'verify', '--verbose', '--print-certs', apk)
    digests = re.findall(r'^(?:Signer #\d+|V\d+(?:\.\d+)* Signer(?: #\d+)?):? '
                         r'certificate SHA-256 digest:\s*([0-9a-fA-F]{64})\s*$', output, re.M)
    if not digests:
        raise ValueError('apksigner 验签没有返回实际 APK 证书')
    if not re.search(r'^Verified using v[23] scheme[^\n]*:\s*true\s*$', output, re.M):
        raise ValueError('最终 APK 必须通过内容签名验证')
    return dict(verified=True, certificateSha256=list(dict.fromkeys(d.lower() for d in digests)),
                verifier='apksigner', contentSignatureVerified=True)


def zip_library_offset(apk: Path, info: zipfile.ZipInfo) -> int:
    if info.compress_type != zipfile.ZIP_STORED:
        raise ValueError('libaep.so 必须是 ZIP_STORED 未压缩条目')
    with apk.open('rb') as stream:
        stream.seek(info.header_offset)
        header = stream.read(30)
    if header[:4] != b'PK\x03\x04':
        raise ValueError('APK ZIP 本地头错误')
    name_length, extra_length = struct.unpack_from('<HH', header, 26)
    offset = info.header_offset + 30 + name_length + extra_length
    if offset % 16384:
        raise ValueError('libaep.so 的 APK 数据偏移未按 16 KB 对齐')
    return offset


def check(apk: Path, entries: list[str], args, work: Path) -> dict:
    record, library, smali = bundle()
    signer = executable('apksigner', args.apksigner)
    signed = signature(apk, signer)
    classes: dict[str, tuple[str, str]] = {}
    tools = DexTools(args, work)
    with zipfile.ZipFile(apk) as package:
        names = package.namelist()
        if len(names) != len(set(names)):
            raise ValueError('最终 APK 存在重复 ZIP 条目')
        dex_names = sorted(name for name in names if re.fullmatch(r'classes(?:[2-9]|[1-9]\d+)?\.dex', name))
        if not dex_names:
            raise ValueError('最终 APK 没有标准 classes*.dex')
        nonstandard = [name for name in names if name.endswith('.dex') and name not in dex_names]
        if nonstandard:
            raise ValueError('APK 含非标准 DEX，需 AI 审查动态加载，不可遗漏: ' + ', '.join(nonstandard))
        actual_abis = sorted({name.split('/')[1] for name in names if re.fullmatch(r'lib/[^/]+/[^/]+\.so', name)})
        if actual_abis != [ABI]:
            raise ValueError('最终 APK 的 native ABI 必须仅为 arm64-v8a: ' + ', '.join(actual_abis))
        dex_report = []
        for i, name in enumerate(dex_names):
            data = package.read(name)
            if len(data) < 112 or not re.fullmatch(rb'dex\n\d{3}\x00', data[:8]):
                raise ValueError('最终 APK DEX 文件头无效: ' + name)
            dex = work / name
            dex.write_bytes(data)
            directory = work / ('final-dex-' + str(i))
            expected_count = tools.disassemble(dex, directory)
            count = 0
            for path in sorted(directory.rglob('*.smali')):
                text = path.read_text(encoding='utf-8')
                match = re.search(r'^\.class[^\n]*\s(L[^;]+;)\s*$', text, re.M)
                if not match:
                    raise ValueError('反汇编类缺少描述符: ' + str(path))
                owner = match[1]
                if owner in classes:
                    raise ValueError('最终多个 DEX 含重复类: ' + owner)
                classes[owner] = (text, name)
                count += 1
            if count != expected_count:
                raise ValueError('DEX 反汇编类数量与真实类表不一致: ' + name)
            dex_report.append(dict(dex=name, sha256=hashlib.sha256(data).hexdigest(), classes=count))
        if RUNTIME not in classes:
            raise ValueError('最终全部 DEX 不含 RuntimeInjector')
        canonical = canonical_smali(smali.read_text(encoding='utf-8'))
        actual = canonical_smali(classes[RUNTIME][0])
        if canonical != actual:
            raise ValueError('最终 DEX 的 RuntimeInjector 指令/常量/异常表与 bundled smali 不一致')
        verified_entries = [check_entry(classes, entry) for entry in entries]
        if len({entry['entry'] for entry in verified_entries}) != len(verified_entries):
            raise ValueError('重复 --entry，不将重复入口计为覆盖证据')
        name = 'lib/' + ABI + '/libaep.so'
        if name not in names:
            raise ValueError('最终 APK 缺少运行组件 libaep.so')
        offset = zip_library_offset(apk, package.getinfo(name))
        actual_library = work / 'libaep.so'
        actual_library.write_bytes(package.read(name))
        info = check_elf(actual_library)
        if info['sha256'] != record['librarySha256']:
            raise ValueError('最终 APK libaep.so 与本 skill 预编译文件不一致')
        libraries = {ABI: dict(**info, zipStored=True, zipDataOffset=offset,
                               zip16KAligned=True, bundleVerified=True)}
    return dict(apk=str(apk), apkSha256=sha256(apk), signature=signed,
                runtimeClassVerified=True, runtimeVersion=record['version'],
                runtimeDex=classes[RUNTIME][1], canonicalSmaliSha256=hashlib.sha256(canonical.encode()).hexdigest(),
                entriesVerified=True, entry=verified_entries, entries=verified_entries,
                abis=[ABI], librarySha256={ABI: info['sha256']}, libraries=libraries,
                dex=dex_report, dexZip16k=True, allDexScanned=True,
                tools=dict(**tools.report(), apksigner=str(signer)), runtimeVerified=False,
                allOriginalComponentsReviewed=False,
                reviewRequired='AI 需对照原始 Manifest/继承/进程完成全部原注册组件入口矩阵；'
                               '指定方法的静态前缀不证明所有进程、PM 缓存、包可见性或实际运行')


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--apk', type=Path, required=True, help='最终已签名 APK；不接受 decoded 目录')
    parser.add_argument('--entry', action='append', required=True,
                        help='重复 Lpkg/Class;->method(参数)返回类型；仅类名默认 attachBaseContext')
    parser.add_argument('--result', '--output', dest='result', type=Path, help='公开检查报告 JSON')
    for name in ('apktool-jar', 'java', 'javac', 'apksigner'):
        parser.add_argument('--' + name, type=Path)
    args = parser.parse_args()
    apk = resolved(args.apk)
    if not apk.is_file():
        parser.error('--apk 必须是实际最终签名 APK 文件')
    for entry in args.entry:
        parse_entry(entry)
    temporary = Path(tempfile.mkdtemp(prefix='aep-final-apk-'))
    report = check(apk, args.entry, args, temporary)
    report['cleanup'] = 'retained'
    report['retainedWork'] = str(temporary)
    write_report(report, args.result)


if __name__ == '__main__':
    try:
        main()
    except (ValueError, OSError, zipfile.BadZipFile) as error:
        print('最终 APK 检查失败: ' + str(error), file=sys.stderr)
        sys.exit(1)
