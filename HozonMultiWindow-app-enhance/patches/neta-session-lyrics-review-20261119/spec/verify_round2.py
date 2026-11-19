from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
R = HERE.parents[2]
B = HERE / 'round2'
sys.dont_write_bytecode = True
sys.path.insert(0, str(R / 'scripts'))
from smali_static_checks import definition


def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def located(path):
    value = Path(path)
    return value if value.is_absolute() else R / value


def pin(row, path=None):
    path = located(row['path']) if path is None else path
    assert path.is_file() and sha(path) == row['sha256'], str(path)
    assert 'bytes' not in row or path.stat().st_size == row['bytes'], str(path)


inputs = read(B / 'INPUTS.json')['pins']
for row in inputs:
    pin(row)
    pin(row, located(row['snapshot']))
manifest = read(B / 'CANDIDATE.json')
assert sha(B / 'CANDIDATE.json') == '0ce48b58cc4e9c99f016cea5583b87b78382f1974240fb004b24e324b7213558'
changed_sources = {row['relative']: row['candidate']['sha256'] for row in manifest['candidateFiles']}
assert len(changed_sources) == 4
for row in manifest['candidateFiles']:
    pin(row['candidate'])
    pin(row['candidate'], B / 'candidate' / row['relative'])

adapter = read(R / 'patches/neta-source-static-20261119/GENERATION-ADAPTER-r2.json')
pin(adapter['template'])
pin(adapter['adapter'])
text = located(adapter['template']['path']).read_text(encoding='utf-8')
for binding in adapter['bindings']:
    assert text.count(binding['before']) == binding['occurrences']
    text = text.replace(binding['before'], binding['after'])
assert text == located(adapter['adapter']['path']).read_text(encoding='utf-8')
assert adapter['assertionsChanged'] is False and adapter['installArgumentUsed'] is False

generation_path = R / '.work/neta-source-static-20261119/candidate-generation-r2-2e3yexgs/report.json'
assert sha(generation_path) == 'd429cf896137ab711a8be88350a274bd44b84a3f27652e7cac5da89d8d71b839'
g = read(generation_path)
work = R / g['work']
assert g['status'] == 'passed' and g['installed'] is False
assert g['inputsUnchanged'] is True and g['stubInDex'] is False
assert len(g['sources']) == 49 and len(g['classInputs']) == len(g['generated']) == 211
assert not g['closure']['unresolvedClasses'] and not g['staticChecks']['errors']
assert all(row['exitCode'] == 0 for row in g['commands'])
assert [row['label'] for row in g['commands']] == ['java-version', 'javac-version', 'd8-version', 'compile-stubs', 'compile-features', 'javap-features', 'd8', 'compile-driver', 'disassemble-classes']
source_root = R / adapter['sourceRoot']
for row in g['sources']:
    pin(row)
    relative = located(row['path']).relative_to(source_root)
    pin(row, work / 'src' / relative)
    key = 'target/java/' + relative.as_posix()
    assert row['sha256'] == (changed_sources[key] if key in changed_sources else sha(R / key)), key
for row in g['classInputs']:
    pin(row, work / row['path'])
for row in g['generated'] + g['dex']:
    pin(dict(path=row.get('generatedPath', row['path']), sha256=row['sha256']))
for row in g['tools'].values():
    pin(row)
for path, digest in g['generatorScripts'].items():
    pin(dict(path=path, sha256=digest))

closure = read(R / 'patches/neta-source-static-20261119/CLASS-CLOSURE-r2.json')
assert sha(R / 'patches/neta-source-static-20261119/CLASS-CLOSURE-r2.json') == '6432ab6fdeca0266b02e71fb8855e687096075b158d940310c6e61780d00961f'
assert closure['sourceGeneration']['sha256'] == sha(generation_path)
assert closure['classes'] == 211 and closure['changedClasses'] == 14 and closure['newClasses'] == 2 and closure['unchangedClasses'] == 197
actual_changed = []
for row in closure['classesByOwner']:
    pin(dict(path=row['generatedPath'], sha256=row['sha256'], bytes=row['bytes']))
    pin(row['classFile'])
    item = definition(located(row['generatedPath']).read_bytes())
    assert item['owner'] == row['owner'] and sorted(item['methods']) == row['methods'] and sorted(item['fields']) == row['fields']
    if row['new']:
        assert not located(row['productionPath']).exists()
    else:
        assert sha(located(row['productionPath'])) == row['productionSha256']
    if row['changed']:
        actual_changed.append(row['owner'])
assert len(actual_changed) == 14

logs = []
for path in sorted((work / 'logs').glob('*')):
    if path.is_file():
        logs.append(dict(path=path.relative_to(R).as_posix(), bytes=path.stat().st_size, sha256=sha(path)))
assert len(logs) == 18
result = dict(status='passed', inputSnapshots=len(inputs), manifestSources=4, generationSources=49,
              classFiles=211, generatedSmali=211, changedIncludingNew=14, existingChanged=12, new=2,
              unchanged=197, commandExitCodes={row['label']: row['exitCode'] for row in g['commands']},
              toolHashesChecked=len(g['tools']), generatorScriptsChecked=len(g['generatorScripts']),
              unresolvedClasses=0, staticErrors=0, installed=False, productionWrites=False,
              runtimeVerified=False, logs=logs, changedOwners=actual_changed)
(B / 'INDEPENDENT-VERIFICATION.json').write_text(json.dumps(result, indent=2) + '\n', encoding='utf-8')
print(json.dumps({key: value for key, value in result.items() if key not in ['logs', 'changedOwners']}))
