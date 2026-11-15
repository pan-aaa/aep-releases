"""Freeze exact review images and generated deltas. No production writes."""
from pathlib import Path
import ast
import difflib
import hashlib
import json
import re
import shutil
import sys

P=Path(__file__).resolve().parent
R=P.parent.parent
C=P/'candidate/project'
sys.path[:0]=[str(C/'scripts'),str(R/'patches/selected-observation-lifecycle-candidate-20261112-r2/support')]
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali

def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def save(path,value): path.write_text(json.dumps(value,indent=2)+'\n',encoding='utf-8')
def copy(source,destination):
    assert not destination.exists()
    destination.parent.mkdir(parents=True,exist_ok=True)
    shutil.copyfile(source,destination)

changes=json.loads((P/'CHANGES.json').read_bytes())
for item in changes:
    path=item['path']
    assert sha(C/path)==item['after']
    if item['before'] is not None:
        assert sha(R/path)==item['before']
        copy(R/path,P/'before'/path)
    if item['before'] is None:
        data=(C/path).read_text(encoding='utf-8')
        diff=''.join(difflib.unified_diff([],data.splitlines(True),fromfile='/dev/null',tofile='candidate/'+path))
        (P/('DIFF-'+Path(path).name+'.txt')).write_text(diff,encoding='utf-8')

source=C/'scripts/verify_release.py'
tree=ast.parse(source.read_bytes())
nodes=[n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name in ['canonical_class','normalized']
       or isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id in ['_const4_literal','_const16_literal'] for t in n.targets)]
assert len(nodes)==4
namespace=dict(re=re,parse_methods=parse_methods,outside_methods=outside_methods,
               _historical_normalized=lambda text,sig:(canonical_smali(text),None))
exec(compile(ast.Module(body=nodes,type_ignores=[]),str(source),'exec'),namespace)
canonical=lambda data: namespace['canonical_class'](data,namespace['normalized'],canonical_smali)
gp=C/'.work/feature-generation-beot8xrt/report.json'
g=json.loads(gp.read_bytes())
deltas=[]
for row in g['generated']:
    path=row['path'];before=R/path;after=C/path
    assert sha(after)==row['sha256']
    if before.exists() and before.read_bytes()==after.read_bytes():continue
    same=before.exists() and canonical(before.read_bytes())==canonical(after.read_bytes())
    deltas.append(dict(path=path,before=sha(before) if before.exists() else None,after=sha(after),strictCanonicalEqual=bool(same)))
    if before.exists():copy(before,P/'generated-before'/path)
    copy(after,P/'generated-after'/path)
    diff=''.join(difflib.unified_diff(before.read_text(encoding='utf-8').splitlines(True) if before.exists() else [],
        after.read_text(encoding='utf-8').splitlines(True),fromfile='before/'+path,tofile='candidate/'+path))
    dest=P/'generated-diffs'/(Path(path).name+'.diff')
    dest.parent.mkdir(exist_ok=True)
    dest.write_text(diff,encoding='utf-8')
save(P/'GENERATED-DELTAS.json',dict(generation=str(gp.relative_to(P)),generationSha256=sha(gp),
    selectedClasses=len(g['generated']),rawChangedClasses=len(deltas),
    strictCanonicalChangedClasses=sum(not x['strictCanonicalEqual'] for x in deltas),
    canonicalSourceSha256=sha(source),classes=deltas))
print(json.dumps(dict(sourceDeltas=len(changes),rawGeneratedDeltas=len(deltas),
    strictCanonicalChangedClasses=sum(not x['strictCanonicalEqual'] for x in deltas),
    changed=[Path(x['path']).name for x in deltas if not x['strictCanonicalEqual']])))
