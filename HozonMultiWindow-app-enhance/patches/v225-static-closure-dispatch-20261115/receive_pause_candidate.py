"""Root's read-only reception of the frozen pause diagnostic candidate."""
from pathlib import Path
import ast
import hashlib
import json
import re
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
A = R / 'patches/v225-pause-closure-chat-20261115'
C = A / 'candidate/project'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def pin(path):
    return dict(bytes=path.stat().st_size, sha256=sha(path))

def load(path):
    return json.loads(path.read_bytes())

seal_path = A / 'FROZEN-SEAL.json'
assert sha(seal_path) == '91d91de35bf62dba0946b3ae8e31410744d0e3e661c8674159952a9dd0f557c7'
seal = load(seal_path)
assert pin(A / 'FROZEN-MANIFEST.json') == seal['manifest']
files = load(A / 'FROZEN-MANIFEST.json')['files']
actual = {p.relative_to(A).as_posix(): pin(p) for p in A.rglob('*')
          if p.is_file() and p.name not in ['FROZEN-MANIFEST.json', 'FROZEN-SEAL.json']}
assert actual == files and len(files) == 1918
assert sum(row['bytes'] for row in files.values()) == 54178638
for name, expected in seal['pins'].items():
    assert pin(A / name) == expected, name
baseline = load(A / 'CANDIDATE-BASELINE.json')
assert len(baseline) == 178
for name, expected in baseline.items():
    assert pin(R / name) == expected, name
changes = load(A / 'CHANGES.json')
for row in changes:
    path = R / row['path']
    assert (sha(path) if path.exists() else None) == row['before'], row['path']
    assert sha(C / row['path']) == row['after'], row['path']
    if row['before'] is not None:
        assert sha(A / 'before' / row['path']) == row['before'], row['path']

generation_path = C / '.work/feature-generation-beot8xrt/report.json'
generation = load(generation_path)
assert generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged']
assert generation['stubInDex'] is False and len(generation['sources']) == 48
assert len(generation['generated']) == 209
assert not generation['closure']['unresolvedClasses'] and not generation['staticChecks']['errors']
for name, expected in generation['generatorScripts'].items():
    assert sha(R / name) == sha(C / name) == expected, name
for row in generation['sources'] + generation['compileOnlyStubs'] + generation['hostContracts']:
    assert sha(C / row['path']) == row['sha256'], row['path']
for row in generation['generated']:
    assert sha(C / row['generatedPath']) == sha(C / row['path']) == row['sha256'], row['path']
assert {row['class'] for row in generation['generated']} == set(generation['dexClasses'])

arguments = load(A / 'GENERATION-ARGUMENTS.json')
assert arguments['generatorSha256'] == sha(R / 'scripts/regenerate_features.py')
assert len(arguments['commands']) == len(generation['commands']) == 9
work = C / generation['work']
changed_arguments = []
for index, (record, command) in enumerate(zip(arguments['commands'], generation['commands'])):
    before, after = record['original'], record['effective']
    assert before == command['argv'] and len(before) == len(after) and before[0] == after[0]
    assert record['exitCode'] == command['exitCode'] == 0
    assert record['originalChars'] == len(subprocess.list2cmdline(before))
    assert record['effectiveChars'] == len(subprocess.list2cmdline(after)) < 32767
    for i, (old, new) in enumerate(zip(before, after)):
        if old != new:
            assert i > 0 and record['originalChars'] > 30000
            absolute, relative = Path(old), Path(new)
            assert absolute.is_absolute() and absolute.is_relative_to(work) and not relative.is_absolute()
            assert absolute.resolve() == (work / relative).resolve() and absolute.exists()
            changed_arguments.append(dict(command=index, argument=i))

template = R / 'patches/strict-app-owner-mainline-20261112/validate_production.py'
driver = load(A / 'VALIDATION-DRIVER.json')
assert sha(template) == driver['templateSha256'] == 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60'
source = template.read_text('utf-8')
adaptations = [
    ('P=Path(__file__).resolve().parent;R=P.parent.parent;C=R',
     "P=Path(__file__).resolve().parent;R=Path('E:/muwindown/HozonMultiWindow-app-enhance');C=P/'candidate/project'"),
    ("    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'",
     '    gp=C/' + repr(generation_path.relative_to(C).as_posix()) + '\n    assert sha(gp)==' + repr(sha(generation_path))),
    ("assert all(sha(R/row['path'])==row['sha256'] for row in generation['sources'])", "assert all(sha(C/row['path'])==row['sha256'] for row in generation['sources'])"),
    ("assert sha(R/generation['configuration']['path'])==generation['configuration']['sha256']", "assert sha(C/generation['configuration']['path'])==generation['configuration']['sha256']"),
    ("selected={row['class']:R/row['generatedPath'] for row in generation['generated']}", "selected={row['class']:C/row['generatedPath'] for row in generation['generated']}")]
