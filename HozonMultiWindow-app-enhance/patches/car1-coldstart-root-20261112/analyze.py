"""Summarize actual car1 cold-start evidence; no app execution or synthetic events."""
from pathlib import Path
from collections import Counter
import csv, datetime, hashlib, json

P=Path(__file__).resolve().parent
R=P.parents[1]
W=R/'.work/car1-coldstart-2203-20261112'
def csvrows(path):
    with path.open(encoding='utf-8-sig',newline='') as f:
        return list(csv.DictReader(f))
cutoff=int(datetime.datetime(2026,11,12,22,3,tzinfo=datetime.timezone(datetime.timedelta(hours=8))).timestamp()*1000)
rows=[r for name in ['timeline.csv','selected_observation.csv'] for r in csvrows(W/'events-export'/name) if int(r['wall_ms'])>=cutoff and r['source']=='app:io.neta.music']
rows.sort(key=lambda r:int(r['wall_ms']))
groups=Counter((r['stage'],r['reason']) for r in rows)
capture=json.loads((W/'same-window/CAPTURE.json').read_bytes())
assert all(r['exit']==0 for r in capture)
session=(W/'same-window/media-session.txt').read_text(encoding='utf-8')
start=session.index('    androidx.media3.session.id. io.neta.music/')
section=session[start:session.index('    UsbMusicService ',start)]
assert 'active=true' in section and 'state=3,' in section and 'ownerPid=2738, ownerUid=10062' in section
hashes={}
for name in ['same-window/CAPTURE.json','same-window/screen.png','same-window/events.log','same-window/health.log','same-window/media-session.txt','package-io.neta.music.txt']:
    path=W/name
    hashes[name]={'bytes':path.stat().st_size,'sha256':hashlib.sha256(path.read_bytes()).hexdigest()}
summary=json.loads((W/'events-export/summary.json').read_bytes())
health=json.loads((W/'health-export/lyric_health_summary.json').read_bytes())
report={
    'status':'read-only-evidence-collected-not-fixed',
    'userTimeline':{'coldStartApprox':'2026-11-12T22:03:00+08:00','playInsideAppApprox':'2026-11-12T22:29:00+08:00','cardClicked':False},
    'package':'io.neta.music','installedMusicVersion':'0.0.10','installedMusicVersionCode':10,
    'packageManagerLastUpdateTime':'2026-11-12 22:02:47',
    'actualDesktopApkSha256':'6759773f4dd202cb2d2a3b578b4a6f7220ff3371808162f3e9b660f8e15b4ddd',
    'matchingReleaseRecord':'out/multiwindow-05.33.33-20261112-162212652.json',
    'sameWindowSession':{'package':'io.neta.music','ownerPid':2738,'ownerUid':10062,'active':True,'playbackState':3,'metadataPresent':True},
    'sameWindowCapture':capture,
    'since2203':{'eventRows':len(rows),'counts':[{'stage':a,'reason':b,'rows':n} for (a,b),n in groups.items()],
                 'firstWallMs':rows[0]['wall_ms'] if rows else None,'lastWallMs':rows[-1]['wall_ms'] if rows else None},
    'export':{'eventRows':summary['records'],'eventRejected':summary['rejected_or_truncated'],
              'healthRows':health['records'],'healthRejected':health['rejected']},
    'artifacts':hashes,
    'limitations':['22:03 cold start and 22:29 user playback are user reported, not injected events.',
                   'The first screenshot showed the guard page and is excluded as card failure proof.',
                   'No exact 22:28 MediaSession snapshot: the 22:46 same-window capture supplies the session evidence.',
                   'Health file stops at 22:26 and has one rejected row; later failure is supported by events and real screenshot.',
                   'Stale package-update identity anchor is a hypothesis pending installed-bytecode review.',
                   'No install, restart, tap, media control, or remote push was performed.']}
(P/'RECEIPT.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'status':report['status'],'since2203':report['since2203'],'export':report['export']},ensure_ascii=False))
