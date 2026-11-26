"""AEP 编码/校验公用实现，密码算法由同目录 JCA 后端负责。"""
from pathlib import Path
from datetime import datetime
import base64
import hashlib
import json
import os
import re
import shutil
import struct
import subprocess

SCRIPT_DIR = Path(__file__).resolve().parent
IS_SKILL = SCRIPT_DIR.name == 'scripts'
ROOT = Path.cwd() if IS_SKILL else SCRIPT_DIR.parent
ASSETS = SCRIPT_DIR.parent / 'assets' if IS_SKILL else ROOT / '.codex/skills/app-enhance/assets'
LOCAL = ROOT / '.local/aep'
PREAMBLE = struct.Struct('>4sBBBBIIQII')
CHUNK_SIZE = 1024 * 1024
MAX_HEADER_LENGTH = CHUNK_SIZE
WRAPPED_KEY_LENGTH = 384
PACKAGE_DOMAIN = b'NETAMADE-AEP2-PACKAGE\0'
LICENSE_DOMAIN = b'NETAMADE-AEP2-LICENSE\0'
TIME_FORMAT = '%Y-%m-%d %H:%M:%S'
P256_ORDER = 0xffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551
P256_SPKI_PREFIX = bytes.fromhex('3059301306072a8648ce3d020106082a8648ce3d03010703420004')


def fail(message):
    raise ValueError('AEP：' + message)


def sha256(path):
    digest = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for block in iter(lambda: stream.read(CHUNK_SIZE), b''):
            digest.update(block)
    return digest.hexdigest()


def _pairs(values):
    result = {}
    for key, value in values:
        if key in result:
            fail('JSON 含重复字段')
        result[key] = value
    return result


def json_bytes(value):
    return json.dumps(value, ensure_ascii=False, separators=(',', ':'), allow_nan=False).encode('utf-8')


def _validate_json_depth(value, depth=0):
    if depth > 32:
        fail('JSON 嵌套过深')
    if isinstance(value, dict):
        for child in value.values():
            _validate_json_depth(child, depth + 1)
    elif isinstance(value, list):
        for child in value:
            _validate_json_depth(child, depth + 1)


def strict_json(raw):
    try:
        if not isinstance(raw, bytes):
            raw = raw.encode('utf-8')
        result = json.loads(raw.decode('utf-8'), object_pairs_hook=_pairs,
                            parse_constant=lambda _: fail('JSON 非有限数值无效'))
        _validate_json_depth(result)
        # 原始字节验签，拒绝 BOM、非 UTF-8 和孤立 surrogate；不要求 JSON 字段排序。
        json_bytes(result)
        return result
    except (UnicodeError, json.JSONDecodeError, RecursionError) as error:
        raise ValueError('AEP：JSON 编码无效') from error


def load_json(path):
    return strict_json(Path(path).read_bytes())


def text_field(value, name, nonempty=True):
    if not isinstance(value, str) or (nonempty and not value.strip()):
        fail('字段 ' + name + ' 必须为' + ('非空' if nonempty else '') + '字符串')
    if any(ord(c) < 32 and c not in '\n\r\t' for c in value):
        fail('字段 ' + name + ' 含控制字符')
    return value


def stable_id(value, name):
    text_field(value, name)
    if value in ('.', '..') or any(c in value for c in '/\\\x00'):
        fail('字段 ' + name + ' 无效')
    return value


def b64(value, name, length=None):
    try:
        if not isinstance(value, str):
            fail('字段 ' + name + ' 必须为 Base64')
        raw = base64.b64decode(value, validate=True)
        if base64.b64encode(raw).decode('ascii') != value or (length is not None and len(raw) != length):
            fail('字段 ' + name + ' Base64 编码或长度无效')
        return raw
    except (ValueError, TypeError) as error:
        raise ValueError('AEP：字段 ' + name + ' Base64 无效') from error


