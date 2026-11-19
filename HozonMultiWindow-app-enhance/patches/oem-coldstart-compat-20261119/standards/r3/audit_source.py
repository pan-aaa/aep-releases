"""Read-only r3 source increment review; writes only this review's receipts."""
from pathlib import Path
import ast
import difflib
import hashlib
import json
import re

R = Path(__file__).resolve().parents[4]
O = Path(__file__).resolve().parent
A = O.parents[1] / 'author-r3'
B = O.parents[1] / 'author-r2'
SOURCE_SEAL = '76e59a9059be1e77dfefb9ab23b28745cdaea41c453a72396b31125c6ab29d6d'
pins = {}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def pin(path, expected=None):
    path = path.resolve()
    data = path.read_bytes()
    digest = sha(data)
    assert expected is None or digest == expected, str(path)
    row = dict(path=path.relative_to(R).as_posix(), bytes=len(data), sha256=digest)
    assert row['path'] not in pins or pins[row['path']] == row
    pins[row['path']] = row
    return data


def read(path, expected=None):
    return json.loads(pin(path, expected))


def check_rows(rows):
    for row in rows:
        data = pin(R / row['path'], row['sha256'])
        assert 'bytes' not in row or len(data) == row['bytes']


old_result = read(O.parent / 'r2/SOURCE-RESULT.json',
    '6b5e24e593205572382d707781295fd69c92402dde197e6e6de248c4f5bef5ab')
assert old_result['accepted'] and old_result['findings'] == []
old_pins = read(R / old_result['inputPinsFile'], old_result['inputPinsSha256'])
assert len(old_pins['inputs']) == old_result['inputPinsCount'] == 295
historical_tool_drift = []
for row in old_pins['inputs']:
    current = pin(R / row['path'])
    if sha(current) != row['sha256'] or len(current) != row['bytes']:
        historical_tool_drift.append(dict(path=row['path'], historicalSha256=row['sha256'],
            currentSha256=sha(current), sourceOrHost=False))
assert all(row['path'] == B.relative_to(R).as_posix() + '/finalize_verification.py' for row in historical_tool_drift)
read(O.parent / 'r2/GENERATED-RESULT.json',
    '87a25cb352bda8f620ff91f91304b3a06b99ab489603feecb36b70096378e2cc')

seal = read(A / 'SOURCE-SEAL.json', SOURCE_SEAL)
old_seal = read(B / 'SOURCE-SEAL.json',
    '58c7ae9d996578b23a0b1e55716093da0bcc0adb058a16c14b252da2453f9c96')
inputs = read(A / 'INPUTS.json', seal['inputsSha256'])
assert seal['inputsSha256'] == '2c5a94665df685a09ea7bc983799833613757ae192b319498cd29fdec2e16dc0'
for group in ('sourceInputs', 'hostInputs', 'watchedFiles', 'baselineReceipts', 'designInputs'):
    check_rows(inputs[group])
assert len(inputs['sourceInputs']) == 49 and len(inputs['hostInputs']) == 3
assert len(seal['sourceClosure']) == 50 and len(seal['hostClosure']) == 3
assert seal['sources'] == 50 and seal['hostClasses'] == 3
check_rows(seal['sourceClosure'] + seal['hostClosure'])
assert {path.relative_to(R).as_posix() for path in (A / 'candidate/target').rglob('*') if path.is_file()} == {
    row['path'] for row in seal['sourceClosure'] + seal['hostClosure']}
old_rows = {str((R / row['path']).relative_to(B / 'candidate').as_posix()): row
    for row in old_seal['sourceClosure'] + old_seal['hostClosure']}
increment, increment_diff = [], []
for row in seal['sourceClosure'] + seal['hostClosure']:
    candidate = R / row['path']
    relative = candidate.relative_to(A / 'candidate').as_posix()
    prior = old_rows[relative]
    old = pin(R / prior['path'], prior['sha256'])
    new = pin(candidate, row['sha256'])
    if old != new:
        increment.append(relative)
        increment_diff.extend(difflib.unified_diff(old.decode().splitlines(True), new.decode().splitlines(True),
            fromfile=prior['path'], tofile=row['path']))
assert increment == ['target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali']
assert ''.join(increment_diff).encode() == pin(A / 'R2-TO-R3.diff')

ns = dict(hashlib=hashlib, re=re)
for relative, names in [('scripts/snapshot_log_methods.py', {'sha256', 'parse_methods'}),
                        ('scripts/release_contract.py', {'outside_methods'}),
                        ('scripts/smali_static_checks.py', {'definition'})]:
    source = pin(R / relative)
    nodes = [node for node in ast.parse(source).body if isinstance(node, ast.FunctionDef) and node.name in names]
    assert {node.name for node in nodes} == names
    exec(compile(ast.Module(body=nodes, type_ignores=[]), relative, 'exec'), ns)


