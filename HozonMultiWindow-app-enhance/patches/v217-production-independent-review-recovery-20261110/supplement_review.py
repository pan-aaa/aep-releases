"""Read-only exact supplements to the accepted production audit."""
from pathlib import Path
import ast
import hashlib
import json
import re
import shutil
import struct
import sys

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
R = Path(__file__).resolve().parent
H = ROOT / 'patches/v217-mainline-integration-20261110'
F = ROOT / 'patches/v216-cumulative-independent-review-20261110/finalaudit'
CANDIDATE = ROOT / 'patches/v216-health-follow-cover-sr-retain-r3-isolated-20261110'
C = CANDIDATE / 'candidate/project'
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import file_map
from snapshot_log_methods import parse_methods

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def read(p):
    return json.loads(Path(p).read_text(encoding='utf-8-sig'))

def save(name, value):
    with (R / name).open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

def dex_owners(path):
    data = path.read_bytes()
    assert data[:4] == b'dex\n' and len(data) >= 112
    assert struct.unpack_from('<I', data, 32)[0] == len(data)
    string_count, string_off, type_count, type_off = struct.unpack_from('<IIII', data, 56)
    class_count, class_off = struct.unpack_from('<II', data, 96)
    result = set()
    for i in range(class_count):
        type_index = struct.unpack_from('<I', data, class_off + 32 * i)[0]
        assert type_index < type_count
        string_index = struct.unpack_from('<I', data, type_off + 4 * type_index)[0]
        assert string_index < string_count
        offset = struct.unpack_from('<I', data, string_off + 4 * string_index)[0]
        for _ in range(5):
            value = data[offset]
            offset += 1
            if value < 128:
                break
        else:
            raise AssertionError('Malformed descriptor string length')
        end = data.index(b'\0', offset)
        owner = data[offset:end].decode('ascii')
        assert owner.startswith('L') and owner.endswith(';') and owner not in result
        result.add(owner)
    assert len(result) == class_count
    return result

assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
assert read(R / 'attempt2/AUDIT-RUN.json')['exitCode'] == 0
audit = read(R / 'attempt2/PRODUCTION-CHECK.json')
receipt = read(H / 'production-verification.json')
received = read(H / 'RECEPTION.json')
assert sha(H / 'production-verification.json') == audit['productionVerificationSha256'] == '001b12891d21f516538fab4027f88ffa396e9091011de1df33a25fb45eeea4ac'
assert sha(H / 'RECEPTION.json') == audit['receptionSha256'] == '6e6ca7050475016074957c4a4bd4090b44bfb166009518fc0bf3504821b0ee2e'
inputs = read(R / 'attempt2/INPUTS.json')
assert inputs == receipt['inputs'] == read(R / 'INPUTS.json')
before = read(H / 'INPUTS-BEFORE.json')
oldplan = read(H / 'before-production/metadata/release-plan.json')
plan = read(ROOT / 'metadata/release-plan.json')
assert not plan['reviewed'] and not (H / 'FREEZE.json').exists() and not (H / 'REVIEW-RECEIPT.json').exists()
history = file_map(read(ROOT / plan['previousRecord']['path']))
oldpre = {'target/decoded/' + x['path']: x['beforeFile'] for x in oldplan['allowedChanges'] if x.get('beforeFile')}
preimages = received['productionPreimages']
assert len(oldpre) == 26 and len(preimages) == 30
assert all(preimages[k] == value for k, value in oldpre.items())
newpre = {k: value for k, value in preimages.items() if k not in oldpre}
expected_new = {
    'smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali',
    'smali_classes3/com/hozonauto/netahome/dockcard/media/CardMediaInfo.smali',
    'smali_classes2/com/hozonauto/bridge/bean/manager/MultiWindowDataManager.smali',
    'smali_classes3/com/hozonauto/sr/view/UnityViewHelper.smali',
}
assert {k.removeprefix('target/decoded/') for k in newpre} == expected_new
preimage_rows = []
for path, snapshot in sorted(preimages.items()):
    relative = path.removeprefix('target/decoded/')
    actual = sha(ROOT / snapshot)
    assert actual == history[relative]
    if path in newpre:
        assert actual == before[path]
    preimage_rows.append({'target': path, 'snapshot': snapshot, 'sha256': actual, 'origin': 'preserved-existing' if path in oldpre else 'new-true-historical'})

