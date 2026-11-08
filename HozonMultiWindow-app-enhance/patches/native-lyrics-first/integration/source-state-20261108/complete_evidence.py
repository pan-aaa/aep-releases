"""Bind selected method evidence to APK DEX and inventory direct datasource calls."""
from pathlib import Path
import hashlib
import json
import os
import re
import subprocess
import zipfile
from inspect_sources import ROOT, PROJECT, INPUT, PLAYER, EXPECTED_APK, digest, require

SELECTION = {
    'com/netease/cloudmusic/media/audioplayer/NCMAudioPlayer': r'^(setDataSource|setPreloadDataSource|setContentWithSourceCustom|prepareAsync|seekTo|getCurrentPosition|getAudioPlayerState|getDataSource|getPlayedTime|getPlayedTimeWithSpeed|reset|release)\(',
    'com/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer': r'^(onAudioPlayerNativeEvent|_getCurrentPosition|_getPlayState|_setDataSource|_setContentWithSourceCustom|_seekTo|getPlayState)\(',
    'com/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$1': r'^onAudioPlayerEvent\(',
    'com/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler': r'^handleMessageInner\(',
    'wi/j0': r'^(h0|s0|t0|e0|p0|N|V|d0|j|reset)\(',
    'wi/j0$b': r'^(onPrepared|onSeekComplete|onTrackChanged|onPlaybackStatusChanged)\(',
    'wi/j0$b$a': r'^(<init>|run)\(',
    'wi/w': r'^(I|Q|X|c0|b0|G|T|q|seekTo|getCurrentStreamPosition|g0|z|n0|reset)\(',
    'wi/w$b': r'^(a|c|e|i)\(',
    'af/d': r'^(a|c|e|i)\(',
    'hf/a$b': r'^(onPrepared|onSeekComplete|onTrackChanged|onPlaybackStatusChanged)\(',
}


def main():
    receipt = ROOT / 'evidence-report.json'
    attempt = 1
    while receipt.exists():
        attempt += 1
        receipt = ROOT / ('evidence-report-%02d.json' % attempt)
    old = json.loads((ROOT / 'extraction-report.json').read_text(encoding='utf-8'))
    require(old['status'] == 'passed', 'Initial extraction')
    tools = {k: Path(v['path']) for k, v in old['tools'].items()}
    for key, path in tools.items():
        require(digest(path) == old['tools'][key]['sha256'], 'Tool changed: ' + key)
    work = Path(old['work'])
    env = os.environ.copy()
    for key in ['JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH']:
        env.pop(key, None)
    env['JAVA_TOOL_OPTIONS'] = '-Dfile.encoding=UTF-8 -XX:-UsePerfData -Duser.home=' + str(work / 'user-home')
    report = {'status': 'failed', 'apkSha256': EXPECTED_APK, 'work': str(work), 'commands': [], 'methods': [],
              'applicationExecuted': False, 'unitTestsRun': False, 'deviceAccess': False,
              'inputs': {str(p): digest(p) for p in [Path(__file__), ROOT / 'FindPlaybackCalls.java', INPUT / 'InspectExactDex.java']}}
    evidence = ROOT / 'evidence'
    evidence.mkdir(exist_ok=True)

    def run(label, args):
        argv = list(map(str, args))
        result = subprocess.run(argv, cwd=work, env=env, capture_output=True)
        for suffix, data in [('stdout', result.stdout), ('stderr', result.stderr)]:
            (work / 'logs' / ('evidence-%02d-' % attempt + label + '.' + suffix + '.txt')).write_bytes(data)
        report['commands'].append({'label': label, 'argv': argv, 'exitCode': result.returncode,
                                   'stdout': result.stdout.decode('utf-8', errors='replace').strip()})
        require(result.returncode == 0, label + ' failed')

    try:
        require(digest(PLAYER / 'base.apk') == EXPECTED_APK, 'APK changed')
        run('compile-calls-inventory', [tools['javac'], '-encoding', 'UTF-8', '-cp', tools['apktool'], '-d', work / 'driver', ROOT / 'FindPlaybackCalls.java'])
        cp = os.pathsep.join(map(str, [tools['apktool'], work / 'driver']))
        with zipfile.ZipFile(PLAYER / 'base.apk') as apk:
            for name in ['classes.dex', 'classes2.dex', 'classes3.dex']:
                source = PLAYER / name
                require(hashlib.sha256(apk.read(name)).hexdigest() == digest(source), 'APK DEX mismatch: ' + name)
                report['inputs'][str(source)] = digest(source)
                run('calls-' + source.stem, [tools['java'], '-cp', cp, 'FindPlaybackCalls', source, evidence / (source.stem + '-calls.tsv')])
        pattern = '^L(' + '|'.join(re.escape(name) for name in SELECTION) + ');$'
        run('extract-seam-classes', [tools['java'], '-cp', cp, 'InspectExactDex', PLAYER / 'classes2.dex', work / 'seam-smali', pattern])
        for owner, method_pattern in SELECTION.items():
            source = work / 'seam-smali' / (owner + '.smali')
            raw = source.read_bytes()
            source_hash = digest(source)
            originals = [PLAYER / prefix / 'classes2' / (owner + '.smali') for prefix in ['native-position-smali', 'observer-smali', 'bridge-abi-smali']]
            matches = [p for p in originals if p.exists()]
            for original in matches:
                require(original.read_bytes() == raw, 'Existing source differs from fresh APK extraction: ' + str(original))
                report['inputs'][str(original)] = digest(original)
            require(matches or owner == 'af/d', 'Unbound original source: ' + owner)
            for match in re.finditer(rb'^\.method[^\r\n]*\r?\n.*?^\.end method[^\r\n]*(?:\r?\n|$)', raw, re.M | re.S):
                block = match.group()
                signature = block.splitlines()[0].decode('utf-8').split()[-1]
                if not re.search(method_pattern, signature):
                    continue
                number = len(report['methods']) + 1
                target = evidence / ('method-%02d.smali' % number)
                target.write_bytes(block)
                report['methods'].append({'id': 'M%02d' % number, 'owner': 'L' + owner + ';', 'signature': signature,
                    'source': str(matches[0] if matches else source), 'sourceSha256': source_hash,
                    'sourceLine': raw[:match.start()].count(b'\n') + 1, 'excerpt': target.relative_to(ROOT).as_posix(),
                    'sha256': digest(target), 'freshApkDexMatched': True})
        require(all(digest(Path(p)) == value for p, value in report['inputs'].items()), 'Inputs changed')
        report['outputs'] = {p.relative_to(ROOT).as_posix(): digest(p) for p in sorted(evidence.iterdir()) if p.is_file()}
        report['status'] = 'passed'
    except Exception as error:
        report['error'] = str(error)
        raise
    finally:
        receipt.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
        print(json.dumps({'status': report['status'], 'methods': len(report['methods']), 'report': str(receipt)}))


if __name__ == '__main__':
    main()