def resolved_method(text):
    rows = [line.strip() for line in text.splitlines() if line.strip() and not line.lstrip().startswith('#')]
    labels, ordinal = {}, 0
    for line in rows:
        if line.startswith(':'):
            assert line not in labels
            labels[line] = ordinal
        elif not line.startswith('.'):
            ordinal += 1
    result = []
    for line in rows:
        if line.startswith(':'):
            continue
        # All labels in the five revised methods are branch or catch references, never strings.
        result.append(re.sub(r'(?<![\w;]):[A-Za-z_][A-Za-z_0-9]*', lambda match: '@' + str(labels[match[0]]), line)
            if not line.startswith('const-string') else line)
    return result, ordinal


host_relative = increment[0]
before = pin(B / 'candidate' / host_relative)
after = pin(A / 'candidate' / host_relative)
old_owner, old_methods = ns['parse_methods'](before)
owner, new_methods = ns['parse_methods'](after)
assert owner == old_owner and old_methods.keys() == new_methods.keys()
assert ns['outside_methods'](before) == ns['outside_methods'](after)
changed_methods = []
for signature, old in old_methods.items():
    new = new_methods[signature]
    if old['text'].replace('\r\n', '\n') == new['text'].replace('\r\n', '\n'):
        continue
    assert resolved_method(old['text']) == resolved_method(new['text'])
    text = new['text']
    original = text
    transformations = 0
    for stem in ('recovery_done', 'global_done', 'repeat_done'):
        if 'goto :' + stem + '_goto' not in text:
            continue
        assert text.count('goto :' + stem + '_goto') == 1
        assert re.search(r'(?m)^\s*:' + stem + r'\s*\n\s*:' + stem + r'_goto\s*\n\s*return-void', text)
        text = text.replace('goto :' + stem + '_goto', 'goto :' + stem)
        text, count = re.subn(r'(?m)^[ \t]*:' + stem + r'_goto\r?\n', '', text)
        assert count == 1
        transformations += 1
    assert transformations == 1
    # A terminal line-ending spelling change has no opcode/directive content.
    assert text.replace('\r\n', '\n').rstrip('\n') == old['text'].replace('\r\n', '\n').rstrip('\n')
    changed_methods.append(dict(signature=signature, instructions=resolved_method(original)[1],
        exactInstructionRegisterDirectiveAndResolvedTargetsEqual=True, adjacentTerminalAliasAdded=1))
assert len(changed_methods) == 5
revision = read(A / 'REVISION-DELTA.json')
assert revision['changedHostFiles'] == 1 and revision['sourceFilesUnchanged'] == 50
assert revision['otherHostFilesUnchanged'] == 2 and revision['opcodeRegisterTryAndActualCfgChanges'] == 0
for key in ('previousSourceSeal', 'changedHost', 'preservedPriorUnionDex', 'diff'):
    check_rows([revision[key]])

baselines = {row['path']: row for row in inputs['sourceInputs'] + inputs['hostInputs']}
changes, full_diff = [], []
for row in seal['sourceClosure'] + seal['hostClosure']:
    candidate = R / row['path']
    relative = candidate.relative_to(A / 'candidate').as_posix()
    baseline = baselines.get(relative)
    if baseline and row['sha256'] == baseline['sha256']:
        continue
    old = pin(R / relative, baseline['sha256']) if baseline else b''
    assert baseline is not None or not (R / relative).exists()
    changes.append(dict(productionPath=relative, baselineSha256=baseline['sha256'] if baseline else None,
        candidatePath=row['path'], candidateSha256=row['sha256']))
    # The author full diff uses text-reader universal newlines, unlike the raw revision diff.
    full_diff.extend(difflib.unified_diff(old.decode().replace('\r\n', '\n').splitlines(True),
        pin(candidate).decode().replace('\r\n', '\n').splitlines(True),
        fromfile=relative if baseline else '/dev/null', tofile=row['path']))
assert changes == seal['changedFiles'] and len(changes) == 5
assert ''.join(full_diff).encode() == pin(A / 'CANDIDATE.diff', seal['diffSha256'])

cfg = read(A / 'CONFIGURATION-BINDING.json')
assert cfg['sourceSealSha256'] == SOURCE_SEAL and cfg['changedValues'] == 4
check_rows([cfg['productionConfiguration'], cfg['candidateConfiguration']])
old_cfg, new_cfg = pin(R / cfg['productionConfiguration']['path']), pin(R / cfg['candidateConfiguration']['path'])
replaced, count = old_cfg, 0
assert len({row['before'] for row in cfg['changes']}) == 3
for before_hash in {row['before'] for row in cfg['changes']}:
    subset = [row for row in cfg['changes'] if row['before'] == before_hash]
    assert len({row['after'] for row in subset}) == 1
    assert replaced.count(('"' + before_hash + '"').encode()) == len(subset)
    count += len(subset)
    replaced = replaced.replace(('"' + before_hash + '"').encode(), ('"' + subset[0]['after'] + '"').encode())
assert count == 4 and replaced == new_cfg and len(old_cfg) == len(new_cfg)
for row in cfg['changes']:
    change = next(item for item in changes if item['productionPath'] == row['path'])
    assert change['baselineSha256'] == row['before'] and change['candidateSha256'] == row['after']
