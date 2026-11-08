"""Compose two reviewed method sets against their exact common preimages; no class replacement."""
from pathlib import Path
import difflib, hashlib, json, re, sys

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[1]
sys.path.insert(0, str(PROJECT/'scripts'))
from release_contract import require, sha, method_delta, outside_methods
from snapshot_log_methods import parse_methods

THIRD = PROJECT.parent/'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
LYRIC = PROJECT/'patches/native-lyrics-first'
require(Path(sys.executable).resolve()==Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve(), 'Pinned Python')
require(sha(THIRD/'manifest.json')=='d7df24d698918df4397dbd53cb4e2217635f7da8e93a0e2eeddf262e1b81e2ae', 'Third-party handoff drift')
delivery=json.loads((THIRD/'manifest.json').read_text(encoding='utf-8'))
for item in delivery['files']:
    path=THIRD/item['path']
    require(path.stat().st_size==item['size'] and sha(path)==item['sha256'], 'Third-party file drift: '+item['path'])
require(not (HERE/'hosts.json').exists(), 'Already integrated; do not reapply')

def digest(raw): return hashlib.sha256(raw).hexdigest()
def text(path): return path.read_text(encoding='utf-8').replace('\r\n','\n').rstrip('\n')
sets={}
for label,root in [('lyrics',LYRIC),('sources',THIRD)]:
    for item in json.loads((root/'host-patches/manifest.json').read_text(encoding='utf-8'))['methods']:
        key=(item['path'],item['method'])
        before,after=text(root/item['before']),text(root/item['after'])
        require(digest(before.encode())==item['beforeMethodSha256Lf'] and digest(after.encode())==item['afterMethodSha256Lf'], 'Method digest drift')
        sets.setdefault(key,{})[label]=(item,before,after)
overlap=[key for key,edits in sets.items() if len(edits)==2]
require(len(overlap)==11, 'Expected eleven shared methods')

ENGINE='Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;'
RUNTIME='Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;'
GUARD='Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;'

def compose(base, versions):
    lines=base.splitlines(keepends=True); changes=[]
    for label,value in versions:
        out=value.splitlines(keepends=True)
        for op,a,b,c,d in difflib.SequenceMatcher(a=lines,b=out,autojunk=False).get_opcodes():
            if op!='equal': changes.append((a,b,label,out[c:d]))
    for a,b,label,_ in changes:
        for x,y,other,_ in changes:
            if label==other: continue
            require(not (max(a,x)<min(b,y) or a<x<b or x<a<y), 'Overlapping replacement requires explicit merge')
    result=[]; cursor=0
    for pos in sorted({a for a,_,_,_ in changes}):
        require(pos>=cursor, 'Replacement overlaps insertion')
        result.extend(lines[cursor:pos])
        here=[item for item in changes if item[0]==pos]
        returning=next((line.strip() for line in lines[pos:] if line.strip()),'')=='return-void'
        here.sort(key=lambda item: (item[1]!=item[0], (item[2]!='lyrics') if returning else (item[2]!='sources')))
        for a,b,label,chunk in here: result.extend(chunk)
        cursor=max(item[1] for item in here)
    result.extend(lines[cursor:]); return ''.join(result)

def insert_before(body,needle,addition):
    require(body.count(needle)==1,'Ambiguous integration anchor: '+needle)
    return body.replace(needle,addition+needle,1)

def entrance_guard(body,needle,call,label):
    return insert_before(body,needle,'    '+call+'\n    move-result v0\n    if-nez v0, :'+label+'\n    return-void\n    :'+label+'\n')

