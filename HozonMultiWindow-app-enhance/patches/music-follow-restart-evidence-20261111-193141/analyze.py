"""Analyze already-local evidence, copy bounded public facts only, never connect to a device."""
from pathlib import Path
import collections,datetime,hashlib,json,re,statistics,sys
sys.dont_write_bytecode=True
P=Path(__file__).resolve().parent;R=P.parent.parent
E=R/'.work/car1-follow-restart-readonly-20261111T193141'
OLD=R/'patches/music-follow-missing-state-diagnostics-20261111'
SEAL='b3304e86c35cc319a1fc4ad981c884906075549cbe0df28a2b27ba17a25606ba'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(name,data):
 p=P/name;p.parent.mkdir(parents=True,exist_ok=True)
 with p.open('x',encoding='utf-8') as f:json.dump(data,f,ensure_ascii=False,indent=2);f.write('\n')
assert not (P/'ANALYSIS.json').exists(),'Preserve existing analysis'
inputs=[]
def bind(path,kind,snapshot=None):
 data=path.read_bytes();inputs.append(dict(path=str(path),sha256=hashlib.sha256(data).hexdigest(),bytes=len(data),kind=kind,snapshot=snapshot))
 if snapshot:
  dst=P/snapshot;dst.parent.mkdir(parents=True,exist_ok=True)
  with dst.open('xb') as f:f.write(data)
 return data
for path in sorted(E.iterdir()):
 if path.is_file():bind(path,'existing_capture',('capture/'+path.name) if path.suffix=='.json' else None)
assert sha(OLD/'SEAL.json')==SEAL
bind(OLD/'SEAL.json','immutable_prior_seal')
source_root='target/java/com/hozonauto/netahome/dockcard/media/sources/'
source_equal={}
for name in ['PlaybackSourceFollower.java','FollowDiagnostics.java','SourceRuntime.java','BrowserSession.java','SelectionGuard.java']:
 live=R/source_root/name;fixed=OLD/'baseline/project'/source_root/name
 bind(live,'current_authoritative_source','source/'+name)
 source_equal[name]=sha(live)==sha(fixed)
 assert source_equal[name], 'Current source differs from previously reviewed baseline: '+name
for name in ['SCHEMA.md','INCIDENT-RESTART.md','RESULT.json']:
 bind(OLD/name,'prior_candidate_contract','prior-contract/'+name)
scope=R/'patches/urgent-bug-triage-20261110/observations-session-scope-20261111/PLAN.md'
bind(scope,'existing_scope_analysis','source/previous-scope-analysis.md')
summary=json.loads((E/'FOLLOW-SUMMARY.json').read_bytes())
fields='v pid mono_ms reason source sessions playing tokens selection connection count dropped'.split()
rows=[];errors=[];rejected=[]
for number,line in enumerate((E/'follow-diagnostic-filter.stdout.txt').read_text(encoding='utf-8').splitlines(),1):
 if line.startswith('grep:'):
  m=re.search(r'(mutwindown-[0-9-]+\.log): No such file or directory$',line)
  errors.append(dict(line=number,file=m[1] if m else 'unparsed',error='missing_at_filter_time' if m else 'unparsed_grep_error'));continue
 if ' | music_follow | ' not in line:continue
 m=re.fullmatch(r'.*/(mutwindown-[0-9-]+\.log):(\d{4}-\d\d-\d\d \d\d:\d\d:\d\d\.\d{3}) \| music_follow \| (.+)',line)
 assert m, 'Malformed retained diagnostic envelope'
 parts=m[3].split();pairs=[x.split('=',1) for x in parts]
 assert len(pairs)==len(fields) and {x[0] for x in pairs}==set(fields) and all(re.fullmatch(r'-?[0-9]+',x[1]) for x in pairs)
 row={k:int(v) for k,v in pairs};row.update(file=m[1],wall=m[2],captureLine=number);rows.append(row)
assert len(rows)==summary['capturedFollowRows']==483
assert dict(collections.Counter(str(r['reason']) for r in rows))==summary['reasonCounts']=={'4':483}
assert rows[0]['wall'].endswith(summary['firstRows'][0]['time']) and rows[-1]['wall'].endswith(summary['lastRows'][-1]['time'])
assert {r['pid'] for r in rows}=={14055} and {r['selection'] for r in rows}=={7} and {r['connection'] for r in rows}=={22}
assert all(r[k]==0 for r in rows for k in ['source','sessions','playing','tokens','dropped'])
assert len({r['file'] for r in rows})==1
save('FOLLOW-ROWS.json',dict(schema='retained-follow-rows-v1',rows=rows,rawTextRetained=False))
mono_deltas=[b['mono_ms']-a['mono_ms'] for a,b in zip(rows,rows[1:])]
count_deltas=[b['count']-a['count'] for a,b in zip(rows,rows[1:])]
# Group owner identity before package to avoid assigning the following session's UID to the previous record.
sessions=(E/'sessions.stdout.txt').read_text(encoding='utf-8');records=[];current=None
for number,line in enumerate(sessions.splitlines(),1):
 t=line.strip();m=re.fullmatch(r'ownerPid=([0-9]+), ownerUid=([0-9]+), userId=([0-9]+)',t)
 if m:
  current=dict(ownerPid=int(m[1]),ownerUid=int(m[2]),userId=int(m[3]),identityLine=number);records.append(current)
 elif current is not None:
  m=re.fullmatch(r'package=([A-Za-z0-9_.]+)',t)
  if m:current.update(package=m[1],packageLine=number)
  m=re.fullmatch(r'active=(true|false)',t)
  if m:current.update(active=m[1]=='true',activeLine=number)
  if t=='state=null':current.update(playbackState='null',stateLine=number)
  m=re.match(r'state=PlaybackState\s*\{state=([0-9]+)',t)
  if m:current.update(playbackState=int(m[1]),stateLine=number)
