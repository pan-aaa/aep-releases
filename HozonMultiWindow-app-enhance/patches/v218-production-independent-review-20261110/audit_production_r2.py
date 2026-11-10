"""Independent read-only V218 inventory, method, closure and output audit.

Writes only this review directory. Does not invoke production entry points.
"""
from pathlib import Path
from datetime import datetime, timezone
import copy
import hashlib
import json
import re
import struct
import sys

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
H = ROOT / 'patches/v218-mainline-integration-20261110'
C = ROOT / 'patches/sr-position-observer-candidate-20261110-r2'
CR = ROOT / 'patches/sr-position-observer-independent-review-20261110-r2'
S = ROOT / 'patches/v218-standards-independent-review-20261110'
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory
from release_contract import (file_map, method_delta, check_changes,
                              check_feature_generation, check_historical_hosts, verify_versions)
from snapshot_log_methods import parse_methods
from smali_static_checks import definition

SOURCES = {}


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def fetch(path):
    path = Path(path)
    assert path.resolve().is_relative_to(ROOT.resolve()) or path.resolve().is_relative_to(ROOT.parent.resolve())
    raw = path.read_bytes()
    key = path.relative_to(ROOT).as_posix() if path.is_relative_to(ROOT) else str(path)
    row = dict(sha256=sha(raw), sizeBytes=len(raw))
    if key in SOURCES:
        assert SOURCES[key]['sha256'] == row['sha256'], key
    else:
        destination = HERE / 'captured' / (key if path.is_relative_to(ROOT) else 'normative/' + path.name)
        destination.parent.mkdir(parents=True, exist_ok=True)
        if destination.exists():
            assert destination.read_bytes() == raw, str(destination)
        else:
            with destination.open('xb') as stream:
                stream.write(raw)
        row['captured'] = destination.relative_to(HERE).as_posix()
        SOURCES[key] = row
    return raw


def read(path):
    return json.loads(fetch(path))


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def dex_owners(raw):
    assert raw[:4] == b'dex\n' and len(raw) >= 112
    assert struct.unpack_from('<I', raw, 32)[0] == len(raw)
    strings, string_at, types, type_at = struct.unpack_from('<4I', raw, 56)
    count, at = struct.unpack_from('<2I', raw, 96)
    result = set()
    for index in range(count):
        ti = struct.unpack_from('<I', raw, at + 32 * index)[0]
        assert ti < types
        si = struct.unpack_from('<I', raw, type_at + 4 * ti)[0]
        assert si < strings
        offset = struct.unpack_from('<I', raw, string_at + 4 * si)[0]
        for _ in range(5):
            value = raw[offset]
            offset += 1
            if value < 128:
                break
        else:
            raise AssertionError('Invalid ULEB string length')
        owner = raw[offset:raw.index(b'\0', offset)].decode('ascii')
        assert owner.startswith('L') and owner.endswith(';') and owner not in result
        result.add(owner)
    assert len(result) == count
    return result


def manifest(folder, expected):
    raw = fetch(folder / 'SHA256.json')
    assert sha(raw) == expected
    records = json.loads(raw)['files']
    if isinstance(records, dict):
        records = [dict(path=k, **v) for k, v in records.items()]
    for row in records:
        raw = fetch(folder / row['path'])
        assert sha(raw) == row['sha256'] and len(raw) == row.get('bytes', row.get('sizeBytes'))
    return len(records)


assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
assert not (HERE / 'PRODUCTION-CHECK.json').exists()
pins = json.loads((HERE / 'PINS.json').read_bytes())
for relative, value in pins['suppliedPins'].items():
    assert sha(fetch(ROOT / relative)) == value
for relative, row in pins['fixedFiles'].items():
    assert fetch(ROOT / relative) == (HERE / row['snapshot']).read_bytes()
