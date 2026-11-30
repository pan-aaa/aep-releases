#!/usr/bin/env python3
"""从已接入运行库的增强工程生成一组 APK、AEP 和发行记录。"""
from __future__ import annotations

import argparse
import contextlib
import copy
import json
import os
import re
import shutil
import struct
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
import zipfile
from datetime import datetime, timedelta, timezone
from pathlib import Path

# The external descendant retains the actual original platform dependencies.
_ORIGINAL_SCRIPTS = Path('E:/muwindown/HozonMultiWindow-app-enhance/.tools/app-enhance/scripts')
for _name, _expected in (
    ('aep_protocol.py', '84307ef7b4240d18d1c4e16eb63ec894a5eb538ba185a3970e369a834722a676'),
    ('aep.py', 'f35d880b3dc3fd1acba1e361bf6a48371a8eb2ca148bc335e955224cee6c4dfd')):
    import hashlib as _dependency_hashlib
    with (_ORIGINAL_SCRIPTS/_name).open('rb') as _dependency_stream:
        if _dependency_hashlib.file_digest(_dependency_stream, 'sha256').hexdigest() != _expected:
            raise ValueError('Original lower dependency changed: '+_name)
sys.path.insert(0, str(_ORIGINAL_SCRIPTS))

from aep_protocol import ASSETS, LOCAL, ROOT, find_android_tool, load_json, sha256, stable_id
from aep import aep_name

SCRIPTS = Path(__file__).resolve().parent
SCRIPTS = _ORIGINAL_SCRIPTS
ANDROID = '{http://schemas.android.com/apk/res/android}'


@contextlib.contextmanager
def build_lock(directory: Path):
    directory.mkdir(parents=True, exist_ok=True)
    with (directory / 'aep-build.lock').open('a+b') as stream:
        if os.name == 'nt':
            import msvcrt
            stream.seek(0)
            if stream.read(1) == b'':
                stream.write(b'0')
                stream.flush()
            stream.seek(0)
            try:
                msvcrt.locking(stream.fileno(), msvcrt.LK_NBLCK, 1)
            except OSError as error:
                raise ValueError('此工作目录已有构建运行，请等待完成') from error
            try:
                yield
            finally:
                stream.seek(0)
                msvcrt.locking(stream.fileno(), msvcrt.LK_UNLCK, 1)
        else:
            import fcntl
            try:
                fcntl.flock(stream, fcntl.LOCK_EX | fcntl.LOCK_NB)
            except BlockingIOError as error:
                raise ValueError('此工作目录已有构建运行，请等待完成') from error
            try:
                yield
            finally:
                fcntl.flock(stream, fcntl.LOCK_UN)


