"""Compare actual signed V218/V219 payloads using complete pinned final extractions."""
import ast
import hashlib
import json
import re
import sys
import zipfile
from datetime import datetime
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
OLD = ROOT / 'patches/v218-same-artifact-reverification-20261110'
AUDIT = ROOT / '.work/release-20261111T022726137'
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from aep_runtime import canonical_smali
from release_contract import outside_methods, load_normalizer
from snapshot_log_methods import parse_methods
from regenerate_logging import dex_types


def read(path):
    return json.loads(Path(path).read_bytes())


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            h.update(block)
    return h.hexdigest()


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


assert Path.cwd().resolve() == ROOT and not sys.flags.optimize
driver = read(HERE / 'DRIVER-RESULT.json')
assert driver['entryAttempts'] == 1 and driver['exitCode'] == 0
entry, final = read(AUDIT / 'entry-result.json'), read(AUDIT / 'final-verification.json')
assert entry['exitCode'] == entry['buildExitCode'] == entry['finalVerificationExitCode'] == final['exitCode'] == 0
assert len(final['finalFeatureClasses']) == 144 and len(final['fiveLoggerClasses']) == 5
assert sha(OLD / 'SHA256.json') == 'd2e7ebe0a90c2043e256f781a18ab2230e30956a4335f19ae7c905243c77e5d9'
old_manifest = read(OLD / 'SHA256.json')['files']
consumed = {}


def sealed_bytes(path):
    raw = path.read_bytes()
    relative = path.relative_to(ROOT).as_posix()
    row = dict(sha256=hashlib.sha256(raw).hexdigest(), sizeBytes=len(raw))
    assert old_manifest[relative] == row, ('Changed V218 sealed evidence', relative)
    consumed[relative] = row
    return raw


old_receipt = json.loads(sealed_bytes(OLD / 'RELEASE-RECEIPT.json'))
assert old_receipt['status'] == 'passed' and old_receipt['revision'] == 'V2.0.18'
old_audit = ROOT / old_receipt['reverificationAudit']
old_final = json.loads(sealed_bytes(old_audit / 'final-verification.json'))
assert old_final['exitCode'] == 0
prior_delta = json.loads(sealed_bytes(OLD / 'V217-DELTA.json'))
assert len(prior_delta['transitiveSealedClassProofs']) == 26
sealed_bytes(OLD / 'V216-COVERAGE-PROOFS.json')
old_record = json.loads(sealed_bytes(ROOT / 'out' / (old_receipt['buildId'] + '.json')))
new_record = read(ROOT / 'out' / (entry['buildId'] + '.json'))
old_apk, new_apk = ROOT / 'out' / old_record['apk'], ROOT / 'out' / new_record['apk']
sealed_bytes(old_apk)
assert sha(old_apk) == old_record['sha256'] == old_final['sha256'] == '2395cecf4729b7f77d30dd5f575c28798318eb3ca7a97eaae4c19fb862d7a00e'
assert sha(new_apk) == new_record['sha256'] == final['sha256']

freeze = read(HERE / 'FREEZE.snapshot.json')
old_freeze_path = ROOT / old_receipt['verificationFreeze']['path']
assert sha(old_freeze_path) == old_receipt['verificationFreeze']['sha256']
old_freeze = json.loads(sealed_bytes(old_freeze_path))
before_inputs, after_inputs = old_freeze['inputs'], freeze['inputs']
deltas = {p: dict(beforeSha256=before_inputs.get(p), afterSha256=after_inputs.get(p))
          for p in sorted(before_inputs.keys() | after_inputs.keys()) if before_inputs.get(p) != after_inputs.get(p)}
assert not before_inputs.keys() - after_inputs.keys()
expected_changes, expected_additions = set(), set()
for path in deltas:
    if path.startswith('target/decoded/') and path.endswith('.smali'):
        owner = 'L' + '/'.join(path.split('/')[3:])[:-6] + ';'
        (expected_changes if path in before_inputs else expected_additions).add(owner)

# Use the exact reviewed normalizer, extracting definitions without running the verifier again.
verifier = ROOT / 'scripts/verify_release.py'
assert sha(verifier) == freeze['inputs']['scripts/verify_release.py']
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
                 _historical_normalized=load_normalizer(read(ROOT / 'metadata/build-baseline.json'), canonical_smali))
nodes = []
for node in ast.parse(verifier.read_bytes()).body:
    if isinstance(node, ast.FunctionDef) and node.name in ('canonical_class', 'normalized'):
        nodes.append(node)
    elif isinstance(node, ast.Assign) and any(isinstance(t, ast.Name) and t.id == '_const4_literal' for t in node.targets):
        nodes.append(node)