receipt = read(H / 'production-verification.json')
received = read(H / 'RECEPTION.json')
before = read(H / 'INPUTS-BEFORE.json')
assert before == read(ROOT / 'patches/v217-mainline-integration-20261110/FREEZE.json')['inputs']
current = inventory()
assert current == receipt['inputs'] and len(current) == 14634
assert json.loads((HERE / 'INPUTS.json').read_bytes()) == current
assert receipt['revision'] == received['revision'] == 'V2.0.18' and receipt['status'] == 'passed'
assert receipt['receptionSha256'] == sha(fetch(H / 'RECEPTION.json'))
assert not receipt['reviewedReleaseApproved'] and not receipt['fullBuildStarted']
assert not receipt['runtimeVerified'] and not receipt['srRecoveryProven']
assert receipt['sourceFollowIncluded'] and receipt['pauseRetentionIncluded'] and receipt['srPositionDiagnosticsIncluded']
candidate_count = manifest(C, '89874752c40ea956f61d54ca9a0261220d6fbe37b777d382efcf7b9655dece42')
review_count = manifest(CR, '7ccd613a9990f7f79b17fe4a71fa45503ac9e4c2f9f3d89b0660751f04bdaf69')
assert sha(fetch(CR / 'REVIEW.json')) == '7af2046a82e5278ffd5b9c45a2c35f0936af0a45570e50f691691c858d65bb1d'
cr = read(CR / 'REVIEW.json')
assert cr['completed'] and cr['realPositiveSamples'] == 0 and not cr['runtimeVerified']
standard_count = manifest(S, 'b8a3847d5d7db02899b8a6d88796f43f39d37c6820902a5adb3a6bf2c485d679')
assert sha(fetch(S / 'REVIEW.json')) == '88a1c8ed0f17798d0f8a03338d33e5aab032bdee8fb157a8e642b20021c9bce1'
assert read(S / 'REVIEW.json')['standards'] == dict(status='passed', findingCount=0, findings=[])
specification = read(C / 'INTEGRATION.json')
targets = {row['target']: row for row in received['targets']}
assert len(targets) == len(received['targets']) == 9
host_specs = {'target/decoded/' + row['path']: row for row in specification['hosts']}
host_rows = []
for rel, row in targets.items():
    raw = fetch(ROOT / rel)
    assert current[rel] == sha(raw) == row['afterSha256'] and before.get(rel) == row['beforeSha256']
    assert raw == fetch(ROOT / row['proposedPath'])
    candidate_raw = fetch(ROOT / row['candidate'])
    if row['methods'] is None:
        assert raw == candidate_raw
        continue
    old = fetch(H / 'before-production' / rel)
    assert sha(old) == before[rel] == host_specs[rel]['sourceSha256']
    assert method_delta(old, raw) == row['methods']
    selected = host_specs[rel]['methods']
    assert set(selected) == {x['signature'] for x in row['methods']}
    owner, old_methods = parse_methods(old)
    actual_owner, actual_methods = parse_methods(raw)
    candidate_owner, candidate_methods = parse_methods(candidate_raw)
    assert owner == actual_owner == candidate_owner
    untouched = set(old_methods) - set(selected)
    assert all(old_methods[k]['text'] == actual_methods[k]['text'] for k in untouched)
    reconstructed = old.decode('utf-8')
    replaced = added = 0
    for signature in selected:
        replacement = candidate_methods[signature]['text']
        assert replacement == actual_methods[signature]['text']
        if signature in old_methods:
            original = old_methods[signature]['text']
            assert reconstructed.count(original) == 1
            reconstructed = reconstructed.replace(original, replacement, 1)
            erased = re.sub(r'(?ms)^[ \t]*# sr_position_\d+_begin\r?\n.*?^[ \t]*# sr_position_\d+_end\r?\n', '', replacement)
            assert erased.replace('\r\n', '\n') == original.replace('\r\n', '\n')
            replaced += 1
        else:
            reconstructed += '\n' + replacement
            added += 1
    assert reconstructed.encode('utf-8') == raw, rel
    host_rows.append(dict(path=rel, selected=len(selected), replaced=replaced, added=added,
                          unchangedMethods=len(untouched), exactReconstruction=True,
                          selectedMethodsExactCandidate=True, allOtherBytesPreserved=True))
assert len(host_rows) == 5 and sum(x['selected'] for x in host_rows) == 15
assert sum(x['unchangedMethods'] for x in host_rows) == 78
delta = {k for k in before.keys() | current.keys() if before.get(k) != current.get(k)}
assert len(delta) == 21 and not before.keys() - current.keys()
assert receipt['changedProductionFiles'] == {k:dict(beforeSha256=before.get(k), afterSha256=current[k]) for k in sorted(delta)}
assert receipt['preservedInputs'] == len(current) - len(delta) == 14613
plan = read(ROOT / 'metadata/release-plan.json')
oldplan = read(H / 'before-production/metadata/release-plan.json')
cfg = read(ROOT / 'metadata/feature-generation.json')
oldcfg = read(H / 'before-production/metadata/feature-generation.json')
expected_cfg = copy.deepcopy(oldcfg)
expected_cfg['packagePrefixes'].append('com/hozonauto/sr/util/')
expected_cfg['preservedHostClasses'].extend(received['preservedNewPackageHosts'])
assert cfg == expected_cfg and len(received['preservedNewPackageHosts']) == 23
assert len(cfg['preservedHostClasses']) == 81
for row in received['preservedNewPackageHosts']:
    assert sha(fetch(ROOT / row['path'])) == row['sha256'] == before[row['path']]
    assert definition(fetch(ROOT / row['path']))['owner'] == row['class']
