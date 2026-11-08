"""Read actual release inputs/DEX; compare the candidate without app execution."""
from pathlib import Path
import hashlib
import json
import os
import subprocess
import sys
import zipfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from release_contract import load_normalizer, load_plan, located, check_feature_generation, canonical_class
from snapshot_log_methods import parse_methods
from aep_runtime import canonical_smali

old_audit = ROOT / '.work/release-20261108T154033959'
work = ROOT / '.work/verify-switch-20261108'
work.mkdir(exist_ok=True)
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
config = json.loads((ROOT / 'metadata/local-tools.json').read_text(encoding='utf-8'))
old_freeze = json.loads((ROOT / 'patches/mainline-lyrics-20261108/FREEZE.json').read_text(encoding='utf-8'))
baseline_path = ROOT / 'metadata/build-baseline.json'
assert sha(baseline_path) == old_freeze['inputs']['metadata/build-baseline.json']
baseline = json.loads(baseline_path.read_text(encoding='utf-8'))
old = load_normalizer(baseline, canonical_smali)
candidate = dict(baseline, normalizedSource=(HERE / 'normalized.py').read_text(encoding='utf-8'))
new = load_normalizer(candidate, canonical_smali)
inv = json.loads((old_audit / 'invocation.json').read_text(encoding='utf-8'))
record = json.loads((ROOT / 'out' / (inv['buildId'] + '.json')).read_text(encoding='utf-8'))
apk = ROOT / 'out' / record['apk']
assert sha(apk) == record['sha256']
dex = old_audit / 'final-extracted/classes3.dex'
with zipfile.ZipFile(apk) as archive:
    assert archive.read('classes3.dex') == dex.read_bytes()
env = os.environ.copy()
for key in ('JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH'):
    env.pop(key, None)
commands = []
def run(name, command):
    result = subprocess.run(list(map(str, command)), cwd=ROOT, env=env, capture_output=True)
    (work / (name + '.stdout.txt')).write_bytes(result.stdout)
    (work / (name + '.stderr.txt')).write_bytes(result.stderr)
    commands.append({'name': name, 'command': list(map(str, command)), 'exitCode': result.returncode})
    assert result.returncode == 0, name
    return result.stdout.decode('utf-8')
run('compile', [Path(config['jdk']) / 'bin/javac.exe', '-J-Dfile.encoding=UTF-8', '-encoding', 'UTF-8', '-cp', ROOT / config['apktoolJar'], '-d', work / 'helper', HERE / 'InspectSwitch.java'])
offsets = run('inspect', [Path(config['jdk']) / 'bin/java.exe', '-Dfile.encoding=UTF-8', '-cp', str(ROOT / config['apktoolJar']) + os.pathsep + str(work / 'helper'), 'InspectSwitch', dex])
source_path = ROOT / 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaManager.smali'
final_path = old_audit / 'final-extracted/classes3/com/hozonauto/netahome/dockcard/media/MediaManager.smali'
signature = 'getSourceName(I)Ljava/lang/String;'
source = parse_methods(source_path.read_bytes())[1][signature]['text']
final = parse_methods(final_path.read_bytes())[1][signature]['text']
assert old(source, signature)[0] != old(final, signature)[0]
assert new(source, signature)[0] == new(final, signature)[0]
assert new(source, signature)[1] == 0 and new(final, signature)[1] == 1
(work / 'source.normalized.txt').write_text(new(source, signature)[0], encoding='utf-8')
(work / 'final.normalized.txt').write_text(new(final, signature)[0], encoding='utf-8')
_, plan, _ = load_plan()
features = check_feature_generation(plan)
dep = json.loads((ROOT / 'metadata/logging-generation-dependencies.json').read_text(encoding='utf-8'))
hosts = json.loads((ROOT / 'patches/logging-hosts/manifest.json').read_text(encoding='utf-8'))
paths = [ROOT / item['path'] for item in dep['generated_smali'] + features['generated']]
paths += [ROOT / 'target/decoded' / item['path'] for item in hosts['files']]
paths += [ROOT / 'target/decoded' / item['path'] for item in plan['allowedChanges'] if item['path'].endswith('.smali')]
paths += [ROOT / 'target/decoded' / p for p in ('smali_classes2/com/hozonauto/commonbase/base/BaseApplication.smali', 'smali_classes2/com/hozonauto/multiwindow/App.smali')]
comparisons, failures = [], []
for path in dict.fromkeys(paths):
    owner, methods = parse_methods(path.read_bytes())
    finals = list((old_audit / 'final-extracted').glob('classes*/' + owner[1:-1] + '.smali'))
    assert len(finals) == 1
    other = parse_methods(finals[0].read_bytes())[1]
    assert methods.keys() == other.keys()
    changes = []
    for sig, method in methods.items():
        left, right = new(method['text'], sig), new(other[sig]['text'], sig)
        if left[0] != right[0]:
            failures.append({'owner': owner, 'method': sig})
        if left[1] or right[1]:
            changes.append({'method': sig, 'sourcePadding': left[1], 'finalPadding': right[1]})
    comparisons.append({'owner': owner, 'methods': len(methods), 'padding': changes,
                        'canonicalClassEqual': canonical_class(path.read_bytes(), new, canonical_smali) == canonical_class(finals[0].read_bytes(), new, canonical_smali)})
report = {'status': 'passed' if not failures and all(x['canonicalClassEqual'] for x in comparisons) else 'failed',
          'unitTestsRun': False, 'commands': commands, 'apk': {'path': str(apk), 'sha256': sha(apk)},
          'originalNormalizerReproducedFailure': True, 'candidateNormalizer': sha(HERE / 'normalized.py'),
          'actualDexOffsets': offsets, 'comparisons': comparisons, 'failures': failures,
          'classes': len(comparisons), 'methods': sum(x['methods'] for x in comparisons),
          'fullFinalVerification': 'pending original build owner; this check uses existing extraction'}
out = work / 'report.json'
out.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': report['status'], 'classes': report['classes'], 'methods': report['methods'], 'failures': failures, 'report': str(out)}, ensure_ascii=False))
assert report['status'] == 'passed'
