"""Read-only static inspection of the assigned frozen candidate; outputs stay beside this file.

No candidate scripts, application classes, parsers, builds, devices or test cases are executed.
Only explicitly selected existing pure smali text normalizer functions are evaluated.
"""
from pathlib import Path
import ast
import difflib
import hashlib
import json
import re
import struct
import subprocess

O = Path(__file__).resolve().parent
R = O.parent.parent
A = R / 'patches/v225-pause-closure-chat-20261115'
C = A / 'candidate/project'
M = 'target/java/com/hozonauto/netahome/dockcard/media/'
registry = {}

def raw(path, role):
    path = Path(path).resolve()
    data = path.read_bytes()
    pin = dict(bytes=len(data), sha256=hashlib.sha256(data).hexdigest())
    name = path.as_posix()
    if name in registry:
        assert {k: registry[name][k] for k in pin} == pin, name
        if role not in registry[name]['roles']:
            registry[name]['roles'].append(role)
    else:
        registry[name] = dict(path=name, **pin, roles=[role])
    return data

def txt(path, role='semantic-review'):
    return raw(path, role).decode('utf-8').replace('\r\n', '\n')

def obj(path, role='receipt-review'):
    return json.loads(raw(path, role))

def sha(path, role='hash-verification'):
    return hashlib.sha256(raw(path, role)).hexdigest()

def save(name, value):
    destination = (O / name).resolve()
    assert destination.is_relative_to(O)
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

def diff(name, before, after, left, right):
    destination = O / name
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_text(''.join(difflib.unified_diff(before.splitlines(True), after.splitlines(True),
                          fromfile=left, tofile=right)), encoding='utf-8')

seal = obj(A / 'FROZEN-SEAL.json')
assert sha(A / 'FROZEN-SEAL.json') == '91d91de35bf62dba0946b3ae8e31410744d0e3e661c8674159952a9dd0f557c7'
manifest = obj(A / 'FROZEN-MANIFEST.json')
assert sha(A / 'FROZEN-MANIFEST.json') == '1c3a2ee448c3743b22a40bb32e24295f9673476463d80c8db6917f356d782336'
for name, pin in manifest['files'].items():
    data = raw(A / name, 'frozen-payload-byte-verification')
    assert dict(bytes=len(data), sha256=hashlib.sha256(data).hexdigest()) == pin, name
actual = {p.relative_to(A).as_posix() for p in A.rglob('*') if p.is_file()
          and p.name not in ['FROZEN-MANIFEST.json', 'FROZEN-SEAL.json']}
assert actual == set(manifest['files'])
baseline = obj(A / 'CANDIDATE-BASELINE.json')
for name, pin in baseline.items():
    data = raw(R / name, 'production-baseline-byte-verification')
    assert dict(bytes=len(data), sha256=hashlib.sha256(data).hexdigest()) == pin, name

changes = obj(A / 'CHANGES.json')
assert changes == seal['changes'] and len(changes) == 6
for change in changes:
    relative = change['path']
    candidate = raw(C / relative, 'changed-source-semantic-review')
    assert hashlib.sha256(candidate).hexdigest() == change['after']
    before_path = A / 'before' / relative
    before = raw(before_path, 'explicit-preimage-semantic-review') if change['before'] else b''
    assert (hashlib.sha256(before).hexdigest() if change['before'] else None) == change['before']
    assert (sha(R / relative) if (R / relative).exists() else None) == change['before']
    diff('source-diffs/' + Path(relative).name + '.diff', before.decode('utf-8'), candidate.decode('utf-8'),
         str(before_path) if change['before'] else '/dev/null', str(C / relative))

def body(text, marker):
    start = text.index('{', text.index(marker))
    depth = 1
    for end in range(start + 1, len(text)):
        depth += (text[end] == '{') - (text[end] == '}')
        if depth == 0:
            return text[start + 1:end]
    raise ValueError(marker)

