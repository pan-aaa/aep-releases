"""Run the installed exporter only on retained real logs, compare reviewed output."""
from pathlib import Path
import hashlib, json, subprocess, sys
P = Path(__file__).resolve().parent
R = P.parents[1]
A = R / 'patches/car1-package-update-exporter-r2-20261113'
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
reviewed = json.loads((A / 'validation/RESULT.json').read_bytes())
for row in reviewed['inputReferences']:
    path = Path(row['path'])
    assert sha(path) == row['sha256'] and path.stat().st_size == row['bytes']
for row in json.loads((P / 'APPLICATION.json').read_bytes())['files']:
    assert sha(R / row['path']) == row['afterSha256']
argv = [sys.executable, '-X', 'utf8', '-B', str(R / 'scripts/export_music_identity.py'),
        *[row['path'] for row in reviewed['inputReferences']]]
result = subprocess.run(argv, cwd=R, capture_output=True, timeout=120,
                        creationflags=subprocess.CREATE_NO_WINDOW)
(P / 'identity-offline.stdout.json').write_bytes(result.stdout)
(P / 'identity-offline.stderr.txt').write_bytes(result.stderr)
assert result.returncode == 0
assert result.stdout == (A / 'validation/real-export.stdout.json').read_bytes()
exported = json.loads(result.stdout)
assert not exported['rows'] and not exported['rejected'] and not exported['input_partial']
for row in reviewed['inputReferences']:
    assert sha(Path(row['path'])) == row['sha256']
receipt = dict(status='passed', argv=argv, exitCode=result.returncode,
               inputReferences=reviewed['inputReferences'], outputBytes=len(result.stdout),
               outputSha256=sha(P / 'identity-offline.stdout.json'), reviewedOutputByteEqual=True,
               positiveIdentityRows=0, positiveRecoverySuffixRows=0,
               unitTestsRun=False, syntheticRows=0, applicationExecuted=False, runtimeVerified=False)
(P / 'IDENTITY-OFFLINE-REPORT.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status='passed', outputBytes=len(result.stdout), reviewedOutputByteEqual=True)), flush=True)