def digest_field(value, name):
    if not isinstance(value, str) or not re.fullmatch('[0-9a-f]{64}', value):
        fail('字段 ' + name + ' 必须为完整小写 SHA-256')
    return value


def validate_compatibility(value):
    if not isinstance(value, dict):
        fail('compatibility 必须为对象')
    if 'allOf' in value:
        if not isinstance(value['allOf'], list):
            fail('compatibility.allOf 必须为数组')
        for condition in value['allOf']:
            if not isinstance(condition, dict):
                fail('兼容条件必须为对象')
            text_field(condition.get('property'), 'compatibility.property')
            text_field(condition.get('equals'), 'compatibility.equals')
    if 'stockPackageVersionName' in value:
        text_field(value['stockPackageVersionName'], 'stockPackageVersionName', False)
    if 'stockApkSha256' in value:
        stock = text_field(value['stockApkSha256'], 'stockApkSha256', False)
        if stock and not re.fullmatch('[0-9a-fA-F]{64}', stock):
            fail('原厂 APK 摘要无效')


def validate_header(header, plaintext_length):
    if not isinstance(header, dict) or type(header.get('schemaVersion')) is not int or header['schemaVersion'] != 2:
        fail('头部 schemaVersion 必须为数值 2')
    author = header.get('author')
    if not isinstance(author, dict):
        fail('author 必须为对象')
    for name in ('id', 'name'):
        text_field(author.get(name), 'author.' + name)
    for name in ('contact', 'homepage'):
        if name in author:
            text_field(author[name], 'author.' + name, False)
    public = b64(author.get('publicKey'), 'author.publicKey')
    if len(public) != 91 or not public.startswith(P256_SPKI_PREFIX):
        fail('作者公钥必须为规范 namedCurve P-256 SPKI')
    for name in ('enhancementId', 'releaseId', 'recipientKeyId'):
        text_field(header.get(name), name)
    text_field(header.get('name'), 'name')
    package = text_field(header.get('package'), 'package')
    if not re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*(\.[A-Za-z_][A-Za-z0-9_]*)+', package):
        fail('Android package 无效')
    text_field(header.get('description'), 'description', False)
    update_time = text_field(header.get('updateTime'), 'updateTime')
    try:
        moment = datetime.strptime(update_time, TIME_FORMAT)
        if moment.strftime(TIME_FORMAT) != update_time:
            fail('updateTime 格式不规范')
    except ValueError as error:
        raise ValueError('AEP：updateTime 必须为北京时间 YYYY-MM-DD HH:mm:ss') from error
    validate_compatibility(header.get('compatibility'))
    digest_field(header.get('apkSha256'), 'apkSha256')
    if type(header.get('apkSize')) is not int or header['apkSize'] <= 0 or header['apkSize'] != plaintext_length:
        fail('apkSize 与载荷长度不一致')
    if header.get('activationMode') not in ('none', 'vin'):
        fail('activationMode 必须显式为 none 或 vin')
    if type(header.get('hostMinVersionCode')) is not int or header['hostMinVersionCode'] != 228:
        fail('hostMinVersionCode 必须为数值 228')
    b64(header.get('noncePrefix'), 'noncePrefix', 8)
    return public


def validate_signature(signature):
    # DER 两个正整数，不接受长格式、负数、额外前导零或尾随字节。
    if not 8 <= len(signature) <= 72 or signature[0] != 0x30 or signature[1] != len(signature) - 2:
        fail('ECDSA DER 签名格式无效')
    position = 2
    for _ in range(2):
        if position + 2 > len(signature) or signature[position] != 2:
            fail('ECDSA DER 整数无效')
        size = signature[position + 1]
        position += 2
        integer = signature[position:position + size]
        if not 1 <= size <= 33 or len(integer) != size or integer[0] & 128:
            fail('ECDSA DER 整数长度或符号无效')
        if size > 1 and integer[0] == 0 and not integer[1] & 128:
            fail('ECDSA DER 整数编码不规范')
        if not 0 < int.from_bytes(integer, 'big') < P256_ORDER:
            fail('ECDSA 签名整数超出 P-256 范围')
        position += size
    if position != len(signature):
        fail('ECDSA DER 含尾随数据')


