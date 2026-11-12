"""Record one frozen preflight and one original complete release entry, without changing either."""
from pathlib import Path
from datetime import datetime,timezone,timedelta
import subprocess,sys,os,json,hashlib,traceback,shutil

ROOT=Path('E:/muwindown/HozonMultiWindow-app-enhance')
RUN=Path(__file__).resolve().parent
PYTHON='E:/WorkBuddy/resources/vendor/python/python.exe'
FREEZE=ROOT/'patches/three-bug-mainline-integration-r2-20261112/FREEZE.json'
EXPECTED='84824fec69cff9e5125f6ea557adfbd66a6c4d03695a33f569fd3e03b07e4c02'
TZ=timezone(timedelta(hours=8))
def now():return datetime.now(TZ).isoformat(timespec='milliseconds')
def sha(path):
 h=hashlib.sha256()
 with Path(path).open('rb') as stream:
  for block in iter(lambda:stream.read(1024*1024),b''):h.update(block)
 return h.hexdigest()
def write(name,data):
 (RUN/name).write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def log(data):print(json.dumps(data,ensure_ascii=False),flush=True)

assert Path.cwd().resolve()==ROOT.resolve() and not sys.flags.optimize
assert Path(sys.executable).resolve()==Path(PYTHON).resolve()
with (RUN/'ONCE-LOCK.json').open('x',encoding='utf-8') as stream:
 json.dump({'startedAt':now(),'wrapperPid':os.getpid(),'purpose':'one build_release.py invocation only'},stream,ensure_ascii=False)
record={'startedAt':now(),'wrapperPid':os.getpid(),'cwd':str(ROOT),'python':sys.executable,
 'freeze':str(FREEZE),'expectedFreezeSha256':EXPECTED,'freezeSha256':sha(FREEZE),
 'buildInvocationCount':0,'deviceOperations':False,'gitOperations':False,'remoteOperations':False}
write('LAUNCH.json',record)
try:
 assert record['freezeSha256']==EXPECTED,'External freeze SHA256 mismatch'
 frozen=json.loads(FREEZE.read_bytes())
 assert frozen['frozen'] and frozen['revision']=='V2.0.20'
 assert frozen['sourceCommit']=='7edcef47ed7c1f8857b1a016fcaeddb427561665'
 assert len(frozen['inputs'])==14647
 record.update(sourceCommit=frozen['sourceCommit'],frozenInputs=len(frozen['inputs']))
 cmd=[PYTHON,'-X','utf8','-B',str(FREEZE.parent/'freeze_inputs.py'),'--check']
 record['freezeCheck']={'command':cmd,'startedAt':now()}
 with (RUN/'freeze-check.stdout.bin').open('xb') as stdout,(RUN/'freeze-check.stderr.bin').open('xb') as stderr:
  check=subprocess.Popen(cmd,cwd=ROOT,stdout=stdout,stderr=stderr)
  record['freezeCheck']['pid']=check.pid;write('LAUNCH.json',record)
  log({'stage':'freeze-check-started','pid':check.pid,'executionDirectory':str(RUN)})
  code=check.wait()
 record['freezeCheck'].update(exitCode=code,endedAt=now())
 write('LAUNCH.json',record)
 assert code==0,'Frozen inputs check failed; build not started'
 assert sha(FREEZE)==EXPECTED,'Freeze receipt changed during check'
 before={str(p):{'bytes':p.stat().st_size,'mtimeNs':p.stat().st_mtime_ns} for p in (ROOT/'out').iterdir() if p.is_file()}
 prior_audits={p.name for p in (ROOT/'.work').glob('release-*') if p.is_dir()}
 record['outBefore']=before
 record['auditDirectoriesBefore']=sorted(prior_audits)
 command=[PYTHON,'-X','utf8','-B',str(ROOT/'scripts/build_release.py')]
 record['build']={'command':command,'startedAt':now()}
 with (RUN/'entry.stdout.bin').open('xb') as stdout,(RUN/'entry.stderr.bin').open('xb') as stderr:
  record['buildInvocationCount']=1
  write('LAUNCH.json',record)
  build=subprocess.Popen(command,cwd=ROOT,stdout=stdout,stderr=stderr)
  record['build']['pid']=build.pid;write('LAUNCH.json',record)
  log({'stage':'complete-release-entry-started','pid':build.pid,'executionDirectory':str(RUN)})
  result=build.wait()
 record['build'].update(exitCode=result,endedAt=now())
 record['freezeSha256After']=sha(FREEZE)
 record['newAuditDirectories']=[str(p) for p in (ROOT/'.work').glob('release-*') if p.is_dir() and p.name not in prior_audits]
 record['newArtifacts']=[{'path':str(p),'bytes':p.stat().st_size,'sha256':sha(p)} for p in (ROOT/'out').iterdir() if p.is_file() and str(p) not in before]
 record['oldArtifactsSizeAndMtimeUnchanged']=all(Path(p).is_file() and Path(p).stat().st_size==v['bytes'] and Path(p).stat().st_mtime_ns==v['mtimeNs'] for p,v in before.items())
 copied=[]
 for audit in record['newAuditDirectories']:
  audit=Path(audit)
  destination=RUN/'entry-audit-receipts'/audit.name
  destination.mkdir(parents=True,exist_ok=True)
  for name in ['invocation.json','build-console.log','verify-console.log','build-result.json','entry-result.json','verification.json','tool-versions.json','static-checks.json']:
   source=audit/name
   if source.is_file():
    shutil.copyfile(source,destination/name)
    copied.append({'source':str(source),'copy':str(destination/name),'sha256':sha(source),'bytes':source.stat().st_size})
 record['copiedRawLogsAndReceipts']=copied
 record['endedAt']=now();write('EXECUTION-RESULT.json',record);write('LAUNCH.json',record)
 log({'stage':'complete-release-entry-ended','exitCode':result,'newAuditDirectories':record['newAuditDirectories'],
      'artifacts':record['newArtifacts'],'freezeUnchanged':record['freezeSha256After']==EXPECTED})
 sys.exit(result)
except BaseException as error:
 if isinstance(error,SystemExit):raise
 record.update(endedAt=now(),failureType=type(error).__name__,failure=str(error))
 write('EXECUTION-RESULT.json',record)
 (RUN/'wrapper-exception.txt').write_text(traceback.format_exc(),encoding='utf-8')
 log({'stage':'execution-stopped','failureType':type(error).__name__,'failure':str(error),'buildInvocationCount':record['buildInvocationCount']})
 raise
