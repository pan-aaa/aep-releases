from pathlib import Path
import sys,ast,re,json,difflib
P=Path(__file__).resolve().parent;R=P.parents[1]
cfg=json.loads((R/'metadata/local-tools.json').read_bytes())
sys.path[:0]=[str(P),str(R/'scripts'),str(R/cfg['toolRoot']/'scripts')]
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali
from exception_topology import class_topology
namespace=dict(re=re,parse_methods=parse_methods,outside_methods=outside_methods,canonical_smali=canonical_smali)
baseline=json.loads((R/'metadata/build-baseline.json').read_bytes())
nodes=[n for n in ast.parse(baseline['normalizedSource']).body if isinstance(n,ast.FunctionDef) and n.name=='normalized']
exec(compile(ast.Module(body=nodes,type_ignores=[]),'historical-normalizer','exec'),namespace)
namespace['_historical_normalized']=namespace['normalized']
nodes=[n for n in ast.parse((R/'scripts/verify_release.py').read_bytes()).body if isinstance(n,ast.FunctionDef) and n.name in ['canonical_class','normalized'] or isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id in ['_const4_literal','_const16_literal'] for t in n.targets)]
exec(compile(ast.Module(body=nodes,type_ignores=[]),'production-normalizer','exec'),namespace)
canonical=lambda p:namespace['canonical_class'](p.read_bytes(),namespace['normalized'],canonical_smali)
W=P/'generation/topology-precheck';W.mkdir(exist_ok=False)
rows=[]
for p in (P/'candidate/target/decoded').rglob('*.smali'):
    old=P/'generation/validation-r2-elevated2/readback/com/hozonauto/netahome/dockcard/media'/p.name
    a,b=canonical(p),canonical(old)
    aa,bb=class_topology(a),class_topology(b)
    if aa!=bb:
        for key in a[2]:
            if aa[2][key]!=bb[2][key]:(W/(p.stem+'-'+key.split('(')[0]+'.diff')).write_text(''.join(difflib.unified_diff(a[2][key].splitlines(True),b[2][key].splitlines(True))))
    rows.append(dict(host=p.name,rawEqual=a==b,allInstructionsAndOrderedExceptionTopologyEqual=aa==bb))
(W/'REPORT.json').write_text(json.dumps(rows,indent=2)+'\n')
print(json.dumps(rows))
assert all(x['allInstructionsAndOrderedExceptionTopologyEqual'] for x in rows)
