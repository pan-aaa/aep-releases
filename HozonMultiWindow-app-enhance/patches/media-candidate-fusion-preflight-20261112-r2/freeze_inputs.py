"""Approve, freeze and verify the independently reviewed V221 release inputs."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
sys.path.insert(0, str(R / 'scripts'))
from reverify_release import inventory
from release_contract import load_plan, check_changes, check_feature_generation, check_historical_hosts, verify_versions

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def read(p):
    return json.loads(p.read_bytes())

def save(p, value):
    with p.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

PINNED = {
    'patches/media-combined-integration-builder-review-20261112/RESULT.json': 'be1d7e71d3a4667dd3b40e28bba970e02a0224df8864a3fe5604c03d0d959a06',
    'patches/media-combined-integration-builder-review-20261112/MANIFEST.json': '91b0482a98f3d2b485a190fbdb7f916ca76e186283c50ca187afe19dd81d0186',
    'patches/media-combined-integration-builder-review-20261112/SEAL.json': 'c2085a19aeba96a4baf4ff390e196b00cf9219d9b53545e43fdbb31d59eedd06',
    'patches/media-candidate-fusion-preflight-20261112-r2/INTEGRATION-SNAPSHOT.json': '6525805f0ea67ec1ba4b3338398f8a7c059d5e67ecc4858e81d6268b02a790f5',
    'patches/media-candidate-fusion-preflight-20261112-r2/validation-candidate/REPORT.json': '0262788a3e037499c126e816b280c8097f0d61fb0096d6000faf8565852d1ea3',
    'patches/media-candidate-fusion-preflight-20261112-r2/offline-validation/REPORT.json': '3cc8b0eaae5df742e4c8000448ababb0fdb5ac03882a21b5afbc0d3e19407ee9',
    '.work/feature-generation-iq7s0ufs/report.json': '71720209f4a144c6d4e1fd1654262b25b88bddefc14100d6ec2686a87f6f65bc',
}

parser = argparse.ArgumentParser(description=__doc__)
mode = parser.add_mutually_exclusive_group(required=True)
for name in ('approve', 'freeze', 'check'):
    mode.add_argument('--' + name, action='store_true')
args = parser.parse_args()
assert Path.cwd().resolve() == R and not sys.flags.optimize
assert all(sha(R / name) == digest for name, digest in PINNED.items())
review = read(R / 'patches/media-combined-integration-builder-review-20261112/RESULT.json')
assert review['decision'] == 'accepted_for_new_release_freeze'
assert review['standardsFindings'] == review['specFindings'] == []
assert review['fusionCodeBlockers'] == review['strictReadbackMismatches'] == 0
snapshot = read(P / 'INTEGRATION-SNAPSHOT.json')
assert len(snapshot['files']) == 198
assert all(sha(R / name) == digest for name, digest in snapshot['files'].items())
assert not (R / 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime$6.smali').exists()
report = read(P / 'validation-candidate/REPORT.json')
assert report['status'] == 'passed' and report['generatedClasses'] == 169 and report['selectedClasses'] == 181
assert report['strictDebugOnlyReadbackEqual'] and report['actualTargetUnchangedDuringValidation']
assert report['sourceGenerationSha256'] == PINNED['.work/feature-generation-iq7s0ufs/report.json']
offline = read(P / 'offline-validation/REPORT.json')
assert offline['status'] == 'passed' and offline['legacyOutputCount'] == 8
_, plan, history = load_plan(ready=False)
assert plan['enhancementRevision'] == 'V2.0.21' and len(plan['allowedChanges']) == 210
check_changes(plan, history)
check_feature_generation(plan)
check_historical_hosts(plan)
verify_versions(plan, read(R / 'metadata/aep.json'))

if args.approve:
    assert not (P / 'FREEZE.json').exists() and not (P / 'REVIEW-RECEIPT.json').exists()
    assert not plan['reviewed']
    assert sha(R / 'metadata/release-plan.json') == 'fee738a0c6de8865da52e5a70ff45965a9e843459d1e0b1c587a5dfb69c5adc1'
    assert sha(R / 'metadata/aep.json') == '43eb4e869ffe2d861c1b55f9ba876644198189612938ff17577489fbcf01ca44'
    proposal = read(R / 'patches/media-combined-integration-builder-review-20261112/release-plan.proposed.json')
    def normalized(row):
        return {key: value for key, value in row.items() if key != 'beforeFile'}
    assert [normalized(row) for row in plan['allowedChanges']] == [normalized(row) for row in proposal['allowedChanges']]
    assert plan['featureGeneration'] == proposal['featureGeneration']
    before = inventory()
    plan['reviewed'] = True
    (R / 'metadata/release-plan.json').write_text(json.dumps(plan, ensure_ascii=False, indent=2) + '\n', encoding='utf-8', newline='\n')
    after = inventory()
    assert {name for name in before.keys() | after.keys() if before.get(name) != after.get(name)} == {'metadata/release-plan.json'}
    save(P / 'REVIEW-RECEIPT.json', {
        'status': 'approved', 'revision': 'V2.0.21', 'inputs': after,
        'evidence': PINNED, 'runtimeVerified': False, 'fullBuildStarted': False,
        'deviceDeploymentApproved': False,
        'metadataReview': 'Exact 210 reviewed overlays and generation reference; five beforeFile relocations verified against unchanged historical baseline by check_changes. Revision and description disclose remaining gaps.',
        'unresolved': ['search ambiguity', 'timed empty row clearing', 'vertical lyric transition', 'source-side expected-song atomic race', 'real selected-observation lifecycle and Neta control verification'],
    })
    print(json.dumps({'status': 'approved', 'receiptSha256': sha(P / 'REVIEW-RECEIPT.json')}))
else:
    approval = read(P / 'REVIEW-RECEIPT.json')
    assert plan['reviewed'] and approval['status'] == 'approved'
    values = inventory()
    assert values == approval['inputs']
    if args.freeze:
        assert not (P / 'FREEZE.json').exists()
        evidence = dict(PINNED)
        evidence.update({p.relative_to(R).as_posix(): sha(p) for p in [P / 'REVIEW-RECEIPT.json', Path(__file__)]})
        frozen = {
            'frozen': True, 'revision': 'V2.0.21', 'inputs': values,
            'inputSetSha256': hashlib.sha256(json.dumps(values, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
            'sourceCommit': subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=R, text=True).strip(),
            'evidence': evidence, 'buildOwnerThread': '01a1b52c-b023-7ea1-a393-445e36c96569',
            'rootOnlyWriter': True, 'runtimeVerified': False, 'fullBuildStarted': False,
            'deviceDeploymentApproved': False,
        }
        save(P / 'FREEZE.json', frozen)
    else:
        frozen = read(P / 'FREEZE.json')
        assert frozen['frozen'] and frozen['revision'] == 'V2.0.21' and frozen['inputs'] == values
        assert all(sha(R / name) == digest for name, digest in frozen['evidence'].items())
        assert frozen['inputSetSha256'] == hashlib.sha256(json.dumps(values, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
    print(json.dumps({'status': 'passed' if args.check else 'frozen', 'inputs': len(values), 'freezeSha256': sha(P / 'FREEZE.json')}))
