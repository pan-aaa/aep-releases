"""Independent read-only V225 Standards audit. Writes evidence only beside this script."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib
import json
import re
import sys

R = Path.cwd().resolve()
P = Path(__file__).resolve().parent
I = R / 'patches/v225-mainline-integration-20261115'
C = R / 'patches/v225-release-preparation-20261115/materialized'
F = R / 'patches/v225-release-freeze-20261115'
PIN_SHA = 'ee4fe4e476970008c08343e66be91bc34432fa09f6e1d2310ddc16aa8157ffe4'
BASELINE_SHA = '9bfb792f48858e56a2e04524f50625b503f89a4d15384ee15acbbd4f6ab363a5'
GEN_SHA = '974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f'
META = {'metadata/aep.json', 'metadata/release-plan.json'}
EXTRA = {}

def require(value, message):
    if not value:
        raise ValueError(message)

def safe(name):
    require(isinstance(name, str) and name and ':' not in name and '\\' not in name, 'Invalid path key')
    require(all(x not in ('', '.', '..') for x in name.split('/')), 'Unsafe path key')
    p = R / name
    require(p.resolve().is_relative_to(R), 'Path leaves project: ' + name)
    for item in (p, *p.parents):
        require(not item.is_symlink() and not item.is_junction(), 'Linked path: ' + name)
        if item == R:
            break
    return p

def relative(p):
    return p.relative_to(R).as_posix()

def sha(p):
    h = hashlib.sha256()
    with p.open('rb') as stream:
        for b in iter(lambda: stream.read(1048576), b''):
            h.update(b)
    return h.hexdigest()

def bind(p, expected=None, size=None):
    p = safe(relative(p))
    require(p.is_file(), 'Missing file: ' + relative(p))
    digest = sha(p)
    require(expected is None or digest == expected, 'Hash mismatch: ' + relative(p))
    require(size is None or p.stat().st_size == size, 'Size mismatch: ' + relative(p))
    key = relative(p)
    require(key not in EXTRA or EXTRA[key] == digest, 'Conflicting binding: ' + key)
    EXTRA[key] = digest
    return digest

def read(p):
    def unique(rows):
        value = {}
        for key, item in rows:
            require(key not in value, 'Duplicate JSON key: ' + key)
            value[key] = item
        return value
    return json.loads(p.read_bytes(), object_pairs_hook=unique)

def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

def inventory_paths():
    decoded = R / 'target/decoded'
    values = [p for p in sorted(decoded.rglob('*')) if p.is_file()
              and not any(x in {'build', 'dist', '__pycache__'} for x in p.relative_to(decoded).parts)]
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        values.extend(sorted((R / folder).rglob(pattern)))
    require(len(values) == len({relative(p) for p in values}), 'Duplicate inventory key')
    return values

def inventory():
    paths = inventory_paths()
    def one(p):
        key = relative(p)
        return key, sha(safe(key))
    with ThreadPoolExecutor(max_workers=8) as pool:
        values = dict(pool.map(one, paths))
    require(set(values) == {relative(p) for p in inventory_paths()}, 'Inventory path set moved')
    return dict(sorted(values.items()))

def verify_snapshot(folder, seal_name='SEAL.json', manifest_name='MANIFEST.json'):
    seal = read(folder / seal_name)
    bind(folder / seal_name)
    bind(folder / manifest_name, seal['manifestSha256'])
    raw = read(folder / manifest_name)
    rows = raw if isinstance(raw, list) else raw['files']
    if isinstance(rows, list):
        require(len(rows) == len({x['path'] for x in rows}), 'Duplicate manifest row')
        payload = {x['path']: dict(bytes=x['bytes'], sha256=x['sha256']) for x in rows}
    else:
        payload = rows
    actual = {p.relative_to(folder).as_posix() for p in folder.rglob('*') if p.is_file()
              and p.relative_to(folder).as_posix() not in {seal_name, manifest_name}}
    require(set(payload) == actual, 'Manifest payload set differs: ' + relative(folder))
    require(len(payload) == seal['files'] and sum(x['bytes'] for x in payload.values()) == seal['bytes'], 'Manifest counts differ')
    for name, row in payload.items():
        bind(folder / name, row['sha256'], row['bytes'])
    if 'resultSha256' in seal:
        bind(folder / 'RESULT.json', seal['resultSha256'])
    return dict(path=relative(folder), sealSha256=sha(folder / seal_name), files=len(payload), bytes=seal['bytes'])

require(R == Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve(), 'Wrong project root')
require(P == R / 'patches/v225-production-standards-20261115', 'Wrong output directory')
require(Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
        and not sys.flags.optimize and sys.dont_write_bytecode, 'Wrong Python/flags')
pin_path = I / 'FINAL-REVIEW-PINS.json'
bind(pin_path, PIN_SHA)
pins = read(pin_path)
require(pins['fixedProductionReady'] is True and len(pins['files']) == 54, 'Unexpected final pin set')
require(pins['runtimeVerified'] is pins['crossAppOemFixed'] is pins['releaseApproved'] is False, 'Unsupported final claims')
for name, digest in pins['files'].items():
    bind(safe(name), digest)
(P / 'ROOT-PINS.json').write_bytes(pin_path.read_bytes())
final_inputs = read(I / 'FINAL-RELEASE-INPUTS.json')
require(sha(I / 'FINAL-RELEASE-INPUTS.json') == '4264e252a14b67a32239b785df3f78930e0e4358564c1b5cf27f4a40dedd4147', 'Final inputs pin differs')
print('Final pins: 54 actual file hashes verified.', flush=True)
before = inventory()
require(before == final_inputs, 'Complete production inventory differs from final inputs')
print('First complete production inventory:', len(before), flush=True)

freeze_path = R / 'patches/v224-release-freeze-20261113/FREEZE.json'
bind(freeze_path, BASELINE_SHA)
frozen = read(freeze_path)
require(frozen['frozen'] is True and frozen['revision'] == 'V2.0.24' and len(frozen['inputs']) == 14724, 'Wrong V224 baseline')
base = frozen['inputs']
contract = read(I / 'APPLICATION-CONTRACT.json')
require(contract['freeze'] == dict(path=relative(freeze_path), sha256=BASELINE_SHA), 'Application baseline differs')
require(len(contract['files']) == 17 and len({x['path'] for x in contract['files']}) == 17, 'Application contract scope differs')
application = read(I / 'APPLICATION.json')
require(application['contractSha256'] == sha(I / 'APPLICATION-CONTRACT.json') and application['reviewed'] is False, 'Application receipt differs')
for row in contract['files']:
    bind(safe(row['path']), row['after']['sha256'], row['after']['bytes'])
    bind(safe(row['source']), row['after']['sha256'], row['after']['bytes'])
    if row['before'] is not None:
        require(base[row['path']] == row['before']['sha256'], 'Not V224 preimage: ' + row['path'])
        bind(I / 'before' / row['path'], row['before']['sha256'], row['before']['bytes'])
    else:
        require(row['path'] not in base, 'New application file present in V224')

sources = []
for path, expected in [('patches/coldstart-combined-mainline-prep-20261115', 'f6000ba9721cd82155d286ed9e70c2d88d1bdd1ebe3458f27021dc23c18be6cd'),
                       ('patches/cross-app-authority-isolation-20261115', '70072553f024a291727994434c44c6f9539f8cb3a14d62ec05bff0b04e44ca19'),
                       ('patches/v225-album-tie-resolution-20261115-r2', 'ca53b606496bdfb2d343a0067012c7bff1b6e5201efcc67679faf56858c17f9e')]:
    bind(R / path / 'SEAL.json', expected)
    sources.append(verify_snapshot(R / path))
print('Three sealed candidate source payloads verified.', flush=True)

parameters = read(I / 'ROOT-PARAMETERS.json')
binding = read(I / 'V225-METADATA-BINDING.json')
require(parameters['sourceThreadId'] == '01a1de30-b0e5-7c60-a4f1-314b6aa48cb0', 'Wrong root thread')
require(parameters['revision'] == binding['revision'] == 'V2.0.25' and binding['businessInputsFinalized'] is True
        and binding['productionReviewed'] is False, 'Wrong unapproved business binding')
require(parameters['businessBinding'] == dict(path=relative(I / 'V225-METADATA-BINDING.json'), sha256=sha(I / 'V225-METADATA-BINDING.json')), 'Root binding differs')
for row in [*parameters['requiredEvidence'], *parameters['delegateInputs'].values(),
            *(binding[x] for x in ['generation', 'validation', 'sourceSnapshot', 'actualHostInputs', 'abi', 'readbackMismatches']),
            *binding['evidence']]:
    bind(safe(row['path']), row['sha256'])
require({x['path']: x['sha256'] for x in parameters['requiredEvidence']} == {x['path']: x['sha256'] for x in binding['evidence']}, 'Required evidence differs')
require(parameters['reviewScope'] == pins['reviewScope'] == 'v225-unified-production-and-metadata-independent-review', 'Review scope differs')
require(parameters['materializedDirectory'] == relative(C) and parameters['integrationDirectory'] == relative(I), 'Root output directories differ')
require(len(set(parameters[x] for x in ['materializedDirectory', 'integrationDirectory', 'reviewDirectory'])) == 3, 'Root directories collide')

gp = safe(binding['generation']['path']); bind(gp, GEN_SHA)
g = read(gp)
require(len(g['sources']) == 47 and len(g['generated']) == 207, 'Generation counts differ')
require(g['status'] == 'passed' and g['installed'] is g['inputsUnchanged'] is True and g['stubInDex'] is False, 'Generation incomplete')
candidate = R / 'patches/v225-album-tie-resolution-20261115-r2/candidate/project'
for row in g['sources'] + g['generated']:
    bind(safe(row['path']), row['sha256'])
    bind(candidate / row['path'], row['sha256'])
for row in g['generated']:
    bind(safe(row['generatedPath']), row['sha256'])
for row in g['classInputs']:
    bind(gp.parent / row['path'], row['sha256'])
for row in g['dex']:
    bind(safe(row['path']), row['sha256'])
for name, digest in g['generatorScripts'].items():
    bind(safe(name), digest)

validation = read(safe(binding['validation']['path']))
require(validation['status'] == 'passed' and validation['sourceGenerationSha256'] == GEN_SHA, 'Validation generation differs')
require(validation['generatedClasses'] == validation['selectedClasses'] == 207
        and validation['actualTargetDefinitions'] == 11312 and validation['sdkDefinitions'] == 6270, 'Validation counts differ')
require(validation['strictDebugOnlyReadbackEqual'] is validation['actualTargetUnchangedDuringValidation'] is True, 'Validation strict gate incomplete')
require(len(validation['commands']) == 5 and all(x['exitCode'] == 0 for x in validation['commands'])
        and {x['label'] for x in validation['commands']} == {'compile-drivers', 'assemble-selected-union-api28', 'readback-selected-union', 'compile-locals-reader', 'readback-host-locals'}, 'Five validation commands differ')
require(read(safe(binding['readbackMismatches']['path'])) == [], 'Strict readback mismatch')
abi = read(safe(binding['abi']['path']))
require(abi['errors'] == abi['unresolvedInheritedMembers'] == [], 'ABI failed')
hosts = read(safe(binding['actualHostInputs']['path']))
require(hosts == {k: v for k, v in before.items() if k.startswith('target/decoded/smali') and k.endswith('.smali')}
        and len(hosts) == 11312, 'Full actual host inventory differs')
bind(I / 'validation-candidate/candidate-host.dex', validation['assembledDexSha256'])
selected = {relative(p): sha(p) for p in (I / 'validation-candidate/smali').rglob('*.smali')}
require(len(selected) == 207, 'Validation selected class set differs')
for row in g['generated']:
    p = I / 'validation-candidate/smali' / Path(row['path']).relative_to('target/decoded/smali_classes3')
    bind(p, row['sha256'])
print('Generation/installed source/class identity and actual SDK/host evidence verified.', flush=True)

materialized = read(C / 'RESULT.json')
require(materialized['rootParameters'] == dict(path=relative(I / 'ROOT-PARAMETERS.json'), sha256=sha(I / 'ROOT-PARAMETERS.json')), 'Materialized parameter identity differs')
require(materialized['reviewed'] is materialized['productionWritten'] is materialized['fullBuildStarted'] is False, 'Materialized release claims differ')
m_manifest = read(C / 'MANIFEST.json')
require(set(m_manifest['files']) == {relative(p)[len(relative(C)) + 1:] for p in C.rglob('*') if p.is_file() and p.name != 'MANIFEST.json'}, 'Materialized payload set differs')
for name, digest in m_manifest['files'].items():
    bind(C / name, digest)
require((C / 'ROOT-BINDING.json').read_bytes() == (I / 'V225-METADATA-BINDING.json').read_bytes(), 'Materialized binding differs')
metadata_application = read(I / 'METADATA-APPLICATION.json')
require(metadata_application['status'] == 'metadata-applied-release-contract-passed-awaiting-independent-review', 'Metadata application incomplete')
for key in ['reviewed', 'releaseApproved', 'fullBuildStarted', 'runtimeVerified', 'crossAppBugFixed']:
    require(metadata_application[key] is False, 'Unsupported metadata application claim')
changes = read(C / 'METADATA-CHANGES.json')['files']
require(metadata_application['files'] == changes and len(changes) == 2 and {x['path'] for x in changes} == META, 'Metadata change scope differs')
pre_inputs = read(C / 'PRODUCTION-INPUTS-BEFORE.json')
require(pre_inputs.keys() == before.keys() and {k for k in before if before[k] != pre_inputs[k]} == META, 'Metadata changed unrelated inputs')
for row in changes:
    require(row['beforeSha256'] == parameters['metadataPreimages'][row['path']] == pre_inputs[row['path']], 'Metadata preimage differs')
    require(row['afterSha256'] == before[row['path']], 'Metadata postimage differs')
    bind(I / 'metadata-before' / row['path'], row['beforeSha256'])
    require((R / row['path']).read_bytes() == (C / row['path']).read_bytes(), 'Live metadata is not exact candidate bytes')
old_plan = read(I / 'metadata-before/metadata/release-plan.json')
new_plan = read(R / 'metadata/release-plan.json')
v224_plan = read(I / 'V224-PLAN-BEFORE.json')
bind(I / 'V224-PLAN-BEFORE.json', base['metadata/release-plan.json'])
require(old_plan == dict(v224_plan, reviewed=False), 'V224 plan transition differs')
require(new_plan.keys() == old_plan.keys() and {k for k in new_plan if new_plan[k] != old_plan[k]} == {'enhancementRevision', 'allowedChanges', 'featureGeneration'}, 'Unexpected release plan field changes')
require(new_plan['reviewed'] is False and new_plan['enhancementRevision'] == 'V2.0.25' and len(new_plan['allowedChanges']) == 248, 'Wrong unapproved V225 plan')
old_aep = read(I / 'metadata-before/metadata/aep.json'); new_aep = read(R / 'metadata/aep.json')
prefix = safe(parameters['descriptionPrefix']['path']); bind(prefix, parameters['descriptionPrefix']['sha256'])
tail = old_aep['description'].split('\n', 2)[2]
require(new_aep == dict(old_aep, description=prefix.read_text('utf-8') + tail), 'AEP changed outside exact description prefix')
require(sha(I / 'metadata-before/metadata/aep.json') == base['metadata/aep.json'], 'AEP old identity differs from V224')
prior_snapshot = read(I / 'PRODUCTION-SNAPSHOT.json'); final_snapshot = read(I / 'FINAL-PRODUCTION-SNAPSHOT.json')
require(prior_snapshot.keys() == final_snapshot.keys(), 'Business snapshot key set changed')
for name, row in final_snapshot.items():
    bind(safe(name), row['sha256'], row['bytes'])
    require(before[name] == row['sha256'], 'Business snapshot not in full inputs')
    if name not in META:
        require(row == prior_snapshot[name], 'Unrelated business snapshot row changed')
require(metadata_application['inputsBeforeSha256'] == sha(C / 'PRODUCTION-INPUTS-BEFORE.json')
        and metadata_application['inputsAfterSha256'] == sha(I / 'FINAL-RELEASE-INPUTS.json')
        and metadata_application['productionSnapshotSha256'] == sha(I / 'FINAL-PRODUCTION-SNAPSHOT.json'), 'Metadata receipt hashes differ')

expected = dict(base)
for row in contract['files']:
    if not row['path'].startswith('docs/'):
        expected[row['path']] = row['after']['sha256']
for row in g['generated']:
    expected[row['path']] = row['sha256']
for row in changes:
    expected[row['path']] = row['afterSha256']
require(before == expected, 'Production differs from exact V224 plus authorized source/generation/metadata postimages')
added = sorted(before.keys() - base.keys()); deleted = sorted(base.keys() - before.keys())
changed = sorted(k for k in before.keys() & base.keys() if before[k] != base[k])
old_allowed = {x['path']: x for x in old_plan['allowedChanges']}; new_allowed = {x['path']: x for x in new_plan['allowedChanges']}
require(len(old_allowed) == 246 and len(new_allowed) == 248 and old_allowed.keys() <= new_allowed.keys(), 'Cumulative whitelist changed unexpectedly')
new_white = sorted(new_allowed.keys() - old_allowed.keys())
require(new_white == materialized['newWhitelistPaths'] and len(new_white) == 2, 'New whitelist differs')
for name in new_white:
    require(new_allowed[name]['beforeSha256'] is None, 'New whitelist needs unprovided preimage')
for name in old_allowed:
    require(new_allowed[name]['beforeSha256'] == old_allowed[name]['beforeSha256'], 'Cumulative before hash changed')
print('V224 exact delta and two metadata postimages verified:', len(changed), 'changed,', len(added), 'added,', len(deleted), 'deleted.', flush=True)

for dirname, expected_seal in [('v225-release-preparation-20261115', '49b5fc4b07c93bac572017de9829eaa2180c5200b82d2cf717b096e74a279218'),
                                ('v225-release-freeze-20261115', 'ee64588be356ce930c75ce0f356de7ba141ce208168bce2c4e949b1e1c54f8e7')]:
    folder = R / 'patches' / dirname
    bind(folder / 'CODE-SEAL.json', expected_seal)
    code_seal = read(folder / 'CODE-SEAL.json'); bind(folder / 'CODE-MANIFEST.json', code_seal['manifestSha256'])
    code_rows = read(folder / 'CODE-MANIFEST.json')['files']
    for name, row in code_rows.items():
        bind(folder / name, row['sha256'], row['bytes'])
freeze_candidate = verify_snapshot(F)
require(freeze_candidate['files'] == 54 and freeze_candidate['bytes'] == 629690
        and freeze_candidate['sealSha256'] == 'a3f3bd1a32d4d6bd471447f7401800e2c0b47a95b2c66b72205484db6a145910', 'Final freeze candidate differs')
require(not (F / 'REVIEW-RECEIPT.json').exists() and not (F / 'FREEZE.json').exists(), 'Release was already approved or frozen')
for name, row in read(F / 'ORIGINS.json')['files'].items():
    bind(safe(name), row['sha256'], row['bytes'])
    bind(F / 'sources' / name, row['sha256'], row['bytes'])
require(sha(F / 'freeze_inputs.py') == '7016a93e0b1354782dba1c99f5aede7019e0e25e0d73b2d2f2c8238f2243d4e8'
        and sha(F / '_v225_inputs.py') == '27eed4fea20fba119abdc74f21db885e4af6df3392c5167fbdc341654d25f304', 'Reviewed freeze code changed')
adjacent = materialized['comparisonBaseline']
require(adjacent['revision'] == 'V2.0.24' and adjacent['buildId'] == 'multiwindow-05.33.33-20261114-190655486', 'Adjacent release differs')
for name, key in [('record', 'recordSha256'), ('receipt', 'receiptSha256')]:
    bind(safe(adjacent[name]), adjacent[key])
for row in adjacent['artifacts']:
    bind(Path(row['path']), row['sha256'], row['size'])

# Only original production read-only gates are imported and executed.
sys.path.insert(0, str(R / 'scripts'))
from release_contract import load_plan, check_changes, check_feature_generation, check_historical_hosts, verify_versions
_, plan, previous = load_plan(ready=False)
require(plan == new_plan, 'Original loaded plan differs')
decoded = {name[len('target/decoded/'):]: digest for name, digest in before.items() if name.startswith('target/decoded/')}
exact_changes = check_changes(plan, previous, current=decoded)
checked_generation = check_feature_generation(plan)
protected, historical_overlays = check_historical_hosts(plan)
verify_versions(plan, new_aep)
require(checked_generation == g and len(exact_changes) == 248, 'Original gates differ')
for name, digest in protected.items():
    bind(Path(name), digest)
for row in plan['allowedChanges']:
    if row.get('beforeFile'):
        bind(safe(row['beforeFile']), row['beforeSha256'])
print('Original 1857 exact/method/outside, generation, historical-host and version gates passed.', flush=True)

after = inventory()
require(after == before == final_inputs, 'Production changed during audit')
# Every extra bound evidence file is read again, independently of production inventory.
def recheck(item):
    name, expected = item
    require(sha(safe(name)) == expected, 'Bound evidence moved: ' + name)
with ThreadPoolExecutor(max_workers=8) as pool:
    list(pool.map(recheck, EXTRA.items()))
require(sha(pin_path) == PIN_SHA, 'Final pins moved')
save('PRODUCTION-SNAPSHOT.json', dict(inputs=after, count=len(after), inputSetSha256=hashlib.sha256(json.dumps(after, sort_keys=True, separators=(',', ':')).encode()).hexdigest()))
save('BOUND-INPUTS.json', dict(inputs=dict(sorted(EXTRA.items())), count=len(EXTRA), rehashedAtAuditEnd=True))
save('V224-DELTA.json', dict(baseline=dict(path=relative(freeze_path), sha256=BASELINE_SHA, inputs=len(base)),
    currentInputs=len(after), changed=[dict(path=k, beforeSha256=base[k], afterSha256=after[k]) for k in changed],
    added=[dict(path=k, afterSha256=after[k]) for k in added], deleted=deleted, unexpected=[], exactAuthorizedPostimagesEqual=True))
save('METADATA-STATE.json', dict(status='passed-independent-static-cumulative-contract', reviewedFlagAtAudit=False,
    releasePlanSha256=sha(R / 'metadata/release-plan.json'), aepSha256=sha(R / 'metadata/aep.json'),
    cumulativeBaseline=plan['previousRecord'], cumulativeWhitelist=248, priorCumulativeWhitelist=246,
    newWhitelistPaths=new_white, originalExactChanges=len(exact_changes), historicalHostOverlays=historical_overlays,
    descriptionPrefixSha256=sha(prefix), legacyDescriptionTailSha256=hashlib.sha256(tail.encode()).hexdigest(),
    aepFieldsOutsideDescriptionPreserved=True, releasePlanChangedTopLevelFields=['allowedChanges', 'enhancementRevision', 'featureGeneration'],
    metadataApplicationSha256=sha(I / 'METADATA-APPLICATION.json'), finalInputMapSha256=sha(I / 'FINAL-RELEASE-INPUTS.json'),
    finalBusinessSnapshotSha256=sha(I / 'FINAL-PRODUCTION-SNAPSHOT.json')))
audit = dict(status='passed', axis='Standards', finalPinsSha256=PIN_SHA, productionUnchangedDuringAudit=True,
    productionInputs=len(after), v224BaselineInputs=len(base), adjacentChangedExisting=len(changed), adjacentAdded=len(added), adjacentDeleted=len(deleted),
    unexpectedProductionDeltas=0, javaSources=47, generatedClasses=207, actualHostDefinitions=11312, sdkDefinitions=6270,
    cumulativeWhitelist=248, boundEvidenceFiles=len(EXTRA), sourceSnapshots=sources, finalFreezeCandidate=freeze_candidate,
    originalReleaseGates=['load_plan(ready=False)', 'check_changes(current=complete decoded map)', 'check_feature_generation', 'check_historical_hosts', 'verify_versions'],
    originalGatesExecutedThisAudit=True, compileCommandsRerun=0, logReplaysRerun=0, builderCandidateModesExecuted=0,
    standardsOpenFindings=0, P1=0, P2=0, productionWrites=False, metadataWrites=False, gitOperations=0,
    unitTestsRun=False, syntheticInputs=False, deviceOperations=0, fullApkBuilt=False, runtimeVerified=False,
    releaseApproved=False, freezeExecuted=False, specFinalReportConsulted=False)
save('AUDIT.json', audit)
print(json.dumps(audit, ensure_ascii=False, indent=2), flush=True)
