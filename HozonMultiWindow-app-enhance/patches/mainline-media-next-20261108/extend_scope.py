"""Preserve the superseded phase and receive the final third-party Java delta exactly."""
from pathlib import Path
import argparse
import hashlib
import json
import shutil
import sys
from datetime import datetime

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SOURCE = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108/third-party-service-followup-20261108'
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, sha, require
from reverify_release import inventory

parser = argparse.ArgumentParser()
parser.add_argument('--apply', action='store_true')
args = parser.parse_args()
require(not (HERE / 'FREEZE.json').exists(), 'Frozen inputs cannot be extended')
delivery = read_json(SOURCE / 'DELIVERY.json')
require(delivery['status'] == 'passed' and delivery['allCompiledInputsMatch']
        and delivery['allLatestProductionBeforesMatch'], 'Candidate delivery incomplete')
report = SOURCE / delivery['compilerReport']
require(sha(report) == delivery['compilerReportSha256'], 'Candidate compiler report changed')
compiled = read_json(report)
require(compiled['status'] == 'passed' and compiled['inputsUnchanged']
        and all(command['exitCode'] == 0 for command in compiled['commands'])
        and not compiled['staticChecks']['errors'] and not compiled['staticChecks']['unresolvedInheritedMembers'],
        'Candidate compile or ABI checks failed')
for path, expected in compiled['inputs'].items():
    require(sha(Path(path)) == expected, 'Compiled candidate input changed: ' + path)
for item in read_json(SOURCE / 'input-manifest.json').values():
    require(sha(Path(item['path'])) == item['sha256'], 'Candidate production base changed: ' + item['path'])
files = []
for item in delivery['changes']:
    relative = 'target/java/' + item['path']
    destination = ROOT / relative
    candidate = SOURCE / item['candidate']
    require(sha(candidate) == item['candidateSha256'], 'Candidate changed: ' + item['path'])
    require(sha(SOURCE / item['diff']) == item['diffSha256'], 'Diff changed: ' + item['path'])
    if item['kind'] == 'add':
        require(not destination.exists(), 'Unexpected existing Java: ' + relative)
    else:
        require(sha(destination) == item['beforeSha256'] == sha(SOURCE / item['before']), 'Before differs: ' + relative)
    files.append({'path': relative, 'beforeSha256': item.get('beforeSha256'), 'afterSha256': sha(candidate),
                  'candidate': item['candidate']})
require(len(files) == 11 and sum(item['beforeSha256'] is None for item in files) == 2, 'Unexpected Java scope')
if not args.apply:
    print(json.dumps({'status': 'ready', 'deliverySha256': sha(SOURCE / 'DELIVERY.json'), 'javaFiles': len(files)}))
    sys.exit(0)

require(not (HERE / 'EXTENSION.json').exists(), 'Do not replay scope extension')
archive = HERE / 'pre-third-party'
require(not archive.exists(), 'Preserve earlier phase archive')
archive.mkdir()
for name in ['PLAN.md', 'REVIEW.md', 'ACCEPTANCE.md', 'BUILD-HANDOFF.md', 'REVIEW-RECEIPT.json',
             'production-verification.json', 'verification.json', 'finalize.py', 'freeze_inputs.py']:
    shutil.copyfile(HERE / name, archive / name)
shutil.copyfile(ROOT / 'metadata/release-plan.json', archive / 'release-plan.json')
receipt = {'at': datetime.now().astimezone().isoformat(), 'reason': 'User requested all currently implemented features in one release before any V2.0.10 build started.',
           'sourceDirectory': str(SOURCE), 'deliverySha256': sha(SOURCE / 'DELIVERY.json'),
           'compilerReportSha256': sha(report), 'writes': files, 'inputsBefore': inventory(),
           'runtimeVerified': False, 'unitTestsRun': False, 'fullBuildStarted': False}
for item in files:
    relative = item['path']; destination = ROOT / relative
    if destination.exists():
        before = HERE / 'before-third-party' / relative
        before.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(destination, before)
    data = (SOURCE / item['candidate']).read_bytes()
    destination.parent.mkdir(parents=True, exist_ok=True); destination.write_bytes(data)
    candidate = HERE / 'candidate' / relative
    candidate.parent.mkdir(parents=True, exist_ok=True); candidate.write_bytes(data)
plan_path = ROOT / 'metadata/release-plan.json'
plan = read_json(plan_path); plan['reviewed'] = False
newline = '\r\n' if b'\r\n' in plan_path.read_bytes() else '\n'
plan_path.write_bytes((json.dumps(plan, ensure_ascii=False, indent=2) + '\n').replace('\n', newline).encode('utf-8'))
(HERE / 'REVIEW-RECEIPT.json').write_text(json.dumps({'status': 'superseded', 'reason': receipt['reason'],
    'previousReceipt': 'pre-third-party/REVIEW-RECEIPT.json'}, indent=2) + '\n', encoding='utf-8')
(HERE / 'EXTENSION.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': 'applied', 'javaFiles': len(files), 'receipt': str(HERE / 'EXTENSION.json')}))