g = read(ROOT / receipt['featureGeneration']['report'])
candidate_generation = read(CANDIDATE / 'GENERATION.json')
cg = read(C / candidate_generation['installed']['report'])
preserved = {x['class']: x for x in g['preservedHostClasses']}
accepted = {x['class']: x for x in cg['preservedHostClasses']}
assert len(preserved) == len(g['preservedHostClasses']) == 58 and preserved == accepted
generated = {x['class'] for x in g['generated']}
assert not generated & preserved.keys()
preserved_overlays = []
for owner, item in preserved.items():
    path = ROOT / item['path']
    assert sha(path) == item['sha256'] == inputs[item['path']] == sha(C / item['path'])
    assert parse_methods(path.read_bytes())[0] == owner
    if before.get(item['path']) != item['sha256']:
        assert item['path'] in {x['target'] for x in received['targets']}
        preserved_overlays.append(item['path'])
assert len(preserved_overlays) == 3

cfg = read(ROOT / 'metadata/feature-generation.json')
dependencies = {x['path']: x for x in received['compileOnlyDependencies']}
expected_dep = {x['path']: x['sha256'] for x in cfg['compileOnlyStubs']}
assert len(dependencies) == len(received['compileOnlyDependencies']) == 8
assert {k: x['sha256'] for k, x in dependencies.items()} == expected_dep == {x['path']: x['sha256'] for x in g['compileOnlyStubs']}
dep_rows = []
dependency_owners = set()
counts = {'unchangedExisting': 0, 'changedExisting': 0, 'new': 0}
for relative, item in sorted(dependencies.items()):
    path = ROOT / relative
    assert sha(path) == item['sha256'] == sha(C / relative)
    assert relative not in inputs
    text = path.read_text(encoding='utf-8')
    package = re.search(r'\bpackage\s+([\w.]+)\s*;', text)
    assert package
    owner = 'L' + package.group(1).replace('.', '/') + '/' + path.stem + ';'
    assert owner not in dependency_owners
    dependency_owners.add(owner)
    if item['beforeSha256'] is None:
        kind = 'new'
    elif item['beforeSha256'] == item['sha256']:
        kind = 'unchangedExisting'
    else:
        kind = 'changedExisting'
        assert sha(H / 'before-dependencies' / relative) == item['beforeSha256']
    counts[kind] += 1
    dep_rows.append({'path': relative, 'owner': owner, 'sha256': item['sha256'], 'beforeSha256': item['beforeSha256'], 'kind': kind})
assert counts == {'unchangedExisting': 3, 'changedExisting': 1, 'new': 4}
actual_dex_classes = set()
for item in g['dex']:
    path = ROOT / item['path']
    assert sha(path) == item['sha256']
    owners = dex_owners(path)
    assert owners == set(item['classes']) and not actual_dex_classes & owners
    actual_dex_classes.update(owners)
assert len(actual_dex_classes) == 131 and actual_dex_classes == generated == set(g['dexClasses'])
assert not dependency_owners & actual_dex_classes and g['stubInDex'] is False

scope = read(F / 'SELECTED-SCOPE.json')
assert len(scope['primary']) == 163 and len(scope['incoming']) == 117
assert sum(len(x) for x in scope['incoming'].values()) == 171
for item in received['independentReviews']:
    assert sha(ROOT / item['path']) == item['sha256']
combined = read(ROOT / receipt['combinedVerification']['report'])
assert combined['status'] == 'passed' and not combined['staticChecks']['errors'] and not combined['staticChecks']['unresolvedInheritedMembers']
assert not receipt['runtimeVerified'] and not receipt['fullBuildStarted'] and not receipt['srRecoveryProven']
assert not received['releaseApproved'] and received['srDiagnosticsOnly']

