"""Replay the two original real logs to new exclusive outputs; no generated rows."""
import csv
import json
import subprocess
import sys
from recheck_common import *

require_runtime()
prior_payload()
repair_payload()
audit = read(HERE / 'INPUT-AUDIT.json')
assert sha(Path(sys.executable)) == audit['python']['sha256']
replay = read(CANDIDATE / 'EXPORT-REPLAY.json')
logs = [ROOT / relative for relative in replay['inputHashes']]
assert all(sha(path) == expected for path, expected in zip(logs, replay['inputHashes'].values()))
commands = []
for label, script in [('production-before', ROOT / 'scripts/offline_music_export.py'),
                      ('repair', REPAIR / 'scripts/offline_music_export.py')]:
    argv = [sys.executable, '-X', 'utf8', '-B', str(script), *map(str, logs), '--out', str(HERE / ('replay-' + label))]
    run = subprocess.run(argv, cwd=ROOT, capture_output=True)
    for kind, value in [('stdout', run.stdout), ('stderr', run.stderr)]:
        with (HERE / ('replay-' + label + '.' + kind + '.txt')).open('xb') as stream:
            stream.write(value)
    commands.append({'label': label, 'argv': argv, 'exitCode': run.returncode, 'scriptSha256': sha(script)})
    assert run.returncode == 0
legacy = {}
for name in ['timeline.csv', 'summary.json', 'netease_availability.csv', 'netease_availability_summary.json']:
    files = [HERE / 'replay-production-before' / name, HERE / 'replay-repair' / name,
             REPAIR / 'historical-export' / name, CANDIDATE / 'before-export' / name,
             CANDIDATE / 'candidate-export' / name, PRIOR / 'replay-before' / name,
             PRIOR / 'replay-candidate' / name]
    hashes = {str(path.relative_to(ROOT)): sha(path) for path in files}
    assert len(set(hashes.values())) == 1, name
    legacy[name] = {'sha256': next(iter(hashes.values())), 'sevenWayByteEqual': True, 'files': hashes}
summary = read(HERE / 'replay-repair/summary.json')
search = read(HERE / 'replay-repair/search_diagnostics_summary.json')
terminal = json.loads((HERE / 'replay-repair.stdout.txt').read_bytes())
assert summary['records'] == terminal['records'] == 1840
assert summary['rejected_or_truncated'] == terminal['rejected'] == 0
assert search['records'] == terminal['search_records'] == 0
assert search['rejected_or_truncated'] == terminal['search_rejected'] == 0
assert search == read(REPAIR / 'historical-export/search_diagnostics_summary.json')
with (HERE / 'replay-repair/search_diagnostics.csv').open(encoding='utf-8-sig', newline='') as stream:
    assert len(list(csv.reader(stream))) == 1
write('REPLAY-RECHECK.json', {'status': 'passed-real-historical-replay', 'commands': commands,
      'inputLogs': replay['inputHashes'], 'legacyOutputComparison': legacy,
      'records': 1840, 'legacyRejected': 0, 'searchRecords': 0, 'searchRejected': 0,
      'repairSummaryMatchesCandidateEvidence': True,
      'realV4RuntimeVerified': False, 'unitTestsRun': False,
      'boundary': 'Real historical logs only, no generated lines. This replay confirms old output compatibility and empty v4 summary shape. The invalid-v4 branch closure is static evidence; real malformed/mixed v4 runtime remains unverified.'})
print(json.dumps({'status': 'passed-real-replay-recheck', 'records': 1840, 'legacyOutputsByteEqual': 4,
                  'legacyRejected': 0, 'searchRecords': 0, 'searchRejected': 0}))
