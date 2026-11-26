#!/usr/bin/env python3
"""签发/核验永久 VIN 激活凭证；输出文件受限，不打印激活码或完整 VIN。"""
from pathlib import Path
from datetime import datetime, timedelta, timezone
import argparse
import base64
import hashlib
import json
import os
import re
import secrets
import struct
import tempfile
from aep_protocol import (ROOT, LOCAL, LICENSE_DOMAIN, TIME_FORMAT, Crypto, fail, load_json,
                          json_bytes, strict_json, text_field, b64, digest_field,
                          normalize_vin, validate_signature, parse_aep, pem_public)

MAX_PAYLOAD = 16 * 1024
MAX_INPUT = 32768


def scope(args, crypto):
    if args.aep:
        parsed = parse_aep(args.aep.resolve(), crypto)
        header = parsed['metadata']
        return b64(header['author']['publicKey'], 'author.publicKey'), header['enhancementId']
    profile = load_json(args.author_profile)
    der = b64(profile['author']['publicKey'], 'author.publicKey')
    crypto.public_der(crypto.file(pem_public(der)))
    enhancement_id = args.enhancement_id or profile.get('enhancementId')
    text_field(enhancement_id, 'enhancementId')
    return der, enhancement_id


def encode_code(frame, group_size=0):
    body = base64.b32encode(frame).decode('ascii').rstrip('=')
    if group_size:
        body = '-'.join(body[index:index + group_size] for index in range(0, len(body), group_size))
    return 'AEA2-' + body


def decode_code(text):
    if not isinstance(text, str) or not text or len(text) > MAX_INPUT:
        fail('激活码为空或超过输入长度上限')
    if any(ord(c) > 127 for c in text):
        fail('激活码含未知字符')
    # 仅接受 ASCII 展示空白，不通过任意删除字符纠正输入。
    normalized = re.sub(r'[ \t\r\n\f\v]', '', text)
    if not normalized.startswith('AEA2-'):
        fail('激活码前缀必须为 AEA2-')
    body = normalized[5:].replace('-', '')
    if not body or not re.fullmatch('[A-Z2-7]+', body):
        fail('激活码 Base32 字符或编码无效')
    try:
        frame = base64.b32decode(body + '=' * ((-len(body)) % 8), casefold=False)
    except ValueError as error:
        raise ValueError('AEP：激活码 Base32 无效') from error
    if base64.b32encode(frame).decode('ascii').rstrip('=') != body:
        fail('激活码 Base32 尾位不规范')
    if len(frame) < 15 or frame[0] != 2:
        fail('激活码版本或帧长度无效')
    payload_size = struct.unpack('>I', frame[1:5])[0]
    if not 0 < payload_size <= MAX_PAYLOAD or len(frame) < 5 + payload_size + 2:
        fail('激活码 payload 长度无效')
    end = 5 + payload_size
    signature_size = struct.unpack('>H', frame[end:end + 2])[0]
    if len(frame) != end + 2 + signature_size:
        fail('激活码帧含尾随数据或截断')
    signature = frame[end + 2:]
    validate_signature(signature)
    payload = strict_json(frame[5:end])
    if not isinstance(payload, dict):
        fail('激活码 payload 必须为对象')
    for name in ('licenseId', 'enhancementId', 'issuedAt'):
        text_field(payload.get(name), name)
    digest_field(payload.get('authorKeyFingerprint'), 'authorKeyFingerprint')
    vin = normalize_vin(payload.get('vin'))
    if vin != payload['vin']:
        fail('凭证 VIN 必须为规范大写且无首尾空白')
    return frame[:end], payload, signature


def verify_code(code, der, enhancement_id, vin, crypto):
    message, payload, signature = decode_code(code)
    crypto.verify(der, LICENSE_DOMAIN + message, signature)
    if payload['authorKeyFingerprint'] != hashlib.sha256(der).hexdigest():
        fail('激活码作者不匹配')
    if payload['enhancementId'] != enhancement_id:
        fail('激活码增强范围不匹配')
    if payload['vin'] != normalize_vin(vin):
        fail('激活码 VIN 不匹配')
    return payload