def write_json(path: Path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('x', encoding='utf-8') as output:
        json.dump(value, output, ensure_ascii=False, indent=2)
        output.write('\n')


def store_native_libraries(source: Path, output: Path):
    # apktool 不会因新增运行库自动更新压缩规则；签名前将 native 库存为未压缩条目。
    with zipfile.ZipFile(source) as incoming, zipfile.ZipFile(output, 'x') as outgoing:
        names = incoming.namelist()
        if len(names) != len(set(names)):
            raise ValueError('回编译 APK 存在重复 ZIP 条目')
        for entry in incoming.infolist():
            stored_entry = copy.copy(entry)
            if re.fullmatch(r'lib/[^/]+/[^/]+\.so', entry.filename):
                stored_entry.compress_type = zipfile.ZIP_STORED
            with incoming.open(entry) as data, outgoing.open(stored_entry, 'w') as target:
                shutil.copyfileobj(data, target)


def run_logged(work: Path, label: str, command):
    log = work / (label + '.log')
    with log.open('x', encoding='utf-8') as output:
        output.write(datetime.now().astimezone().isoformat(timespec='milliseconds') + ' 开始\n')
        output.flush()
        result = subprocess.run([str(arg) for arg in command], stdout=output, stderr=subprocess.STDOUT)
        output.write(datetime.now().astimezone().isoformat(timespec='milliseconds') + f' exitCode={result.returncode}\n')
    if result.returncode:
        raise ValueError(f'{label} 失败，退出码 {result.returncode}；请查看 {log}')
    print(label + '：完成', flush=True)
    return log


def apk_identity(apk: Path, aapt: str):
    output = subprocess.check_output([aapt, 'dump', 'badging', str(apk)], text=True)
    first = output.splitlines()[0]
    fields = dict(re.findall(r"(\w+)='([^']*)'", first))
    if not fields.get('name') or not fields.get('versionCode'):
        raise ValueError('无法读取原 APK 的包名或版本')
    return fields


def validate_inputs(args, aapt):
    if not args.decoded.is_dir() or not (args.decoded / 'apktool.yml').is_file():
        raise ValueError('--decoded 必须是完整的 apktool 增强工程')
    if not args.original_apk.is_file() or not args.apktool_jar.is_file():
        raise ValueError('原 APK 或 apktool JAR 不存在')
    for path in (args.author_key, args.author_profile, args.platform_config):
        if not path.is_file():
            raise ValueError(f'缺少发行资料：{path}；先准备作者资料，不要在普通构建中重新生成')
    platform = load_json(args.platform_config)
    platform_public = args.platform_config.parent / platform['publicKeyFile']
    if not platform_public.is_file():
        raise ValueError(f'缺少平台公钥：{platform_public}；请私下提供美式显示的本车 VIN，联系美式作者申请签名公钥，不要自行生成替代公钥')
    stable_id(args.build_id, 'build-id')
    stable_id(args.target, 'target')
    metadata = load_json(args.metadata)
    if not isinstance(metadata, dict) or type(metadata.get('schemaVersion')) is not int or metadata['schemaVersion'] != 2:
        raise ValueError('完整构建仅接受 schemaVersion=2 的单应用元数据模板')
    enhancement_id = args.enhancement_id or metadata.get('enhancementId')
    stable_id(enhancement_id, 'enhancementId')
    if enhancement_id in {'stable-enhancement-id', 'your-enhancement-id', 'example-enhancement'}:
        raise ValueError('请替换模板中的 enhancementId，普通更新保持该值不变')
    identity = apk_identity(args.original_apk, aapt)
    if metadata.get('package') != identity['name']:
        raise ValueError('元数据 package 与原 APK 的实际包名不同')
    compatibility = metadata.get('compatibility')
    if not isinstance(compatibility, dict):
        raise ValueError('元数据缺少 compatibility 对象')
    expected = compatibility.get('stockApkSha256')
    if not isinstance(expected, str) or expected.lower() != sha256(args.original_apk):
        raise ValueError('stockApkSha256 必须是本次原 APK 的完整 SHA-256，不使用示例值')
    version = identity.get('versionName', '')
    if compatibility.get('stockPackageVersionName', '') != version:
        raise ValueError('stockPackageVersionName 与原 APK 的实际 versionName 不同')
    manifest = ET.parse(args.decoded / 'AndroidManifest.xml').getroot()
    if manifest.get('package') != identity['name']:
        raise ValueError('增强工程 Manifest 包名与原 APK 不同')
    application = manifest.find('application')
    if application is None or application.get(ANDROID + 'extractNativeLibs') != 'false':
        raise ValueError('请在增强工程中明确设置 android:extractNativeLibs="false"')
    label = metadata.get('offlineAepLabel')
    if not isinstance(label, dict) or any(not isinstance(label.get(key), str) or not label[key].strip()
                                         for key in ('application', 'model', 'productVersion')):
        raise ValueError('请完整填写 offlineAepLabel 的应用、目标和产品版本')
    if not isinstance(metadata.get('name'), str) or not metadata['name'].strip():
        raise ValueError('请填写增强名称')
    metadata = copy.deepcopy(metadata)
    metadata['enhancementId'] = enhancement_id
    metadata['activationMode'] = args.activation_mode
    return metadata, identity


def _preservation_modules(args):
    import importlib.util
    directory = Path(__file__).resolve().parent
    modules = []
    for filename, expected, name in (
        ('resource_preservation_inputs.py', '42b90b6df21984b59479cbf498f266af6f6a0cb84a6381351766550a83a9cad3', '_lower_resource_preservation_inputs'),
        ('producer_outputs.py', 'f76f6f869c49f8450bbda9d1a7df8be1e5d3eb30a0c8e372e0b51b9fb16e68cb', '_lower_resource_preservation_producer')):
        path = directory/filename
        if sha256(path) != expected:
            raise ValueError('Reviewed lower resource dependency changed: '+filename)
        spec = importlib.util.spec_from_file_location(name, path)
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        modules.append(module)
    context = modules[0].load_contract(args)
    return modules[0], modules[1], context

def _layout_input_module():
    import importlib.util
    path = Path('E:/muwindown/.work/music-revision/control/layout-build-hook/layout_build_inputs.py')
    if sha256(path) != '7e825f0ade27d7d9792ad27ae38749d9b2dc112c4d6222e6377586c4f6ffa1ec':
        raise ValueError('Reviewed single-layout build input adapter changed')
    spec = importlib.util.spec_from_file_location('_music_layout_build_inputs', path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def compile_layout_probe(args):
    """Original builder's independent first link: no preservation contract, signing or AEP.

    The caller must obtain the original P shared lock first and bind this tool,
    exact full-stock assembly, framework and fresh output scope independently.
    This returns observed binary bytes for review; it never grants its own pin.
    """
    import importlib.util
    if args.resource_preservation_contract or args.resource_preservation_contract_sha256:
        raise ValueError('First layout link must not load its own future overlay review')
    layout_input = _layout_input_module()
    source = layout_input.plain(args.decoded)
    expected = Path('E:/muwindown/.work/music-revision/package-output/music-enhancement-workspace/target/decoded')
    if source != expected or not all((source/name).is_file() for name in ('AndroidManifest.xml', 'apktool.yml')):
        raise ValueError('First layout link requires admitted complete stock assembly, never generation realm')
    if args.work_dir.exists() or not args.producer_receipt:
        raise ValueError('First layout link requires a fresh original work scope and explicit framework seed arguments')
    if (sha256(args.java) != '6c249239de543fa6bf52f2236b776cc6b978234c743ad179318a7e7bf7fb635f'
            or sha256(args.apktool_jar) != '66cf4524a4a45a7f56567d08b2c9b6ec237bcdd78cee69fd4a59c8a0243aeafa'):
        raise ValueError('First layout link tool pin differs')
    if (Path(args.framework_source) != Path('E:/muwindown/HozonMultiWindow-app-enhance/.work/framework/1.apk')
            or args.framework_sha256 != '1ef3b7ae9e0dd44d01958e798a75593e8ed1a948e309932b30a691312867249f'):
        raise ValueError('First layout link must use the exact original admitted framework seed')
    path = Path('E:/muwindown/.work/music-revision/provider/producer_outputs.py')
    if sha256(path) != 'fa8474ffb92c22de90ebea5f341e92ad0d568a4553b1afb7299f4f2022df0c1c':
        raise ValueError('Original framework seed helper changed')
    spec = importlib.util.spec_from_file_location('_layout_probe_original_seed', path)
    producer = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(producer)
    with build_lock(args.work_dir):
        producer.seed_framework(args)
        work = Path(tempfile.mkdtemp(prefix='layout-probe-', dir=args.work_dir))
        decoded = work / 'decoded'
        shutil.copytree(args.decoded, decoded, ignore=shutil.ignore_patterns('build', 'dist', '__pycache__'))
        layout_stage = layout_input.stage_layout(args.decoded, decoded, work)
        java = str(args.java)
        raw = work / 'unsigned.apk'
        apktool_command = [java, '-jar', args.apktool_jar, 'b', decoded, '-p', args.work_dir / 'framework', '-o', raw]
        layout_input.assert_staged(layout_stage)
        try:
            run_logged(work, 'apktool-build', apktool_command)
        except ValueError:
            text = (work / 'apktool-build.log').read_text(encoding='utf-8', errors='replace')
            manifest = decoded / 'AndroidManifest.xml'
            original = decoded / 'AndroidManifest.xml.orig'
            expected_path = str(manifest)
            precise_failure = (os.name == 'nt' and raw.is_file() and original.is_file()
                and 'I: Built apk into: ' + str(raw) in text
                and 'Could not move file: ' + str(original) in text
                and 'java.nio.file.AccessDeniedException: ' + expected_path + '\n' in text
                and 'at brut.util.OS.mvfile(' in text and 'at brut.apktool.Main.main(' in text
                and sha256(manifest) == sha256(original) == sha256(args.decoded / 'AndroidManifest.xml'))
            if not precise_failure:
                raise
            with zipfile.ZipFile(raw) as archive:
                if archive.testzip() is not None or not {'classes.dex', 'classes2.dex', 'classes3.dex', 'AndroidManifest.xml'}.issubset(archive.namelist()):
                    raise ValueError('收尾失败产生的 unsigned 不完整，禁止重试')
            write_json(work / 'apktool-retry.json', {'at': datetime.now().astimezone().isoformat(timespec='milliseconds'),
                'reason': '精确 Manifest 收尾 AccessDenied；具体句柄来源未确认', 'attemptsAllowed': 1,
                'sameDirectory': str(decoded), 'manifestSha256': sha256(manifest), 'firstExitCode': 1})
            layout_input.assert_staged(layout_stage)
            run_logged(work, 'apktool-build-incremental', apktool_command)
        fact = layout_input.compiled_fact(raw, layout_stage, None)
        fact['kind'] = 'independent-first-layout-link-fact-awaiting-review'
        fact['producerReceiptIssued'] = False
        fact['signed'] = fact['aepCreated'] = False
        write_json(work / 'layout-probe-fact.json', fact)
        return fact


def build(args):
    preservation = producer = resource_context = None
    resource_report = None
    selected = bool(args.resource_preservation_contract)
    if selected != bool(args.resource_preservation_contract_sha256):
        raise ValueError('Resource preservation CLI must be paired')
    if not selected:
        raise ValueError('r121 lower requires its separately admitted resource contract')
    if selected:
        preservation, producer, resource_context = _preservation_modules(args)
        validate_arguments = producer.validate_arguments
    else:
        from producer_outputs import validate_arguments
    validate_arguments(args)
    aapt = find_android_tool('aapt', args.aapt)
    apksigner = find_android_tool('apksigner', args.apksigner)
    zipalign = find_android_tool('zipalign', args.zipalign)
    metadata, identity = validate_inputs(args, aapt)
    moment = datetime.strptime(args.build_time, '%Y-%m-%d %H:%M:%S')
    if moment.strftime('%Y-%m-%d %H:%M:%S') != args.build_time:
        raise ValueError('build-time 必须为 YYYY-MM-DD HH:mm:ss')
    label = tuple(metadata['offlineAepLabel'][key] for key in ('application', 'model', 'productVersion'))
    package_name = aep_name({'target': args.target, 'buildTime': args.build_time}, label)
    args.output_dir.mkdir(parents=True, exist_ok=True)
    names = (args.build_id + '.apk', args.build_id + '.json', package_name, args.build_id + '.aep.json')
    if any((args.output_dir / name).exists() for name in names):
        raise ValueError('发行文件已存在，不覆盖；同分钟同文件标签会冲突，请选择新的发行时间或标签')
    java = str(args.java) if args.java else shutil.which('java')
    if not java:
        raise ValueError('找不到 java，请安装 JDK 17+ 并加入 PATH')
    if args.output_dir == args.work_dir or args.decoded == args.output_dir or args.decoded == args.work_dir:
        raise ValueError('源码、工作目录和发行目录必须不同')
    with build_lock(args.work_dir):
        if (args.work_dir / (args.build_id + '-logs')).exists():
            raise ValueError('这个 build-id 已有构建日志，请使用新的发行 ID')
        work = Path(tempfile.mkdtemp(prefix='aep-build-', dir=args.work_dir))
        succeeded = False
        try:
            if producer is None:
                from producer_outputs import seed_framework
            else:
                seed_framework = producer.seed_framework
            seed_framework(args)
            decoded = work / 'decoded'
            shutil.copytree(args.decoded, decoded, ignore=shutil.ignore_patterns('build', 'dist', '__pycache__'))
            layout_input = _layout_input_module() if selected else None
            layout_stage = None
            if layout_input is not None:
                layout_stage = layout_input.stage_layout(args.decoded, decoded, work)
            inputs = {str(path.relative_to(args.decoded)): sha256(path)
                      for path in sorted(args.decoded.rglob('*'))
                      if path.is_file() and not any(part in {'build', 'dist', '__pycache__'} for part in path.relative_to(args.decoded).parts)}
            metadata_path = work / 'metadata.json'
            write_json(metadata_path, metadata)
            install_result = work / 'runtime-install.json'
            command = [sys.executable, SCRIPTS / 'install_runtime.py', '--decoded', decoded,
                       '--smali-dir', args.smali_dir, '--result', install_result]
            for abi in args.abi or []:
                command += ['--abi', abi]
            run_logged(work, 'runtime', command)
            raw = work / 'unsigned.apk'
            apktool_command = [java, '-jar', args.apktool_jar, 'b', decoded, '-p', args.work_dir / 'framework', '-o', raw]
            if layout_input is not None:
                layout_input.assert_staged(layout_stage)
            try:
                run_logged(work, 'apktool-build', apktool_command)
            except ValueError:
                text = (work / 'apktool-build.log').read_text(encoding='utf-8', errors='replace')
                manifest = decoded / 'AndroidManifest.xml'
                original = decoded / 'AndroidManifest.xml.orig'
                expected_path = str(manifest)
                precise_failure = (os.name == 'nt' and raw.is_file() and original.is_file()
                    and 'I: Built apk into: ' + str(raw) in text
                    and 'Could not move file: ' + str(original) in text
                    and 'java.nio.file.AccessDeniedException: ' + expected_path + '\n' in text
                    and 'at brut.util.OS.mvfile(' in text and 'at brut.apktool.Main.main(' in text
                    and sha256(manifest) == sha256(original) == sha256(args.decoded / 'AndroidManifest.xml'))
                if not precise_failure:
                    raise
                with zipfile.ZipFile(raw) as archive:
                    if archive.testzip() is not None or not {'classes.dex', 'classes2.dex', 'classes3.dex', 'AndroidManifest.xml'}.issubset(archive.namelist()):
                        raise ValueError('收尾失败产生的 unsigned 不完整，禁止重试')
                write_json(work / 'apktool-retry.json', {'at': datetime.now().astimezone().isoformat(timespec='milliseconds'),
                    'reason': '精确 Manifest 收尾 AccessDenied；具体句柄来源未确认', 'attemptsAllowed': 1,
                    'sameDirectory': str(decoded), 'manifestSha256': sha256(manifest), 'firstExitCode': 1})
                if layout_input is not None:
                    layout_input.assert_staged(layout_stage)
                run_logged(work, 'apktool-build-incremental', apktool_command)
            layout_compile_fact = None
            if layout_input is not None:
                layout_compile_fact = layout_input.compiled_fact(raw, layout_stage,
                    resource_context['overlayReview']['compiledLayoutSha256'])
                write_json(work / 'layout-compile-input.json', layout_compile_fact)
            stored = work / 'native-stored.apk'
            resource_input = raw
            if preservation is not None:
                resource_input, resource_report = preservation.preserve_unsigned(args, resource_context, raw, work)
            store_native_libraries(resource_input, stored)
            signed = work / (args.build_id + '.apk')
            sign_command = [sys.executable, SCRIPTS / 'sign_apk.py', '--input', stored,
                            '--output', signed, '--apksigner', apksigner, '--zipalign', zipalign]
            if args.existing_keystore:
                sign_command += ['--keystore', args.existing_keystore, '--require-existing-keystore']
            if args.sign_work_dir:
                sign_command += ['--work-dir', args.sign_work_dir]
            run_logged(work, 'apk-sign', sign_command)
            if layout_input is not None:
                layout_signed_fact = layout_input.compiled_fact(signed, layout_stage,
                    resource_context['overlayReview']['compiledLayoutSha256'])
                write_json(work / 'layout-signed-input.json', layout_signed_fact)
            # 从最终签名 APK检查，不以工作副本替代发行内容。
            check_result = work / 'apk-check.json'
            check_command = [sys.executable, SCRIPTS / 'check_apk.py', '--apk', signed,
                             '--apktool-jar', args.apktool_jar, '--apksigner', apksigner, '--result', check_result]
            if args.java:
                check_command += ['--java', args.java]
            if args.javac:
                check_command += ['--javac', args.javac]
            for entry in args.runtime_entry:
                check_command += ['--entry', entry]
            run_logged(work, 'apk-check', check_command)
            actual = apk_identity(signed, aapt)
            if actual['name'] != identity['name']:
                raise ValueError('最终 APK 的实际包名发生变化')
            record_path = work / (args.build_id + '.json')
            record = {'id': args.build_id, 'target': args.target, 'buildTime': args.build_time,
                      'apk': signed.name, 'sha256': sha256(signed), 'filesize': signed.stat().st_size,
                      'originalApkSha256': sha256(args.original_apk), 'inputFilesSha256': inputs,
                      'metadataSha256': sha256(metadata_path), 'runtime': load_json(check_result),
                      'checks': ['apktool', 'signature', 'zipalign16K', 'finalApkRuntime'],
                      'installed': False, 'published': False, 'vehicleTested': False}
            if resource_report is not None:
                record['resourcePreservation'] = resource_report
                record['musicLayoutBuildInput'] = layout_compile_fact
            write_json(record_path, record)
            result_path = work / (args.build_id + '.aep.json')
            run_logged(work, 'aep-create', [sys.executable, SCRIPTS / 'aep.py', 'create', '--apk', signed,
                '--record', record_path, '--metadata', metadata_path, '--output-dir', work, '--work-dir', work,
                '--result', result_path, '--author-key', args.author_key, '--author-profile', args.author_profile,
                '--platform-config', args.platform_config, '--activation-mode', args.activation_mode,
                '--enhancement-id', metadata['enhancementId'], '--apksigner', apksigner, '--aapt', aapt])
            aep_result = load_json(result_path)
            aep = work / aep_result['file']
            if aep.name != package_name or not aep_result.get('payloadVerified') or not aep_result.get('apkSignatureVerified'):
                raise ValueError('发行包结果与本次构建不一致')
            run_logged(work, 'aep-check', [sys.executable, SCRIPTS / 'aep.py', 'verify', aep,
                                         '--mode', 'structure', '--work-dir', work])
            record['aep'] = aep_result
            record['checks'] += ['aepCreateSelfCheck', 'aepStructure']
            record_path.write_text(json.dumps(record, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
            generated = (signed, record_path, aep, result_path)
            copied = []
            try:
                for source in generated:
                    destination = args.output_dir / source.name
                    with destination.open('xb') as output, source.open('rb') as incoming:
                        shutil.copyfileobj(incoming, output)
                    copied.append(destination)
            except Exception:
                for file in copied:
                    file.unlink(missing_ok=True)
                raise
            log_dir = args.work_dir / (args.build_id + '-logs')
            log_dir.mkdir()
            for file in work.glob('*.log'):
                shutil.copy2(file, log_dir / file.name)
            succeeded = True
            print(json.dumps({'apk': str((args.output_dir / signed.name).resolve()),
                              'aep': str((args.output_dir / aep.name).resolve()),
                              'record': str((args.output_dir / record_path.name).resolve()),
                              'activationMode': args.activation_mode,
                              'enhancementId': metadata['enhancementId'],
                              'logs': str(log_dir.resolve()), 'runtimeVerified': False}, ensure_ascii=False, indent=2))
        except Exception:
            print(f'构建未完成，工作副本和日志保留在 {work}', file=sys.stderr)
            raise
        finally:
            write_json(work / 'cleanup-retained.json', {
                'at': datetime.now().astimezone().isoformat(timespec='milliseconds'),
                'cleanup': 'retained', 'buildSucceeded': succeeded,
                'reason': '构建与清理分离；默认保留本次工作副本，未执行或重试批量删除'})
            if args.producer_receipt:
                if producer is None:
                    from producer_outputs import finish
                else:
                    finish = producer.finish
                finish(args, work, succeeded)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ('decoded', 'original-apk', 'metadata', 'apktool-jar'):
        parser.add_argument('--' + name, type=Path, required=True)
    parser.add_argument('--build-id', required=True)
    parser.add_argument('--target', required=True)
    parser.add_argument('--activation-mode', choices=('none', 'vin'), required=True)
    parser.add_argument('--runtime-entry', action='append', required=True)
    parser.add_argument('--build-time', default=datetime.now(timezone(timedelta(hours=8))).strftime('%Y-%m-%d %H:%M:%S'))
    parser.add_argument('--smali-dir', default='smali')
    parser.add_argument('--abi', choices=('arm64-v8a',), action='append')
    parser.add_argument('--output-dir', type=Path, default=ROOT / 'out')
    parser.add_argument('--work-dir', type=Path, default=ROOT / '.work')
    parser.add_argument('--sign-work-dir', type=Path)
    parser.add_argument('--producer-receipt', type=Path)
    parser.add_argument('--producer-contract-sha256')
    parser.add_argument('--resource-preservation-contract', type=Path)
    parser.add_argument('--resource-preservation-contract-sha256')
    parser.add_argument('--framework-source', type=Path)
    parser.add_argument('--framework-sha256')
    parser.add_argument('--author-key', type=Path, default=LOCAL / 'author-private.pem')
    parser.add_argument('--author-profile', type=Path, default=LOCAL / 'author-profile.json')
    parser.add_argument('--existing-keystore', type=Path, help='Use this existing keystore without creating a new one')
    parser.add_argument('--platform-config', type=Path, default=ASSETS / 'platform-config.json')
    parser.add_argument('--enhancement-id')
    for name in ('java', 'javac', 'apksigner', 'aapt', 'zipalign'):
        parser.add_argument('--' + name, type=Path)
    args = parser.parse_args()
    if args.existing_keystore and (not args.existing_keystore.is_absolute() or
            not args.existing_keystore.is_file() or args.existing_keystore.resolve() != args.existing_keystore):
        parser.error('--existing-keystore must be an existing absolute regular file')
    for name in ('decoded', 'original_apk', 'metadata', 'apktool_jar', 'output_dir', 'work_dir', 'author_key', 'author_profile', 'platform_config'):
        setattr(args, name, getattr(args, name).expanduser().resolve())
    try:
        build(args)
    except (ValueError, OSError, subprocess.SubprocessError, struct.error, KeyError, ET.ParseError) as error:
        raise SystemExit(str(error))


if __name__ == '__main__':
    main()
