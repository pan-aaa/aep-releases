"""Capture current r1 bytes and filesystem times without writing r1. Not a first-seal reconstruction."""
from pathlib import Path
from datetime import datetime
import hashlib
import json

TASK=Path(__file__).resolve().parent
R1=TASK.parent/'coldstart-selection-intent-20261118'
DEST=TASK/'history/r1-current'
if DEST.exists() or (TASK/'R1_HISTORY.json').exists():
    raise SystemExit('Refusing to replace existing history evidence')

def digest(data):return hashlib.sha256(data).hexdigest()

rows=[]
for source in sorted(path for path in R1.rglob('*') if path.is_file()):
    meta=source.stat()
    data=source.read_bytes()
    relative=source.relative_to(R1)
    target=DEST/relative
    target.parent.mkdir(parents=True,exist_ok=True)
    with target.open('xb') as stream:stream.write(data)
    after=source.stat()
    if meta.st_size!=len(data) or meta.st_mtime_ns!=after.st_mtime_ns or source.read_bytes()!=data:
        raise SystemExit('r1 changed during read-only capture: '+str(source))
    rows.append({'path':relative.as_posix(),'source':str(source).replace('\\','/'),
        'snapshot':str(target).replace('\\','/'),'bytes':len(data),'sha256':digest(data),
        'lastWriteTimeNs':meta.st_mtime_ns,'creationTimeNs':getattr(meta,'st_birthtime_ns',meta.st_ctime_ns),
        'accessTimeNsBeforeRead':meta.st_atime_ns,
        'lastWriteTimeUtc':datetime.fromtimestamp(meta.st_mtime).astimezone().isoformat(timespec='microseconds'),
        'timeNote':'ISO field carries local UTC offset; ns are exact filesystem values. Access time sampled before reads.'})
seal=(R1/'SEAL.json').read_bytes()
manifest={'capturedAt':datetime.now().astimezone().isoformat(timespec='seconds'),
    'kind':'Exact available current r1 bytes and observed filesystem times; r1 remains untouched',
    'r1Acceptance':'Historical only; not an acceptable integration candidate',
    'firstSealRawBytesRetained':False,
    'firstSealLimitation':'The earlier r1 inspection refreshed SEAL/VERIFY/RESULT before the later explicit freeze instruction. Their first raw bytes and exact first timestamps are no longer retained by this worker; current capture must not be presented as that first seal.',
    'currentSealSha256':digest(seal),'files':rows}
with (TASK/'R1_HISTORY.json').open('x',encoding='utf-8') as stream:
    stream.write(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n')
print(json.dumps({'capturedFiles':len(rows),'capturedBytes':sum(row['bytes'] for row in rows),
                  'r1CurrentSealSha256':digest(seal),'r1Writes':0,'firstSealRawBytesRetained':False}))
