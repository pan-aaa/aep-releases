"""Compare released APKs and all final classes, then summarize actual car1 log samples."""
from pathlib import Path
import ast, collections, datetime, hashlib, json, re, sys, zipfile
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[1]
sys.path[:0]=[str(ROOT/'scripts'),str(ROOT/'.tools/app-enhance/scripts')]
from release_contract import load_normalizer,outside_methods
from aep_runtime import canonical_smali
from snapshot_log_methods import parse_methods
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def write(name,data):(HERE/name).write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
old=ROOT/'out/multiwindow-05.33.33-20261109-143339633.apk'
new=ROOT/'out/multiwindow-05.33.33-20261109-165052822.apk'
assert sha(old)=='392ecfe99be750dc1e96491e10ee8c923bb1ff0f14f473b2fca1525c6f863dc7'
assert sha(new)=='7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65'
archive_changes=[];same=[]
with zipfile.ZipFile(old) as a,zipfile.ZipFile(new) as b:
    assert set(a.namelist())==set(b.namelist())
    for name in a.namelist():
        left,right=a.read(name),b.read(name)
        (same if left==right else archive_changes).append(name)
assert set(archive_changes)=={'classes3.dex','META-INF/APP-ENHA.RSA','META-INF/APP-ENHA.SF','META-INF/MANIFEST.MF'}
baseline=json.loads((ROOT/'metadata/build-baseline.json').read_bytes())
normalized=load_normalizer(baseline,canonical_smali)
node=next(n for n in ast.parse((ROOT/'scripts/verify_release.py').read_bytes()).body if isinstance(n,ast.FunctionDef) and n.name=='canonical_class')
namespace=dict(re=re,parse_methods=parse_methods,outside_methods=outside_methods)
exec(compile(ast.Module(body=[node],type_ignores=[]),'canonical-final-class','exec'),namespace)
canonical=namespace['canonical_class']
audits=['release-20261109T143305845','release-20261109T165026779']
indexes=[];bindings=[]
for label,apk in zip(audits,[old,new]):
    folder=ROOT/'.work'/label/'final-extracted'
    classes={}
    with zipfile.ZipFile(apk) as z:
        for dex in ['classes.dex','classes2.dex','classes3.dex']:
            assert (folder/dex).read_bytes()==z.read(dex)
            bindings.append(dict(audit=label,dex=dex,sha256=sha(folder/dex)))
            for p in (folder/dex.removesuffix('.dex')).rglob('*.smali'):
                item=canonical(p.read_bytes(),normalized,canonical_smali)
                assert item[0] not in classes
                classes[item[0]]=item
    indexes.append(classes)
assert indexes[0].keys()==indexes[1].keys() and len(indexes[0])==11200
changed=[owner for owner in indexes[0] if indexes[0][owner]!=indexes[1][owner]]
expected={'Lcom/hozonauto/netahome/dockcard/media/'+x+';' for x in ['ExternalLyrics','LyricHost','SmallLyricView']}
assert set(changed)==expected
write('CODE-DELTA.json',dict(status='passed-final-all-class-comparison',oldSha256=sha(old),newSha256=sha(new),classesCompared=len(indexes[0]),changedClasses=changed,preservedClasses=len(indexes[0])-len(changed),archiveChanges=archive_changes,allNativeAndResourcesPreserved=True,extractedDexBindings=bindings,scope='All existing final disassemblies compared with the pinned release canonicalizer; DEX files re-bound byte-for-byte to signed APKs. No fresh disassembly claim.',srDirectChanges=False,runtimeIndirectEffectsExcluded=False))
counts=collections.Counter();fields={};seq=[];wall=[];health=[];output_flags=collections.Counter();sample_keys=set()
for p in sorted((HERE/'raw').glob('navcollect-*.jsonl')):
    with p.open(encoding='utf-8',errors='replace') as f:
        for line in f:
            try:r=json.loads(line)
            except json.JSONDecodeError:counts['incomplete_or_invalid_json']+=1;continue
            counts['parsed']+=1
            if r.get('kind')=='health':health.append(r);counts['health']+=1;continue
            if 'seq' not in r:counts['other']+=1;continue
            key=(r.get('session'),r['seq'])
            if key in sample_keys:counts['duplicates']+=1;continue
            sample_keys.add(key);counts['samples']+=1;seq.append(r['seq'])
            if isinstance(r.get('wall_ms'),int):wall.append(r['wall_ms'])
            for name in ['valid','worker_overlap','input_valid','worker_input_matched','source_advanced','input_atomic','send_returned','worker_returned','unity_ack','rendered','failures','dropped']:
                fields.setdefault(name,collections.Counter())[str(r.get(name))]+=1
            out=r.get('output',{})
            for name,value in out.items():
                if isinstance(value,(bool,str,int,float)) or value is None:output_flags[name+'='+str(value)]+=1