for before, after in adaptations:
    assert source.count(before) == 1
    source = source.replace(before, after)
assert hashlib.sha256(source.encode()).hexdigest() == driver['adaptedSha256']
assert driver['adaptations'] == [a for a, b in adaptations]
assert source.count('assert ') == template.read_text('utf-8').count('assert ')
validation = load(A / 'validation-candidate/REPORT.json')
assert validation['status'] == 'passed' and validation['strictDebugOnlyReadbackEqual']
assert validation['selectedClasses'] == 209 and validation['actualTargetDefinitions'] == 11312
assert validation['sdkDefinitions'] == 6270 and validation['actualTargetUnchangedDuringValidation']
assert len(validation['commands']) == 5 and all(c['exitCode'] == 0 for c in validation['commands'])
abi = load(A / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
host_inputs = load(A / 'validation-candidate/ACTUAL-HOST-INPUTS.json')
for name, expected in host_inputs.items():
    assert sha(R / name) == expected, name

# Independently apply the unchanged production strict normalizer to every generated class/readback.
sys.path[:0] = [str(R / 'scripts'), str(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support')]
from regenerate_logging import TOOL_HASHES
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali
normalizer = R / 'scripts/verify_release.py'
nodes = [n for n in ast.parse(normalizer.read_bytes()).body
         if isinstance(n, ast.FunctionDef) and n.name in ['canonical_class', 'normalized']
         or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ['_const4_literal', '_const16_literal'] for t in n.targets)]
assert len(nodes) == 4 and sha(normalizer) == validation['canonicalSourceSha256']
ns = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
          _historical_normalized=lambda text, sig: (canonical_smali(text), None))
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(normalizer), 'exec'), ns)
def canonical(path):
    return ns['canonical_class'](path.read_bytes(), ns['normalized'], canonical_smali)
raw_changed, canonical_changed = [], []
for row in generation['generated']:
    generated = C / row['generatedPath']
    readback = A / 'validation-candidate/readback' / (row['class'][1:-1] + '.smali')
    assert canonical(generated) == canonical(readback), row['class']
    old = R / row['path']
    if not old.exists() or sha(old) != row['sha256']:
        raw_changed.append(row['path'])
        if not old.exists() or canonical(old) != canonical(generated):
            canonical_changed.append(row['path'])
assert len(raw_changed) == 19 and len(canonical_changed) == 6
deltas = load(A / 'GENERATED-DELTAS.json')
assert {r['path'] for r in deltas['classes']} == set(raw_changed)
assert {r['path'] for r in deltas['classes'] if not r['strictCanonicalEqual']} == set(canonical_changed)

exports = load(A / 'EXPORT-COMPATIBILITY.json')
assert exports['status'] == 'passed' and not exports['unitTestsRun'] and not exports['simulatedRows']
assert exports['newV10RuntimeSamples'] == 0
assert len(exports['commands']) == 4 and all(c['exitCode'] == 0 for c in exports['commands'])
for row in exports['inputs']:
    assert pin(R / row['path']) == {k: row[k] for k in ['bytes', 'sha256']}
assert len(exports['compatibility']) == 38
export_root = R / '.work/v225-pause-closure-chat-20261115/export-validation'
for row in exports['compatibility']:
    before = export_root / (str(row['input']) + '-before') / row['output']
    after = export_root / (str(row['input']) + '-after') / row['output']
    assert row['byteEqual'] and sha(before) == sha(after) == row['sha256']
for row in exports['pause']:
    output = export_root / (str(row['input']) + '-after') / 'pause_boundary.json'
    assert sha(output) == row['sha256'] and row['rows'] == row['rejected'] == 0

receipt = dict(status='received', manifest=pin(A / 'FROZEN-MANIFEST.json'), seal=pin(seal_path),
    payloadFiles=len(files), payloadBytes=sum(r['bytes'] for r in files.values()),
    productionBaselineEntries=len(baseline), actualHostInputs=len(host_inputs), sourceDeltas=len(changes),
    generator=pin(R / 'scripts/regenerate_features.py'), generation=pin(generation_path),
    generationCommands=9, equivalentShortenedArguments=len(changed_arguments),
    validatorExactPathAdaptations=len(adaptations), validation=pin(A / 'validation-candidate/REPORT.json'),
    strictReadbackClasses=209, rawChangedClasses=raw_changed, canonicalChangedClasses=canonical_changed,
    oldRealLogOutputsIndependentlyByteCompared=38, newV10RealRows=0,
    runtimeVerified=False, productionApplied=False, independentReviewPending=True,
    boundary='Read-only root reception. Diagnostic candidate is not a business repair or runtime acceptance.')
(P / 'PAUSE-CANDIDATE-RECEPTION.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({k: receipt[k] for k in ['status', 'payloadFiles', 'payloadBytes', 'productionBaselineEntries', 'actualHostInputs', 'equivalentShortenedArguments', 'strictReadbackClasses']}, ensure_ascii=False))