assert len(nodes) == 3
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(verifier), 'exec'), namespace)
canonical, normalizer = namespace['canonical_class'], namespace['normalized']
changed_entries, preserved_entries, bindings, changes, additions = [], [], [], [], []
old_owners_all, new_owners_all = set(), set()
compared = same_dex_classes = method_count = 0
with zipfile.ZipFile(old_apk) as left, zipfile.ZipFile(new_apk) as right:
    assert left.testzip() is None and right.testzip() is None
    assert len(left.namelist()) == len(set(left.namelist())) and len(right.namelist()) == len(set(right.namelist()))
    assert set(left.namelist()) == set(right.namelist())
    for name in sorted(left.namelist()):
        (preserved_entries if left.read(name) == right.read(name) else changed_entries).append(name)
    assert set(changed_entries) <= {'classes.dex', 'classes2.dex', 'classes3.dex',
                                    'META-INF/APP-ENHA.RSA', 'META-INF/APP-ENHA.SF', 'META-INF/MANIFEST.MF'}
    for dex in sorted(n for n in left.namelist() if re.fullmatch(r'classes\d*\.dex', n)):
        old_raw, new_raw = left.read(dex), right.read(dex)
        old_dex, new_dex = old_audit / 'final-extracted' / dex, AUDIT / 'final-extracted' / dex
        assert sealed_bytes(old_dex) == old_raw and new_dex.read_bytes() == new_raw
        old_owners, _ = dex_types(old_dex)
        new_owners, _ = dex_types(new_dex)
        old_row = next(i for i in old_final['allDexExtracted'] if i['dex'] == dex)
        new_row = next(i for i in final['allDexExtracted'] if i['dex'] == dex)
        assert sha(old_dex) == old_row['sha256'] and len(old_owners) == old_row['classes']
        assert sha(new_dex) == new_row['sha256'] and len(new_owners) == new_row['classes']
        assert not old_owners_all & old_owners and not new_owners_all & new_owners
        old_owners_all.update(old_owners)
        new_owners_all.update(new_owners)
        assert not old_owners - new_owners, ('Deleted or moved class', dex)
        bindings.append(dict(dex=dex, oldSha256=sha(old_dex), newSha256=sha(new_dex),
                             oldClasses=len(old_owners), newClasses=len(new_owners), byteEqual=old_raw == new_raw))
        if old_raw == new_raw:
            same_dex_classes += len(old_owners)
            continue
        indexes = []
        for is_old, base in [(True, old_audit), (False, AUDIT)]:
            index = {}
            for path in sorted((base / 'final-extracted' / dex[:-4]).rglob('*.smali')):
                raw = sealed_bytes(path) if is_old else path.read_bytes()
                item = canonical(raw, normalizer, canonical_smali)
                assert item[0] not in index
                index[item[0]] = item
            indexes.append(index)
        before, after = indexes
        assert before.keys() == old_owners and after.keys() == new_owners
        additions.extend(sorted(after.keys() - before.keys()))
        for owner in sorted(before):
            compared += 1
            method_count += len(before[owner][2])
            if before[owner] != after[owner]:
                old_methods, new_methods = before[owner][2], after[owner][2]
                changed_methods = sorted(k for k in old_methods.keys() | new_methods.keys() if old_methods.get(k) != new_methods.get(k))
                changes.append(dict(owner=owner, dex=dex, changedMethods=changed_methods,
                                    fieldsOrClassMetadataChanged=before[owner][1] != after[owner][1]))
assert {i['owner'] for i in changes} <= expected_changes
assert set(additions) == expected_additions
assert compared + same_dex_classes == len(old_owners_all) == 11242
stable = {}
for key in ('target', 'originalApkSha256'):
    assert old_record[key] == new_record[key]
    stable[key] = old_record[key]
for key in ('authorKeyFingerprint', 'enhancementId', 'activationMode', 'authorProfileSha256',
            'platformPublicKeySha256', 'platformConfigSha256'):
    assert old_record['aep'][key] == new_record['aep'][key]
    stable[key] = old_record['aep'][key]
assert old_record['runtime']['signature']['certificateSha256'] == new_record['runtime']['signature']['certificateSha256']
stable['certificateSha256'] = new_record['runtime']['signature']['certificateSha256']
save('V218-CONSUMED-EVIDENCE.json', dict(manifestSha256=sha(OLD / 'SHA256.json'), files=consumed, fileCount=len(consumed)))
report = dict(status='passed', at=datetime.now().astimezone().isoformat(timespec='milliseconds'),
    baselineRevision='V2.0.18', revision='V2.0.19', oldApk=old_apk.relative_to(ROOT).as_posix(), oldSha256=sha(old_apk),
    newApk=new_apk.relative_to(ROOT).as_posix(), newSha256=sha(new_apk),
    oldFinalVerificationSha256=sha(old_audit / 'final-verification.json'), newFinalVerificationSha256=sha(AUDIT / 'final-verification.json'),
    sourceInputChanges=deltas, sourceInputChangeCount=len(deltas),
    changedSourceInputs=sum(p in before_inputs for p in deltas), addedSourceInputs=sum(p not in before_inputs for p in deltas),
    archiveChangedEntries=changed_entries, archivePreservedEntryCount=len(preserved_entries),
    resourcesManifestAndNativePreserved=True, nativeLibraryCount=sum(n.startswith('lib/') and n.endswith('.so') for n in preserved_entries),
    dexBindings=bindings, existingClassCount=len(old_owners_all), newClassCount=len(new_owners_all),
    existingClassesInUnchangedDex=same_dex_classes, freshlyComparedExistingClasses=compared,
    freshlyComparedExistingMethods=method_count, changedClasses=changes, addedClasses=additions,
    semanticUnchangedExistingClasses=len(old_owners_all) - len(changes), stableIdentityAndCompatibility=stable,
    directlySealedComparedExistingClasses=compared, historicalTransitiveProofCount=26,
    currentComparisonUsesTransitiveFallback=False, compilerInvocations=0, decoderInvocations=0, fullBuildInvocations=0,
    scope='All signed ZIP entries; exact signed DEX owner sets and complete canonical existing-class comparison for changed DEX. Every consumed V218 extraction is directly present in accepted d2e7 manifest; historical 26-item transitive proof retained without inventing missing evidence.',
    runtimeVerified=False, deviceDeployed=False)
save('V218-DELTA.json', report)
print(json.dumps({k: report[k] for k in ('status', 'sourceInputChangeCount', 'changedSourceInputs', 'addedSourceInputs',
    'archiveChangedEntries', 'existingClassCount', 'newClassCount', 'existingClassesInUnchangedDex',
    'freshlyComparedExistingClasses', 'changedClasses', 'addedClasses')}, ensure_ascii=False, indent=2), flush=True)
