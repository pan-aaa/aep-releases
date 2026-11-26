#!/usr/bin/env python3
"""创建和验证 AEP，维护 APK/AEP 配对。"""
from pathlib import Path
from datetime import datetime
import argparse
import base64
import copy
import hashlib
import json
import secrets
import struct
import tempfile
from aep_protocol import (ASSETS, LOCAL, ROOT, PREAMBLE, CHUNK_SIZE, MAX_HEADER_LENGTH,
                          WRAPPED_KEY_LENGTH, PACKAGE_DOMAIN, TIME_FORMAT, Crypto, fail,
                          sha256, load_json, strict_json, json_bytes, b64, stable_id,
                          validate_header, parse_aep, decrypt_payload, verify_apk, text_field)

DEFAULT_APPSTORE = ROOT.parent / 'netamade-appstore'
TARGET_LABELS = {
    'ep32-1.2.1': ('哪吒地图', 'L', 'V1.2.1'),
    'ep32-1.3.1': ('哪吒地图', 'L', 'V1.3.1'),
    'ep36-05.28.03': ('哪吒地图', 'GT', 'V1.6.3'),
    'ep40-05.31.50': ('哪吒地图', 'S', 'V1.10.4'),
    'ep41-05.31.85': ('哪吒地图', 'S猎装', 'V1.0.0'),
}


def read_record(record_path, apk_path):
    record = load_json(record_path)
    if not isinstance(record, dict) or any(not record.get(key) for key in ('id', 'target', 'buildTime', 'apk', 'sha256', 'filesize')):
        fail('构建记录缺少 AEP 所需字段')
    stable_id(record['id'], 'record.id')
    if record['apk'] != record['id'] + '.apk':
        fail('构建记录 APK 文件名与构建 ID 不一致')
    if type(record['filesize']) is not int or record['filesize'] <= 0:
        fail('构建记录 APK 大小无效')
    datetime.strptime(record['buildTime'], TIME_FORMAT)
    if apk_path.stat().st_size != record['filesize'] or sha256(apk_path) != record['sha256']:
        fail('APK 与构建记录摘要或大小不一致')
    return record


def aep_name(record, label=None):
    if label is None:
        if record['target'] not in TARGET_LABELS:
            fail('未定义目标文件名，请提供 offlineAepLabel：' + record['target'])
        label = TARGET_LABELS[record['target']]
    if len(label) != 3 or not all(isinstance(value, str) and value.strip() for value in label):
        fail('AEP 文件名标签无效')
    if any(any(c in value for c in '/\\\x00') or any(ord(c) < 32 for c in value) for value in label):
        fail('AEP 文件名标签含非法字符')
    moment = datetime.strptime(record['buildTime'], TIME_FORMAT)
    return '-'.join(label) + f'-{moment:%Y-%m%d-%H%M}.aep'


def metadata_template(record, appstore, metadata_path):
    source = load_json(metadata_path if metadata_path else appstore / 'enhancements.json')
    if not isinstance(source, dict):
        fail('元数据根对象必须为对象')
    label_data = source.get('offlineAepLabel')
    label = None
    if label_data is not None:
        if not isinstance(label_data, dict):
            fail('offlineAepLabel 必须为对象')
        label = tuple(label_data.get(key) for key in ('application', 'model', 'productVersion'))
    elif metadata_path:
        fail('离线模板必须显式提供 offlineAepLabel')
    if 'enhancements' not in source:
        return source, source, source, label
    # 中心索引只提供描述与兼容基线，发行信息由本次构建确定。
    entries = source.get('enhancements')
    if not isinstance(entries, list):
        fail('元数据 enhancements 必须为数组')
    if metadata_path:
        if len(entries) != 1 or not isinstance(entries[0], dict):
            fail('离线模板必须仅有一个应用')
        entry = entries[0]
        versions = entry.get('versions')
        if not isinstance(versions, list) or len(versions) != 1 or not isinstance(versions[0], dict):
            fail('离线模板必须仅有一个版本')
        template = versions[0]
    else:
        matches = [(entry, version) for entry in entries if isinstance(entry, dict)
                   for version in entry.get('versions', []) if isinstance(version, dict)
                   if version.get('id', version.get('releaseId', '')).startswith('netamap-' + record['target'] + '-')]
        if not matches:
            fail('找不到目标兼容基线：' + record['target'] + '；可指定 --metadata')
        entry, template = max(matches, key=lambda match: match[1].get('id', match[1].get('releaseId', '')))
    return source, entry, template, label


