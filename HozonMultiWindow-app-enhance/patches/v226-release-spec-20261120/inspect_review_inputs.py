"""Read-only Spec reception of the fixed V226 local vehicle-test candidate."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
assert Path.cwd().resolve() == R
assert sys.dont_write_bytecode and not sys.flags.optimize


def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            h.update(block)
    return h.hexdigest()


def pin(name):
    path = R / name
    scope = R.parent if name == '../specs/enhancement-roadmap/tickets/05-broadcast-and-swap.md' else R
    assert path.resolve().is_relative_to(scope) and not path.is_symlink()
    return {'path': name, 'sha256': sha(path), 'bytes': path.stat().st_size}


snapshot_name = 'patches/v226-local-release-20261120/REVIEW-INPUTS.json'
snapshot_path = R / snapshot_name
assert sha(snapshot_path) == '205f198d2a6af0463fef9d67ee958a6cff8c693ccf69045dae3dea5ba8bc7256'
snapshot = json.loads(snapshot_path.read_bytes())
assert {k: snapshot[k] for k in ('revision', 'reviewed', 'allowedChanges', 'sources',
                                'generatedClasses', 'runtimeVerified')} == {
    'revision': 'V2.0.26', 'reviewed': False, 'allowedChanges': 264,
    'sources': 50, 'generatedClasses': 221, 'runtimeVerified': False}
assert len(snapshot['inputs']) == 14748 and len(snapshot['evidence']) == 38


def inventory_names():
    selected = [p for p in (R / 'target/decoded').rglob('*') if p.is_file()
                and not any(s in {'build', 'dist', '__pycache__'}
                            for s in p.relative_to(R / 'target/decoded').parts)]
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        selected.extend((R / folder).rglob(pattern))
    return sorted(p.relative_to(R).as_posix() for p in selected)


assert inventory_names() == sorted(snapshot['inputs'])
all_pins = dict(snapshot['inputs'])
for name, expected in snapshot['evidence'].items():
    if name in all_pins:
        assert all_pins[name] == expected
    all_pins[name] = expected


def verify_one(item):
    name, expected = item
    actual = pin(name)
    assert actual['sha256'] == expected, name
    return actual


with ThreadPoolExecutor(max_workers=8) as pool:
    verified = list(pool.map(verify_one, sorted(all_pins.items())))
assert inventory_names() == sorted(snapshot['inputs'])

base_name = 'patches/oem-coldstart-compat-mainline-20261120/PRODUCTION-INPUTS-FINAL.json'
baseline = json.loads((R / base_name).read_bytes())
assert set(baseline) == set(snapshot['inputs'])
delta = sorted(k for k in baseline if baseline[k] != snapshot['inputs'][k])
assert delta == ['metadata/aep.json', 'metadata/release-plan.json']
preparation_name = 'patches/v226-local-release-20261120/PREPARATION.json'
preparation = json.loads((R / preparation_name).read_bytes())
metadata = {}
for name, only in [('metadata/aep.json', 'description'),
                   ('metadata/release-plan.json', 'enhancementRevision')]:
    old_path = R / 'patches/v226-local-release-20261120/before' / name
    current_path = R / name
    old, current = (json.loads(p.read_bytes()) for p in (old_path, current_path))
    assert set(old) == set(current)
    assert sorted(k for k in old if old[k] != current[k]) == [only]
    expected = preparation['metadataChanges'][name]
    assert sha(old_path) == expected['beforeSha256'] == baseline[name]
    assert sha(current_path) == expected['afterSha256'] == snapshot['inputs'][name]
    metadata[name] = dict(beforeSha256=sha(old_path), afterSha256=sha(current_path), onlyField=only)
    if only == 'enhancementRevision':
        assert old[only] == 'V2.0.25' and current[only] == 'V2.0.26'
        assert old['reviewed'] is current['reviewed'] is False
    else:
        assert current['description'].startswith('V1.3.1\n【增强修订】V2.0.26')
        assert '实车测试版' in current['description']
        assert '当前没有本版实车验收结果' in current['description']
        assert current['enhancementId'] == 'com.hozonauto.multiwindow'
        assert current['activationMode'] == 'vin'

head = subprocess.check_output(['git', '-c', 'core.longpaths=true', 'rev-parse', 'HEAD'], cwd=R).decode().strip()
assert head == 'f19a37665a8f05a31930e355de61b36fcd0d0a94'
for name in ['scripts/build_release.py', 'scripts/verify_release.py', 'scripts/release_contract.py']:
    original = subprocess.check_output(['git', '-c', 'core.longpaths=true', 'show',
        head + ':HozonMultiWindow-app-enhance/' + name], cwd=R)
    assert hashlib.sha256(original).hexdigest() == sha(R / name), name

preservation_name = 'patches/pause-boundary-mainline-20261115/PRESERVATION.json'
preservation = json.loads((R / preservation_name).read_bytes())
assert len(preservation['unrelatedFiles']) == 3
for name, item in preservation['unrelatedFiles'].items():
    actual = pin(name)
    assert actual['sha256'] == item['sha256'] and actual['bytes'] == item['bytes'], name
for item in preservation['retainedCandidateArtifacts']:
    actual = pin(item['path'])
    assert actual['sha256'] == item['sha256'] and actual['bytes'] == item['bytes'], item['path']

seal_name = 'patches/oem-coldstart-compat-20261119/spec/r3/PRODUCTION-REVIEW-SEAL.json'
seal = json.loads((R / seal_name).read_bytes())
for item in seal['inputs']:
    actual = pin(item['path'])
    assert actual['sha256'] == item['sha256'] and actual['bytes'] == item['bytes'], item['path']
receipt_name = 'patches/oem-coldstart-compat-20261119/spec/r3/PRODUCTION-RECEPTION.json'
receipt = json.loads((R / receipt_name).read_bytes())
assert receipt['accepted'] is True and receipt['counts'] == {'P1': 0, 'P2': 0, 'P3': 0}
assert receipt['sources'] == 50 and receipt['generatedClasses'] == 221
assert receipt['strictExistingReadbackEqual'] is True and receipt['actualAbiErrors'] == 0
assert receipt['actualAbiUnresolvedInheritedMembers'] == 0 and receipt['runtimeVerified'] is False

direct = [
    'docs/media-coldstart-intent-20261119.md',
    'docs/media-neta-session-lyrics-20261119.md',
    'docs/media-oem-neta-compat-20261119.md',
    'docs/media-v226-vehicle-acceptance.md',
    'patches/oem-coldstart-compat-20261119/author-r3/DESIGN.md',
    'patches/neta-upstream-compat-20261119/author-r3/DESIGN.md',
    'patches/v226-local-release-20261120/snapshot_inputs.py',
    preparation_name, snapshot_name, base_name, seal_name, receipt_name,
    'patches/neta-upstream-compat-20261119/spec-r3/STATIC-REVIEW-SEAL.json',
    'metadata/aep.json', 'metadata/release-plan.json',
    'scripts/build_release.py', 'scripts/verify_release.py', 'scripts/release_contract.py',
    'scripts/export_selection_intent.py', 'scripts/pause_boundary_export.py',
    'scripts/offline_music_export.py', 'scripts/f10_contract.py',
]
media = 'target/java/com/hozonauto/netahome/dockcard/media/'
direct += [media + n + '.java' for n in ['ExternalLyrics', 'NetaSessionLyrics',
    'HistoricalLyricProvider', 'McLyricEngine', 'OfflineMusicDiagnostics', 'PauseBoundaryDiagnostics']]
direct += [media + 'sources/' + n + '.java' for n in ['BrowserSession', 'NetaControls',
    'OemConnectionRecovery', 'SourceCapabilities', 'SourceDirectory', 'SourceRuntime', 'FollowDiagnostics']]
host = 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/'
direct += [host + n + '.smali' for n in ['MediaStatusManager', 'MediaStatusManager$3', 'MediaStatusManager$4']]

result = dict(
    axis='Spec', revision='V2.0.26', sourceCommit=head,
    previousActualLocalBuildSourceCommit='4e07e165b8df83040c6775d7a014c8c78cc36ed2',
    reviewedSnapshot=pin(snapshot_name), verifiedProductionInputs=14748,
    verifiedEvidenceEntries=38, verifiedUniquePins=len(verified), metadataChanges=metadata,
    unchangedBuilder=True, unchangedVerifier=True, preservedUnrelatedFiles=3,
    reusedFormalProductionStaticReception=pin(receipt_name),
    directReviewInputs=[pin(name) for name in sorted(set(direct))],
    operations=dict(productionWrites=False, gitWrites=False, deviceOperations=0,
                    unitTestsRun=False, syntheticEvents=False, fullBuildExecuted=False),
    reviewInventoryStable=True, runtimeVerified=False,
)
with (P / 'INDEPENDENT-INPUT-VERIFICATION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(status='passed', productionInputs=14748, evidence=38,
                     uniquePins=len(verified), metadataOnlyFields=True,
                     builderUnchanged=True, runtimeVerified=False), ensure_ascii=False))