assert len(records)==3 and all('package' in x and 'active' in x and 'playbackState' in x for x in records)
target=bool(re.search(r'(?<![A-Za-z0-9_.])io\.neta\.music(?![A-Za-z0-9_.])',sessions));assert not target
commands=json.loads((E/'COMMANDS.json').read_bytes());command_by_name={x['name']:x for x in commands}
assert all(x['exitCode']==0 for x in commands)
snapshot=dict(schema='session-structure-only-v1',captureStart=command_by_name['sessions']['startedAt'],
 rawBytes=(E/'sessions.stdout.txt').stat().st_size,rawSha256=sha(E/'sessions.stdout.txt'),records=records,
 targetPackageMentioned=target,applicationCallerUidObserved=False,atomicWithFollowRows=False,
 excludes=['metadata','lyrics','titles','account','token strings','arbitrary session tags'])
save('SESSION-STRUCTURE.json',snapshot)
save('SOURCE-BOUNDARIES.json',dict(currentEqualsPriorBaseline=source_equal,
 reasonDefinitions={'1':'explicit permission check or SecurityException','2':'manager/raw null or RuntimeException','3':'list exceeds 64','4':'no PLAYING after successfully enumerated/validated visible list; exact zero sessions means empty list','9':'first null PlaybackState after identity'},
 citations=[dict(file='source/PlaybackSourceFollower.java',lines=[42,44,48,68,70,72,73,76,78,79,83,135,136,138,142,146,147,148,155,156,165,172,173,174,175,176,179,181,182,185,188,192,193,195,196,198,244]),dict(file='source/FollowDiagnostics.java',lines=[13,14,17,25,28,29,30,32,33,34,35,36,37]),dict(file='source/SourceRuntime.java',lines=[177,180,240,242,251,252,254,292,295,296,298,301,309]),dict(file='prior-contract/SCHEMA.md',lines=[])],
 interpretationPrecondition='Current authority equals candidate baseline, but this supplement does not re-extract running V218 DEX or observe server getSessions arguments.'))
save('INPUTS.json',dict(schema='restart-evidence-inputs-v1',items=inputs,rawMediaCopied=False,priorSealSha256=SEAL))
analysis=dict(schema='restart-reason4-analysis-v1',status='evidence_analysis_only',
 observed=dict(rows=len(rows),reasonCounts={'4':483},actualLogFiles=sorted({r['file'] for r in rows}),requestedFiles=2,
 grepErrors=errors,fullVolumeCaptures=json.loads((E/'LOG-CAPTURE.json').read_bytes()),
 filter=json.loads((E/'FILTER-CAPTURE.json').read_bytes()),firstWall=rows[0]['wall'],lastWall=rows[-1]['wall'],
 firstMonoMs=rows[0]['mono_ms'],lastMonoMs=rows[-1]['mono_ms'],retainedMonoSpanMs=rows[-1]['mono_ms']-rows[0]['mono_ms'],
 monoGapMs=dict(min=min(mono_deltas),max=max(mono_deltas),median=statistics.median(mono_deltas)),countDeltaFrequencies=dict(collections.Counter(count_deltas)),
 firstCount=rows[0]['count'],lastCount=rows[-1]['count'],pid=14055,selection=7,connection=22,allSourceSessionsPlayingTokensDroppedZero=True,
 sessionsCaptureStart=command_by_name['sessions']['startedAt'],deviceTimeText=(E/'time.stdout.txt').read_text(encoding='utf-8').strip(),
 snapshotBeforeFinalRetainedRow=command_by_name['sessions']['startedAt'].replace('T',' ')<rows[-1]['wall'],targetInSnapshot=False),
 changedConclusions=['Retained calls are on no-visible-session branch, not null-state branch','A logging producer executed at these observations; permanent follower stop over the entire retained interval is not supported','Capture is partial: one of two requested files missing during grep; whole-file captures timed out','Snapshot precedes final retained row and is independent of per-call data'],
 notEstablished=['Incident time overlaps retained window','Whole-system playback absent','Actual query user/owner UID or cross-user failure','Which package caused former reason9','Origin run read(true) versus permits read(false)','Target catalog membership or Browser/lyrics lifecycle at incident','Every unretained pass/transition','Runtime positive row for missing-state candidate'],
 nextSteps=dict(now=['Read-only verify this supplement against pinned hashes','Read-only verify unchanged missing-state candidate seal','Mainline resumes independent review of the fixed missing-state candidate after its tool review; no implied release approval'],
 conditional=['For a later naturally available, separately authorized capture, distinguish same-call empty list/query scope from retained state-null facts','If existing capture already contains process UID/user and package lifecycle at a known incident time, correlate offline before adding a diagnostic or proposing a fix'],
 prohibited=['No repeat device reads in this task','No user-requested repro','No business/control adaptation','No edits to sealed candidate/production','No child agents/projects']),
 productionChanged=False,sealedCandidateChanged=False,deviceOperations=0,unitTestsRun=False,fullBuildRun=False,rootCauseIdentified=False)
save('ANALYSIS.json',analysis)
assert all(sha(Path(i['path']))==i['sha256'] for i in inputs)
print(json.dumps(dict(status=analysis['status'],rows=len(rows),filesWithRows=1,grepErrors=len(errors),snapshotRecords=len(records),first=rows[0]['wall'],last=rows[-1]['wall'],monoGapMs=analysis['observed']['monoGapMs'],countDeltas=analysis['observed']['countDeltaFrequencies'],inputs=len(inputs)),ensure_ascii=False))