source_checks = {}
for key, filename, helper, start, end in [
    ('retirement', 'McLyricEngine.java', 'private static int pauseRetirementRejection(',
     '            if (sender == null || sender != session || sender.closed', ') {\n                if (confirmedPauseSelection'),
    ('observe', 'HistoricalLyricProvider.java', 'int sampleRejection(',
     '            if (!live() || sample == null || sample.track != track', ') {\n                LyricDiagnostics.record')]:
    old, new = (txt(root / M / filename) for root in [A / 'before', C])
    pos = old.index(start)
    expression = old[pos + len('            if ('):old.index(end, pos)]
    leaves = lambda expression: [re.sub(r'\s+', '', p) for p in expression.split('||')]
    grouped = re.findall(r'if \((.*?)\) return [1-9][0-9]*;', body(new, helper), re.S)
    assert leaves(expression) == [p for group in grouped for p in leaves(group)]
    source_checks[key] = dict(orderedLeaves=len(leaves(expression)), groups=len(grouped), identical=True)
e0, e1 = (txt(root / M / 'McLyricEngine.java') for root in [A / 'before', C])
t0, t1 = (body(text, 'static boolean retireHistoricalPause(') for text in [e0, e1])
tail = '                if (confirmedPauseSelection'
assert t0[t0.index(tail):] == t1[t1.index(tail):]
w0, w1 = (txt(root / M / 'OfflineMusicDiagnostics.java') for root in [A / 'before', C])
for marker in ['private static boolean sameTrace(', 'private static boolean isFailure(',
               'private static void observeFailure(', 'private static boolean retain(']:
    assert body(w0, marker) == body(w1, marker)
marker = 'private static synchronized void enqueue(final int stage,final int reason,Trace trace,final NeteaseState detail,final SearchState search,final CandidateState candidates,final OwnerState owner,final FrameState frame,final AlbumState album'
assert body(w0, marker + ')') == body(w1, marker + ',final PauseState pause)').replace('pause!=null?10:', '').replace('+(pause==null?"":pause.fields())', '')
source_checks.update(old39FilterAndMutationTailIdentical=True, oldSameTraceFailureRetentionIdentical=True,
                     oldWriterBodyIdenticalForNullPause=True)

generation_path = C / '.work/feature-generation-beot8xrt/report.json'
g = obj(generation_path)
assert sha(generation_path) == '8bec57d239ccd94b1dafac6a61839e713e332f5bf7a6dc4a09e6d9260ab692fc'
assert g['status'] == 'passed' and g['installed'] and g['inputsUnchanged'] and not g['stubInDex']
assert len(g['sources']) == 48 and len(g['generated']) == len(g['classInputs']) == 209
work = C / g['work']
for row in g['sources']:
    assert sha(C / row['path']) == row['sha256']
    assert sha(work / 'src' / Path(row['path']).relative_to('target/java')) == row['sha256']
for path, digest in g['generatorScripts'].items():
    assert sha(C / path, 'generator-semantic-review') == sha(R / path) == digest
for row in g['classInputs']:
    assert sha(work / row['path']) == row['sha256']
for row in g['generated']:
    assert sha(C / row['generatedPath']) == sha(C / row['path']) == row['sha256']
assert len(g['commands']) == 9 and all(row['exitCode'] == 0 for row in g['commands'])
arguments = obj(A / 'GENERATION-ARGUMENTS.json')
assert len(arguments['commands']) == len(g['commands'])
shortened = 0
for receipt, command in zip(arguments['commands'], g['commands']):
    assert receipt['original'] == command['argv'] and receipt['exitCode'] == 0
    assert len(receipt['original']) == len(receipt['effective'])
    for original, effective in zip(receipt['original'], receipt['effective']):
        if original != effective:
            shortened += 1
            assert Path(original).is_absolute() and Path(original).is_relative_to(work)
            assert not Path(effective).is_absolute() and (work / effective).resolve() == Path(original).resolve()
assert shortened == 420

# Evaluate only inspected pure text-processing functions, never a module's top-level driver.
namespace = dict(re=re, hashlib=hashlib)
def select_functions(path, names):
    tree = ast.parse(raw(path, 'normalizer-function-review'))
    nodes = [n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name in names
             or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in names for t in n.targets)]
    assert len(nodes) == len(names)
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(path), 'exec'), namespace)

