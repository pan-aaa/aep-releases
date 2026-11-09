"""Receive exact reviewed soda source files; preserve the V211 baseline and artifacts."""
from pathlib import Path
import argparse
import datetime
import difflib
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CANDIDATE = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/lyrics/soda-card-repair-20261108'
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def read(path):
    return json.loads(path.read_text(encoding='utf-8'))

def require(ok, message):
    if not ok:
        raise RuntimeError(message)

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--apply', action='store_true')
args = parser.parse_args()
receipt_path = HERE / 'SODA-INTEGRATION.json'
require(not receipt_path.exists(), 'Preserve previous integration receipt')
freeze_path = ROOT / 'patches/diagnostics-next-20261108/FREEZE.json'
require(sha(freeze_path) == '92c6c8a7efc1449314f677a507cd80ca0b097a59364b218987583642ec4545a1', 'V211 freeze changed')
before = inventory()
require(before == read(freeze_path)['inputs'], 'Production no longer equals the V211 input set')
manifest_path = CANDIDATE / 'DELIVERY-MANIFEST.json'
manifest = read(manifest_path)
final = read(CANDIDATE / 'FINAL-CHECK.json')
require(final['status'] == 'passed' and sha(manifest_path) == final['manifestSha256'], 'Candidate seal not complete')
for row in manifest['artifacts']:
    path = (CANDIDATE / row['path']).resolve()
    require(path.is_relative_to(CANDIDATE.resolve()), 'Candidate path escapes scope')
    require(path.stat().st_size == row.get('bytes', row.get('size')) and sha(path) == row['sha256'], 'Candidate artifact changed: ' + row['path'])
for row in read(CANDIDATE / 'INPUTS.json'):
    require(sha(ROOT / row['path']) == row['sha256'], 'Current production source differs: ' + row['path'])
report = read(CANDIDATE / 'verification/report.json')
require(report['status'] == 'passed' and report['inputsUnchanged'], 'Candidate verification failed')
require(all(item['exitCode'] == 0 for item in report['commands']), 'Candidate command failed')
sources = {}
for name in manifest['candidateFiles']:
    target = 'target/' + name if name.startswith('java/') else name
    require(target.startswith(('target/java/', 'scripts/')), 'Unsupported candidate source')
    sources[target] = (CANDIDATE / name).read_bytes()
require(len(sources) == 5, 'Expected four Java sources and one exporter')
plan_path = ROOT / 'metadata/release-plan.json'
plan = read(plan_path)
require(plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.11', 'Unexpected release plan')
plan['reviewed'] = False
newline = '\r\n' if b'\r\n' in plan_path.read_bytes() else '\n'
sources['metadata/release-plan.json'] = (json.dumps(plan, ensure_ascii=False, indent=2) + '\n').replace('\n', newline).encode('utf-8')
print(json.dumps({'preflight': 'passed', 'candidateArtifacts': len(manifest['artifacts']), 'sourceWrites': len(sources), 'apply': args.apply}))
if not args.apply:
    raise SystemExit(0)

snapshots = set(sources)
generation = read(ROOT / read(plan_path)['featureGeneration']['report'])
snapshots.update(item['path'] for item in generation['generated'])
require(not (HERE / 'before-production').exists(), 'Preserve previous production snapshot')
for relative in sorted(snapshots):
    path = ROOT / relative
    destination = HERE / 'before-production' / relative
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_bytes(path.read_bytes())
require(inventory() == before, 'Production drifted during preflight')
rows = []
for relative, data in sources.items():
    path = ROOT / relative
    old = path.read_bytes()
    path.write_bytes(data)
    diff = ''.join(difflib.unified_diff(old.decode('utf-8').splitlines(True), data.decode('utf-8').splitlines(True), fromfile=relative + ':V211', tofile=relative + ':candidate'))
    diff_path = HERE / 'source-diffs' / (Path(relative).name + '.diff')
    diff_path.parent.mkdir(parents=True, exist_ok=True)
    diff_path.write_bytes(diff.encode('utf-8'))
    rows.append({'path': relative, 'beforeSha256': before[relative], 'afterSha256': sha(path)})
receipt = {'at': datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
           'status': 'sources_received_generation_pending', 'inputsBefore': before, 'writes': rows,
           'candidateManifestSha256': sha(manifest_path), 'v211FreezeSha256': sha(freeze_path),
           'hostMethods': [], 'runtimeVerified': False, 'fullBuildStarted': False}
receipt_path.write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'received': len(rows), 'generatedClassesSnapshotted': len(generation['generated']), 'releaseApproved': False}))
