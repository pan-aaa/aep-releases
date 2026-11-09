from pathlib import Path
import sys,json,hashlib,zipfile,ast,re
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[1]
sys.path[:0]=[str(ROOT/'scripts'),str(ROOT/'.tools/app-enhance/scripts')]
from smali_static_checks import definition,check
from reverify_release import inventory
from release_contract import load_normalizer,outside_methods
from snapshot_log_methods import parse_methods
from aep_runtime import canonical_smali
import importlib.util
reader=ROOT/'patches/car1-v213-observation-20261109/intro-candidate-review/integration/platform_abi.snapshot.py'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(reader)=='25566e36abbeffae4258dd537495f955368e1593da11ea5fc37637b1bd44603b'
spec=importlib.util.spec_from_file_location('pinned_abi',reader);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
candidate=ROOT/'patches/search-diagnostics-20261109';seal=json.loads((candidate/'OUTPUT-SHA256.json').read_bytes())
for rel,row in seal['files'].items():assert sha(candidate/rel)==row['sha256']
before=inventory();r=json.loads((candidate/'VERIFICATION.json').read_bytes());work=ROOT/r['work'];defs={}
for folder in (ROOT/'target/decoded').glob('smali*'):
 for f in folder.rglob('*.smali'):
  item=definition(f.read_bytes());assert item['owner'] not in defs;defs[item['owner']]=item
owners=set()
for f in (work/'smali').rglob('*.smali'):
 item=definition(f.read_bytes());defs[item['owner']]=item;owners.add(item['owner'])
cfg=json.loads((ROOT/'metadata/local-tools.json').read_bytes())
from regenerate_logging import TOOL_HASHES
sdk=Path(cfg['androidJar']);assert sha(sdk)==TOOL_HASHES['android']
with zipfile.ZipFile(sdk) as archive:
 for name in archive.namelist():
  if name.endswith('.class'):
   item=module.contract(archive.read(name));defs.setdefault(item['owner'],item)
static=check(defs,{o:None for o in owners});assert not static['errors'] and not static['unresolvedInheritedMembers']
normalizer=load_normalizer(json.loads((ROOT/'metadata/build-baseline.json').read_bytes()),canonical_smali)
node=next(n for n in ast.parse((ROOT/'scripts/verify_release.py').read_bytes()).body if isinstance(n,ast.FunctionDef) and n.name=='canonical_class');ns=dict(re=re,parse_methods=parse_methods,outside_methods=outside_methods);exec(compile(ast.Module(body=[node],type_ignores=[]),'canonical','exec'),ns)
for f in (work/'smali').rglob('*.smali'):
 other=work/'readback'/f.relative_to(work/'smali');assert ns['canonical_class'](f.read_bytes(),normalizer,canonical_smali)==ns['canonical_class'](other.read_bytes(),normalizer,canonical_smali)
assert inventory()==before
report=dict(status='passed-full-host-sdk-candidate-check',checkedClasses=len(owners),staticChecks=static,canonicalReadbackEqual=True,sdkSha256=sha(sdk),readerSha256=sha(reader),candidateSealSha256=sha(candidate/'OUTPUT-SHA256.json'),productionInputs=before,productionChanged=False,runtimeVerified=False,unitTestsRun=False,networkRequests=0)
with (HERE/'REPORT.json').open('x',encoding='utf-8') as f:json.dump(report,f,ensure_ascii=False,indent=2)
print(json.dumps(dict(status=report['status'],classes=len(owners),counts=static['counts'],errors=len(static['errors']),unresolved=len(static['unresolvedInheritedMembers']))))
