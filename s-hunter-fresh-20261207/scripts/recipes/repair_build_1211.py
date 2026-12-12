import argparse
from datetime import datetime, timedelta, timezone
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
WORK = Path(__file__).resolve().parent
PYTHON = Path('C:/Users/W/scoop/apps/python/3.11.9/python.exe')
ENTRY = ROOT / 'scripts/local_feature_build.py'


def sha(path):
    with Path(path).open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest().upper()


def save(path, value):
    Path(path).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def step(name, args):
    receipt = WORK / (name + '.json')
    if receipt.exists():
        raise RuntimeError('receipt collision: ' + name)
    env = os.environ.copy()
    env['JAVA_TOOL_OPTIONS'] = '-Dfile.encoding=UTF-8'
    argv = [str(PYTHON), str(ENTRY)] + args
    probe = subprocess.run([str(PYTHON), '-c', 'import sys,json;print(json.dumps(sys.argv[1:]))'] + argv,
                           cwd=ROOT, env=env, capture_output=True)
    (WORK / (name + '.probe.stdout')).write_bytes(probe.stdout)
    (WORK / (name + '.probe.stderr')).write_bytes(probe.stderr)
    if probe.returncode or json.loads(probe.stdout) != argv:
        raise RuntimeError('argv mismatch')
    with (WORK / (name + '.stdout')).open('wb') as stdout, (WORK / (name + '.stderr')).open('wb') as stderr:
        child = subprocess.run(argv, cwd=ROOT, env=env, stdout=stdout, stderr=stderr)
    save(receipt, {'argv': argv, 'probeExit': probe.returncode, 'childExit': child.returncode})
    print(name, child.returncode, flush=True)
    if child.returncode:
        raise RuntimeError(name + ' failed; preserved raw logs')


def compile_sources(final=False, compat=False):
    suffix = '-r4' if compat else '-r3' if final else '-r2' if (WORK / 'generated-before.json').exists() else ''
    generated = ROOT / 'target/decoded/smali_classes4/com/hozonauto/multiwindow/fresh'
    before = WORK / ('generated-before' + suffix + '.json')
    if before.exists():
        raise RuntimeError('compile batch already started')
    save(before, {str(path.relative_to(ROOT)): sha(path) for path in generated.glob('*.smali')})
    sources = list((ROOT / 'src/java').rglob('*.java'))
    sources += [ROOT / 'target/decoded/res/layout/activity_main.xml', ROOT / 'target/decoded/res/layout/include_bottom_icon.xml']
    save(WORK / ('product-inputs' + suffix + '.json'), {str(path.relative_to(ROOT)): sha(path) for path in sources})
    java = WORK / ('java' + suffix)
    dex = WORK / ('dex' + suffix)
    step('java-prepare' + suffix, ['prepare-java', '--work-dir', str(java)])
    step('java-run' + suffix, ['run', '--work-dir', str(java)])
    step('dex-prepare' + suffix, ['prepare-dex', '--work-dir', str(dex), '--prior', str(java),
                         '--generated-prior', str(before)])
    step('dex-run' + suffix, ['run', '--work-dir', str(dex)])


