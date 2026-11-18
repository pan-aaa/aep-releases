"""Prove exact semantic deltas, including compiler-generated private-access bridge renaming."""
from pathlib import Path
import ast
import hashlib
import json
import re
import sys

P=Path(__file__).resolve().parent
R=P.parent.parent
sys.path.insert(0,str(R/'scripts'))
config=json.loads((R/'metadata/local-tools.json').read_bytes())
sys.path.insert(0,str(R/config['toolRoot']/'scripts'))
from aep_runtime import canonical_smali
from release_contract import outside_methods
from snapshot_log_methods import parse_methods
def read(p): return json.loads(p.read_bytes())
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
assert sys.dont_write_bytecode and not sys.flags.optimize
application=read(P/'APPLICATION.json');execution=read(P/'PRODUCTION-GENERATION-EXECUTION.json')
old_path=R/application['beforeGeneration']['path'];new_path=R/execution['report']
assert sha(old_path)==application['beforeGeneration']['sha256'] and sha(new_path)==execution['sha256']
old,new=read(old_path),read(new_path)
assert execution['exitCode']==0 and new['status']=='passed' and new['installed'] and new['inputsUnchanged'] and not new['stubInDex']
old_sources={r['path']:r['sha256'] for r in old['sources']};new_sources={r['path']:r['sha256'] for r in new['sources']}
expected={r['path']:r['sha256'] for r in application['sources']}
assert old_sources.keys()==new_sources.keys() and len(new_sources)==48
assert {p for p in old_sources if old_sources[p]!=new_sources[p]}==expected.keys()
assert all(new_sources[p]==h for p,h in expected.items())
assert old['generatorScripts']==new['generatorScripts'] and old['configuration']==new['configuration']
left={r['class']:r for r in old['generated']};right={r['class']:r for r in new['generated']}
assert left.keys()==right.keys() and len(right)==209
canonical_source=R/'scripts/verify_release.py';tree=ast.parse(canonical_source.read_bytes())
nodes=[n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name in ['canonical_class','normalized']
       or isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id in ['_const4_literal','_const16_literal'] for t in n.targets)]
assert len(nodes)==4
namespace=dict(re=re,parse_methods=parse_methods,outside_methods=outside_methods,_historical_normalized=lambda text,sig:(canonical_smali(text),None))
exec(compile(ast.Module(body=nodes,type_ignores=[]),str(canonical_source),'exec'),namespace)
canonical=lambda data: namespace['canonical_class'](data,namespace['normalized'],canonical_smali)
previous={};current={}
for owner in sorted(right):
    a=R/left[owner]['generatedPath'];b=R/right[owner]['path']
    assert sha(a)==left[owner]['sha256'] and sha(b)==right[owner]['sha256'],owner
    previous[owner]=canonical(a.read_bytes());current[owner]=canonical(b.read_bytes())
prefix='Lcom/hozonauto/netahome/dockcard/media/sources/'
B=prefix+'BrowserSession;';N=prefix+'NetaControls;';S=prefix+'SourceRuntime;'
def bridges(methods):
    return {k:v for k,v in methods.items() if k.startswith('access$') and v.splitlines()[0].startswith('.method static synthetic ')}
def payload(text): return '\n'.join(text.splitlines()[1:])
renames={};added_bridges={}
for owner in [B,N]:
    a=bridges(previous[owner][2]);b=bridges(current[owner][2]);used=set()
    for key,text in a.items():
        matches=[k for k,v in b.items() if payload(v)==payload(text)]
        assert len(matches)==1,(owner,key,matches)
        replacement=matches[0];assert replacement not in used;used.add(replacement)
        renames[owner+'->'+key]=owner+'->'+replacement
    added_bridges[owner]={k:v for k,v in b.items() if k not in used}
    assert len(added_bridges[owner])==1,(owner,added_bridges[owner])
new_bridge_expected={B: ['.registers 1','invoke-direct {p0}, '+B+'->recoverNetaControls()V','return-void'],
                     N: ['.registers 2','iput-boolean p1, p0, '+N+'->sessionDestroyed:Z','return p1']}
for owner,methods in added_bridges.items():
    for key,text in methods.items():
        assert text.splitlines()[1:-1]==new_bridge_expected[owner],(owner,key,text)
        assert key.endswith('('+owner+')V' if owner==B else '('+owner+'Z)Z'),(owner,key)
def rewrite(text):
    # One regex pass prevents cascaded renames when javac shifts neighboring access numbers.
    if not renames: return text
    pattern='|'.join(re.escape(k) for k in sorted(renames,key=len,reverse=True))
    return re.sub(pattern,lambda m:renames[m[0]],text)
allowed_added={B:{'recoverNetaControls()V'},N:{'retryable()Z'},S:{'browserRouteAttached('+B+prefix+'SelectionGuard$Stamp;)V'}}
allowed_changed={B:{'attach(Landroid/media/session/MediaController;)V'},
    prefix+'BrowserSession$2;':{'onMetadataChanged(Landroid/media/MediaMetadata;)V','onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V'},
    prefix+'NetaControls$3;':{'onSessionDestroyed()V'}}
rows=[];semantic=[]
for owner in sorted(right):
    before,after=previous[owner],current[owner]
    assert before[0]==after[0] and before[1][0]==after[1][0],('Class contract changed',owner)
    bf,af=before[1][1],after[1][1]
    if owner==N:
        assert af.keys()-bf.keys()=={'sessionDestroyed:Z'} and not bf.keys()-af.keys()
        assert af['sessionDestroyed:Z']==('.field private sessionDestroyed:Z',)
        assert all(af[k]==v for k,v in bf.items())
    else: assert bf==af,('Field contract changed',owner)
    bm={}
    for key,text in before[2].items():
        newkey=renames.get(owner+'->'+key,owner+'->'+key).split('->',1)[1]
        first,*body=text.splitlines()
        first=first.replace(' '+key,' '+newkey)
        assert newkey not in bm
        bm[newkey]='\n'.join([first,*rewrite('\n'.join(body)).splitlines()])
    am=after[2]
    added=set(am)-set(bm);removed=set(bm)-set(am)
    expected_added=allowed_added.get(owner,set())|set(added_bridges.get(owner,{}))
    assert added==expected_added and not removed,('Method set changed',owner,added,removed,expected_added)
    changed={k for k in bm if bm[k]!=am[k]}
    assert changed==allowed_changed.get(owner,set()),('Unexpected executable method delta',owner,changed)
    if changed or added: semantic.append(owner)
    if left[owner]['sha256']!=right[owner]['sha256']:
        rows.append(dict(className=owner,path=right[owner]['path'],beforeSha256=left[owner]['sha256'],afterSha256=right[owner]['sha256'],
            executableMethodsChanged=sorted(changed),addedMethods=sorted(added),fieldAdded=owner==N))
assert set(semantic)==set(allowed_added)|set(allowed_changed)
receipt=dict(status='exact_recovery_deltas_verified',sources=48,generatedClasses=209,rawChangedClasses=len(rows),
    executableChangedClasses=len(semantic),classes=rows,bridgeRenames={k:v for k,v in renames.items() if k!=v},
    generation=execution['report'],generationSha256=sha(new_path),canonicalSourceSha256=sha(canonical_source),
    beforeGeneration=application['beforeGeneration'],classSetsEqual=True,allOtherFieldsAndMethodsEqual=True)
with (P/'GENERATED-DELTAS.json').open('x',encoding='utf-8',newline='\n') as f: json.dump(receipt,f,ensure_ascii=False,indent=2);f.write('\n')
print(json.dumps(receipt,ensure_ascii=False))