def pem_public(der):
    encoded = base64.b64encode(der).decode('ascii')
    return ('-----BEGIN PUBLIC KEY-----\n' + '\n'.join(encoded[i:i + 64] for i in range(0, len(encoded), 64))
            + '\n-----END PUBLIC KEY-----\n').encode('ascii')


class Crypto:
    def __init__(self, directory):
        self.directory = Path(directory)
        self.classes = self.directory / 'classes'
        self.classes.mkdir()
        subprocess.run([os.environ['AEP_JAVAC'], '-encoding', 'UTF-8', '-d', str(self.classes), str(SCRIPT_DIR / 'AepCrypto.java')], check=True)
        self.index = 0

    def file(self, value):
        self.index += 1
        path = self.directory / ('public-' + str(self.index) + '.bin')
        path.write_bytes(value)
        return path

    def run(self, operation, *args, secret=None):
        result = subprocess.run([os.environ['AEP_JAVA'], '-cp', str(self.classes), 'AepCrypto', operation, *map(str, args)],
                                input=secret, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        if result.returncode:
            fail('密码学步骤 ' + operation + ' 失败：' + result.stderr.decode('utf-8', errors='replace').strip())
        return result.stdout

    def public_der(self, path, algorithm='EC'):
        der = self.run('public', algorithm, path)
        if algorithm == 'EC' and (len(der) != 91 or not der.startswith(P256_SPKI_PREFIX)):
            fail('作者公钥必须为规范 namedCurve P-256 SPKI')
        return der

    def sign(self, key_path, message):
        message_path = self.file(message)
        signature_path = self.directory / ('signature-' + str(self.index) + '.der')
        self.run('sign', key_path, message_path, signature_path)
        signature = signature_path.read_bytes()
        validate_signature(signature)
        return signature

    def verify(self, public_der, message, signature):
        validate_signature(signature)
        key_path = self.file(pem_public(public_der))
        if self.public_der(key_path) != public_der:
            fail('作者 SPKI 编码不规范')
        self.run('verify', key_path, self.file(message), self.file(signature))


def parse_aep(path, crypto):
    size = path.stat().st_size
    with path.open('rb') as stream:
        preamble = stream.read(PREAMBLE.size)
        if len(preamble) != 32:
            fail('AEP 前导不足 32 字节')
        magic, version, payload, envelope, signature_alg, header_length, wrapped_length, plain_length, chunk_size, count = PREAMBLE.unpack(preamble)
        if (magic, version, payload, envelope, signature_alg) != (b'AEP2', 2, 1, 1, 1):
            fail('不支持的 AEP 版本或算法')
        if not 0 < header_length <= MAX_HEADER_LENGTH or wrapped_length != WRAPPED_KEY_LENGTH or chunk_size != CHUNK_SIZE:
            fail('AEP 前导长度或分块大小无效')
        expected_count = (plain_length + CHUNK_SIZE - 1) // CHUNK_SIZE
        if plain_length <= 0 or expected_count > 0xffffffff or count != expected_count:
            fail('AEP 明文长度或块数无效')
        if 32 + header_length + wrapped_length + 10 + plain_length + count * 16 > size:
            fail('AEP 文件截断')
        raw_header = stream.read(header_length)
        wrapped_key = stream.read(wrapped_length)
        signature_size = struct.unpack('>H', stream.read(2))[0]
        if not 8 <= signature_size <= 72:
            fail('AEP 签名长度无效')
        signature = stream.read(signature_size)
        offset = stream.tell()
        if size != offset + plain_length + count * 16:
            fail('AEP 文件长度不一致或含尾随数据')
    header = strict_json(raw_header)
    public = validate_header(header, plain_length)
    crypto.verify(public, PACKAGE_DOMAIN + preamble + raw_header + wrapped_key, signature)
    return dict(format_version=2, preamble=preamble, header=raw_header, metadata=header, wrapped_key=wrapped_key,
                signature=signature, payload_length=plain_length, ciphertext_offset=offset,
                release={'id': header['releaseId'], 'sha256': header['apkSha256'], 'filesize': header['apkSize']},
                author_fingerprint=hashlib.sha256(public).hexdigest())


def find_android_tool(name, explicit=None):
    if explicit:
        if Path(explicit).is_file():
            return str(Path(explicit).resolve())
        fail('找不到 ' + name)
    found = shutil.which(name)
    if found:
        return found
    roots = [os.environ.get('ANDROID_SDK_ROOT'), os.environ.get('ANDROID_HOME'),
             str(Path.home() / 'Library/Android/sdk'), str(Path.home() / 'Android/Sdk')]
    if os.name == 'nt':
        roots.append(str(Path(os.environ.get('LOCALAPPDATA', '')) / 'Android/Sdk'))
    for root in filter(None, roots):
        build_tools = Path(root) / 'build-tools'
        if build_tools.is_dir():
            for directory in sorted(build_tools.iterdir(), reverse=True):
                for suffix in ('', '.bat', '.exe'):
                    path = directory / (name + suffix)
                    if path.is_file():
                        return str(path)
    fail('找不到 ' + name + '；指定路径或设置 ANDROID_SDK_ROOT/ANDROID_HOME')


def verify_apk(path, package, apksigner=None, aapt=None):
    signer = find_android_tool('apksigner', apksigner)
    inspector = find_android_tool('aapt', aapt)
    if subprocess.run([signer, 'verify', '--verbose', str(path)], capture_output=True).returncode:
        fail('APK Android 签名验证失败')
    inspected = subprocess.run([inspector, 'dump', 'badging', str(path)], capture_output=True)
    if inspected.returncode:
        fail('APK 内容解析失败')
    match = re.search(r"^package: name='([^']+)'", inspected.stdout.decode('utf-8', errors='replace'), re.MULTILINE)
    if not match or match[1] != package:
        fail('APK 实际包名与签名头部不一致')


def decrypt_payload(path, parsed, crypto, private_key=None, content_key=None):
    context = parsed['preamble'] + parsed['header']
    if content_key is None:
        if private_key is None:
            fail('完整 AEP 验证需要 --private-key；仅公钥不能解封载荷')
        content_key = crypto.run('unwrap', private_key, crypto.file(context), crypto.file(parsed['wrapped_key']))
    if len(content_key) != 32:
        fail('解封内容密钥长度无效')
    output = crypto.directory / 'payload.apk'
    crypto.run('decrypt-chunks', b64(parsed['metadata']['noncePrefix'], 'noncePrefix', 8).hex(),
               crypto.file(context + parsed['wrapped_key']), path, parsed['ciphertext_offset'],
               parsed['payload_length'], output, secret=content_key)
    if output.stat().st_size != parsed['payload_length'] or sha256(output) != parsed['metadata']['apkSha256']:
        fail('APK 完整摘要或大小不一致')
    return output


def normalize_vin(value):
    if not isinstance(value, str):
        fail('VIN 必须为字符串')
    if any(not 0x20 <= ord(character) <= 0x7e for character in value):
        fail('VIN 含非 ASCII 或控制字符')
    value = value.strip(' ').upper()
    valid_vin = re.fullmatch('[A-HJ-NPR-Z0-9]{17}', value) or re.fullmatch('QWE[0-9A-F]{14}', value)
    if (not valid_vin or len(set(value)) == 1
            or value in ('LUZ00000000123456', 'QWE00000000000000', '12345678901234567', '123456789ABCDEFGH', 'ABCDEFGHIJKLMNOPQ')):
        fail('VIN 必须为有效 17 位非占位车辆标识')
    return value