tz=datetime.timezone(datetime.timedelta(hours=8))
def time(ms):return datetime.datetime.fromtimestamp(ms/1000,tz).isoformat()
log_stats={};markers=collections.Counter();errors=[]
for p in sorted((HERE/'raw').glob('mutwindown-*.log')):
    tags=collections.Counter();lines=0
    with p.open(encoding='utf-8',errors='replace') as f:
        for line in f:
            lines+=1
            parts=line.split(' | ',3)
            if len(parts)>=3:tags[parts[1]]+=1
            for key in ['FATAL EXCEPTION','ANR in','Fatal signal','OutOfMemoryError','Unity','SR','music_diag','host_geometry']:
                if key in line:markers[key]+=1
            if re.search(r'FATAL EXCEPTION|ANR in|Fatal signal|OutOfMemoryError',line):errors.append(line[:1500])
    log_stats[p.name]=dict(lines=lines,tags=tags.most_common(20))
target=(HERE/'raw/target-logcat.stdout').read_text(encoding='utf-8',errors='replace')
target_errors=[line[:1500] for line in target.splitlines() if re.search(r'FATAL EXCEPTION|ANR in|Fatal signal|OutOfMemoryError',line)]
mounted=(HERE/'raw/mounted-apk.stdout').read_text().split()[0]
assert mounted==sha(new)
write('LOG-ANALYSIS.json',dict(status='analyzed-retained-real-samples',mountedRevision='V2.0.15',mountedSha256=mounted,pidBefore=(HERE/'raw/pid-before.stdout').read_text().strip(),pidAfter=(HERE/'raw/pid-after.stdout').read_text().strip(),deviceTime=(HERE/'raw/device-time.stdout').read_text().strip(),counts=dict(counts),sampleWindow=[time(min(wall)),time(max(wall))] if wall else None,seqRange=[min(seq),max(seq)] if seq else None,fields={k:dict(v) for k,v in fields.items()},outputScalarFields=dict(output_flags),lastHealth=health[-1] if health else None,f10=log_stats,markerOccurrences=dict(markers),fatalMarkersInRetainedF10=errors[:20],fatalMarkersInTargetLogcat=target_errors[:20],limits='Retained growing log copies are not atomic. Log absence does not exclude historical crashes, visible frame loss, Unity consumption or timing regression; worker overlap is not a rendering acknowledgement. No screenshot or device mutation performed.'))
write('EVIDENCE-SHA256.json',{str(p.relative_to(HERE)):dict(sha256=sha(p),size=p.stat().st_size) for p in sorted(HERE.rglob('*')) if p.is_file() and p.name!='EVIDENCE-SHA256.json'})
print(json.dumps(dict(classesCompared=11200,changedClasses=changed,logCounts=dict(counts),fields={k:dict(v) for k,v in fields.items() if k in ['valid','worker_overlap','send_returned','unity_ack']},window=[time(min(wall)),time(max(wall))],fatalF10=len(errors),fatalTarget=len(target_errors))))
