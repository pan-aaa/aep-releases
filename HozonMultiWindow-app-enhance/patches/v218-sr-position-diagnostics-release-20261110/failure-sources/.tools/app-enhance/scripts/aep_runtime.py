#!/usr/bin/env python3
"""本地运行组件文件、APK 内容与工具定位的确定性操作。"""
from __future__ import annotations

import hashlib
import json
import os
import platform
import re
import shutil
import struct
import subprocess
from pathlib import Path

SKILL = Path(__file__).resolve().parents[1]
ASSETS = SKILL / 'assets/runtime'
ABI = 'arm64-v8a'
RUNTIME = 'Lcom/netamade/aep/RuntimeInjector;'
ENTRY = RUNTIME + '->initialize(Landroid/content/Context;)V'
SMALI_FILE = Path('com/netamade/aep/RuntimeInjector.smali')
JNI = 'Java_com_netamade_aep_RuntimeInjector_nativeInitialize'


def resolved(path: str | Path) -> Path:
    return Path(path).expanduser().resolve()


def run(*args: object) -> str:
    result = subprocess.run([str(a) for a in args], stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT, text=True)
    if result.returncode:
        raise ValueError(f'命令失败 ({result.returncode}): {args[0]}\n{result.stdout}')
    return result.stdout


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def file_arg(path: str | Path, option: str) -> Path:
    candidate = resolved(path)
    if not candidate.is_file():
        raise ValueError(f'{option} 不是有效文件: {candidate}；请安装所需工具并传入完整路径')
    return candidate


def sdk_roots() -> list[Path]:
    values = [os.environ.get(n) for n in ('ANDROID_HOME', 'ANDROID_SDK_ROOT', 'SDKROOT')]
    if platform.system() == 'Darwin':
        values.append(str(Path.home() / 'Library/Android/sdk'))
    elif os.name == 'nt':
        if os.environ.get('LOCALAPPDATA'):
            values.append(str(Path(os.environ['LOCALAPPDATA']) / 'Android/Sdk'))
    else:
        values.extend([str(Path.home() / 'Android/Sdk'), '/opt/android-sdk', '/usr/lib/android-sdk'])
    return list(dict.fromkeys(resolved(v) for v in values if v and resolved(v).is_dir()))


def version_key(path: Path) -> tuple[int, ...]:
    return tuple(int(n) for n in re.findall(r'\d+', path.name))


def executable(name: str, explicit: Path | None = None) -> Path:
    if explicit is not None:
        return file_arg(explicit, '--' + name)
    names = (name + '.exe', name + '.bat', name) if os.name == 'nt' else (name,)
    for item in names:
        found = shutil.which(item)
        if found:
            return resolved(found)
    if name in ('java', 'javac') and os.environ.get('JAVA_HOME'):
        for item in names:
            candidate = resolved(os.environ['JAVA_HOME']) / 'bin' / item
            if candidate.is_file():
                return candidate
    for root in sdk_roots():
        for version in sorted((root / 'build-tools').glob('*'), key=version_key, reverse=True):
            for item in names:
                if (version / item).is_file():
                    return version / item
    raise ValueError(f'找不到 {name}；JDK 需 17+，Android 工具用 sdkmanager 安装 '
                     f'"build-tools;36.1.0"，配置 PATH/ANDROID_HOME 或传入 --{name} 完整路径')


def apktool_jar(explicit: Path | None) -> Path:
    if explicit is not None:
        return file_arg(explicit, '--apktool-jar')
    if os.environ.get('APKTOOL_JAR'):
        return file_arg(os.environ['APKTOOL_JAR'], 'APKTOOL_JAR')
    found = shutil.which('apktool.jar')
    if found:
        return resolved(found)
    wrapper = shutil.which('apktool')
    if wrapper:
        path = resolved(wrapper)
        candidates = [path.parent / 'apktool.jar', *sorted(path.parent.glob('apktool_*.jar'))]
        try:
            script = path.read_text(encoding='utf-8')
        except (UnicodeError, OSError):
            script = ''
        for name in re.findall(r'[\"\']([^\"\'\n]+\.jar)[\"\']', script):
            if '$' not in name and '%' not in name:
                candidates.append(resolved(name))
        for candidate in candidates:
            if candidate.is_file():
                return candidate
    raise ValueError('找不到兼容 APKtool jar；从 https://apktool.org/ 下载 APKtool 2.12.1，'
                     '传入 --apktool-jar /path/apktool_2.12.1.jar；不默认使用本机私有缓存')


