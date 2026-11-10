"""Actual existing-log/argument CLI checks; no manufactured runtime records."""
from pathlib import Path
import datetime,hashlib,json,subprocess,sys
B=Path(__file__).resolve().parent
def sha(raw):return hashlib.sha256(raw).hexdigest()
def save(name,value):(B/name).write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
assert not (B/'CLI-ACCEPTANCE.json').exists()
source=B.parents[1]/'.work/car1-sr-desktop-20261110T144536/target-log.stdout'
raw=source.read_bytes();assert len(raw)==6008 and sha(raw)=='9f6a83407e9c2c2146ba6d4958f961e579f005d4de0c20d300fb4daa8b357605'
folder=B/'cli';folder.mkdir();(folder/'logs').mkdir();(folder/'output').mkdir()
legacy=folder/'real-old-target-log.stdout';legacy.write_bytes(raw)
save('CLI-INPUT.json',dict(source=str(source),copy=legacy.relative_to(B).as_posix(),bytes=len(raw),sha256=sha(raw),realPositionPositiveSamples=0,manufactured=False))
commands=[]
def run(label,args,expected):
 argv=[sys.executable,'-X','utf8','-B',*map(str,args)];start=datetime.datetime.now(datetime.timezone.utc).isoformat()
 p=subprocess.run(argv,cwd=B,capture_output=True)
 out=folder/'logs'/(label+'.stdout.txt');err=folder/'logs'/(label+'.stderr.txt');out.write_bytes(p.stdout);err.write_bytes(p.stderr)
 commands.append(dict(label=label,argv=argv,cwd=str(B),start=start,end=datetime.datetime.now(datetime.timezone.utc).isoformat(),exit=p.returncode,expectedExit=expected,stdout=out.relative_to(B).as_posix(),stderr=err.relative_to(B).as_posix()))
 save('CLI-COMMANDS.json',commands);assert p.returncode==expected,label
new=B/'candidate/scripts/offline_sr_position_export.py';old=B/'inputs/scripts/offline_sr_display_export.py';out=folder/'output'
run('position-no-args',[new],3)
run('position-relative-path',[new,'--input','relative.log','--output',out/'relative.ndjson'],3)
run('position-real-old-log',[new,'--input',legacy,'--output',out/'position.ndjson'],0)
run('legacy-real-old-log',[old,'--input',legacy,'--output',out/'legacy.ndjson'],0)
run('position-duplicate-input',[new,'--input',legacy,'--input',legacy,'--output',out/'duplicate.ndjson'],3)
saved=(out/'position.ndjson').read_bytes()
run('position-output-exists',[new,'--input',legacy,'--output',out/'position.ndjson'],3)
assert (out/'position.ndjson').read_bytes()==saved
run('position-alias-input',[new,'--input',legacy,'--output',legacy],3);assert legacy.read_bytes()==raw
run('position-missing-input',[new,'--input',folder/'absent-input.log','--output',out/'missing.ndjson'],2)
run('position-directory-input',[new,'--input',B/'candidate/scripts','--output',out/'directory.ndjson'],2)
for name,limit,schema in [('position',36*1024,'sr_position_v1'),('legacy',8192,'sr_display_v1')]:
 rows=[json.loads(s) for s in (out/(name+'.ndjson')).read_text('utf-8').splitlines()]
 assert len(rows)==2 and rows[0]['schema']==schema and rows[0]['limits']['line_bytes']==limit
 summary=rows[-1];assert summary['observations_validated']==summary['observations_emitted']==0 and summary['scanComplete'] and summary['validationClean']
 assert summary['inputs'][0]['full_sha256']==sha(raw) and summary['read_bytes']==len(raw) and summary['realPositiveSampleVerified'] is False
assert source.read_bytes()==raw
save('CLI-ACCEPTANCE.json',dict(status='PASS',actualCLICommands=len(commands),expectedExitsVerified=True,realPositiveSamples=0,
 oldLogOnly=True,noFabricatedRecords=True,runtimeBranchesDynamicallyExercised=False,oldSrDisplayByteLimit=8192,
 newPositionPhysicalLineByteLimit=36*1024,existingOutputPreserved=True,sourceUnchanged=True,unitTestsRun=False,deviceRun=False))
print(json.dumps(dict(status='PASS',actualCLICommands=len(commands),realPositiveSamples=0)))
