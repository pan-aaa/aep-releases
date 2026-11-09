"""Record already completed read-only car1 observations; never accesses a device."""
from pathlib import Path
from collections import Counter
from datetime import datetime
import hashlib
import json
import zipfile

REPO=Path(__file__).resolve().parents[3]
PROJECT=REPO/'HozonMultiWindow-app-enhance'
LOCAL=PROJECT/'.work/car1-lyrics-20261109'
OUTPUT=Path(__file__).with_name('car1-music-boundary-20261109.json')
OLD='multiwindow-05.33.33-20261108-171839487'
NEW='multiwindow-05.33.33-20261109-081722089'
REMOTE_APK='68c369b8037f661695f544f7c4dad86b6c698d6908403c2a43a454cef8350d81'

def read(path):return json.loads(path.read_text('utf-8'))
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def require(condition,message):
    if not condition:raise ValueError(message)

require(not OUTPUT.exists(),'Preserve original observation receipt')
old,new=(read(PROJECT/'out'/(name+'.json')) for name in [OLD,NEW])
require(old['sha256']==REMOTE_APK,'Remote hash no longer matches old local record')
require(sha(PROJECT/'out'/(OLD+'.apk'))==REMOTE_APK,'Old local APK changed')
require(sha(PROJECT/'out'/(NEW+'.apk'))==new['sha256'],'Latest local APK changed')
final=read(Path(__file__).with_name('media-v212-release.json'))
require(final['status']=='passed' and final['buildId']==NEW and final['themeColorFinalDexWiringVerified'],'V212 final acceptance absent')
logs=[]
for name in ['mutwindown-20261109-0758.log','mutwindown-20261109-0848.log']:
    path=LOCAL/name
    tags=Counter()
    diagnostics=0
    lines=path.read_text('utf-8',errors='replace').splitlines()
    for line in lines:
        if 'music_diag' in line:diagnostics+=1
        parts=line.split(' | ')
        if len(parts)>2:tags[parts[1]]+=1
    logs.append({'path':path.relative_to(PROJECT).as_posix(),'size':path.stat().st_size,'sha256':sha(path),
        'musicDiagLines':diagnostics,'topTags':tags.most_common(12)})
require(logs[0]['sha256']=='79610355146e0ffae074e99612ec3d28e0650e044678942e2fe09a83d6a82033','Closed remote log hash differs')
export=read(LOCAL/'export/summary.json')
require(export['records']==0 and not export['input_errors'] and not export['skipped_files_due_to_budget'],'Unexpected export result')
tokens=['music_diag','session_compat','external_metadata','geometry_height','netease_flag_init','setTextColors']
markers={}
for name in [OLD,NEW]:
    with zipfile.ZipFile(PROJECT/'out'/(name+'.apk')) as archive:
        dex=[archive.read(p) for p in archive.namelist() if p.endswith('.dex')]
        markers[name]={token:any(token.encode() in data for data in dex) for token in tokens}
require(not any(markers[OLD].values()) and all(markers[NEW].values()),'Observed APK marker boundary changed')
packages=(LOCAL/'music-packages.stdout.txt').read_text('utf-8')
music=[p for p in ['com.luna.music.car','com.fenghuolun.audio.player','com.tencent.qqmusiccar','com.netease.cloudmusic.iot'] if 'package:'+p in packages.splitlines()]
value={'status':'observed','at':datetime.now().astimezone().isoformat(),'serial':'10.66.40.10:35555',
    'remoteApk':{'path':'/system/priv-app/HozonMultiWindow/HozonMultiWindow.apk','observedSha256':REMOTE_APK,'matchedLocalBuild':OLD},
    'latestLocalBuild':NEW,'latestLocalApkSha256':new['sha256'],'latestPackageCurrentlyMounted':False,
    'observedInstalledMusicPackages':music,'kugouPackageObserved':False,'logs':logs,
    'closedLogRemoteHashMatches':True,'activeLogIsPointInTimeCopy':True,
    'export':{'summary':(LOCAL/'export/summary.json').relative_to(PROJECT).as_posix(),'sha256':sha(LOCAL/'export/summary.json'),
        'records':export['records'],'rejectedOrTruncated':export['rejected_or_truncated']},
    'dexStringPresenceOnly':markers,'latestFinalAcceptanceSha256':sha(Path(__file__).with_name('media-v212-release.json')),
    'observations':['Car1 connected and read-only pulls completed.','Two retained F10 logs contain no music_diag rows.',
        'Mounted APK matches the older local build, whose DEX lacks these diagnostic markers.',
        'V212 final APK contains these markers; existing full final acceptance is separate evidence of its wiring.',
        'Media-session snapshot includes Luna; neither connection by desktop nor lyric rendering was exercised.'],
    'deviceWrites':False,'installationPerformed':False,'playbackOrSelectionChanged':False,
    'runtimeLyricsVerified':False,'boundary':'No diagnosis of source identity, matching or pixels from unrelated SR logs. No absence of support inferred from missing retained observations. Active log continued growing during pull. Original raw logs and media dump remain local .work only.'}
OUTPUT.write_bytes((json.dumps(value,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
print(json.dumps({'status':'observed','mountedBuild':OLD,'latestLocalBuild':NEW,'musicDiagRows':0,'downloadedBytes':sum(r['size'] for r in logs),'receipt':str(OUTPUT)}))