class DexTools:
    def __init__(self, args, work: Path):
        self.java = executable('java', args.java)
        self.javac = executable('javac', args.javac)
        self.versions = {}
        for name, command in (('java', self.java), ('javac', self.javac)):
            output = run(command, '-version')
            match = re.search(r'(?:version\s+"|javac\s+)(\d+)(?:\.(\d+))?', output)
            major = int(match[1]) if match else 0
            if major == 1 and match[2]:
                major = int(match[2])
            if major < 17:
                raise ValueError(f'{name} 需要 JDK 17+；实际 {output.strip()}；设置 PATH/JAVA_HOME 或 --{name}')
            self.versions[name] = output.splitlines()[0]
        self.jar = apktool_jar(args.apktool_jar)
        self.helper = work / 'dex-helper'
        self.helper.mkdir()
        try:
            run(self.javac, '-cp', self.jar, '-d', self.helper, SKILL / 'scripts/RuntimeDex.java')
        except ValueError as error:
            raise ValueError('DEX helper 使用 com.android.tools.smali 的 APKtool 2.12.1 API。'
                             '当前 jar 不兼容；APKtool 3.x 不保证该 API，'
                             '请用 --apktool-jar 指定 2.12.1。\n' + str(error)) from error

    def disassemble(self, dex: Path, output: Path) -> int:
        report = run(self.java, '-cp', str(self.jar) + os.pathsep + str(self.helper),
                     'RuntimeDex', dex, output)
        count = re.search(r'^classes=(\d+)\s*$', report, re.M)
        if not count or 'error' in report.lower() or 'exception' in report.lower():
            raise ValueError('DEX 反汇编未完整成功: ' + report)
        return int(count[1])

    def report(self) -> dict:
        return dict(**self.versions, apktoolJar=str(self.jar))


def bytes_at(data: bytes, offset: int, size: int) -> bytes:
    if offset < 0 or size < 0 or offset + size > len(data):
        raise ValueError('ELF 表/数据范围超出文件')
    return data[offset:offset + size]


def cstring(data: bytes, offset: int) -> str:
    if offset < 0 or offset >= len(data):
        raise ValueError('ELF 字符串偏移无效')
    end = data.find(b'\0', offset)
    if end < 0:
        raise ValueError('ELF 字符串未终止')
    return data[offset:end].decode('ascii')


def check_elf(path: Path) -> dict:
    data = path.read_bytes()
    if len(data) < 64 or data[:7] != b'\x7fELF\x02\x01\x01':
        raise ValueError('运行组件必须是 little-endian ELF64: ' + str(path))
    if struct.unpack_from('<HH', data, 16) != (3, 183):
        raise ValueError('运行组件必须是 ARM64 共享库: ' + str(path))
    phoff, shoff = struct.unpack_from('<QQ', data, 32)
    phsize, phcount, shsize, shcount = struct.unpack_from('<HHHH', data, 54)
    if phsize != 56 or shsize != 64 or not phcount or not shcount:
        raise ValueError('ELF 缺少有效程序头/节表')
    loads = []
    for i in range(phcount):
        header = struct.unpack('<IIQQQQQQ', bytes_at(data, phoff + i * phsize, phsize))
        kind, _, offset, address, _, size, memory_size, alignment = header
        if kind == 1:
            bytes_at(data, offset, size)
            if (alignment < 16384 or alignment & (alignment - 1)
                    or offset % alignment != address % alignment or size > memory_size):
                raise ValueError('ELF LOAD 未按 16 KB 对齐或大小无效')
            loads.append(alignment)
    if not loads:
        raise ValueError('ELF 无 LOAD 段')
    sections = [struct.unpack('<IIQQQQIIQQ', bytes_at(data, shoff + i * shsize, shsize))
                for i in range(shcount)]
    dependencies = []
    exported = False
    for section in sections:
        _, kind, _, _, offset, size, link, _, _, item_size = section
        if kind not in (6, 11):
            continue
        expected_size = 16 if kind == 6 else 24
        if item_size != expected_size or size % item_size or link >= shcount:
            raise ValueError('ELF dynamic/symbol 表无效')
        strings_section = sections[link]
        if strings_section[1] != 3:
            raise ValueError('ELF dynamic/symbol 字符串表类型无效')
        strings = bytes_at(data, strings_section[4], strings_section[5])
        table = bytes_at(data, offset, size)
        for start in range(0, size, item_size):
            if kind == 6:
                tag, value = struct.unpack_from('<qQ', table, start)
                if tag == 1:
                    dependencies.append(cstring(strings, value))
            else:
                name, info, other, index, _, _ = struct.unpack_from('<IBBHQQ', table, start)
                if name and cstring(strings, name) == JNI:
                    exported = (info >> 4 == 1 and info & 15 == 2 and other & 3 == 0 and index != 0)
    if not exported:
        raise ValueError('运行组件 JNI 导出缺失或不可见: ' + JNI)
    if not dependencies or set(dependencies) - {'libc.so', 'libm.so', 'libdl.so', 'liblog.so'}:
        raise ValueError('运行组件含非平台依赖或依赖表缺失')
    return dict(sha256=sha256(path), dependencies=sorted(dependencies), elf16KAligned=True,
                elfClass=64, elfMachine=183, jni=JNI)