configuration_diff = ''.join(difflib.unified_diff(old_cfg.decode().splitlines(True), new_cfg.decode().splitlines(True),
    fromfile=cfg['productionConfiguration']['path'], tofile=cfg['candidateConfiguration']['path'])).encode()
assert configuration_diff == pin(A / 'CONFIGURATION.diff', cfg['diffSha256'])
assert cfg['allOtherBytesRetained'] and cfg['replacementReversalByteEqual']
reflection = read(A / 'REFLECTION-CONTRACTS.json',
    '1ba2e6f823537daf026654195c0c4a9d7609c6e022641a03430d189c89074e4d')
assert reflection['status'] == 'passed'
for contract in reflection['contracts']:
    definition = ns['definition'](pin(R / contract['path'], contract['sha256']))
    assert definition['owner'] == contract['owner']
    for item in contract['methods']:
        assert definition['methods'][item['descriptor']]['declaration'] == item['declaration']
    for item in contract['fields']:
        assert definition['fields'][item['descriptor']] == item['declaration']
tool_seal = read(A / 'TOOL-SEAL.json',
    '29fbefd9f79ff5f4ca0a2d430459db38d83e094ac7795d25c067e6a22e71a3f7')
assert tool_seal['sourceSealSha256'] == SOURCE_SEAL and len(tool_seal['tools']) == 9
check_rows(tool_seal['tools'] + [tool_seal['toolHistory']])
for row in tool_seal['tools']:
    ast.parse(pin(R / row['path']))
history = read(R / tool_seal['toolHistory']['path'])
check_rows(history['earlierVersions'] + [history['r2CurrentFinalizer']])
restoration = read(B / 'history/finalizer-drift-20261120/RESTORATION.json',
    'f7f5f5ee6ae326e863a1e483da8a87bc0a7e1893ceb733e53f13d90945f82509')
assert not restoration['finalizerExecuted'] and not restoration['reviewPinsModified']
for relative in ['patches/selected-observation-lifecycle-candidate-20261112-r2/support/aep_runtime.py',
                 'patches/selected-observation-lifecycle-candidate-20261112-r2/support/platform_abi.py',
                 'patches/neta-source-static-20261119/validate_candidate_r2.py',
                 'scripts/verify_release.py']:
    pin(R / relative)
pin(A / 'DESIGN.md', seal['designSha256'])
pin(A / 'REVIEW-NOTES.md', seal['reviewNotesSha256'])
for name in ['REVISION.md', 'prepare_revision.py', 'prepare_configuration.py', 'prepare_generation.py',
             'prepare_validation.py', 'finalize_verification.py', 'GENERATION-AUTHORIZATION.json',
             'REFLECTION-CONTRACTS.json', 'verify_reflection.py', 'seal_candidate.py']:
    pin(A / name)
pin(Path(__file__))


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


summary = dict(candidateJava=50, candidateHosts=3, exactProductionChanges=5,
    fullCandidateDiffReconstructed=True, r2ToR3DiffReconstructed=True,
    r2ToR3ChangedJava=0, r2ToR3ChangedHosts=1, r2ToR3UnchangedOtherHosts=2,
    r2ToR3ChangedMethods=5, all50JavaByteEqualAcceptedR2=True,
    exactInstructionRegisterDirectiveAndResolvedTargetsEqual=True,
    terminalLabelsAdjacentToSameReturn=True, noFieldsOrOutsideMethodChange=True,
    configurationChangedValues=4, configurationAllOtherBytesRetained=True,
    reflectionDeclarationsIndependentlyMatched=True, frozenAuthorTools=9,
    generatedArtifactsAccepted=False, productionWrites=False, testsRun=False, applicationExecuted=False)
save(O / 'SOURCE-STRUCTURE.json', dict(verified=summary, changedMethods=changed_methods,
    exactProductionChanges=changes, historicalR2NonSourceToolPinDrift=historical_tool_drift))
save(O / 'SOURCE-INPUT-PINS.json', dict(inputs=sorted(pins.values(), key=lambda row: row['path']), verified=summary))
save(O / 'SOURCE-RESULT.json', dict(accepted=True, findings=[], counts=dict(P1=0, P2=0, P3=0),
    sourceSealSha256=SOURCE_SEAL,
    inputPinsFile=(O / 'SOURCE-INPUT-PINS.json').relative_to(R).as_posix(),
    inputPinsSha256=sha((O / 'SOURCE-INPUT-PINS.json').read_bytes()), inputPinsCount=len(pins),
    inputPinsArrayKey='inputs', verified=summary,
    runtimeVerified=False, generatedAcceptance='PENDING_ACTUAL_R3_STRICT_READBACK',
    boundary='Accepted r2 source behavior plus independently reconstructed r3 terminal-label representation only. Read-only source reception does not certify generated ABI, assembled encoding, ART or device behavior.'))
print(json.dumps(dict(status='r3_source_increment_accepted', sourceSeal=SOURCE_SEAL,
    inputPinsCount=len(pins), resultSha256=sha((O / 'SOURCE-RESULT.json').read_bytes()),
    inputPinsSha256=sha((O / 'SOURCE-INPUT-PINS.json').read_bytes()), verified=summary)))
