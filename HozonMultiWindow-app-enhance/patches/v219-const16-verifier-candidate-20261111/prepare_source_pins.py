"""Bind candidate helpers and previously sealed tools; write only this candidate directory."""
import hashlib
import json
from datetime import datetime
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
FAILURE = ROOT / 'patches/v219-sr-routing-diagnostics-release-20261111'


def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            value.update(block)
    return value.hexdigest()


def row(path):
    return dict(sha256=sha(path), sizeBytes=path.stat().st_size)


assert Path.cwd().resolve() == ROOT and not __import__('sys').flags.optimize
manifest_path = FAILURE / 'FAILED-SHA256.json'
assert sha(manifest_path) == 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19'
manifest = json.loads(manifest_path.read_bytes())['files']
bindings_path = FAILURE / 'FAILURE-TOOL-BINDINGS.json'
assert row(bindings_path) == manifest[bindings_path.relative_to(ROOT).as_posix()]
binding_raw = bindings_path.read_bytes()
bindings = json.loads(binding_raw)
for text, expected in bindings['bindings'].items():
    assert row(Path(text)) == expected, text
runtime_path = FAILURE / 'tool-snapshots/.tools/app-enhance/scripts/aep_runtime.py'
assert row(runtime_path) == manifest[runtime_path.relative_to(ROOT).as_posix()]
assert row(runtime_path) == row(ROOT / '.tools/app-enhance/scripts/aep_runtime.py')
for relative, raw in [('provenance/FAILURE-TOOL-BINDINGS.json', binding_raw),
                      ('before/.tools/app-enhance/scripts/aep_runtime.py', runtime_path.read_bytes())]:
    path = HERE / relative
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as output:
        output.write(raw)
initial = json.loads((HERE / 'INITIAL-SOURCE-PINS.json').read_bytes())
comparison = json.loads((HERE / 'FROZEN-METHOD-COMPARISON.json').read_bytes())
local = {p.relative_to(ROOT).as_posix(): row(p) for folder in ('before', 'candidate')
         for p in sorted((HERE / folder).rglob('*')) if p.is_file()}
for p in sorted(HERE.glob('*.py')):
    local[p.relative_to(ROOT).as_posix()] = row(p)
external = dict(initial['external'])
external[manifest_path.relative_to(ROOT).as_posix()] = row(manifest_path)
external[bindings_path.relative_to(ROOT).as_posix()] = row(bindings_path)
runtime_relative = runtime_path.relative_to(ROOT).as_posix()
external[runtime_relative] = row(runtime_path)
result = dict(schemaVersion=1, scope='verification-only-candidate-source-pins',
    preparedAt=datetime.now().astimezone().isoformat(timespec='milliseconds'),
    originalFailureManifest=dict(path=manifest_path.relative_to(ROOT).as_posix(), **row(manifest_path)),
    externalEvidence=external, localSnapshotsAndScripts=local,
    changes=initial['changes'], historicalBaselineSha256=comparison['baselineFileSha256'],
    historicalNormalizedSourceSha256=comparison['historicalNormalizedSourceSha256'],
    sealedCorpusReference=dict(path=(HERE / 'FROZEN-METHOD-COMPARISON.json').relative_to(ROOT).as_posix(),
                              **row(HERE / 'FROZEN-METHOD-COMPARISON.json'), classes=184, methods=1631, localSnapshots=368),
    previouslySealedToolBindings=bindings['bindings'], toolBindingCount=len(bindings['bindings']),
    originalDisassembler=bindings['originalDisassembler'], api=bindings['api'], artVersion=bindings['artVersion'],
    currentExternalBindingsActuallyChecked=True, noCompilerOrDisassemblerExecuted=True,
    bindingReplayScope='Previously sealed diagnostic provenance; current stage only hashes existing files. Future candidate verification uses local source snapshots and fixed original evidence, independent of live production verifier changes.',
    releaseAccepted=False)
with (HERE / 'SOURCE-PINS.json').open('x', encoding='utf-8') as output:
    json.dump(result, output, ensure_ascii=False, indent=2)
    output.write('\n')
print(json.dumps(dict(status='passed', localPins=len(local), upstreamTools=len(bindings['bindings']),
                     api=bindings['api'], artVersion=bindings['artVersion'], productionWrites=False)), flush=True)
