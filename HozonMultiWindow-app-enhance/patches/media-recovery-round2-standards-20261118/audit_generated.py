"""Independently read generation and API28 artifacts; write only review receipts."""
from pathlib import Path
import ast
import difflib
import hashlib
import json
import re
import sys

OUT = Path(__file__).resolve().parent
ROOT = OUT.parent.parent
C = ROOT / 'patches/media-recovery-round2-20261118'
assert sys.dont_write_bytecode and not sys.flags.optimize

def read(path):
    return json.loads(path.read_bytes())

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

pin_paths = set()

def pin(path):
    assert path.is_file(), path
    pin_paths.add(path)
    return path

def pinned_json(path):
    return read(pin(path))

source_review = pinned_json(OUT / 'RESULT.json')
tools_review = pinned_json(OUT / 'TOOLS-REVIEW.json')
repair_review = pinned_json(OUT / 'TOOLS-REGISTER-REVIEW.json')
assert source_review['acceptedForStaticIntegration'] is True
assert tools_review['accepted'] is True
assert repair_review['accepted'] is True
superseded = {
    'patches/media-recovery-round2-20261118/inspect_generated.py': '4da9a53c051694f1fb2db7e72ea93c75b717e02e90e50ef1060b17ace63ef207',
    'patches/media-recovery-round2-20261118/receive_generated_reviews.py': '57904a9713a5ab05125852377be5968e141faefa5ffa7f1be11a0630ebc7dc65',
}
for row in tools_review['inputPins']:
    if row['path'] in superseded:
        assert row['sha256'] == superseded[row['path']]
        assert sha(pin(C / 'before-checker-fix' / Path(row['path']).name)) == row['sha256']
        continue
    path = pin(ROOT / row['path'])
    assert sha(path) == row['sha256'] and path.stat().st_size == row['bytes'], path
for row in repair_review['inputPins']:
    path = pin(ROOT / row['path'])
    assert sha(path) == row['sha256'] and path.stat().st_size == row['bytes'], path
execution = pinned_json(C / 'PRODUCTION-GENERATION-EXECUTION.json')
application = pinned_json(C / 'APPLICATION.json')
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
gp = pin(ROOT / execution['report'])
assert sha(gp) == execution['sha256']
assert execution['report'] == '.work/feature-generation-2dmdukg6/report.json'
assert execution['sha256'] == '56672ce6f561c8aa673cfbf24d32763fb31df1610b9aa35e3940f1f868b1ccb0'
generation = read(gp)
assert generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged'] and not generation['stubInDex']
assert all(row['exitCode'] == 0 for row in generation['commands'])
old_path = pin(ROOT / application['beforeGeneration']['path'])
assert sha(old_path) == application['beforeGeneration']['sha256']
old_plan = pinned_json(C / 'before/release-plan.json')
assert old_plan['featureGeneration'] == {'report': application['beforeGeneration']['path'], 'sha256': application['beforeGeneration']['sha256']}
previous = read(old_path)
assert generation['generatorScripts'] == previous['generatorScripts']
assert generation['configuration'] == previous['configuration']
for rel, digest in generation['generatorScripts'].items():
    assert sha(pin(ROOT / rel)) == digest, rel
for row in [generation['configuration'], generation['driver']]:
    assert sha(pin(ROOT / row['path'])) == row['sha256'], row['path']
assert generation['driver']['api'] == 28 and generation['driver']['opcodes'] == 'Opcodes(28,-1)' and generation['driver']['baksmaliOptions'] == 'defaults'
old_sources = {row['path']: row['sha256'] for row in previous['sources']}
new_sources = {row['path']: row['sha256'] for row in generation['sources']}
assert len(new_sources) == 48 and new_sources.keys() == old_sources.keys()
assert {rel: digest for rel, digest in new_sources.items() if digest != old_sources[rel]} == source_review['candidateSources']
for row in generation['sources'] + generation['generated']:
    assert sha(pin(ROOT / row['path'])) == row['sha256'], row['path']
for row in generation['generated']:
    assert sha(pin(ROOT / row['generatedPath'])) == row['sha256'], row['generatedPath']
for row in generation['classInputs']:
    assert sha(ROOT / generation['work'] / row['path']) == row['sha256'], row['path']
assert len(generation['classInputs']) == 209
assert not generation['closure']['unresolvedClasses'] and not generation['staticChecks']['errors']

# Extract only the already reviewed pure canonicalization helpers; no production
# module is imported or executed, and all whole-file hashes remain in inputPins.
namespace = {'re': re, 'hashlib': hashlib}
def extract(path, names):
    tree = ast.parse(pin(path).read_bytes())
    nodes = [node for node in tree.body if isinstance(node, ast.FunctionDef) and node.name in names]
    assert {node.name for node in nodes} == set(names)
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(path), 'exec'), namespace)