def bundle() -> tuple[dict, Path, Path]:
    manifest = ASSETS / 'manifest.json'
    if not manifest.is_file():
        raise ValueError('skill 缺少 assets/runtime/manifest.json；重新获取完整 skill 分发包')
    record = json.loads(manifest.read_text(encoding='utf-8'))
    expected = dict(version=1, abi=ABI, library='arm64-v8a/libaep.so',
                    smali='smali/com/netamade/aep/RuntimeInjector.smali', entry=ENTRY)
    for key, value in expected.items():
        if record.get(key) != value:
            raise ValueError('运行组件 manifest 字段不受支持: ' + key)
    library, smali = ASSETS / record['library'], ASSETS / record['smali']
    for key, path in (('librarySha256', library), ('smaliSha256', smali)):
        if not path.is_file() or not re.fullmatch(r'[0-9a-f]{64}', str(record.get(key, ''))):
            raise ValueError('运行组件文件/摘要缺失: ' + key)
        if sha256(path) != record[key]:
            raise ValueError('运行组件文件摘要与 manifest 不符: ' + key)
    check_elf(library)
    return record, library, smali


def uncomment(line: str) -> str:
    quoted = escaped = False
    for i, char in enumerate(line):
        if escaped:
            escaped = False
        elif char == '\\':
            escaped = True
        elif char == '"':
            quoted = not quoted
        elif char == '#' and not quoted:
            return line[:i].strip()
    return line.strip()


def canonical_smali(text: str) -> str:
    # 保留指令、常量、寄存器和异常表；仅忽略调试位置，统一标签与字符串指令宽度。
    debug = re.compile(r'^\.(?:source|line|prologue|epilogue|local|end local|restart local|param|end param)(?:\s|$)')
    lines = [uncomment(line) for line in text.splitlines()]
    lines = [line for line in lines if line and not debug.match(line)]
    labels: dict[str, str] = {}
    def label(match: re.Match) -> str:
        return labels.setdefault(match[0], ':label_' + str(len(labels)))
    output = []
    for line in lines:
        parts = re.split(r'("(?:\\.|[^"\\])*")', line)
        for i in range(0, len(parts), 2):
            parts[i] = re.sub(r'(?<![\w;]):[A-Za-z_][A-Za-z_0-9]*', label, parts[i])
            parts[i] = re.sub(r'\s+', ' ', parts[i])
        line = ''.join(parts)
        line = re.sub(r'^const-string/jumbo\b', 'const-string', line)
        output.append(line)
    return '\n'.join(output) + '\n'


def write_report(report: dict, path: Path | None) -> None:
    content = json.dumps(report, ensure_ascii=False, indent=2) + '\n'
    if path:
        path = resolved(path)
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content, encoding='utf-8')
    print(content, end='')
