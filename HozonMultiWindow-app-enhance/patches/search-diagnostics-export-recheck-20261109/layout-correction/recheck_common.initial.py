"""Read-only bindings and exclusive-output helpers for the exporter recheck."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import hashlib
import json
import subprocess
import sys

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent
ROOT = HERE.parents[2]
CANDIDATE = ROOT / 'patches/search-diagnostics-20261109'
REPAIR = ROOT / 'patches/search-diagnostics-export-repair-20261109'
EXPECTED_EXPORTER = '5d89f941dd1fcf7ef03d02eabfa51b6d2aa264f67b4f0f5012c3c7fcec1bd26b'
EXPECTED_PRIOR_REVIEW = '0d0fd76bc68dbbc202d5507b6a2307de2a1765d71393adc49705dc6b2c159d82'
EXPECTED_PRIOR_SEAL = 'adbead224c9c35b477555956a2120e7b9e19139afeced8aebe48bda10407bb6d'

def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            h.update(block)
    return h.hexdigest()

def read(path):
    return json.loads(path.read_text(encoding='utf-8'))

def write(name, data):
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

def tree(root):
    return {path.relative_to(root).as_posix(): {'sha256': sha(path), 'size': path.stat().st_size}
            for path in sorted(root.rglob('*')) if path.is_file()}

def current_production():
    result = {}
    for relative in ['target', 'metadata', 'scripts']:
        for path in sorted((ROOT / relative).rglob('*')):
            if path.is_file() and not any(p in {'build', 'dist', '__pycache__'} for p in path.relative_to(ROOT / relative).parts):
                result[path.relative_to(ROOT).as_posix()] = sha(path)
    return result

def git(*args):
    return subprocess.check_output(['git', '--no-optional-locks', *args], cwd=ROOT).decode('utf-8').strip()

def timestamp():
    return datetime.now(timezone(timedelta(hours=8))).isoformat()

def prior_payload():
    assert sha(PRIOR / 'REVIEW.json') == EXPECTED_PRIOR_REVIEW
    assert sha(PRIOR / 'OUTPUT-SHA256.json') == EXPECTED_PRIOR_SEAL
    seal = read(PRIOR / 'OUTPUT-SHA256.json')
    # The user explicitly authorized this new child after the original review was
    # sealed and its old strict verifier passed. Freeze the original payload;
    # exclude only the newly authorized, separately sealed child.
    actual = {rel: item for rel, item in tree(PRIOR).items()
              if not rel.startswith(HERE.name + '/') and rel != 'OUTPUT-SHA256.json'}
    assert actual == seal['files'], 'Original review payload changed'
    review = read(PRIOR / 'REVIEW.json')
    for relative, item in review['immutableArtifacts'].items():
        path = (ROOT / relative).resolve()
        assert path.is_relative_to(ROOT.resolve()) and relative.startswith('patches/')
        assert sha(path) == item['sha256'] and path.stat().st_size == item['size'], relative
    return review, seal

def repair_payload():
    seal = read(REPAIR / 'OUTPUT-SHA256.json')
    expected = {rel.replace('\\', '/'): value for rel, value in seal.items()}
    assert len(expected) == len(seal)
    actual = tree(REPAIR)
    without_seal = {rel: item['sha256'] for rel, item in actual.items() if rel != 'OUTPUT-SHA256.json'}
    assert without_seal == expected, 'Repair seal or file set differs'
    assert sha(REPAIR / 'scripts/offline_music_export.py') == EXPECTED_EXPORTER
    inputs = read(REPAIR / 'INPUT.json')
    for key in ['candidateExporter', 'productionExporter']:
        row = inputs[key]
        path = (ROOT / row['path']).resolve()
        assert path.is_relative_to(ROOT.resolve()) and sha(path) == row['sha256'], key
    assert inputs['candidateExporter']['sha256'] == 'f96d935df4e57cceffc544d28da33d563f3bd795645d41bcb2ffd9209057a4c0'
    assert inputs['productionExporter']['sha256'] == 'f27cffa016d6effe1e5d664266321ead0f463984cbda5edbc308e5afb801bfd0'
    assert inputs['unchangedJavaCandidate'] == CANDIDATE.relative_to(ROOT).as_posix()
    assert inputs['supersedesExporterOnly'] is True and inputs['finding'] == 'SPEC-01'
    return actual

def require_runtime():
    assert not sys.flags.optimize and sys.dont_write_bytecode
    assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