cfg = read(ROOT / 'metadata/local-tools.json')
extract(ROOT / cfg['toolRoot'] / 'scripts/aep_runtime.py', ['uncomment', 'canonical_smali'])
extract(ROOT / 'scripts/snapshot_log_methods.py', ['sha256', 'parse_methods'])
extract(ROOT / 'scripts/release_contract.py', ['outside_methods'])
extract(ROOT / 'scripts/verify_release.py', ['canonical_class', 'normalized'])
namespace['_historical_normalized'] = lambda text, signature: (namespace['canonical_smali'](text), None)
namespace['_const4_literal'] = re.compile(r'^(const/4 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')
namespace['_const16_literal'] = re.compile(r'^(const/16 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')
def canonical(path):
    return namespace['canonical_class'](path.read_bytes(), namespace['normalized'], namespace['canonical_smali'])

old_classes = {row['class']: row for row in previous['generated']}
new_classes = {row['class']: row for row in generation['generated']}
assert old_classes.keys() == new_classes.keys() and len(new_classes) == 209
left, right = {}, {}
raw_changed = set()
for owner in sorted(new_classes):
    old, new = old_classes[owner], new_classes[owner]
    old_generated = ROOT / old['generatedPath']
    assert sha(old_generated) == old['sha256'], owner
    left[owner], right[owner] = canonical(old_generated), canonical(ROOT / new['path'])
    if old['sha256'] != new['sha256']:
        raw_changed.add(owner)

prefix = 'Lcom/hozonauto/netahome/dockcard/media/sources/'
B, N, S = [prefix + name + ';' for name in ['BrowserSession', 'NetaControls', 'SourceRuntime']]
renames, extra = {}, {}
for owner in [B, N]:
    old = {key: text for key, text in left[owner][2].items() if key.startswith('access$') and text.splitlines()[0].startswith('.method static synthetic ')}
    new = {key: text for key, text in right[owner][2].items() if key.startswith('access$') and text.splitlines()[0].startswith('.method static synthetic ')}
    used = set()
    for key, text in old.items():
        matches = [signature for signature, body in new.items() if body.splitlines()[1:] == text.splitlines()[1:]]
        assert len(matches) == 1 and matches[0] not in used, (owner, key)
        used.add(matches[0]); renames[owner + '->' + key] = owner + '->' + matches[0]
    extra[owner] = set(new) - used
    assert len(extra[owner]) == 1
    key = next(iter(extra[owner]))
    expected = ['.registers 1', 'invoke-direct {p0}, ' + B + '->recoverNetaControls()V', 'return-void'] if owner == B else ['.registers 2', 'iput-boolean p1, p0, ' + N + '->sessionDestroyed:Z', 'return p1']
    assert new[key].splitlines()[1:-1] == expected
    assert key.endswith('(' + B + ')V' if owner == B else '(' + N + 'Z)Z')
pattern = '|'.join(re.escape(key) for key in sorted(renames, key=len, reverse=True))
added_allowed = {B: {'recoverNetaControls()V'}, N: {'retryable()Z'}, S: {'browserRouteAttached(' + B + prefix + 'SelectionGuard$Stamp;)V'}}
changed_allowed = {B: {'attach(Landroid/media/session/MediaController;)V'}, prefix + 'BrowserSession$2;': {'onMetadataChanged(Landroid/media/MediaMetadata;)V', 'onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V'}, prefix + 'NetaControls$3;': {'onSessionDestroyed()V'}}
semantic = set()
diffs = []
for owner in sorted(new_classes):
    before, after = left[owner], right[owner]
    assert before[0] == after[0] and before[1][0] == after[1][0], owner
    bf, af = before[1][1], after[1][1]
    if owner == N:
        assert af.keys() - bf.keys() == {'sessionDestroyed:Z'} and not bf.keys() - af.keys()
        assert af['sessionDestroyed:Z'] == ('.field private sessionDestroyed:Z',)
        assert all(af[key] == value for key, value in bf.items())
    else:
        assert bf == af, owner
    transformed = {}
    for key, body in before[2].items():
        next_key = renames.get(owner + '->' + key, owner + '->' + key).split('->', 1)[1]
        header, *rows = body.splitlines()
        header = header.replace(' ' + key, ' ' + next_key)
        updated = re.sub(pattern, lambda match: renames[match[0]], '\n'.join(rows))
        assert next_key not in transformed
        transformed[next_key] = '\n'.join([header, *updated.splitlines()])
    actual = after[2]
    added, removed = actual.keys() - transformed.keys(), transformed.keys() - actual.keys()
    assert added == added_allowed.get(owner, set()) | extra.get(owner, set()) and not removed, owner
    changed = {key for key in transformed if transformed[key] != actual[key]}
    assert changed == changed_allowed.get(owner, set()), (owner, changed)
    if added or changed:
        semantic.add(owner)
        for key in sorted(added | changed):
            old_rows = [line + '\n' for line in transformed.get(key, '').splitlines()]
            new_rows = [line + '\n' for line in actual[key].splitlines()]
            diffs.extend(difflib.unified_diff(old_rows, new_rows, fromfile=owner + ' before ' + key, tofile=owner + ' after ' + key))