def package(compat=False):
    prior = ROOT / '.work/music-card-1210/route-a-package-r1/route_a_package.py'
    text = prior.read_text(encoding='utf-8').split('\nparser = argparse.ArgumentParser()')[0]
    replacements = {
        'from datetime import datetime': 'from datetime import datetime, timedelta, timezone\nfrom concurrent.futures import ThreadPoolExecutor',
        'route-a-package-r1': 'route-a-package-r3',
        'out/1.0.0/sr-route-a-test': 'out/1.0.0/sr-route-a-r2-test',
        'WORK.parent / "route-a-r1/java-r3/result.json"': 'ROOT / ".work/vehicle-fix-1211-r2/java-r3/result.json"',
        'WORK.parent / "route-a-r1/dex-r2/result.json"': 'ROOT / ".work/vehicle-fix-1211-r2/dex-r3/result.json"',
        'Route-A-r1-test': 'Route-A-r2-test',
        's-hunter-route-a-r1-': 's-hunter-route-a-r2-',
        'Route A trial: uses the existing OEM media chain only; no Media3 or Guava control path. For this parked-vehicle test build, not a production acceptance claim.': 'Route A r2 trial: OEM source switching plus Android Framework Browser/Session third-party connection; no Media3 or Guava dependency. SR and fault-page buttons repaired. Vehicle verification pending.',
        'datetime.now().astimezone()': 'datetime.now(timezone(timedelta(hours=8)))',
        'env.update(freeze["environment"])': 'env.update(freeze["environment"])\n    env["JAVA_TOOL_OPTIONS"] = "-Dfile.encoding=UTF-8"',
        '"javaClasses": 57': '"javaClasses": len(json.loads((ROOT / ".work/vehicle-fix-1211-r2/java-r3/result.json").read_text())["outputs"])',
        '"dexGeneratedFiles": 57': '"dexGeneratedFiles": len(json.loads((ROOT / ".work/vehicle-fix-1211-r2/dex-r3/result.json").read_text())["outputs"])',
    }
    for old, new in replacements.items():
        if old not in text:
            raise RuntimeError('template anchor missing: ' + old)
        text = text.replace(old, new)
    if compat:
        text = text.replace('route-a-package-r3', 'route-a-package-r4')
        text = text.replace('vehicle-fix-1211-r2/java-r3', 'vehicle-fix-1211-r2/java-r4')
        text = text.replace('vehicle-fix-1211-r2/dex-r3', 'vehicle-fix-1211-r2/dex-r4')
        text = text.replace('sr-route-a-r2-test', 'sr-route-a-r2.1-test')
        text = text.replace('Route-A-r2-test', 'Route-A-r2.1-test')
        text = text.replace('s-hunter-route-a-r2-', 's-hunter-route-a-r2.1-')
    anchor = '    argv = freeze["argv"]\n'
    replacement = '''    now = datetime.now(timezone(timedelta(hours=8)))
    freeze["buildId"] = "s-hunter-route-a-r2-" + now.strftime("%Y%m%d-%H%M%S")
    freeze["buildTime"] = now.strftime("%Y-%m-%d %H:%M:%S")
    freeze["productionEntryStartedAtBeijing"] = now.isoformat()
    argv = freeze["argv"]
    argv[argv.index("--build-id") + 1] = freeze["buildId"]
    argv[argv.index("--build-time") + 1] = freeze["buildTime"]
    write_json(freeze_path, freeze)
'''
    if text.count(anchor) != 1:
        raise RuntimeError('timestamp anchor mismatch')
    text = text.replace(anchor, replacement)
    if compat:
        text = text.replace('s-hunter-route-a-r2-', 's-hunter-route-a-r2.1-')
    tree_anchor = '    return {p.relative_to(path).as_posix(): digest(p) for p in sorted(path.rglob("*")) if p.is_file()}'
    tree_replacement = '''    files = sorted(Path(directory) / name for directory, folders, names in os.walk(path) for name in names)
    with ThreadPoolExecutor(max_workers=4) as pool:
        hashes = list(pool.map(digest, files))
    return {file.relative_to(path).as_posix(): value for file, value in zip(files, hashes)}'''
    if text.count(tree_anchor) != 1:
        raise RuntimeError('tree hashing anchor mismatch')
    text = text.replace(tree_anchor, tree_replacement)
    scope = {'__file__': str(prior), '__name__': 'route_a_reused_entry'}
    exec(compile(text, str(prior), 'exec'), scope)
    package_work = scope['WORK']
    package_work.mkdir(exist_ok=False)
    save(package_work / 'entry-derivation.json', {'template': str(prior), 'templateSha256': sha(prior),
         'driver': str(Path(__file__)), 'driverSha256': sha(__file__),
         'derivedCodeSha256': hashlib.sha256(text.encode()).hexdigest(),
         'changes': list(replacements), 'timestamp': 'Asia/Shanghai at production invocation',
         'hashing': 'same complete relative-path/SHA map, os.walk and four independent file readers',
         'route': 'A: OEM sources plus Framework Browser/Session; vehicle compatibility pending'})
    scope['prepare']()
    return scope['run']()


parser = argparse.ArgumentParser()
parser.add_argument('mode', choices=['compile', 'compile-final', 'compile-compat', 'package', 'package-compat'])
args = parser.parse_args()
if args.mode in ['compile', 'compile-final', 'compile-compat']:
    compile_sources(args.mode == 'compile-final', args.mode == 'compile-compat')
else:
    sys.exit(package(args.mode == 'package-compat'))
