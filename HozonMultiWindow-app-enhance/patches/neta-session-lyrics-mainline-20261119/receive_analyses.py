"""Receive fixed offline investigations without changing their sealed report bytes."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
assert sys.dont_write_bytecode and not sys.flags.optimize
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


pins = {}


def verify(value):
    if isinstance(value, list):
        for row in value:
            verify(row)
    elif isinstance(value, dict):
        if 'path' in value and 'sha256' in value:
            path = Path(value['path'])
            path = path if path.is_absolute() else R / path
            assert path.is_file() and sha(path) == value['sha256'], str(path)
            assert 'bytes' not in value or path.stat().st_size == value['bytes'], str(path)
            resolved = str(path.resolve())
            assert resolved not in pins or pins[resolved] == value['sha256']
            pins[resolved] = value['sha256']
        for child in value.values():
            verify(child)


neta = R / 'patches/netease-state-static-20261119'
pause = R / 'patches/pause-preserve-static-20261119'
for path in [neta / 'INPUTS.json', neta / 'OUTPUTS.json',
             pause / 'INPUTS.json', pause / 'RUNTIME-INPUTS.json']:
    verify(read(path))
    pins[str(path.resolve())] = sha(path)
n = read(neta / 'ROOT-CAUSE.json')
p = read(pause / 'RESULT.json')
assert n['runtimeAttribution']['level'] == 'candidate_not_proven'
assert n['patchDecision']['candidateWritten'] is False and n['patchDecision']['productionChanges'] is False
assert p['business_defect_confirmed'] is False and p['business_candidate_created'] is False
assert p['runtime_verified'] is False and p['input_drift'] == p['runtime_input_drift'] == []
assert p['fresh_runtime_logs']['same_document_redraw_after_pause_ms'] == 1496666
assert p['fresh_runtime_logs']['current_candidate_runtime_acceptance'] is False
for name in ['RESULT.json', 'ROOT-CAUSE.md', 'REPAIR-DESIGN.md', 'RUNTIME-WINDOW.json', 'RUNTIME-WINDOW.md']:
    pins[str((pause / name).resolve())] = sha(pause / name)
receipt = dict(status='fixed_offline_investigations_received', verifiedFiles=len(pins),
    inputPins=pins, neteaseRuntimeAttribution='candidate_not_proven',
    neteaseCandidateWritten=False, pauseDocumentRetainedInSelectedWindow=True,
    pauseIncidentClosed=False, runtimeRepairAccepted=False, productionWrites=False,
    fullApkBuilt=False, unitTestsRun=False, syntheticEvents=False, deviceOperations=0)
with (P / 'ANALYSES-RECEPTION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps({key: receipt[key] for key in ['status', 'verifiedFiles', 'runtimeRepairAccepted']}))
