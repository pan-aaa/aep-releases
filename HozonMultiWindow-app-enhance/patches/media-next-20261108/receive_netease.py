"""Receive sealed availability sources and exactly three host methods on the soda parent."""
from pathlib import Path
import argparse
import datetime
import difflib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CANDIDATE = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/verification/netease-availability-diagnostics-20261108'
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, sha, require, digest, method_delta, outside_methods
from reverify_release import inventory
from snapshot_log_methods import parse_methods

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--apply', action='store_true')
args = parser.parse_args()
receipt_path = HERE / 'NETEASE-INTEGRATION.json'
require(not receipt_path.exists(), 'Preserve previous integration receipt')
soda = read_json(HERE / 'SODA-INTEGRATION.json')
soda_check = read_json(HERE / 'SODA-PRODUCTION-CHECK.json')
require(soda_check['status'] == 'passed', 'Soda reception failed')
expected = dict(soda['inputsBefore'])
for item in soda_check['changedInputs']:
    expected[item['path']] = item['afterSha256']
before = inventory()
require(before == expected, 'Production changed since the soda check')
manifest_path = CANDIDATE / 'MANIFEST.json'
manifest = read_json(manifest_path)
delivery_check = read_json(CANDIDATE / 'DELIVERY-CHECK.json')
require(manifest['status'] == 'sealed-static-candidate' and delivery_check['status'] == 'passed'
        and sha(manifest_path) == delivery_check['manifestSha256'], 'Candidate not sealed')
checked = 0


def verify(item, absolute=False):
    global checked
    path = Path(item['path']) if absolute else CANDIDATE / item['path']
    if not absolute:
        require(path.resolve().is_relative_to(CANDIDATE.resolve()), 'Candidate output escapes scope')
    require(path.is_file() and path.stat().st_size == item['size'] and sha(path) == item['sha256'],
            'Candidate file changed: ' + str(path))
    checked += 1


for key in ['result', 'originalInputs', 'deliveryInputs', 'outputs', 'sourceDiffs', 'hostMethods', 'integration']:
    verify(manifest[key])
for item in read_json(CANDIDATE / 'INPUTS.json'):
    verify({**item, 'path': str(CANDIDATE / item['snapshot']) if item.get('snapshot') else item['path']}, True)
for item in read_json(CANDIDATE / 'DELIVERY-INPUTS.json'):
    verify(item, True)
for item in read_json(CANDIDATE / 'OUTPUTS.json'):
    verify(item)
result = read_json(CANDIDATE / 'RESULT.json')
require(result['status'] == 'static-candidate-passed' and result['finalVerificationExitCode'] == 0
        and result['readbackMatches'] and result['legacyTimelineByteIdentical']
        and not result['abiErrors'] and not result['unresolvedInheritedMembers'], 'Candidate checks incomplete')
integration = read_json(CANDIDATE / 'INTEGRATION.json')
require(len(integration['sourceFiles']) == len(integration['hostMethods']) == 3, 'Unexpected candidate scope')
writes = {}
for row in integration['sourceFiles']:
    relative = row['productionPath']
    require(sha(ROOT / relative) == row['parentSha256'] and sha(CANDIDATE / row['parentSnapshot']) == row['parentSha256'], 'Source parent differs: ' + relative)
    path = CANDIDATE / row['candidate']
    require(sha(path) == row['sha256'], 'Source candidate differs')
    writes[relative] = path.read_bytes()
hosts = []
for row in integration['hostMethods']:
    relative, signature = row['productionPath'], row['signature']
    original = (ROOT / relative).read_bytes()
    require(digest(original) == row['sourceSha256'], 'Host parent differs: ' + relative)
    owner, methods = parse_methods(original)
    candidate_owner, candidate_methods = parse_methods((CANDIDATE / row['candidateHost']).read_bytes())
    require(owner == candidate_owner == row['owner'], 'Host owner differs')
    old_block = methods[signature]['text'].encode('utf-8')
    new_block = candidate_methods[signature]['text'].encode('utf-8')
    require(digest(old_block) == row['beforeSha256'] and digest(new_block) == row['afterSha256'], 'Method bytes differ')
    require(original.count(old_block) == 1, 'Method is not unique')
    changed = original.replace(old_block, new_block, 1)
    require(changed == (CANDIDATE / row['candidateHost']).read_bytes(), 'Candidate changes outside the declared method')
    require([item['signature'] for item in method_delta(original, changed)] == [signature], 'Unexpected method delta')
    require(outside_methods(original) == outside_methods(changed), 'Host fields/annotations changed')
    writes[relative] = changed
    hosts.append({'path': relative[len('target/decoded/'):], 'methods': [{'method': signature}],
                  'beforeSha256': digest(original), 'afterSha256': digest(changed)})
cfg_relative = 'metadata/feature-generation.json'
cfg = read_json(ROOT / cfg_relative)
updated = set()
for host in cfg['preservedHostClasses']:
    if host['path'] in writes:
        require(host['sha256'] == before[host['path']], 'Preserved host baseline differs')
        host['sha256'] = digest(writes[host['path']])
        updated.add(host['path'])
require(updated == {row['productionPath'] for row in integration['hostMethods']}, 'Preserved host scope differs')
newline = '\r\n' if b'\r\n' in (ROOT / cfg_relative).read_bytes() else '\n'
writes[cfg_relative] = (json.dumps(cfg, ensure_ascii=False, indent=2) + '\n').replace('\n', newline).encode('utf-8')
require(len(writes) == 7, 'Expected three sources, three methods and one generation configuration')
print(json.dumps({'preflight': 'passed', 'candidateChecks': checked, 'writes': len(writes), 'apply': args.apply}))
if not args.apply:
    raise SystemExit(0)
require(inventory() == before, 'Production drifted during preflight')
require(not (HERE / 'before-netease').exists(), 'Preserve previous snapshot')
rows = []
for relative, data in writes.items():
    path = ROOT / relative
    old = path.read_bytes()
    snapshot = HERE / 'before-netease' / relative
    snapshot.parent.mkdir(parents=True, exist_ok=True)
    snapshot.write_bytes(old)
    path.write_bytes(data)
    diff = ''.join(difflib.unified_diff(old.decode('utf-8').splitlines(True), data.decode('utf-8').splitlines(True), fromfile=relative + ':soda-parent', tofile=relative + ':availability'))
    diff_path = HERE / 'netease-diffs' / (Path(relative).name + '.diff')
    diff_path.parent.mkdir(parents=True, exist_ok=True)
    diff_path.write_bytes(diff.encode('utf-8'))
    rows.append({'path': relative, 'beforeSha256': before[relative], 'afterSha256': sha(path)})
receipt = {'status': 'sources_received_generation_pending', 'at': datetime.datetime.now().astimezone().isoformat(),
           'candidateManifestSha256': sha(manifest_path), 'candidateChecks': checked,
           'inputsBefore': before, 'writes': rows, 'hostMethods': hosts,
           'runtimeVerified': False, 'fullBuildStarted': False}
receipt_path.write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': receipt['status'], 'writes': len(rows), 'hostMethods': len(hosts)}))