assert not plan['reviewed'] and plan['enhancementRevision'] == 'V2.0.18'
assert not (H / 'FREEZE.json').exists() and not (H / 'REVIEW-RECEIPT.json').exists()
changed_plan_fields = {k for k in plan.keys() | oldplan.keys() if plan.get(k) != oldplan.get(k)}
assert changed_plan_fields == {'reviewed', 'enhancementRevision', 'featureGeneration', 'allowedChanges'}
history_path = ROOT / plan['previousRecord']['path']
assert sha(fetch(history_path)) == plan['previousRecord']['sha256']
history = read(history_path)
history_map = file_map(history)
preimages = received['productionPreimages']
oldpreimages = {'target/decoded/' + row['path']:row['beforeFile'] for row in oldplan['allowedChanges'] if row.get('beforeFile')}
assert len(oldpreimages) == 30 and len(preimages) == 33
assert all(preimages[k] == v for k,v in oldpreimages.items())
for rel, snapshot in preimages.items():
    assert sha(fetch(ROOT / snapshot)) == history_map[rel.removeprefix('target/decoded/')]
    if rel not in oldpreimages:
        assert sha(fetch(ROOT / snapshot)) == before[rel]
metadata = read(ROOT / 'metadata/aep.json')
oldmeta = read(H / 'before-production/metadata/aep.json')
assert {k:v for k,v in metadata.items() if k != 'description'} == {k:v for k,v in oldmeta.items() if k != 'description'}
assert metadata['description'] == received['approvedDescription']
assert '本包未增加SR位置恢复修复' in metadata['description'] and '新增观察不能证明底层场景绘制、最终事务或画面正常' in metadata['description']
gp = ROOT / receipt['featureGeneration']['report']
g = read(gp)
assert sha(fetch(gp)) == receipt['featureGeneration']['sha256'] == pins['suppliedPins'][gp.relative_to(ROOT).as_posix()]
assert g['status'] == 'passed' and g['installed'] and g['inputsUnchanged'] and not g['stubInDex']
assert not g['closure']['unresolvedClasses'] and not g['staticChecks']['errors']
source_map = {row['path']:row['sha256'] for row in g['sources']}
generated_map = {row['path']:row['sha256'] for row in g['generated']}
assert len(source_map) == 35 and len(generated_map) == len(g['dexClasses']) == 136
assert source_map == received['expectedGeneration']['sourceSha256'] and generated_map == received['expectedGeneration']['generatedSha256']
oldg = read(ROOT / oldplan['featureGeneration']['report'])
assert sha(fetch(ROOT / oldplan['featureGeneration']['report'])) == oldplan['featureGeneration']['sha256']
expected_sources = {row['path']:row['sha256'] for row in oldg['sources']}
for rel in specification['javaSources']:
    expected_sources[rel.removeprefix('candidate/')] = sha(fetch(C / rel))
expected_generated = {row['path']:row['sha256'] for row in oldg['generated']}
for row in specification['generatedClasses']:
    assert sha(fetch(C / row['candidate'])) == row['sha256']
    expected_generated[row['target']] = row['sha256']
assert source_map == expected_sources and generated_map == expected_generated
for row in g['sources'] + g['compileOnlyStubs'] + g['hostContracts']:
    assert sha(fetch(ROOT / row['path'])) == row['sha256']
for row in g['generated']:
    assert current[row['path']] == sha(fetch(ROOT / row['path'])) == sha(fetch(ROOT / row['generatedPath'])) == row['sha256']
for row in g['classInputs']:
    assert sha(fetch(gp.parent / row['path'])) == row['sha256']
actual_class_inputs = {p.relative_to(gp.parent).as_posix() for p in (gp.parent/'classes').rglob('*.class')}
assert actual_class_inputs == {row['path'] for row in g['classInputs']} and len(actual_class_inputs) == 136
for rel,value in g['generatorScripts'].items():
    assert sha(fetch(ROOT / rel)) == value
assert sha(fetch(ROOT / g['driver']['path'])) == g['driver']['sha256']
actual_generated_owners = set()
for row in g['dex']:
    raw = fetch(ROOT / row['path'])
    assert sha(raw) == row['sha256']
    owners = dex_owners(raw)
    assert owners == set(row['classes']) and not actual_generated_owners & owners
    actual_generated_owners |= owners
