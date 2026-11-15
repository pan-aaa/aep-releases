"""Read fixed existing local inputs; emit only hashes and allowlisted diagnostic summaries.

This is evidence analysis, not a unit test or an application/device simulation.
No raw input lines, metadata, media IDs, lyric content or session tokens are written.
"""
from pathlib import Path
from collections import Counter, defaultdict
from datetime import datetime, timezone
import hashlib, json, re, sys

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / 'scripts'))
import export_lyric_health as health
import lyric_frame_export as frames
import offline_music_export as music
import neta_control_export as neta

INPUTS = {}
def bind(path):
    p = Path(path)
    if not p.is_absolute(): p = ROOT / p
    data = p.read_bytes()
    try: label = p.relative_to(ROOT).as_posix()
    except ValueError: label = p.as_posix()
    INPUTS[label] = dict(path=label, bytes=len(data), sha256=hashlib.sha256(data).hexdigest())
    return p, data

def load(path):
    _, data = bind(path)
    return json.loads(data.decode('utf-8-sig'))

def put(name, value):
    (OUT / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

BASE = 'target/java/com/hozonauto/netahome/dockcard/media/'
SOURCE_NAMES = ['HistoricalLyricProvider.java', 'McLyricEngine.java', 'ExternalLyrics.java',
                'LyricHost.java', 'SmallLyricView.java', 'LyricProtocol.java', 'LyricDocument.java',
                'LyricFrame.java', 'OfflineMusicDiagnostics.java', 'HistoricalLyricsClient.java',
                'SearchCandidateDiagnostics.java']
SOURCE_PATHS = [BASE + n for n in SOURCE_NAMES] + [BASE+'sources/'+n+'.java' for n in
    ['SelectionGuard','NetaControls','NetaControlState','NetaControlDiagnostics','SourceRuntime','SourceCard','BrowserSession']]
freeze = load('patches/v223-release-freeze-20261113/FREEZE.json')
source_comparison = []
for path in SOURCE_PATHS:
    _, raw = bind(path)
    sha = hashlib.sha256(raw).hexdigest()
    row = dict(path=path, currentSha256=sha, v223FrozenSha256=freeze['inputs'].get(path),
               equalV223Frozen=sha == freeze['inputs'].get(path))
    for label, parent in [('combined','patches/coldstart-combined-mainline-prep-20261115/candidate/project'),
                          ('crossApp','patches/cross-app-authority-isolation-20261115/candidate/project')]:
        candidate = parent+'/'+path
        _, data = bind(candidate)
        row[label+'Sha256'] = hashlib.sha256(data).hexdigest()
        row[label+'EqualCurrent'] = data == raw
    source_comparison.append(row)

r2 = load('patches/car2-lyric-gap-implementation-20261112-r2/CHANGESET.json')
r2_comparison = []
for entry in r2:
    path = entry['productionPath']
    _, actual = bind(path)
    candidate = 'patches/car2-lyric-gap-implementation-20261112-r2/'+entry['candidate']
    _, expected = bind(candidate)
    sha = hashlib.sha256(actual).hexdigest()
    r2_comparison.append(dict(path=path, currentSha256=sha, reviewedCandidateSha256=entry['afterSha256'],
       candidateSha256=hashlib.sha256(expected).hexdigest(), equalCandidate=actual==expected,
       equalV223Frozen=sha==freeze['inputs'].get(path), v223FrozenSha256=freeze['inputs'].get(path)))

support = [
 'patches/coldstart-recurrence-root-20261114/DISPATCH-SUCCESSION-20261115.md',
 'patches/coldstart-recurrence-root-20261114/OPEN-BUGS-20261115.md',
 'patches/lyrics-pause-ambiguity-closure-20261115/FINDINGS-DESIGN.md',
 'patches/lyrics-pause-ambiguity-closure-20261115/CURRENT-V223-COMPARISON.json',
 'patches/urgent-bug-triage-20261110/evidence/08-pause-cause.md',
 'patches/car2-lyric-gap-implementation-20261112-r2/REPORT.md',
 'patches/car2-lyric-gap-implementation-20261112-r2/ROOT-CAUSE.md',
 'patches/car2-lyric-gap-implementation-20261112-r2/PATH-COVERAGE.md',
 'patches/car2-lyric-gap-implementation-20261112-r2/RESULT.json',
 'patches/car2-lyric-scroll-discontinuity-20261112/REPORT.md',
 'patches/car2-lyric-scroll-discontinuity-20261112/SOFTWARE-EVIDENCE.json',
 'patches/car2-lyric-scroll-discontinuity-20261112/USER-CLARIFICATION.json',
 'patches/neta-mode-favorite-v223-fusion-20261113/REPORT.md',
 'patches/neta-mode-favorite-v223-fusion-20261113/RESULT.json',
 'patches/neta-mode-favorite-v223-fusion-20261113/reconciliation-r2/METHOD-RECONCILIATION.json',
 'patches/car1-v223-cross-app-switch-20261113/REPORT.md',
 'patches/car1-v223-post-enable-follow-20261113/REPORT.md',
 'patches/v223-protection-union-recovery-root-20261113/FINAL-RECEPTION.json',
 '.work/reverify-v223-recovery-20261113T080732486959-35532/final-verification.json',
 'patches/coldstart-combined-mainline-prep-20261115/SOURCE-SCRIPT-INVENTORY.json',
 'patches/coldstart-combined-mainline-prep-20261115/RESULT.json',
 'patches/cross-app-authority-isolation-20261115/RESULT.json',
 'patches/cross-app-authority-isolation-20261115/STATIC-CHANGES.json',
 'scripts/offline_music_export.py','scripts/export_lyric_health.py','scripts/lyric_frame_export.py',
 'scripts/neta_control_export.py','scripts/strict_owner_export.py','scripts/search_candidate_export.py',
 'metadata/release-plan.json',
]
for p in support: bind(p)

# Hash the actual accepted APK, and inspect the already retained final readback receipt.
apk = 'out/multiwindow-05.33.33-20261113-034027526.apk'
_, apk_raw = bind(apk)
apk_sha = hashlib.sha256(apk_raw).hexdigest()
del apk_raw
accepted = load('patches/v223-protection-union-recovery-root-20261113/FINAL-RECEPTION.json')
verification = load('.work/reverify-v223-recovery-20261113T080732486959-35532/final-verification.json')
v223 = dict(apkSha256=apk_sha, acceptedSha256=accepted['artifacts'][0]['sha256'],
            acceptedHashMatches=apk_sha==accepted['artifacts'][0]['sha256'],
            recordedFinalVerificationExitCode=verification['exitCode'],
            recordedFinalVerificationApkHashMatches=verification['sha256']==apk_sha,
            recordedRuntimeVerified=verification['runtimeVerified'], freshFullVerificationRun=False)
generation=load('.work/feature-generation-qko0s5l6/report.json')
generation_sources={r['path']:r['sha256'] for r in generation['sources']}
for row in source_comparison:
    row['v223GenerationSha256']=generation_sources.get(row['path'])
    row['equalV223Generation']=row['currentSha256']==generation_sources.get(row['path'])
v223['selectedFinalClassComparisons']=[]
for row in verification['comparisons']:
    name=row['class'].split('/')[-1].rstrip(';')
    if name in [n[:-5] for n in SOURCE_NAMES] + ['NetaControls','NetaControlState','NetaControlDiagnostics','SourceRuntime','SourceCard','BrowserSession']:
        bind(row['final'])
        v223['selectedFinalClassComparisons'].append({k:row[k] for k in ['class','dex','methods','instructionsBranchesRegistersExceptionsAndFieldsMatch']})

def method(path, header):
    _, raw=bind(path);text=raw.decode('utf-8-sig').replace('\r\n','\n')
    start=text.index(header);brace=text.index('{',start);depth=0;state='code';i=brace
    while i<len(text):
        c=text[i];n=text[i+1] if i+1<len(text) else ''
        if state=='line':
            if c=='\n':state='code'
        elif state=='block':
            if c=='*' and n=='/':state='code';i+=1
        elif state in ['string','char']:
            if c=='\\':i+=1
            elif c==('"' if state=='string' else "'"):state='code'
        elif c=='/' and n=='/':state='line';i+=1
        elif c=='/' and n=='*':state='block';i+=1
        elif c=='"':state='string'
        elif c=="'":state='char'
        elif c=='{':depth+=1
        elif c=='}':
            depth-=1
            if depth==0:return text[start:i+1]
        i+=1
    raise ValueError('Unclosed method')

method_comparisons=[]
for path, headers in [
 (BASE+'ExternalLyrics.java',['private static boolean validState(', 'private static long position(', 'static void present(', 'static void stop()', 'boolean valid()', 'void close()']),
 (BASE+'sources/SourceRuntime.java',['public static boolean handleClick(', 'static void refreshNetaControls(']),
 (BASE+'sources/BrowserSession.java',['NetaControlState netaState()', 'boolean netaClick(']),
]:
    for header in headers:
        current=method(path,header)
        row=dict(path=path,method=header,currentNormalizedSha256=hashlib.sha256(current.encode()).hexdigest())
        for label,parent in [('combined','patches/coldstart-combined-mainline-prep-20261115/candidate/project'),('crossApp','patches/cross-app-authority-isolation-20261115/candidate/project')]:
            other=method(parent+'/'+path,header)
            row[label+'EqualCurrent']=other==current
        method_comparisons.append(row)

timestamp = re.compile(r'\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.\d{3} \| ')
numeric = re.compile(r'[0-9]{1,22}\Z')
def envelope(line):
    match = timestamp.search(line)
    return line[match.start():] if match else line

def parse_base(line):
    if ' | music_diag | ' not in line: return None
    text = line.split(' | music_diag | ',1)[1].split(' [ssLog_recovered',1)[0].strip()
    parts = text.split()
    if any(x.count('=')!=1 for x in parts): return None
    row = dict(x.split('=',1) for x in parts)
    expected = music.FIELDS[:-1] if row.get('v')=='1' else music.FIELDS
    pkg = row.get('source','').removeprefix('app:') if row.get('source','').startswith('app:') else 'none'
    valid_source = row.get('source') in music.SOURCES or (row.get('v')=='2' and row.get('source','').startswith('app:') and len(pkg)<=255 and re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+',pkg))
    allowed_stages = music.STAGES[:31]+music.STAGES[36:41] if row.get('v')=='2' else music.STAGES[:31]
    if set(row)!=set(expected) or len(parts)!=len(expected) or row.get('v') not in ['1','2'] or not valid_source or row.get('package')!=pkg or row.get('stage') not in allowed_stages or row.get('reason') not in music.REASONS[:34]: return None
    if not re.fullmatch(r'[0-9]{1,12}-[0-9]{1,22}',row.get('process','')): return None
    if any(not numeric.fullmatch(row.get(k,'')) for k in expected if k not in ['process','source','package','stage','reason']): return None
    return row

datasets = {
 'car1-paused-20261110-pre-v223':[
  '.work/car1-paused-netease-20261110T130052/lyrics-logcat.stdout.txt',
  '.work/car1-paused-multiwindow-20261110T134854/lyrics-logcat.stdout.txt'],
 'car1-health-20261112-pre-v223':[
  '.work/car1-music-readonly-20261112T1203/lyric-events-0.log',
  '.work/car1-music-readonly-20261112T1203/lyric-health-0.log',
  '.work/car1-coldstart-2203-20261112/lyric-events-0.log',
  '.work/car1-coldstart-2203-20261112/lyric-health-0.log'],
 'car1-three-bug-20261112-pre-v223':[
  '.work/car1-three-bug-current-20261112T073124/events-current.stdout.txt',
  '.work/car1-three-bug-current-20261112T073124/health-current.stdout.txt',
  '.work/car1-three-bug-current-20261112T073124/music-current.stdout.txt',
  '.work/car1-three-bug-readonly-20261112T072424/lyric-events.stdout.txt',
  '.work/car1-three-bug-readonly-20261112T072424/lyric-health.stdout.txt'],
 'car2-video-window-20261112-pre-v223':[
  '.work/car2-lyric-scroll-discontinuity-20261112/mutwindown-20261112-1357.log',
  '.work/car2-lyric-scroll-discontinuity-20261112/mutwindown-20261112-1430.log',
  '.work/car2-lyric-scroll-discontinuity-20261112/lyric-events-0.log',
  '.work/car2-lyric-scroll-discontinuity-20261112/lyric-health-0.log'],
 'car1-v223-cross-app-20261113':[
  '.work/car1-v223-cross-app-switch-20261113/005-f10-switch-window.stdout',
  '.work/car1-v223-cross-app-switch-20261113/013-lyrics-retained-window.stdout'],
 'car1-v223-deployment-tail-20261113':[
  '.work/car1-v223-deploy-20261113/after-f10-tail.txt'],
 'car1-latest-mounted-v223-20261115':[
  '.work/car1-coldstart-readonly-20261115T003012/mutwindown-20261114-2332.log',
  '.work/car1-coldstart-readonly-20261115T003012/mutwindown-20261115-0019.log'],
}
summaries = []
all_events, all_health, all_frames = [], [], []
for label, paths in datasets.items():
    counts=Counter(); stages=Counter(); reasons=Counter(); hstates=Counter(); frame_stages=Counter()
    file_rows=[]; events=[]; health_rows=[]; frame_rows=[]
    seen=set()
    for path in paths:
        p, data=bind(path)
        local=Counter(); first=None; last=None
        for lineno, line in enumerate(data.decode('utf-8-sig',errors='replace').splitlines(keepends=True),1):
            text=envelope(line)
            if ' | neta_control | ' in text:
                neta_row,kind=neta.parse(text)
                counts['neta_'+('valid' if neta_row is not None else kind)]+=1
                continue
            tag='music_diag' if ' | music_diag | ' in text else 'lyric_health' if ' | lyric_health | ' in text else None
            if not tag: continue
            counts[tag+'_physical']+=1;local[tag+'_physical']+=1
            row=parse_base(text) if tag=='music_diag' else health.parse_row(text)
            if row is None and tag=='music_diag' and frames.identifiable(text):
                row, kind=frames.parse(text)
                if row is not None:
                    ident=('frame',tuple(sorted(row.items())))
                    if ident in seen:counts['exact_duplicate_rows']+=1;continue
                    seen.add(ident)
                    frame_stages[row['stage']]+=1; frame_rows.append((path,lineno,row));all_frames.append((label,path,lineno,row))
                    counts['frame_valid']+=1
                else:counts['frame_'+kind]+=1
                continue
            if row is None:continue
            ident=(tag,tuple(sorted(row.items())))
            if ident in seen:counts['exact_duplicate_rows']+=1;continue
            seen.add(ident)
            t=int(row['wall_ms']);first=t if first is None else min(first,t);last=t if last is None else max(last,t)
            if tag=='music_diag':
                counts['base_unique']+=1; stages[row['stage']]+=1;reasons[row['reason']]+=1
                events.append((path,lineno,row));all_events.append((label,path,lineno,row))
            else:
                counts['health_unique']+=1;health_rows.append((path,lineno,row));all_health.append((label,path,lineno,row))
                hstates[(row['route'],row['playback'],row['document'],row['display'],row['sample_age'])]+=1
        file_rows.append(dict(path=path,counts=dict(local),firstValidWallMs=first,lastValidWallMs=last))
    repair={s:sum(row['stage']==s for _,_,row in events) for s in
       ['native_pause_receipt','pause_document_retire','pause_display_invalidated']}
    paused=[(p,n,r) for p,n,r in health_rows if r['playback']=='2']
    old_paused=[(p,n,r) for p,n,r in paused if r['sample_age'] in ['2','3','4']]
    episodes={}
    for p,n,r in paused:
        key=tuple(r[k] for k in ['process','source','selection','connection','flow','request','holder'])
        g=episodes.setdefault(key,dict(process=key[0],source=key[1],selection=key[2],connection=key[3],flow=key[4],request=key[5],holder=key[6],observations=[]))
        g['observations'].append(dict(path=p,line=n,**{k:r[k] for k in ['wall_ms','mono_ms','playback','route','document','display','sample_age','draw_current','last_clear']}))
    for g in episodes.values():
        g['observations'].sort(key=lambda r:int(r['mono_ms']))
        g['observedSpanMs']=int(g['observations'][-1]['mono_ms'])-int(g['observations'][0]['mono_ms'])
    summaries.append(dict(dataset=label,files=file_rows,counts=dict(counts),repairCounts=repair,
       repairReasonCounts={s:dict(Counter(r['reason'] for _,_,r in events if r['stage']==s)) for s in repair},
       pausedHealthRows=len(paused),pausedAgeOver5sRows=len(old_paused),
       pausedAgeOver5sDocumentRows=sum(r['document']!='0' for _,_,r in old_paused),
       frameStages=dict(frame_stages),healthStateCounts=[dict(route=k[0],playback=k[1],document=k[2],display=k[3],sampleAge=k[4],rows=v) for k,v in sorted(hstates.items())],
       pausedIdentityGroups=list(episodes.values()),
       matchingStages=dict(stages),reasonCounts=dict(reasons)))

# Preserve a bounded numeric correlation window around each actual repair row.
windows=[]
for label,path,lineno,event in all_events:
    if event['stage'] not in ['native_pause_receipt','pause_document_retire','pause_display_invalidated']:continue
    mono=int(event['mono_ms'])
    relevant=[(p,n,r) for l,p,n,r in all_events if l==label and r['process']==event['process'] and abs(int(r['mono_ms'])-mono)<=20000]
    relevant_health=[(p,n,r) for l,p,n,r in all_health if l==label and r['process']==event['process'] and abs(int(r['mono_ms'])-mono)<=20000]
    relevant_frames=[(p,n,r) for l,p,n,r in all_frames if l==label and r['process']==event['process'] and abs(int(r['mono_ms'])-mono)<=20000]
    def reduced(items,allowed):
        return [dict(path=p,line=n,**{k:r[k] for k in allowed}) for p,n,r in items[:160]]
    windows.append(dict(dataset=label,anchorPath=path,anchorLine=lineno,
       stage=event['stage'],reason=event['reason'],monoMs=mono,
       events=reduced(relevant,['process','source','selection','connection','flow','request','wall_ms','mono_ms','stage','reason']),
       health=reduced(relevant_health,['process','source','selection','connection','flow','request','wall_ms','mono_ms','holder','seq','playback','document','display','sample_age','draw_current','last_clear']),
       frames=reduced(relevant_frames,['process','source','selection','connection','flow','request','wall_ms','mono_ms','stage','frame_kind','frame_cause','row_index','projected_position_ms','sample_age_ms']),
       boundedItemsTruncated=any(len(x)>160 for x in [relevant,relevant_health,relevant_frames])))

# Existing videos/images are hashed; no media is copied or re-generated.
media=[]
for name in ['docs/824cc8ddbe50f94b752c2a6b7f78212b.mp4','docs/f13da5b5e13fca9a3a4c475de4d00d9d.mp4',
 '.work/car2-lyric-scroll-discontinuity-20261112/video-transition-boundary.jpg',
 '.work/car2-lyric-scroll-discontinuity-20261112/video-normal-contact.jpg',
 '.work/car2-lyric-scroll-discontinuity-20261112/video-frame-pts.json']:
    p,data=bind(name);media.append(INPUTS[name]);del data

agents_checked=set()
for rel in SOURCE_PATHS+['patches/v225-existing-behavior-evidence-20261115/REPORT.md']:
    parent=(ROOT/rel).parent
    while True:
        candidate=parent/'AGENTS.md';agents_checked.add(candidate.as_posix())
        if candidate.exists():bind(candidate)
        if parent==parent.parent:break
        parent=parent.parent
put('AGENTS-CHECK.json',dict(checked=sorted(agents_checked),found=[p for p in sorted(agents_checked) if Path(p).exists()]))
put('SOURCE-COMPARISON.json',dict(sources=source_comparison,car2Candidate=r2_comparison,v223=v223,methodComparisons=method_comparisons))
put('LOCAL-LOG-SUMMARY.json',dict(datasets=summaries,repairWindows=windows,
  limits='Counts are retained diagnostic observations. Exact duplicate numeric rows within a dataset are removed; the same event in another dataset is not globally deduplicated. A zero row count does not prove no callback or defect. No synthetic sample and no new export generation. Health is opportunity sampled and frame diagnostics are budgeted; neither proves pixels.'))
put('MEDIA-INPUTS.json',media)
put('INPUTS.json',list(INPUTS.values()))
print(json.dumps(dict(boundInputs=len(INPUTS),sourceRows=len(source_comparison),r2Files=len(r2_comparison),
 v223ApkHashMatches=v223['acceptedHashMatches'],
 datasets=[dict(dataset=x['dataset'],counts=x['counts'],repairs=x['repairCounts'],
 pausedRows=x['pausedHealthRows'],pausedOver5s=x['pausedAgeOver5sRows'],
 pausedOver5sWithDoc=x['pausedAgeOver5sDocumentRows'],frameStages=x['frameStages']) for x in summaries],
 repairWindows=len(windows)),ensure_ascii=False,indent=2))