# Record the independently read source guards and their exact code locations.
guards = {
    'prepare_reception.py': ["assert not destination.exists()", "'candidateAccepted': False", "'regenerate-from-reviewed-java'", "'wholeHostReplacementApproved': False"],
    'apply_reviewed.py': ["sys.argv[1] == '--apply'", "before == old_freeze['inputs']", "old_out != new_out", "new_out.replace('\\n.field sSrDiagnosticRequest:J'", "if old != item['sha256']:", "for _, start, end, new_start, new_end in reversed(changed):", "plan['reviewed'] = False"],
    'verify_combined.py': ["'31cf21bf29e708bab9207813a77570ccabe6b8b53a32e406ddb15d6b41ee65aa'", "assert code.count(anchor) == 1", "'ART access unverified'"],
    'finalize_production.py': ["delta <= allowed and not before.keys() - current.keys()", "'Never refresh trusted historical preimages'", "check_historical_hosts(plan)", "'reviewedReleaseApproved': False"],
    'freeze_inputs.py': ["mode = parser.add_mutually_exclusive_group(required=True)", "current == independent['inputs'] == receipt['inputs']", "'Mutable production in review evidence'", "bind(independent['artifacts'])", "plan['reviewed'] = True", "'buildOwnerThread': '01a1b52c-b023-7ea1-a393-445e36c96569'", "'srRepairIncluded': False"],
}
tool_rows = []
for name, anchors in guards.items():
    path = H / name
    source = path.read_text(encoding='utf-8')
    ast.parse(source, filename=str(path))
    locations = []
    for anchor in anchors:
        if anchor == "'ART access unverified'":
            anchor = 'ART access unverified'
        assert anchor in source, (name, anchor)
        locations.append({'anchor': anchor, 'line': source[:source.index(anchor)].count('\n') + 1})
    tool_rows.append({'path': path.relative_to(ROOT).as_posix(), 'sha256': sha(path), 'astParsed': True, 'readInFull': True, 'executedByReviewer': False, 'guardLocations': locations})
save('FIVE-TOOL-EVIDENCE.json', {'status': 'reviewed', 'tools': tool_rows, 'originalVerifierSha256': sha(ROOT / 'patches/media-next-20261108/verify_combined.py'), 'gateRelaxationFound': False, 'productionToolsExecutedByReviewer': False})

extra_sources = []
support = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
for index, path in enumerate([ROOT.parent / 'specs/enhancement-roadmap/spec.md', ROOT / 'scripts/smali_static_checks.py', support / 'platform_abi.py', support / 'CandidateAssembler.java', ROOT / received['actualFrameworkSurface']['path']]):
    assert path.is_file(), str(path)
    destination = R / 'evidence/supplement' / (str(index) + '-' + path.name)
    destination.parent.mkdir(parents=True, exist_ok=True)
    assert not destination.exists()
    shutil.copyfile(path, destination)
    assert sha(destination) == sha(path)
    extra_sources.append({'path': path.as_posix(), 'captured': destination.relative_to(R).as_posix(), 'sha256': sha(path)})
save('SUPPLEMENT-SOURCES.json', {'sources': extra_sources})
save('SUPPLEMENT-CHECK.json', {'status': 'passed', 'revision': 'V2.0.17', 'historicalPreimages': {'total': 30, 'preserved': 26, 'new': 4, 'rows': preimage_rows}, 'preservedHosts': {'count': 58, 'exactApprovedHashes': True, 'changedThroughReviewedHostHunks': sorted(preserved_overlays)}, 'compileOnly': {'count': 8, 'counts': counts, 'rows': dep_rows, 'absentFromActualGeneratedDex': True}, 'actualGeneratedDexClasses': len(actual_dex_classes), 'combinedDexExactlyPreviouslyReviewed': audit['exactMatchesPreviouslyIndependentlyReadBackFinalDex'], 'scope': {'primaryClasses': 163, 'incomingClasses': 117, 'incomingMethods': 171}, 'generationUnresolvedMembersBeforeFullPlatformCheck': len(g['staticChecks']['unresolvedInheritedMembers']), 'combinedPlatformUnresolvedMembers': 0, 'currentReceiptSha256': sha(H / 'production-verification.json'), 'fiveToolsReadOnlyReviewed': True, 'releaseApproved': False, 'frozen': False, 'fullBuildStarted': False, 'runtimeVerified': False, 'srRecoveryProven': False, 'productionWrites': False})
print(json.dumps({'status': 'passed', 'historicalPreimages': '26+4=30', 'preservedHosts': 58, 'compileOnlyDependencies': 8, 'actualGeneratedDexClasses': 131, 'toolsReviewed': 5, 'productionWrites': False}))
