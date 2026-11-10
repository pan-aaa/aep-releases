"""Real existing-static/control CLI only. Never construct isolation_run/log/timing data."""
from pathlib import Path
import ast,datetime,hashlib,json,subprocess,sys
B=Path(__file__).resolve().parent
OLD=B.parent/'logging-isolation-evidence-next-20261110'
PY=Path('E:/WorkBuddy/resources/vendor/python/python.exe')
assert Path(sys.executable).resolve()==PY.resolve()
sha=lambda raw:hashlib.sha256(raw).hexdigest()
def write(name,value):(B/name).write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def methods(tree):
 cls=next(n for n in tree.body if isinstance(n,ast.ClassDef) and n.name=='Bundle')
 return {n.name:n for n in cls.body if isinstance(n,(ast.FunctionDef,ast.AsyncFunctionDef))}
syntax=[]
for name in ['verify_logging_evidence.py','record_cli.py','capture.py','verify_seal.py']:
 data=(B/name).read_bytes();tree=ast.parse(data,filename=name);compile(tree,name,'exec')
 syntax.append(dict(path=name,sha256=sha(data),status='syntax_valid_no_execution',astNodes=sum(1 for _ in ast.walk(tree))))
before=ast.parse((B/'before/verify_logging_evidence.py').read_bytes());after=ast.parse((B/'verify_logging_evidence.py').read_bytes())
old=methods(before);new=methods(after)
changed=[name for name in old if ast.dump(old[name],include_attributes=False)!=ast.dump(new[name],include_attributes=False)]
assert changed==['__init__','inventory','analyze_inventories'],changed
# The original selection model body is exact; only its prerequisite is gated.
old_select=next(n for n in old['analyze_inventories'].body if isinstance(n,ast.If) and ast.unparse(n.test)=="obs['record_bytes'] is not None")
new_select=next(n for n in new['analyze_inventories'].body if isinstance(n,ast.If) and ast.unparse(n.test)=="obs['record_bytes'] is not None and selection_ready")
assert ast.dump(ast.Module(body=old_select.body,type_ignores=[]))==ast.dump(ast.Module(body=new_select.body,type_ignores=[]))
# Every other original analyze statement is present unchanged and in the same order.
remaining=[ast.dump(n) for n in new['analyze_inventories'].body if n is not new_select]
cursor=0
for node in old['analyze_inventories'].body:
 if node is old_select:continue
 value=ast.dump(node)
 cursor=remaining.index(value,cursor)+1
scope=dict(changedMethods=changed,selectionBodyBytecodeIndependentASTExact=True,
           otherAnalyzeStatementsUnchangedInOrder=True,runtimeBranchExercised=False,
           definitionSchemaAndCasesUnchanged=True)
commands=[];out=B/'cli';out.mkdir(exist_ok=True)
def run(name,args,expected):
 argv=[str(PY),'-X','utf8','-B',*map(str,args)]
 started=datetime.datetime.now(datetime.timezone.utc).isoformat()
 p=subprocess.run(argv,cwd=B,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
 artifacts={}
 for stream,raw in [('stdout',p.stdout),('stderr',p.stderr)]:
  dest=out/(name+'.'+stream+'.txt');dest.write_bytes(raw)
  artifacts[stream]=dict(path=dest.relative_to(B).as_posix(),size_bytes=len(raw),sha256=sha(raw))
 row=dict(id=name,argv=argv,cwd=str(B),start=started,end=datetime.datetime.now(datetime.timezone.utc).isoformat(),exit_code=p.returncode,expected_exit=expected,**artifacts)
 commands.append(row);write('CLI-ACCEPTANCE.json',dict(status='in_progress',syntax=syntax,scopeAudit=scope,commands=commands))
 assert p.returncode==expected,(name,p.returncode,p.stdout[:500],p.stderr[:500])
 return json.loads(p.stdout) if name!='help' else None
tool=B/'verify_logging_evidence.py'
run('old_seal',[OLD/'verify_seal.py','--expected-seal-sha256','34254d940987d045bec64c39ee5a12deac7ec74e93433a4f8a9f4c19656ea6ea'],0)
run('help',[tool,'--help'],0)
definition=run('definition',[tool,'--check-definition'],0)
assert definition['case_count']==9 and definition['fixed_sources']==6 and definition['historical_runtime_scenarios']==0
structure=run('static_structure',[tool,'--root',B,'--manifest','static-reference.evidence.json','--structure-only'],0)
evidence=run('static_evidence',[tool,'--root',B,'--manifest','static-reference.evidence.json'],3)
for result in [structure,evidence]:
 assert result['structure']=='valid' and result['integrity']=='valid' and result['behavior']=='unverified' and result['run_count']==0 and result['case_count']==9
 assert result['performance_threshold']=='unknown' and result['performance']=='unverified'
run('raw_receipt_control',[tool,'--root',B,'--manifest','inputs/static_receipt.json'],2)
run('parent_path_control',[tool,'--root',B,'--manifest','../static-reference.evidence.json'],2)
run('missing_manifest_control',[tool,'--root',B,'--manifest','nonexistent.evidence.json'],2)
for name in ['CASES.json','evidence.schema.json','INPUTS.json','static-reference.evidence.json']:
 assert (B/name).read_bytes()==(OLD/name).read_bytes(),name
write('CLI-ACCEPTANCE.json',dict(status='PASS-existing-static-and-control-cli-only',syntax=syntax,scopeAudit=scope,commands=commands,commandCount=len(commands),behavior='unverified',performance='unverified',runtimeRuns=0,timingSamples=0,unitTestsRun=False,fabricatedEvidence=False,B_SPEC_001_runtimeBranchExercised=False))
print(json.dumps(dict(status='PASS',commands=len(commands),changedMethods=changed,existingStaticStructureExit=0,existingStaticEvidenceExit=3,runtimeBranchExercised=False,unitTestsRun=False)))