def issue(args, crypto):
    der, enhancement_id = scope(args, crypto)
    payload = dict(licenseId=args.license_id if args.license_id is not None else secrets.token_hex(16),
                   authorKeyFingerprint=hashlib.sha256(der).hexdigest(), enhancementId=enhancement_id,
                   vin=normalize_vin(args.vin),
                   issuedAt=args.issued_at if args.issued_at is not None else datetime.now(timezone(timedelta(hours=8))).strftime(TIME_FORMAT))
    text_field(payload['licenseId'], 'licenseId')
    text_field(payload['issuedAt'], 'issuedAt')
    raw = json_bytes(payload)
    if len(raw) > MAX_PAYLOAD:
        fail('激活码 payload 超过 16 KiB')
    frame = b'\x02' + struct.pack('>I', len(raw)) + raw
    signature = crypto.sign(args.author_key, LICENSE_DOMAIN + frame)
    crypto.verify(der, LICENSE_DOMAIN + frame, signature)
    code = encode_code(frame + struct.pack('>H', len(signature)) + signature, args.group_size)
    if len(code) > MAX_INPUT:
        fail('分组后的激活码超过输入上限')
    verify_code(code, der, enhancement_id, args.vin, crypto)
    output = args.output.resolve()
    output.parent.mkdir(parents=True, exist_ok=True)
    # 生成时即 0600，不把实际码写到可分发 skill/out 默认目录。
    descriptor = os.open(output, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
    with os.fdopen(descriptor, 'w', encoding='ascii') as stream:
        stream.write(code + '\n')
    print(json.dumps(dict(outputFile=str(output), licenseId=payload['licenseId'],
                          authorKeyFingerprint=payload['authorKeyFingerprint'], enhancementId=enhancement_id,
                          issuedAt=payload['issuedAt'], verified=True), ensure_ascii=False))


def verify(args, crypto):
    der, enhancement_id = scope(args, crypto)
    if args.code_file.stat().st_size > MAX_INPUT:
        fail('激活码文件超过输入上限')
    payload = verify_code(args.code_file.read_text(encoding='ascii'), der, enhancement_id, args.vin, crypto)
    print(json.dumps(dict(licenseId=payload['licenseId'], authorKeyFingerprint=payload['authorKeyFingerprint'],
                          enhancementId=payload['enhancementId'], issuedAt=payload['issuedAt'], verified=True), ensure_ascii=False))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='command', required=True)
    for kind in ('issue', 'verify'):
        command = commands.add_parser(kind)
        command.add_argument('--aep', type=Path, help='经过结构检查的 AEP')
        command.add_argument('--author-profile', type=Path, default=LOCAL / 'author-profile.json')
        command.add_argument('--enhancement-id', help='不使用 AEP 时的稳定增强 ID')
        command.add_argument('--vin', required=True)
        command.add_argument('--work-dir', type=Path, default=ROOT / '.work')
        if kind == 'issue':
            command.add_argument('--author-key', type=Path, default=LOCAL / 'author-private.pem')
            command.add_argument('--output', type=Path, required=True)
            command.add_argument('--license-id')
            command.add_argument('--issued-at')
            command.add_argument('--group-size', type=int, default=0)
            command.set_defaults(func=issue)
        else:
            command.add_argument('--code-file', type=Path, required=True)
            command.set_defaults(func=verify)
    args = parser.parse_args()
    try:
        if getattr(args, 'group_size', 0) < 0:
            fail('分组长度不能为负数')
        args.work_dir.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix='aep-license-', dir=args.work_dir) as directory:
            args.func(args, Crypto(directory))
    except (ValueError, OSError, KeyError) as error:
        raise SystemExit(str(error))


if __name__ == '__main__':
    main()
