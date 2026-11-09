from pathlib import Path
import json,sys,zipfile,importlib.util,hashlib
ROOT=Path(__file__).resolve().parents[2];P=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'scripts'));from smali_static_checks import definition
source=ROOT/'patches/car1-v213-observation-20261109/intro-candidate-review/integration/platform_abi.snapshot.py'
spec=importlib.util.spec_from_file_location('preview_platform_abi',source);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
sha=lambda f:hashlib.sha256(f.read_bytes()).hexdigest()
assert sha(source)=='25566e36abbeffae4258dd537495f955368e1593da11ea5fc37637b1bd44603b'
r=json.loads((P/'VERIFICATION.json').read_text(encoding='utf-8'));work=ROOT/r['work'];defs={definition(f.read_bytes())['owner']:definition(f.read_bytes()) for f in (work/'smali').rglob('*.smali')}
cfg=json.loads((ROOT/'metadata/local-tools.json').read_text(encoding='utf-8'));cache={};resolved=[]
from regenerate_logging import TOOL_HASHES
assert sha(Path(cfg['androidJar']))==TOOL_HASHES['android']
with zipfile.ZipFile(cfg['androidJar']) as sdk:
 def resolve(owner,member,visited):
  if not owner or owner in visited:return None
  visited.add(owner)
  if owner in defs:item=defs[owner]
  else:
   if owner not in cache:cache[owner]=module.contract(sdk.read(owner[1:-1]+'.class'))
   item=cache[owner]
  if member in item['methods']:
   assert ' public ' in item['methods'][member]['declaration'];return owner
  found=resolve(item['super'],member,visited)
  if found:return found
  for interface in item['interfaces']:
   found=resolve(interface,member,visited)
   if found:return found
  return None
 for item in r['staticChecks']['unresolvedInheritedMembers']:
  owner=resolve(item['target'],item['member'],set());assert owner,item;resolved.append(dict(item,resolvedOwner=owner))
(P/'SDK-INHERITED-RESOLUTION.json').write_text(json.dumps({'status':'passed','sdkSha256':sha(Path(cfg['androidJar'])),'readerSha256':sha(source),'resolvedCount':len(resolved),'unresolved':0,'members':resolved},ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print('All',len(resolved),'inherited references SDK-resolved')
