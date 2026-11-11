"""Summarize actual read-only captures; retain no track metadata in the receipt."""
from pathlib import Path
from collections import Counter
import hashlib, json, re

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
CAPTURE = ROOT / '.work/car1-three-bug-current-20261112T073124'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def lines(name):
    return (CAPTURE / name).read_text(encoding='utf-8').splitlines()

def fields(line):
    return dict(re.findall(r'\b([a-z_]+)=([^\s]+)', line.split(' [ssLog_recovered', 1)[0]))

current = '10370-35497330791230'
health = [line for line in lines('health-current.stdout.txt') if fields(line).get('process') == current]
events = [line for line in lines('events-current.stdout.txt') if fields(line).get('process') == current]
follow = [line for line in lines('music-current.stdout.txt') if '| music_follow |' in line and fields(line).get('pid') == '10370']
assert health and events and follow
records = json.loads((CAPTURE / 'CAPTURE.json').read_bytes())
assert records['readOnly'] and all(row['exitCode'] == 0 for row in records['commands'])
for row in records['commands']:
    assert sha(CAPTURE / (row['name'] + '.stdout.txt')) == row['sha256']
result = {
    'scope': 'three-bug-current-readonly-observation',
    'capture': str(CAPTURE.relative_to(ROOT)).replace('\\', '/'),
    'captureManifestSha256': sha(CAPTURE / 'CAPTURE.json'),
    'captureAtomic': False,
    'targetPackage': 'com.hozonauto.multiwindow',
    'targetPid': 10370,
    'otherDesktopPid': 3173,
    'correction': 'The earlier capture queried com.hozonauto.netahome. Its PID is not the enhanced target package PID.',
    'targetMountedApk': {
        'sha256': '2395cecf4729b7f77d30dd5f575c28798318eb3ca7a97eaae4c19fb862d7a00e',
        'readOnlyCommandChunk': '6ccdef',
        'exitCode': 0,
        'matchesAcceptedVersion': 'V218',
    },
    'health': {
        'currentProcess': current, 'records': len(health),
        'firstWrittenAt': health[0].split(' | ')[0],
        'lastWrittenAt': health[-1].split(' | ')[0],
        'lastFields': fields(health[-1]),
    },
    'events': {
        'currentProcessRecords': len(events),
        'stageReasonCounts': dict(Counter(fields(line).get('stage', '?') + '/' + fields(line).get('reason', '?') for line in events)),
    },
    'follow': {
        'records': len(follow),
        'reasonCounts': dict(Counter(fields(line).get('reason', '?') for line in follow)),
        'reason9Meaning': 'STATE_MISSING: read() stopped on a null playback state; playing is an observed prefix count, not a complete session census.',
    },
    'conclusions': [
        'Current enhanced target is alive and writing new music diagnostics.',
        'The current io.neta.music window contains title_mismatch failures and a later matched/accepted document with submission and draw counters.',
        'These observations do not establish the original cleanup/restart or Netease paused-lyrics disappearance sequence.',
        'A draw counter is evidence of a draw callback, not a verified visible pixel result.',
    ],
    'businessRepairsComplete': False,
    'deviceWrites': False,
}
output = HERE / 'CURRENT-CAR1-OBSERVATION-20261112.json'
with output.open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(output=str(output), sha256=sha(output), health=len(health), events=len(events), follow=len(follow))))
