"""Compare old outputs on retained real logs. This is parser compatibility, not unit/behavior testing."""
from pathlib import Path
import ast
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
C = P / 'candidate/project'
B = R
W = R / '.work/v225-pause-closure-chat-20261115/export-validation'
assert not W.exists()
W.mkdir(parents=True)
logs = [R / '.work/car1-v223-deploy-20261113/after-f10-tail.txt',
        R / '.work/car1-v223-cross-app-switch-20261113/005-f10-switch-window.stdout']

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

result = dict(scope='real-old-log-parser-compatibility', unitTestsRun=False, simulatedRows=False,
              newV10RuntimeSamples=0, commands=[], compatibility=[], inputs=[])
for path in logs:
    assert path.is_file()
    result['inputs'].append(dict(path=path.relative_to(R).as_posix(), bytes=path.stat().st_size, sha256=sha(path)))
for path in (C / 'scripts').glob('*.py'):
    ast.parse(path.read_bytes(), filename=str(path))
for index, log in enumerate(logs):
    destinations = []
    for label, root in [('before', B), ('after', C)]:
        dest = W / (str(index) + '-' + label)
        argv = [sys.executable, '-X', 'utf8', '-B', str(root / 'scripts/offline_music_export.py'), str(log), '--out', str(dest)]
        proc = subprocess.run(argv, cwd=root, capture_output=True)
        (W / (str(index) + '-' + label + '.stdout')).write_bytes(proc.stdout)
        (W / (str(index) + '-' + label + '.stderr')).write_bytes(proc.stderr)
        result['commands'].append(dict(argv=argv, exitCode=proc.returncode))
        assert proc.returncode == 0
        destinations.append(dest)
    old, new = destinations
    before_files = {p.name for p in old.iterdir() if p.is_file()}
    after_files = {p.name for p in new.iterdir() if p.is_file()}
    assert after_files == before_files | {'pause_boundary.json'}
    for name in sorted(before_files):
        assert (old / name).read_bytes() == (new / name).read_bytes(), name
        result['compatibility'].append(dict(input=index, output=name, byteEqual=True, sha256=sha(new / name)))
    pause = json.loads((new / 'pause_boundary.json').read_bytes())
    assert pause['rows'] == []
    result.setdefault('pause', []).append(dict(input=index, rows=0, partial=pause['input_partial'],
        rejected=pause['stats']['rejected_rows'], sha256=sha(new / 'pause_boundary.json')))
result['status'] = 'passed'
(P / 'EXPORT-COMPATIBILITY.json').write_text(json.dumps(result, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status=result['status'], comparedOldOutputs=len(result['compatibility']), pause=result['pause'])))