def build_header(record, args, profile, recipient_id):
    source, entry, template, label = metadata_template(record, args.appstore.resolve(), args.metadata)
    author = copy.deepcopy(profile.get('author'))
    enhancement_id = args.enhancement_id or entry.get('enhancementId', entry.get('id'))
    if enhancement_id is None:
        enhancement_id = profile.get('enhancementIds', {}).get(record['target'], profile.get('enhancementId'))
    if args.activation_mode is not None:
        activation_mode = args.activation_mode
    elif 'activationMode' in template:
        activation_mode = template['activationMode']
    elif 'activationMode' in entry:
        activation_mode = entry['activationMode']
    else:
        activation_mode = profile.get('activationMode')
    # 明确由本次 APK/record 决定发行信息；模板不能覆盖摘要、策略要求或固定宿主门槛。
    header = dict(schemaVersion=2, author=author, enhancementId=enhancement_id, releaseId=record['id'],
                  name=entry.get('name'), package=entry.get('package'), updateTime=record['buildTime'],
                  description=template.get('description'), compatibility=copy.deepcopy(template.get('compatibility')),
                  apkSha256=record['sha256'], apkSize=record['filesize'], activationMode=activation_mode,
                  recipientKeyId=recipient_id, noncePrefix=base64.b64encode(secrets.token_bytes(8)).decode('ascii'),
                  hostMinVersionCode=228)
    validate_header(header, record['filesize'])
    return header, label


def parse_package(path, crypto):
    return parse_aep(path, crypto)


def verify_package(path, work, private_key=None, mode='auto', apksigner=None, aapt=None):
    work.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='aep-verify-', dir=work, delete=False) as temporary:
        crypto = Crypto(temporary)
        parsed = parse_package(path, crypto)
        full = mode == 'full' or (mode == 'auto' and private_key is not None)
        if full:
            plain = decrypt_payload(path, parsed, crypto, private_key=private_key)
            verify_apk(plain, parsed['metadata']['package'], apksigner, aapt)
        parsed.update(payload_verified=full, envelope_verified=full, apk_signature_verified=full)
    return parsed


def package_result(path, parsed):
    result = dict(file=path.name, sha256=sha256(path), filesize=path.stat().st_size,
                  headerSha256=hashlib.sha256(parsed['header']).hexdigest(), formatVersion=parsed['format_version'],
                  apkSha256=parsed['release']['sha256'], apkSize=parsed['payload_length'],
                  headerVerified=True, loaderSchemaVerified=True,
                  payloadVerified=parsed.get('payload_verified', False), envelopeVerified=parsed.get('envelope_verified', False),
                  apkSignatureVerified=parsed.get('apk_signature_verified', False), releaseId=parsed['release']['id'])
    header = parsed['metadata']
    result.update(keyId=header['recipientKeyId'], recipientKeyId=header['recipientKeyId'],
                  authorKeyFingerprint=parsed['author_fingerprint'], enhancementId=header['enhancementId'],
                  activationMode=header['activationMode'], hostMinVersionCode=228)
    return result