assert semantic == set(added_allowed) | set(changed_allowed) and len(semantic) == 5
deltas = pinned_json(C / 'GENERATED-DELTAS.json')
assert deltas['status'] == 'exact_recovery_deltas_verified' and deltas['generationSha256'] == sha(gp)
assert deltas['executableChangedClasses'] == len(semantic) and deltas['rawChangedClasses'] == len(raw_changed)
assert {row['className'] for row in deltas['classes']} == raw_changed

validation_dir = C / 'validation-candidate'
validation = pinned_json(validation_dir / 'REPORT.json')
assert validation['status'] == 'passed' and validation['sourceGenerationSha256'] == sha(gp)
assert validation['selectedClasses'] == validation['generatedClasses'] == 209 and validation['sdkDefinitions'] == 6270
assert validation['strictDebugOnlyReadbackEqual'] and validation['actualTargetUnchangedDuringValidation']
assert len(validation['commands']) == 5 and all(row['exitCode'] == 0 for row in validation['commands'])
assert {row['label'] for row in validation['commands']} == {'compile-drivers', 'assemble-selected-union-api28', 'readback-selected-union', 'compile-locals-reader', 'readback-host-locals'}
abi = pinned_json(validation_dir / 'SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert pinned_json(validation_dir / 'READBACK-MISMATCHES.json') == []
assert sha(pin(validation_dir / 'candidate-host.dex')) == validation['assembledDexSha256']
host_inputs = pinned_json(validation_dir / 'ACTUAL-HOST-INPUTS.json')
assert len(host_inputs) == validation['actualTargetDefinitions']
for rel, digest in host_inputs.items():
    assert rel.startswith('target/decoded/') and sha(ROOT / rel) == digest, rel
readback_equal = 0
for owner, row in new_classes.items():
    rb = pin(validation_dir / 'readback' / (owner[1:-1] + '.smali'))
    assert canonical(ROOT / row['path']) == canonical(rb), owner
    readback_equal += 1
assert readback_equal == 209
pin(C / 'PRODUCTION-VALIDATION-DRIVER.json')
pin(C / 'production-generation.stdout.txt'); pin(C / 'production-generation.stderr.txt')
for path in sorted((validation_dir / 'logs').glob('*.txt')):
    pin(path)
for rel, row in read(ROOT / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')['unrelatedFiles'].items():
    assert sha(ROOT / rel) == row['sha256'] and (ROOT / rel).stat().st_size == row['bytes'], rel
assert read(ROOT / 'metadata/release-plan.json')['reviewed'] is False

(OUT / 'GENERATED-EXECUTABLE-DIFF.txt').write_text(''.join(diffs), encoding='utf-8', newline='\n')
pins = [{'path': path.relative_to(ROOT).as_posix(), 'sha256': sha(path), 'bytes': path.stat().st_size} for path in sorted(pin_paths)]
result = {
    'axis': 'standards', 'stage': 'generated-output-review', 'accepted': True,
    'P1': 0, 'P2': 0, 'P3': 0, 'findings': [], 'generationSha256': sha(gp), 'inputPins': pins,
    'sources': 48, 'generatedClasses': 209, 'compiledClassFiles': len(generation['classInputs']),
    'rawChangedClasses': len(raw_changed), 'executableChangedClasses': len(semantic),
    'semanticClasses': sorted(semantic), 'sourceCandidatesExact': True,
    'classFieldMethodWhitelistExact': True, 'strictReadbackClassesIndependentlyCompared': readback_equal,
    'actualHostInputsIndependentlyHashed': len(host_inputs), 'sdkDefinitions': validation['sdkDefinitions'],
    'allCommandsExitZero': True, 'newBridgeBodiesExact': True,
    'fullApkBuilt': False, 'deviceOperations': 0, 'unitTestsRun': False, 'runtimeVerified': False,
    'limitations': ['Static source/generation/ABI/assembly/readback receipt; does not establish runtime vehicle behavior or incident root cause.', 'Final metadata integration is performed by root after both generated receptions.'],
}
with (OUT / 'GENERATED-RECEPTION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps({key: result[key] for key in ['accepted', 'generationSha256', 'sources', 'generatedClasses', 'rawChangedClasses', 'executableChangedClasses', 'strictReadbackClassesIndependentlyCompared', 'actualHostInputsIndependentlyHashed']}, ensure_ascii=False))