assert actual_generated_owners == set(g['dexClasses']) == {x['class'] for x in g['generated']}
assert not actual_generated_owners & {x['class'] for x in g['hostContracts']}
assert delta <= targets.keys() | generated_map.keys() | {'metadata/aep.json','metadata/release-plan.json','metadata/feature-generation.json'}
combined_path = ROOT / receipt['combinedVerification']['report']
combined = read(combined_path)
assert sha(fetch(combined_path)) == receipt['combinedVerification']['sha256']
assert combined['status'] == 'passed' and combined['featureReportSha256'] == sha(fetch(gp))
assert not combined['staticChecks']['errors'] and not combined['staticChecks']['unresolvedInheritedMembers']
assert combined['checkedClasses'] == 287 and combined['reviewedScopeClasses'] == 282
assert combined['staticChecks']['counts']['methods'] == 1662 and combined['staticChecks']['counts']['invoke'] == 11978
assert all(x['exitCode'] == 0 for x in g['commands'] + combined['commands'])
for rel,value in combined['inputs'].items():
    assert sha(fetch(ROOT / rel)) == value
scope = {x['class']:x for x in received['hostVerificationScope']}
oldscope = {x['class']:dict(x) for x in read(ROOT/'patches/v217-mainline-integration-20261110/RECEPTION.json')['hostVerificationScope']}
for rel in host_specs:
    owner = definition(fetch(ROOT / rel))['owner']
    oldscope[owner] = dict(**{'class':owner}, path=rel, methods=None)
for owner,row in oldscope.items():
    row['sha256'] = sha(fetch(ROOT / row['path']))
assert scope == oldscope and len(scope) == 282
assembled = fetch(combined_path.with_name('combined.dex'))
assert sha(assembled) == combined['assembledDexSha256'] == '1599e7f9556c42a45a624bd5b63b2dc72310b407cb35842135e60fd90ec6b0bb'
assembly_inputs = {}
for path in sorted((combined_path.parent / 'smali').rglob('*.smali')):
    raw = fetch(path)
    owner = definition(raw)['owner']
    assert owner not in assembly_inputs
    assembly_inputs[owner] = raw
    paths = [k for k in combined['inputs'] if k.endswith('.smali') and k.split('/',3)[-1] == path.relative_to(combined_path.parent/'smali').as_posix()]
    assert len(paths) == 1 and raw == fetch(ROOT / paths[0]), str(path)
assert dex_owners(assembled) == set(assembly_inputs) and len(assembly_inputs) == 287
for directory, report in [(gp.parent,g),(combined_path.parent,combined)]:
    for command in report['commands']:
        for stream in ('stdout','stderr'):
            fetch(directory / 'logs' / (command['label'] + '.' + stream + '.txt'))
# Reuse existing nonmutating release gates without invoking five production entry points.
check_changes(plan, history)
check_feature_generation(plan)
check_historical_hosts(plan)
verify_versions(plan, metadata)
preserved_media = [rel for rel in before if '/netahome/dockcard/' in rel]
assert len(preserved_media) == 262 and all(current[rel] == before[rel] for rel in preserved_media)
assert inventory() == current
assert all(sha(Path(key).read_bytes() if Path(key).is_absolute() else (ROOT/key).read_bytes()) == row['sha256'] for key,row in SOURCES.items())
save('SOURCE-BINDINGS.json', dict(sources=SOURCES, productionInputsSeparate=True))
save('PRODUCTION-CHECK.json', dict(status='passed-independent-exact-production',revision='V2.0.18',
     checkedAtUtc=datetime.now(timezone.utc).isoformat(),inputCount=len(current),changedFiles=len(delta),preservedFiles=len(current)-len(delta),
     directTargets=9,hostFiles=host_rows,selectedMethods=15,unchangedHostMethods=78,
     historicalPreimages=dict(preserved=30,new=3,total=33),javaSources=35,generatedClasses=136,
     compileOnlyDependencies=len(g['compileOnlyStubs']),generationOnlyUnresolvedMembers=len(g['staticChecks']['unresolvedInheritedMembers']),
     combinedUnresolvedMembers=0,combinedClasses=287,hostVerificationScope=282,methods=1662,invokes=11978,
     actualGeneratedDexOwners=136,actualCombinedDexOwners=287,actualCombinedDexSha256=sha(assembled),
     preservedOemUtilClasses=23,preservedMediaFiles=262,candidatePayloadFiles=candidate_count,candidateReviewPayloadFiles=review_count,
     standardsPayloadFiles=standard_count,sourceBindings=len(SOURCES),productionVerificationSha256=sha(fetch(H/'production-verification.json')),
     realSrPositionPositiveSamples=0,productionWrites=False,productionToolsExecuted=False,compilationRun=False,
     fullBuildStarted=False,unitTestsRun=False,deviceRun=False,runtimeVerified=False,srRecoveryProven=False))
print(json.dumps(dict(status='passed-independent-exact-production',inputs=len(current),changes=len(delta),
     hostMethods=15,unchangedMethods=78,java=35,generated=136,combined=287,sources=len(SOURCES),writesOnlyReview=True)))