def create(args):
    apk = args.apk.resolve()
    if not apk.is_file():
        fail('APK 不存在')
    record = read_record(args.record.resolve(), apk)
    profile = load_json(args.author_profile)
    author_profile_hash = sha256(args.author_profile)
    platform = {} if args.recipient_public_key and args.recipient_key_id else load_json(args.platform_config)
    platform_config_hash = None if not platform else sha256(args.platform_config)
    recipient_id = args.recipient_key_id or platform.get('recipientKeyId')
    text_field(recipient_id, 'recipientKeyId')
    public_path = args.recipient_public_key or args.platform_config.parent / platform['publicKeyFile']
    platform_public_hash = sha256(public_path)
    header, label = build_header(record, args, profile, recipient_id)
    raw_header = json_bytes(header)
    if len(raw_header) > MAX_HEADER_LENGTH:
        fail('JSON 头部超过 1 MiB')
    count = (record['filesize'] + CHUNK_SIZE - 1) // CHUNK_SIZE
    if count > 0xffffffff:
        fail('载荷块数超出协议范围')
    preamble = PREAMBLE.pack(b'AEP2', 2, 1, 1, 1, len(raw_header), WRAPPED_KEY_LENGTH, record['filesize'], CHUNK_SIZE, count)
    output_dir = args.output_dir.resolve()
    output_dir.mkdir(parents=True, exist_ok=True)
    output = output_dir / aep_name(record, label)
    if output.exists() or (args.result and args.result.exists()):
        fail('AEP 或 result 已存在，不覆盖')
    args.work_dir.mkdir(parents=True, exist_ok=True)
    created = False
    try:
        with tempfile.TemporaryDirectory(prefix='aep-create-', dir=args.work_dir, delete=False) as temporary:
            crypto = Crypto(temporary)
            crypto.public_der(public_path, 'RSA')
            content_key = secrets.token_bytes(32)
            wrapped = crypto.run('wrap', public_path, crypto.file(preamble + raw_header), secret=content_key)
            signature = crypto.sign(args.author_key, PACKAGE_DOMAIN + preamble + raw_header + wrapped)
            crypto.verify(b64(header['author']['publicKey'], 'author.publicKey'), PACKAGE_DOMAIN + preamble + raw_header + wrapped, signature)
            verify_apk(apk, header['package'], args.apksigner, args.aapt)
            with output.open('xb') as stream:
                created = True
                stream.write(preamble + raw_header + wrapped + struct.pack('>H', len(signature)) + signature)
            crypto.run('encrypt-chunks', b64(header['noncePrefix'], 'noncePrefix', 8).hex(),
                       crypto.file(preamble + raw_header + wrapped), apk, 0, record['filesize'], output, secret=content_key)
            parsed = parse_aep(output, crypto)
            plain = decrypt_payload(output, parsed, crypto, content_key=content_key)
            verify_apk(plain, header['package'], args.apksigner, args.aapt)
            parsed.update(payload_verified=True, envelope_verified=False, apk_signature_verified=True)
            result = package_result(output, parsed)
            result['verificationScope'] = 'author-create-self-check'
            result.update(authorProfileSha256=author_profile_hash, platformPublicKeySha256=platform_public_hash)
            if platform_config_hash is not None:
                result['platformConfigSha256'] = platform_config_hash
            # Python/Java 内存清理不承诺抵抗本机控制；内容密钥从不落盘。
            content_key = None
        if args.result:
            with args.result.open('x', encoding='utf-8') as stream:
                json.dump(result, stream, ensure_ascii=False, indent=2)
                stream.write('\n')
    except Exception:
        if created:
            output.unlink(missing_ok=True)
        raise
    print(json.dumps(result, ensure_ascii=False), flush=True)


def verify(args):
    path = args.aep.resolve()
    parsed = verify_package(path, args.work_dir.resolve(), args.private_key, args.mode, args.apksigner, args.aapt)
    result = package_result(path, parsed)
    result['verificationScope'] = 'full-local-decryption' if parsed['payload_verified'] else 'structure-signature-only'
    if args.include_header:
        result['metadata'] = parsed['metadata']
    print(json.dumps(result, ensure_ascii=False), flush=True)


