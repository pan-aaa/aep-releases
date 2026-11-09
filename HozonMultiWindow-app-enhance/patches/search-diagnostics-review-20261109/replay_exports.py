"""Replay only the two pinned real historical logs into exclusive review outputs."""
from pathlib import Path
import csv
import json
import subprocess
import sys
from capture_inputs import HERE, ROOT, CANDIDATE, sha, read, write

assert not sys.flags.optimize and sys.dont_write_bytecode
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
audit = read(HERE / 'INPUT-AUDIT.json')
source = read(CANDIDATE / 'EXPORT-REPLAY.json')
logs = [ROOT / rel for rel in source['inputHashes']]
assert all(sha(path) == expected for path, expected in zip(logs, source['inputHashes'].values()))
scripts = {'before': ROOT / 'scripts/offline_music_export.py',
           'candidate': CANDIDATE / 'scripts/offline_music_export.py'}
commands = []
for label, script in scripts.items():
    expected = (audit['originalInputs']['scripts/offline_music_export.py']['expected'] if label == 'before'
                else audit['candidateFiles']['scripts/offline_music_export.py']['sha256'])
    assert sha(script) == expected
    argv = [sys.executable, '-X', 'utf8', '-B', str(script), *map(str, logs), '--out', str(HERE / ('replay-' + label))]
    r = subprocess.run(argv, cwd=ROOT, capture_output=True)
    (HERE / ('replay-' + label + '.stdout.txt')).write_bytes(r.stdout)
    (HERE / ('replay-' + label + '.stderr.txt')).write_bytes(r.stderr)
    commands.append({'label': label, 'argv': argv, 'exitCode': r.returncode})
    assert r.returncode == 0
compared = {}
for name in ['timeline.csv', 'summary.json', 'netease_availability.csv', 'netease_availability_summary.json']:
    paths = [HERE / 'replay-before' / name, HERE / 'replay-candidate' / name,
             CANDIDATE / 'before-export' / name, CANDIDATE / 'candidate-export' / name]
    hashes = [sha(path) for path in paths]
    assert len(set(hashes)) == 1, name
    compared[name] = {'sha256': hashes[0], 'size': paths[0].stat().st_size, 'fourWayByteEqual': True}
summary = read(HERE / 'replay-candidate/summary.json')
search_summary = read(HERE / 'replay-candidate/search_diagnostics_summary.json')
assert summary['records'] == 1840 and summary['rejected_or_truncated'] == 0
assert search_summary['records'] == 0
with (HERE / 'replay-candidate/search_diagnostics.csv').open(encoding='utf-8-sig', newline='') as stream:
    rows = list(csv.reader(stream))
assert len(rows) == 1
write('EXPORT-VERIFICATION.json', {'status': 'passed-real-historical-replay', 'commands': commands,
      'inputLogs': source['inputHashes'], 'records': summary['records'], 'rejected': 0,
      'fourOldOutputs': compared, 'searchRuntimeRecords': 0,
      'newV4RuntimeVerified': False, 'unitTestsRun': False,
      'boundary': 'Only real previously exported logs replayed. No fabricated v4 rows or runtime claims; v4 validation and summary semantics reviewed statically.'})
print(json.dumps({'status': 'passed', 'records': 1840, 'rejected': 0, 'fourOldOutputsByteEqual': True, 'v4RuntimeRecords': 0}))
