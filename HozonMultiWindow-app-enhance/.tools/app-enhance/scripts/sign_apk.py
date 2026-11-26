#!/usr/bin/env python3
"""创建公开用途 keystore，并对最终 APK 进行 16 KB 对齐、签名和验签。"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import shutil
import subprocess
import tempfile
from pathlib import Path

DEFAULT_ALIAS = 'app-enhance'
DEFAULT_PASSWORD = 'app-enhance-signing'


def fail(message: str) -> None:
    raise ValueError('APK 签名: ' + message)


def run(*args: object, capture: bool = False) -> str | None:
    command = [str(value) for value in args]
    if capture:
        return subprocess.check_output(command, text=True, stderr=subprocess.STDOUT)
    subprocess.run(command, check=True)
    return None


def version_key(path: Path) -> tuple[int, ...]:
    return tuple(int(part) if part.isdigit() else 0 for part in re.split(r'[^0-9]+', path.name) if part)


def find_tool(name: str, explicit: Path | None) -> Path:
    candidates: list[Path] = []
    if explicit is not None:
        candidates.append(explicit)
    names = (name + '.exe', name + '.bat', name) if os.name == 'nt' else (name,)
    for candidate_name in names:
        found = shutil.which(candidate_name)
        if found:
            candidates.append(Path(found))
    roots = [os.environ.get('ANDROID_SDK_ROOT'), os.environ.get('ANDROID_HOME')]
    if os.name == 'nt':
        roots.append(str(Path(os.environ.get('LOCALAPPDATA', '')) / 'Android' / 'Sdk'))
    elif sys_platform() == 'darwin':
        roots.append(str(Path.home() / 'Library' / 'Android' / 'sdk'))
    else:
        roots.append(str(Path.home() / 'Android' / 'Sdk'))
    for root in filter(None, roots):
        build_root = Path(root) / 'build-tools'
        if build_root.is_dir():
            for version in sorted(build_root.iterdir(), key=version_key, reverse=True):
                for candidate_name in names:
                    candidates.append(version / candidate_name)
    for candidate in candidates:
        resolved = candidate.expanduser().resolve()
        if resolved.is_file():
            return resolved
    fail(f'找不到 {name}；传入 --{name} 或设置 ANDROID_SDK_ROOT/ANDROID_HOME')


def sys_platform() -> str:
    import sys
    return sys.platform


def sha256(path: Path) -> str:
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def ensure_keystore(keytool: str, keystore: Path, alias: str, password: str) -> None:
    if keystore.is_file():
        return
    if keystore.exists():
        fail('keystore 路径不是普通文件: ' + str(keystore))
    keystore.parent.mkdir(parents=True, exist_ok=True)
    run(keytool, '-genkeypair', '-noprompt', '-storetype', 'PKCS12', '-keystore', keystore,
        '-storepass', password, '-keypass', password, '-alias', alias, '-keyalg', 'RSA',
        '-keysize', '4096', '-sigalg', 'SHA256withRSA', '-validity', '10000',
        '-dname', 'CN=App Enhance Signing,OU=App Enhance,O=Public,L=Local,ST=Local,C=CN')


def certificate_sha256(keytool: str, keystore: Path, alias: str, password: str) -> str:
    certificate = subprocess.check_output([keytool, '-exportcert', '-keystore', str(keystore),
                                            '-storepass', password, '-alias', alias])
    return hashlib.sha256(certificate).hexdigest()


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--input', type=Path, required=True, help='未签名或待重新签名的 APK')
    parser.add_argument('--output', type=Path, required=True, help='新的签名 APK，不覆盖已有文件')
    parser.add_argument('--keystore', type=Path, default=Path.cwd() / '.local' / 'app-enhance-signing.keystore')
    parser.add_argument('--require-existing-keystore', action='store_true')
    parser.add_argument('--alias', default=DEFAULT_ALIAS)
    parser.add_argument('--password', default=DEFAULT_PASSWORD,
                        help='公开用途 keystore 口令，默认 app-enhance-signing')
    parser.add_argument('--zipalign', type=Path, help='zipalign 的完整路径')
    parser.add_argument('--apksigner', type=Path, help='apksigner 的完整路径')
    parser.add_argument('--work-dir', type=Path, default=Path.cwd() / '.work')
    args = parser.parse_args()

    source = args.input.expanduser().resolve()
    output = args.output.expanduser().resolve()
    keystore = args.keystore.expanduser().resolve()
    if not source.is_file():
        fail('输入 APK 不存在: ' + str(source))
    if output.exists():
        fail('输出 APK 已存在，不覆盖: ' + str(output))
    if source == output:
        fail('输入和输出 APK 不能相同')
    if not args.alias or not args.password:
        fail('alias 和 password 不能为空')

    keytool = os.environ['AEP_KEYTOOL']
    if not keytool:
        fail('找不到 keytool')
    zipalign = find_tool('zipalign', args.zipalign)
    apksigner = find_tool('apksigner', args.apksigner)
    if args.require_existing_keystore:
        if not args.keystore.is_absolute() or not args.keystore.is_file() or args.keystore != keystore:
            fail('Existing absolute keystore required; creation is disabled')
    else:
        ensure_keystore(keytool, keystore, args.alias, args.password)
    certificate = certificate_sha256(keytool, keystore, args.alias, args.password)
    output.parent.mkdir(parents=True, exist_ok=True)
    work_dir = args.work_dir.expanduser().resolve()
    work_dir.mkdir(parents=True, exist_ok=True)
    try:
        with tempfile.TemporaryDirectory(prefix='apk-sign-', dir=work_dir) as temporary:
            aligned = Path(temporary) / 'aligned.apk'
            run(zipalign, '-P', '16', '-f', '4', source, aligned)
            run(apksigner, 'sign', '--ks', keystore, '--ks-key-alias', args.alias,
                '--ks-pass', 'pass:' + args.password, '--key-pass', 'pass:' + args.password,
                '--v1-signing-enabled', 'true', '--v2-signing-enabled', 'true',
                '--v3-signing-enabled', 'true', '--v4-signing-enabled', 'false', '--out', output, aligned)
    except Exception:
        output.unlink(missing_ok=True)
        raise
    report = run(apksigner, 'verify', '--verbose', '--print-certs', output, capture=True)
    assert report is not None
    matches = re.findall(r'^(?:Signer #\d+|V\d+(?:\.\d+)* Signer(?: #\d+)?):? '
                         r'certificate SHA-256 digest:\s*([0-9a-fA-F]{64})\s*$', report, re.MULTILINE)
    if not matches or {digest.lower() for digest in matches} != {certificate}:
        output.unlink(missing_ok=True)
        fail('验签证书与 keystore 不一致')
    run(zipalign, '-c', '-P', '16', '4', output)
    print(json.dumps({
        'apk': str(output),
        'sha256': sha256(output),
        'filesize': output.stat().st_size,
        'certificateSha256': certificate,
        'keystore': str(keystore),
        'alias': args.alias,
        'checks': ['zipalign16K', 'v1', 'v2', 'v3', 'apksignerVerify'],
    }, ensure_ascii=False), flush=True)


if __name__ == '__main__':
    main()