files={}; summaries=[]
for (relative,signature),edits in sorted(sets.items()):
    path=PROJECT/'target/decoded'/relative
    if relative not in files:
        files[relative]={'before':path.read_bytes(),'edits':[]}
    original=files[relative]['before']
    for label,(item,before,after) in edits.items():
        require(digest(original)==item['inputFileSha256'], 'Production host drift: '+relative)
    base=next(iter(edits.values()))[1]
    require(all(item[1]==base for item in edits.values()), 'Candidates have different method preimages')
    if signature=='onLyricChanged(ILjava/util/List;)V' and 'MediaStatusManager$5' in relative:
        # The lyric queue replaces the OEM Runnable, so the latter must not be
        # reintroduced merely to wrap it with a selection guard.
        merged=edits['lyrics'][2]
        needle='    new-instance v0, Ljava/lang/StringBuilder;\n'
        merged=entrance_guard(merged,needle,'invoke-static {}, '+GUARD+'->permitsAnonymousOem()Z','sources_lyric_ingress')
    else:
        merged=compose(base,[(label,item[2]) for label,item in edits.items()])
    if signature=='onMediaSourceChanged(I)V':
        merged=entrance_guard(merged,'    invoke-static {}, '+ENGINE+'->onNativeIngress()V\n',
                              'invoke-static {p1}, '+RUNTIME+'->allowOemSource(I)Z','sources_source_ingress')
    if signature=='onPlayStateChanged(IZ)V':
        # Baseline has .locals 0; using p1 would destroy the source. Use a new
        # local only in this no-v-alias method, and pin the register change.
        require('    .locals 0\n' in merged and not re.search(r'\bv\d+\b',merged),'Unexpected playback register baseline')
        merged=merged.replace('    .locals 0\n','    .locals 1\n',1)
        merged=entrance_guard(merged,'    invoke-static {p1, p2}, '+ENGINE+'->onPlaybackState(IZ)V\n',
                              'invoke-static {p1}, '+RUNTIME+'->allowOemMetadata(I)Z','sources_state_ingress')
    if signature=='onProgressChanged(I)V':
        # Both guards capture at enqueue; the outer selection guard runs first.
        lyric='    invoke-static {v0}, '+ENGINE+'->guardProgressTask(Ljava/lang/Runnable;)Ljava/lang/Runnable;\n\n    move-result-object v0\n\n'
        source='    invoke-static {v0}, '+GUARD+'->guardLegacy(Ljava/lang/Runnable;)Ljava/lang/Runnable;\n    move-result-object v0\n'
        require(lyric in merged and source in merged,'Missing progress guard')
        merged=merged.replace(lyric,'',1).replace(source,lyric+source,1)
    # Match only the complete method block and preserve every other byte.
    raw_method=base.encode()
    if raw_method not in original: raw_method=raw_method.replace(b'\n',b'\r\n')
    require(original.count(raw_method)==1,'Method preimage not unique: '+signature)
    replacement=merged.encode()
    if b'\r\n' in raw_method: replacement=replacement.replace(b'\n',b'\r\n')
    files[relative]['edits'].append((signature,raw_method,replacement))
    folder=HERE/'methods'/f'{len(summaries):02d}'; folder.mkdir(parents=True,exist_ok=True)
    (folder/'before.smali').write_bytes(raw_method); (folder/'after.smali').write_bytes(replacement)
    (folder/'method.diff').write_text(''.join(difflib.unified_diff(base.splitlines(True),merged.splitlines(True),fromfile=relative+'#'+signature,tofile=relative+'#'+signature,n=0)),encoding='utf-8')
    summaries.append({'path':relative,'signature':signature,'contributors':sorted(edits),'beforeSha256':digest(raw_method),'afterSha256':digest(replacement),
                      'afterFile':(folder/'after.smali').relative_to(HERE).as_posix()})

reports=[]
for relative,item in files.items():
    result=item['before']
    for signature,before,after in item['edits']:
        require(result.count(before)==1,'Repeated or overlapping method replacement'); result=result.replace(before,after,1)
    require(outside_methods(result)==outside_methods(item['before']),'Host fields/annotations changed')
    delta=method_delta(item['before'],result)
    require({m['signature'] for m in delta}=={s for s,_,_ in item['edits']},'Unexpected method delta')
    snapshot=HERE/'before'/relative; snapshot.parent.mkdir(parents=True,exist_ok=True); snapshot.write_bytes(item['before'])
    item['after']=result
    reports.append({'path':relative,'beforeSha256':digest(item['before']),'afterSha256':digest(result),'methods':delta,
                    'beforeFile':snapshot.relative_to(PROJECT).as_posix()})
# All preconditions above finish before any production host is written.
for relative,item in files.items(): (PROJECT/'target/decoded'/relative).write_bytes(item['after'])
imports=[]
for source in sorted((THIRD/'java').rglob('*.java')):
    dest=PROJECT/'target/java'/source.relative_to(THIRD/'java'); require(not dest.exists(),'Production Java already exists')
    dest.parent.mkdir(parents=True,exist_ok=True); dest.write_bytes(source.read_bytes())
    imports.append({'source':str(source),'destination':dest.relative_to(PROJECT).as_posix(),'sha256':sha(dest)})
report={'profile':'historical','hosts':reports,'methods':summaries,'sharedMethods':len(overlap),'javaImports':imports,
        'sourceManifestSha256':sha(THIRD/'manifest.json'),'productionIntegrated':True,'runtime':'unverified'}
(HERE/'hosts.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'hosts':len(reports),'methods':len(summaries),'sharedMethods':len(overlap),'java':len(imports)}))
