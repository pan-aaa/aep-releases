"""Summarize authorized local read-only car1 evidence without exporting raw metadata."""
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
RAW = ROOT / '.work/car1-lyrics-stability-20261110-01'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

assert not (HERE / 'RECEIPT.json').exists(), 'Preserve evidence receipt'
names = ['f10-0614.log', 'f10-0705.log', 'COMMANDS.json', 'capture.json',
         'mounted-apk.stdout.txt', 'device-time.stdout.txt', 'pid.stdout.txt',
         'media-sessions.stdout.txt', 'target-logcat.stdout.txt', 'export/summary.json']
files = {name: dict(bytes=(RAW / name).stat().st_size, sha256=sha(RAW / name)) for name in names}
log_records = sum((RAW / name).read_bytes().count(b' | music_diag | ') for name in names[:2])
commands = json.loads((RAW / 'COMMANDS.json').read_bytes())
assert len(commands) == 5 and all(row['exitCode'] == 0 for row in commands)
mounted = (RAW / 'mounted-apk.stdout.txt').read_text().split()[0]
assert mounted == '7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65'
summary = json.loads((RAW / 'export/summary.json').read_bytes())
assert summary['records'] == 0 and log_records == 0
result = dict(status='received-read-only-window-no-music-diagnostic-records',
    serial='10.66.40.10:35555', date='2026-11-10', timezone='Asia/Shanghai',
    deviceClock=(RAW / 'device-time.stdout.txt').read_text().strip(),
    mountedRevision='V2.0.15', mountedApkSha256=mounted,
    pid=(RAW / 'pid.stdout.txt').read_text().strip(),
    collectedF10Bytes=sum(files[name]['bytes'] for name in names[:2]),
    musicRecords=log_records, exporterRecords=summary['records'],
    sourceSnapshot='Current public media session contains paused Luna music. Not a snapshot of the unspecified failure.',
    failureTimeKnown=False, rawEvidenceLocalOnly=True, deviceWrites=False,
    diagnosis='No recorded incident time; absence of retained events cannot prove absent wiring, queue failure, rotation cause, rendering success or the cause of earlier blank lyrics.',
    files=files)
(HERE / 'RECEIPT.json').write_bytes((json.dumps(result, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
print(json.dumps({k:result[k] for k in ['status', 'deviceClock', 'collectedF10Bytes', 'musicRecords']}))
