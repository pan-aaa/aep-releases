"""Frozen offline package readback. Structural evidence only; no unit/device tests."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import zipfile

ROOT = Path(__file__).resolve().parents[1]
JAVA = Path('C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin/java.exe')
AAPT = Path('C:/Users/W/AppData/Local/Android/Sdk/build-tools/36.1.0/aapt.exe')


def sha(path):
    with Path(path).open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest().upper()


def save(path, value):
    Path(path).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def verify_outputs(raw, output):
    # AAPT preserves XML node source-line metadata from its input XML, not the original APK.
    # Remove only that E-node suffix; every element, attribute, value and order still must match.
    pattern = rb'(?m)^( *E: [^\r\n]+?) \(line=\d+\)(?=\r?$)'
    manifests, counts = [], []
    for label in ['original', 'unsigned']:
        data = (raw / (label + '-manifest.stdout.raw.log')).read_bytes()
        normalized, count = re.subn(pattern, rb'\1', data)
        (output / (label + '-manifest.normalized.raw.log')).write_bytes(normalized)
        manifests.append(normalized)
        counts.append(count)
    if not counts[0] or counts[0] != counts[1] or manifests[0] != manifests[1]:
        raise RuntimeError('compiled Manifest semantics differ')
    for name, view in [('sr-layout', b'com.hozonauto.multiwindow.fresh.SrNaming$NamingButton'),
                       ('music-layout', b'com.hozonauto.multiwindow.fresh.MusicDirectory$ManageButton')]:
        # AAPT prints the parsed and Raw values on the same logical attribute line.
        attribute = b'A: class="' + view + b'" (Raw: "' + view + b'")'
        lines = (raw / ('unsigned-' + name + '.stdout.raw.log')).read_bytes().splitlines()
        if sum(line.strip() == attribute for line in lines) != 1:
            raise RuntimeError('compiled layout entry missing: ' + name)
    generated = ROOT / '.work/implementation-20261208-r7-dex/generated'
    expected = {p.relative_to(generated).as_posix(): sha(p) for p in generated.rglob('*.smali')}
    actual = {p.relative_to(raw / 'normalized').as_posix(): sha(p) for p in (raw / 'normalized').rglob('*.smali')}
    save(output / 'normalized-family.json', {'expected': expected, 'actual': actual, 'equal': expected == actual})
    if len(expected) != 34 or expected != actual:
        raise RuntimeError('normalized full generated family differs')
    return {'completeNormalizedFamily': 34, 'manifestSemanticallyIdentical': True,
            'ignoredXmlSourceLineNumbers': counts, 'compiledViews': True}


def prepare(batch, apk):
    if batch.exists():
        raise RuntimeError('readback output collision')
    batch.mkdir()
    (batch / 'tmp').mkdir()
    original = ROOT / 'input/com.hozonauto.multiwindow-3.08.26.1810.f333e2a.P-30826.apk'
    jar = ROOT / '.tools/apktool_2.12.1.jar'
    inspect = ROOT / '.work/implementation-20261208-r7-inspect/classes'
    adapter = ROOT / '.work/implementation-20261208-r7-dex/adapter'
    generated = ROOT / '.work/implementation-20261208-r7-dex/dex/classes.dex'
    commands = [{'name': 'class-closure', 'argv': [str(JAVA), '-cp', str(inspect) + ';' + str(jar),
        'InspectApk', str(original), str(apk), str(generated)]}]
    for label, path in [('original', original), ('unsigned', apk)]:
        for kind, tail in [('manifest', ['AndroidManifest.xml']), ('sr-layout', ['res/layout/activity_main.xml']),
                           ('music-layout', ['res/layout/dock_card_media_play_panel.xml'])]:
            commands.append({'name': label + '-' + kind, 'argv': [str(AAPT), 'dump', 'xmltree', str(path)] + tail})
        commands.append({'name': label + '-badging', 'argv': [str(AAPT), 'dump', 'badging', str(path)]})
    commands.append({'name': 'normalized-family', 'argv': [str(JAVA), '-cp', str(adapter) + ';' + str(jar),
        'OfflineDex', str(batch / 'classes4.dex'), str(batch / 'normalized')]})
    files = [Path(__file__), Path(sys.executable), JAVA, AAPT, jar, original, apk, generated,
             ROOT / 'scripts/InspectApk.java', ROOT / 'scripts/OfflineDex.java']
    files += list(inspect.rglob('*.class')) + list(adapter.rglob('*.class'))
    files += list((ROOT / '.work/implementation-20261208-r7-dex/generated').rglob('*.smali'))
    save(batch / 'freeze.json', {'commands': commands, 'pins': {str(p): sha(p) for p in files},
        'apk': str(apk), 'cwd': str(ROOT), 'lock': str(batch / 'readback.lock'),
        'environment': {key: str(batch / 'tmp') for key in ['TEMP', 'TMP', 'TMPDIR']}})


def run(batch):
    freeze = json.loads((batch / 'freeze.json').read_text(encoding='utf-8'))
    for path, digest in freeze['pins'].items():
        if sha(path) != digest:
            raise RuntimeError('readback pin changed: ' + path)
    env = dict(os.environ, **freeze['environment'])
    for value in freeze['environment'].values():
        probe = Path(value) / 'writable-probe'
        probe.write_bytes(b'probe')
        if probe.read_bytes() != b'probe':
            raise RuntimeError('temp probe failed')
        probe.unlink()
    handle = os.open(freeze['lock'], os.O_EXCL | os.O_CREAT | os.O_WRONLY)
    result = {'driverExit': 1, 'commands': [], 'lockReleased': False, 'behavioralVerification': False}
    try:
        with zipfile.ZipFile(freeze['apk']) as archive:
            names = archive.namelist()
            if len(names) != len(set(names)):
                raise RuntimeError('duplicate ZIP entries')
            signatures = [name for name in names if name.upper().startswith('META-INF/')
                          and name.upper().endswith(('.RSA', '.DSA', '.EC', '.SF'))]
            if signatures:
                raise RuntimeError('unexpected signing entries')
            (batch / 'classes4.dex').write_bytes(archive.read('classes4.dex'))
            result['zipEntries'] = len(names)
            result['v1SignatureEntries'] = signatures
        # APK Signing Block, if present, ends immediately before the ZIP central directory.
        with open(freeze['apk'], 'rb') as stream:
            with zipfile.ZipFile(freeze['apk']) as archive:
                start = archive.start_dir
            stream.seek(max(0, start - 16))
            if stream.read(16) == b'APK Sig Block 42':
                raise RuntimeError('unexpected APK signing block')
        for command in freeze['commands']:
            name, argv = command['name'], command['argv']
            probe = subprocess.run([sys.executable, '-c', 'import sys,json;print(json.dumps(sys.argv[1:]))'] + argv,
                cwd=freeze['cwd'], env=env, capture_output=True)
            (batch / (name + '.probe.raw.log')).write_bytes(probe.stdout + probe.stderr)
            if probe.returncode or json.loads(probe.stdout) != argv:
                raise RuntimeError('argv probe mismatch')
            with (batch / (name + '.stdout.raw.log')).open('wb') as out, (batch / (name + '.stderr.raw.log')).open('wb') as err:
                child = subprocess.run(argv, cwd=freeze['cwd'], env=env, stdout=out, stderr=err)
            result['commands'].append({'name': name, 'argv': argv, 'probeExit': probe.returncode, 'nativeExit': child.returncode})
            save(batch / 'result.json', result)
            if child.returncode:
                raise RuntimeError('readback command failed: ' + name)
        result.update(verify_outputs(batch, batch))
        result.update(driverExit=0, apkSha256=sha(freeze['apk']), signingBlockPresent=False)
    finally:
        os.close(handle)
        Path(freeze['lock']).unlink()
        result['lockReleased'] = True
        save(batch / 'result.json', result)
    print(json.dumps({key: value for key, value in result.items() if key != 'commands'}))


def recover(batch, prior):
    if batch.exists() or not prior.is_relative_to(ROOT / '.work'):
        raise RuntimeError('recovery boundary/collision')
    old_freeze = json.loads((prior / 'freeze.json').read_text(encoding='utf-8'))
    old_result = json.loads((prior / 'result.json').read_text(encoding='utf-8'))
    if len(old_result['commands']) != 10 or len(old_freeze['commands']) != 10:
        raise RuntimeError('incomplete successful native readback')
    for command, receipt in zip(old_freeze['commands'], old_result['commands']):
        if command != {key: receipt[key] for key in ['name', 'argv']} or receipt['nativeExit'] or receipt['probeExit']:
            raise RuntimeError('cannot reuse failed/different native command')
    pins = {}
    for path, digest in old_freeze['pins'].items():
        # Preserve and verify actual old driver bytes; recovery has a new explicitly pinned driver.
        source = prior / 'frozen-verify_unsigned.py' if Path(path) == Path(__file__) else Path(path)
        if sha(source) != digest:
            raise RuntimeError('prior readback pin mismatch: ' + path)
        pins[str(source)] = digest
    files = [Path(__file__), prior / 'freeze.json', prior / 'result.json']
    files += list(prior.glob('*.raw.log')) + list((prior / 'normalized').rglob('*.smali'))
    pins.update({str(p): sha(p) for p in files})
    batch.mkdir()
    save(batch / 'freeze.json', {'prior': str(prior), 'pins': pins, 'nativeCommandsRerun': [],
        'correction': 'ignore only element source-line suffix in AAPT XML dump', 'signed': False})
    result = {'driverExit': 1, 'priorDriverExit': old_result['driverExit'], 'reusedNativeCommands': 10,
              'nativeCommandsRerun': [], 'behavioralVerification': False}
    lock = batch / 'readback.lock'
    handle = os.open(lock, os.O_EXCL | os.O_CREAT | os.O_WRONLY)
    try:
        result.update(verify_outputs(prior, batch))
        # Detect evidence mutation while finalizing; no successful native command is rerun.
        if any(sha(path) != digest for path, digest in pins.items()):
            raise RuntimeError('recovery evidence changed')
        result.update(driverExit=0, apkSha256=sha(old_freeze['apk']),
                      v1SignatureEntries=old_result['v1SignatureEntries'], signingBlockPresent=False)
    finally:
        os.close(handle)
        lock.unlink()
        result['lockReleased'] = True
        save(batch / 'result.json', result)
    print(json.dumps(result))


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('mode', choices=['prepare', 'run', 'recover'])
    parser.add_argument('--work-dir', required=True)
    parser.add_argument('--apk')
    parser.add_argument('--prior')
    args = parser.parse_args()
    batch = Path(args.work_dir).resolve()
    if not batch.is_relative_to(ROOT / '.work'):
        raise RuntimeError('readback outside task staging')
    if args.mode == 'prepare':
        prepare(batch, Path(args.apk).resolve())
    elif args.mode == 'run':
        run(batch)
    else:
        recover(batch, Path(args.prior).resolve())
