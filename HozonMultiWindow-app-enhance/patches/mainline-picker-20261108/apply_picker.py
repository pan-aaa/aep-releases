"""Apply the reviewed picker source/method delta after same-artifact release verification."""
from pathlib import Path
import argparse
import hashlib
import json
import os
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, sha, require, located, method_delta, outside_methods
from snapshot_log_methods import parse_methods
from reverify_release import validate

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--verified-audit', required=True)
parser.add_argument('--apply', action='store_true')
args = parser.parse_args()
require(args.apply, 'This command writes production; --apply is required after release owner completes and coordinator thaws')
audit = located(args.verified_audit)
require(audit.parent == ROOT / '.work' and audit.name.startswith('reverify-'), 'Expected same-artifact reverify audit')
entry, final = read_json(audit / 'entry-result.json'), read_json(audit / 'final-verification.json')
require(entry['exitCode'] == 0 and entry['finalVerificationExitCode'] == 0 and entry['postFreezeError'] is None,
        'Full same-artifact verification has not passed')
require(entry['buildId'] == 'multiwindow-05.33.33-20261108-154055052' and entry['newBuildStarted'] is False,
        'Wrong prior artifact')
require(final['exitCode'] == 0 and final['sha256'] == '031058233bef1979f1464cce3d05a3d1798d209c50ace45b6b05a220e907159e'
        and sha(Path(final['finalApk'])) == final['sha256'], 'Verified baseline artifact changed')
freeze = ROOT / 'patches/verify-switch-20261108/VERIFICATION-FREEZE.json'
_, frozen, _, _ = validate(ROOT / '.work/release-20261108T154033959', freeze, 'metadata/release-plan.json')
preflight_path = HERE / 'preflight.json'
preflight = read_json(preflight_path)
require(preflight['status'] == 'ready_for_method_merge_after_release_thaw', 'Missing merge preflight')
prepared = {}
for item in preflight['sources']:
    path, candidate = located(item['path']), Path(item['candidate'])
    require((sha(path) if path.exists() else None) == item['beforeSha256'], 'Source before image changed')
    require(sha(candidate) == item['afterSha256'], 'Candidate source changed')
    prepared[path] = candidate.read_bytes()
hosts = {}
for item in preflight['methods']:
    path = ROOT / 'target/decoded' / item['path']
    require(sha(path) == item['fileSha256'], 'Host changed since preflight')
    owner, methods = parse_methods(path.read_bytes())
    require(owner == item['owner'] and methods[item['method']]['sha256'] == item['beforeMethodSha256'], 'Method changed')
    old = methods[item['method']]['text']
    replacement = Path(item['after']).read_text(encoding='utf-8').rstrip('\n')
    require(hashlib.sha256(replacement.encode()).hexdigest() == item['afterLfSha256'], 'Candidate method changed')
    # Keep this host's original line endings; replace only the selected full method.
    newline = '\r\n' if '\r\n' in old else '\n'
    new = replacement.replace('\n', newline) + (newline if old.endswith('\n') else '')
    body = prepared.get(path, path.read_bytes()).decode('utf-8')
    require(body.count(old) == 1, 'Ambiguous method replacement')
    prepared[path] = body.replace(old, new, 1).encode('utf-8')
    hosts.setdefault(path, set()).add(item['method'])
for path, expected in preflight['preservedJava'].items():
    require(sha(located(path)) == expected, 'Non-picker Java changed')
host_changes = []
for path, methods in hosts.items():
    before, after = path.read_bytes(), prepared[path]
    delta = method_delta(before, after)
    require({m['signature'] for m in delta} == methods and outside_methods(before) == outside_methods(after), 'Method boundary changed')
    host_changes.append({'path': path.relative_to(ROOT / 'target/decoded').as_posix(), 'beforeSha256': sha(path),
                         'afterSha256': hashlib.sha256(after).hexdigest(), 'methods': delta})
config_path = ROOT / 'metadata/feature-generation.json'
config = read_json(config_path)
for item in config['preservedHostClasses']:
    path = located(item['path'])
    require(sha(path) == item['sha256'], 'Preserved OEM input changed')
    if path in hosts:
        item['sha256'] = hashlib.sha256(prepared[path]).hexdigest()
prepared[config_path] = (json.dumps(config, ensure_ascii=False, indent=2) + '\n').encode('utf-8')
require(not (HERE / 'application.json').exists(), 'Application receipt already exists')
backup = HERE / 'before'
require(not backup.exists(), 'Previous application backup exists; inspect instead of retrying blindly')
record = {'status': 'prepared', 'preflightSha256': sha(preflight_path), 'previousAudit': str(audit),
          'previousFinalVerificationSha256': sha(audit / 'final-verification.json'), 'baseFreezeSha256': sha(freeze),
          'hosts': host_changes, 'writes': [], 'runtimeVerified': False, 'unitTestsRun': False}
for path, data in prepared.items():
    relative = path.relative_to(ROOT)
    saved = backup / relative
    saved.parent.mkdir(parents=True, exist_ok=True)
    old_hash = sha(path) if path.exists() else None
    if path.exists():
        saved.write_bytes(path.read_bytes())
    record['writes'].append({'path': relative.as_posix(), 'beforeSha256': old_hash, 'afterSha256': hashlib.sha256(data).hexdigest()})
receipt_path = HERE / 'application.json'
receipt_path.write_text(json.dumps(record, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
for path, data in prepared.items():
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, temporary = tempfile.mkstemp(prefix=path.name + '.', suffix='.tmp', dir=path.parent)
    with os.fdopen(fd, 'wb') as output:
        output.write(data)
    os.replace(temporary, path)
    require(sha(path) == hashlib.sha256(data).hexdigest(), 'Write verification failed')
record['status'] = 'applied_requires_full_regeneration'
receipt_path.write_text(json.dumps(record, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': record['status'], 'files': len(prepared), 'hostMethods': len(preflight['methods']), 'receipt': str(receipt_path)}, ensure_ascii=False))
