#!/usr/bin/env python3
"""本地生成 AEP 作者凭据，不输出私钥。"""
import argparse
import base64
import hashlib
import json
import tempfile
from pathlib import Path
from aep_protocol import LOCAL, ROOT, Crypto, fail, load_json, text_field


def generate(args):
    private_path, public_path, config_path = (args.private_key.resolve(), args.public_key.resolve(), args.config.resolve())
    if len({private_path, public_path, config_path}) != 3:
        fail('私钥、公钥和配置必须使用三个不同文件')
    if any(path.exists() for path in (private_path, public_path, config_path)):
        fail('凭据或配置已存在，不覆盖；普通构建应复用现有配置')
    text_field(args.id, 'author.id')
    text_field(args.name, 'author.name')
    profile = load_json(args.profile_template) if args.profile_template else {}
    if not isinstance(profile, dict) or not isinstance(profile.get('author', {}), dict):
        fail('作者资料模板必须为对象')
    if profile.get('activationMode', 'none') not in ('none', 'vin'):
        fail('作者资料 activationMode 必须为 none 或 vin')
    work = args.work_dir.resolve()
    work.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='aep-keys-', dir=work) as directory:
        crypto = Crypto(directory)
        crypto.run('generate', args.command, private_path, public_path)
        der = crypto.public_der(public_path)
    author = profile.get('author', {})
    author.update(id=args.id, name=args.name, publicKey=base64.b64encode(der).decode('ascii'))
    profile['author'] = author
    profile.setdefault('activationMode', 'none')
    config = profile
    config_path.parent.mkdir(parents=True, exist_ok=True)
    with config_path.open('x', encoding='utf-8') as stream:
        json.dump(config, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
    print(json.dumps(dict(kind=args.command, privateKeyFile=str(private_path), publicKeyFile=str(public_path),
                          configFile=str(config_path), publicKeyFingerprint=hashlib.sha256(der).hexdigest()), ensure_ascii=False))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='command', required=True)
    command = commands.add_parser('author', help='生成一次，后续构建和发码复用')
    command.add_argument('--private-key', type=Path, default=LOCAL / 'author-private.pem')
    command.add_argument('--public-key', type=Path, default=LOCAL / 'author-public.pem')
    command.add_argument('--config', type=Path, default=LOCAL / 'author-profile.json')
    command.add_argument('--work-dir', type=Path, default=ROOT / '.work')
    command.add_argument('--id', required=True)
    command.add_argument('--name', required=True)
    command.add_argument('--profile-template', type=Path)
    command.set_defaults(func=generate)
    args = parser.parse_args()
    try:
        args.func(args)
    except (ValueError, OSError) as error:
        raise SystemExit(str(error))


if __name__ == '__main__':
    main()