support = R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support'
select_functions(support / 'aep_runtime.py', ['uncomment', 'canonical_smali'])
select_functions(C / 'scripts/snapshot_log_methods.py', ['sha256', 'parse_methods'])
select_functions(C / 'scripts/release_contract.py', ['outside_methods'])
namespace['_historical_normalized'] = lambda text, sig: (namespace['canonical_smali'](text), None)
select_functions(C / 'scripts/verify_release.py', ['canonical_class', '_const4_literal', '_const16_literal', 'normalized'])
canonical = lambda data: namespace['canonical_class'](data, namespace['normalized'], namespace['canonical_smali'])
delta_receipt = obj(A / 'GENERATED-DELTAS.json')
found = []
canonical_method_changes = []
for row in g['generated']:
    name = row['path']
    after = raw(C / name, 'generated-closure-byte-verification')
    before = raw(R / name, 'production-generated-byte-verification') if (R / name).exists() else None
    rb = A / 'validation-candidate/readback' / (row['class'][1:-1] + '.smali')
    assert canonical(after) == canonical(raw(rb, 'strict-readback-text-verification'))
    if before == after:
        continue
    equal = before is not None and canonical(before) == canonical(after)
    found.append(dict(path=name, before=hashlib.sha256(before).hexdigest() if before is not None else None,
                      after=hashlib.sha256(after).hexdigest(), strictCanonicalEqual=equal))
    assert raw(A / 'generated-after' / name, 'generated-delta-semantic-review') == after
    if before is not None:
        assert raw(A / 'generated-before' / name, 'generated-preimage-semantic-review') == before
    raw(A / 'generated-diffs' / (Path(name).name + '.diff'), 'generated-diff-semantic-review')
    if not equal:
        old = canonical(before) if before is not None else None
        new = canonical(after)
        previous_methods = old[2] if old is not None else {}
        for method in sorted(previous_methods.keys() | new[2].keys()):
            if previous_methods.get(method) != new[2].get(method):
                canonical_method_changes.append(dict(path=name, method=method,
                    before=method in previous_methods, after=method in new[2]))
        before_lines = json.dumps(old, ensure_ascii=False, indent=2) + '\n' if old is not None else ''
        after_lines = json.dumps(new, ensure_ascii=False, indent=2) + '\n'
        diff('canonical-diffs/' + Path(name).name + '.diff', before_lines, after_lines, 'production/' + name, 'candidate/' + name)
assert found == delta_receipt['classes']
save('GENERATED-REVIEW.json', dict(rawChangedClasses=len(found), canonicalChangedClasses=sum(not r['strictCanonicalEqual'] for r in found),
    readbackClasses=209, methods=canonical_method_changes))

template_path = R / 'patches/strict-app-owner-mainline-20261112/validate_production.py'
template = txt(template_path, 'validator-semantic-review')
assert sha(template_path) == 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60'
adaptations = [
    ('P=Path(__file__).resolve().parent;R=P.parent.parent;C=R', "P=Path(__file__).resolve().parent;R=Path('E:/muwindown/HozonMultiWindow-app-enhance');C=P/'candidate/project'"),
    ("    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'", '    gp=C/' + repr(generation_path.relative_to(C).as_posix()) + '\n    assert sha(gp)==' + repr(sha(generation_path))),
    ("assert all(sha(R/row['path'])==row['sha256'] for row in generation['sources'])", "assert all(sha(C/row['path'])==row['sha256'] for row in generation['sources'])"),
    ("assert sha(R/generation['configuration']['path'])==generation['configuration']['sha256']", "assert sha(C/generation['configuration']['path'])==generation['configuration']['sha256']"),
    ("selected={row['class']:R/row['generatedPath'] for row in generation['generated']}", "selected={row['class']:C/row['generatedPath'] for row in generation['generated']}")]
adapted = template
for before, after in adaptations:
    assert adapted.count(before) == 1
    adapted = adapted.replace(before, after)
assert hashlib.sha256(adapted.encode()).hexdigest() == obj(A / 'VALIDATION-DRIVER.json')['adaptedSha256']
assert adapted.count('assert ') == template.count('assert ')
diff('VALIDATOR-ADAPTATIONS.diff', template, adapted, str(template_path), 'candidate-adapted-driver')