def prune(args):
    directory = args.out_dir.resolve()
    if not directory.is_dir():
        return
    packages = sorted(directory.glob('*.aep'))
    if not packages:
        return
    work = ROOT / '.work'
    work.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='aep-prune-', dir=work) as temporary:
        crypto = Crypto(temporary)
        # 全部先解析，坏包导致失败时不先删其他产物。
        pairs = [(path, parse_package(path, crypto)) for path in packages]
        for _, parsed in pairs:
            stable_id(parsed['release']['id'], 'cleanup.releaseId')
        for path, parsed in pairs:
            if not (directory / (parsed['release']['id'] + '.apk')).is_file():
                path.unlink()
                print('已移除孤儿 AEP：' + path.name)


def remove(args):
    apk, directory = args.apk.resolve(), args.out_dir.resolve()
    if apk.parent != directory or apk.suffix != '.apk' or not apk.is_file():
        fail('只能移除指定 out 目录中存在的 APK')
    # 先确认配对头部可读，再删除，避免误配或解析失败后留下半套产物。
    work = ROOT / '.work'
    work.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='aep-remove-', dir=work) as temporary:
        crypto = Crypto(temporary)
        pairs = [(path, parse_package(path, crypto)) for path in sorted(directory.glob('*.aep'))]
        for _, parsed in pairs:
            stable_id(parsed['release']['id'], 'cleanup.releaseId')
        paired = [path for path, parsed in pairs if parsed['release']['id'] == apk.stem]
    apk.unlink()
    for path in paired:
        path.unlink()
    prune(argparse.Namespace(out_dir=directory))
    print('已移除 APK 并同步清理对应 AEP：' + apk.name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='command', required=True)
    command = commands.add_parser('create', help='创建 AEP 并完成生成自检')
    for name in ('apk', 'record', 'output-dir', 'work-dir'):
        command.add_argument('--' + name, type=Path, required=True)
    command.add_argument('--metadata', type=Path)
    command.add_argument('--appstore', type=Path, default=DEFAULT_APPSTORE)
    command.add_argument('--result', type=Path)
    command.add_argument('--author-key', type=Path, default=LOCAL / 'author-private.pem')
    command.add_argument('--author-profile', type=Path, default=LOCAL / 'author-profile.json')
    command.add_argument('--platform-config', type=Path, default=ASSETS / 'platform-config.json')
    command.add_argument('--recipient-public-key', type=Path)
    command.add_argument('--recipient-key-id')
    command.add_argument('--enhancement-id')
    command.add_argument('--activation-mode', choices=('none', 'vin'), required=True)
    command.add_argument('--apksigner', type=Path)
    command.add_argument('--aapt', type=Path)
    command.set_defaults(func=create)
    command = commands.add_parser('verify', help='公钥只验结构签名；私钥可完整解封验包')
    command.add_argument('aep', type=Path)
    command.add_argument('--mode', choices=('auto', 'structure', 'full'), default='auto', help='auto: 具备完整验证条件时验证载荷，否则检查结构')
    command.add_argument('--private-key', type=Path)
    command.add_argument('--work-dir', type=Path, default=ROOT / '.work')
    command.add_argument('--include-header', action='store_true')
    command.add_argument('--apksigner', type=Path)
    command.add_argument('--aapt', type=Path)
    command.set_defaults(func=verify)
    command = commands.add_parser('prune', help='清理无对应 APK 的 AEP')
    command.add_argument('--out-dir', type=Path, default=ROOT / 'out')
    command.set_defaults(func=prune)
    command = commands.add_parser('remove', help='成对移除指定 APK/AEP')
    command.add_argument('apk', type=Path)
    command.add_argument('--out-dir', type=Path, default=ROOT / 'out')
    command.set_defaults(func=remove)
    args = parser.parse_args()
    try:
        args.func(args)
    except (ValueError, OSError, struct.error) as error:
        raise SystemExit(str(error))


if __name__ == '__main__':
    main()