v = obj(A / 'validation-candidate/REPORT.json')
assert sha(A / 'validation-candidate/REPORT.json') == 'dc13d7b510ec76bf0714857c1d4ce2c95a70040918df203c90d21d2731ec92c6'
assert v['status'] == 'passed' and v['selectedClasses'] == 209 and v['actualTargetDefinitions'] == 11312 and v['sdkDefinitions'] == 6270
assert v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
assert len(v['commands']) == 5 and all(row['exitCode'] == 0 for row in v['commands'])
assert obj(A / 'validation-candidate/READBACK-MISMATCHES.json') == []
abi = obj(A / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert sha(A / 'validation-candidate/candidate-host.dex') == v['assembledDexSha256']

compat = obj(A / 'EXPORT-COMPATIBILITY.json')
exports = R / '.work/v225-pause-closure-chat-20261115/export-validation'
assert len(compat['compatibility']) == 38
for row in compat['compatibility']:
    before = raw(exports / (str(row['input']) + '-before') / row['output'], 'real-log-export-output-byte-verification')
    after = raw(exports / (str(row['input']) + '-after') / row['output'], 'real-log-export-output-byte-verification')
    assert before == after and hashlib.sha256(after).hexdigest() == row['sha256']
for row in compat['pause']:
    path = exports / (str(row['input']) + '-after') / 'pause_boundary.json'
    pause = obj(path, 'existing-v10-zero-row-receipt-review')
    assert sha(path) == row['sha256'] and pause['rows'] == []
    assert not pause['input_partial'] and pause['stats']['rejected_rows'] == 0

semantic_files = [
    A / name for name in ['verify_frozen.py', 'generate.py', 'validate.py', 'validate_exports.py', 'check_source_contract.py',
                          'HANDOFF.md', 'SCHEMA.md', 'PLAN.md', 'SOURCE-CONTRACT.json', 'RESULT.json', 'INPUTS.json', 'ATTEMPTS.md']]
semantic_files += [C / ('scripts/' + name) for name in ['album_tie_export.py', 'f10_contract.py', 'offline_music_export.py', 'pause_boundary_export.py']]
semantic_files += [C / M / 'LyricDiagnosticStore.java', support / 'CandidateAssembler.java']
semantic_files += [R / ('patches/pause-boundary-mainline-20261115/' + name) for name in ['integrate.py', 'generate.py', 'validate_production.py', 'finalize_production.py']]
semantic_files += [R / 'patches/v225-static-closure-dispatch-20261115/PAUSE-CANDIDATE-RECEPTION.json']
semantic_files += [R / ('docs/' + name) for name in ['music-album-tie-schema.md', 'music-delegate-schema.md', 'release-tools-implementation.md', 'logging-isolation-offline.md', 'diagnostics-v211-package.md', 'agent-operating-memory.md']]
semantic_files += [R.parent / ('specs/enhancement-roadmap/' + name) for name in ['tickets/04-logging-reliability.md', 'research/13-logging-isolation-contract.md']]
semantic_files += [Path('C:/Users/W/.agents/skills/code-review/SKILL.md'), Path('C:/Users/W/.agents/skills/app-enhance/SKILL.md'),
                   Path('C:/Users/W/.agents/skills/app-enhance/references/sop.md'), Path('C:/Users/W/.agents/skills/app-enhance/references/smali.md'),
                   Path('C:/Users/W/.codex/plugins/cache/openai-api-curated/superpowers/d420d130/skills/using-superpowers/SKILL.md')]
for path in semantic_files:
    raw(path, 'semantic-review')

save('STATIC-CHECKS.json', dict(status='passed', scope='static-content-inspection-only',
    sealSha256=sha(A / 'FROZEN-SEAL.json'), manifestSha256=sha(A / 'FROZEN-MANIFEST.json'), frozenFiles=len(actual),
    frozenBytes=sum(pin['bytes'] for pin in manifest['files'].values()), productionInputs=len(baseline),
    sourceChecks=source_checks, sources=48, classes=209, shortenedArguments=shortened,
    validatorPathAdaptations=5, rawGeneratedChanges=19, canonicalGeneratedChanges=6, strictReadbackClasses=209,
    oldOutputsByteEqual=38, newV10RuntimeRows=0, candidateOrProductionWrites=False, deviceOperations=0,
    unitTestsRun=False, applicationOrParserExecuted=False, generationOrAssemblyRerun=False, fullApkOrAepBuilt=False))
save('INPUT-HASHES.json', dict(schema='pause-standards-review-inputs-v1', date='2026-11-15',
    baselineHead='bd8b81a8cb022682099614eaf35b9a4fbb418585',
    roles='frozen-payload-byte-verification does not imply semantic review; explicit semantic roles distinguish read evidence.',
    files=sorted(registry.values(), key=lambda row: row['path'])))
print(json.dumps(dict(status='passed', inputs=len(registry), sources=48, classes=209, shortenedArguments=shortened,
    rawChanges=19, canonicalChanges=6, readback=209, oldOutputs=38, productionInputs=len(baseline))))
