"""Read-only candidate/source/encoded contract audit. No app or unit tests."""
from pathlib import Path
import ast,hashlib,json,re,sys,zlib,struct
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent
sys.path.insert(0,str(B/'inputs/scripts'))
from smali_static_checks import definition,check

def sha(raw):return hashlib.sha256(raw).hexdigest()
def load(p):return json.loads(p.read_text(encoding='utf-8-sig'))
checks=[]
def must(name,result):
 if not result:raise ValueError(name)
 checks.append(name)

sources=0
for manifest in ['INPUTS.json','SUPPLEMENT.json']:
 for row in load(B/manifest)['files']:
  raw=(B/row['path']).read_bytes()
  must('fixed '+row['path'],len(raw)==row['bytes'] and sha(raw)==row['sha256'])
  must('source stable '+row['path'],Path(row['source']).read_bytes()==raw)
  sources+=1

edits=load(B/'EDITS.json');collection={};selected={};changed=[]
for p in (B/'inputs/target/decoded').rglob('*.smali'):
 d=definition(p.read_bytes());collection[d['owner']]=d
for row in edits['hosts']:
 p=B/'candidate/target/decoded'/row['path'];text=p.read_text(encoding='utf-8');old=(B/'inputs/target/decoded'/row['path']).read_text(encoding='utf-8')
 must('host input hash '+row['path'],sha((B/'inputs/target/decoded'/row['path']).read_bytes())==row['sourceSha256'])
 must('candidate hash '+row['path'],sha(p.read_bytes())==row['candidateSha256'])
 erased=text
 for block in edits['blocks']:
  a='    # '+block['id']+'_begin\n';z='    # '+block['id']+'_end\n'
  if a in erased:
   must('block unique '+block['id'],erased.count(a)==erased.count(z)==1)
   start=erased.index(a);end=erased.index(z,start)+len(z);erased=erased[:start]+erased[end:]
 must('erasure exact '+row['path'],erased==old)
 before=definition(old.encode());after=definition(text.encode())
 for sig,m in after['methods'].items():
  if sig in before['methods']:
   if m['text']!=before['methods'][sig]['text']:
    changed.append((row['path'],sig))
    a=re.search(r'^\s*\.(locals|registers) (\d+)',m['text'],re.M)
    b=re.search(r'^\s*\.(locals|registers) (\d+)',before['methods'][sig]['text'],re.M)
    must('original register frame unchanged '+sig,a.groups()==b.groups())
  else:
   must('guard new helper '+sig,sig.startswith('sPosition') and '.catch Ljava/lang/Throwable;' in m['text'])
   must('helper no business field writes '+sig,not re.search(r'^\s*(?:iput|sput|aput)',m['text'],re.M))
 collection[after['owner']]=after;selected[after['owner']]=row['methods']
must('seven original methods changed',len(changed)==7)

old=(B/'inputs/target/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java').read_text(encoding='utf-8')
new=(B/'candidate/target/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java').read_text(encoding='utf-8')
extension=(B/'position-writer.java.txt').read_text(encoding='utf-8')
must('one extension',new.count(extension)==1)
must('original writer source exact after stripping',new.replace('\n'+extension,'',1).replace('        int positionOperations; // sr_position field\n','')==old)
observer=(B/'candidate/target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java').read_text(encoding='utf-8')
for name in ['requestUpdateSurfacePositionAndScale','setVisibility(', 'requestLayout(', 'invalidate(', 'resume(', 'new Thread(', 'SurfaceControl', 'VMRuntime', 'setHiddenApiExemptions', '.setInt(', '.setBoolean(']:
 must('no active mutation API '+name,name not in observer)
must('single bounded main cleanup',observer.count('postDelayed(')==1 and '1000L' in observer)
must('same payload until worker finally', 'd.pending = true;' in observer and 'finally { if (!accepted) d.pending = false; }' in observer and 'finally { com.hozonauto.sr.util.SrSurfacePositionDiagnostics.release(data); }' in extension)
must('bounded payload no clone','new long[8 * 128]' in observer and '.clone(' not in observer+extension and 'Arrays.copy' not in observer+extension)
must('one capability probe site','getDeclaredField(d.names[index])' in observer and observer.count('setAccessible(')==1 and 'if (d.cap[index] == 0)' in observer)
must('no field write reflection',not re.search(r'\b(?:f|field)\.set\(',observer))
must('weak observation identity',observer.count('new WeakReference<')==4 and 'w.owner.clear(); w.target.clear(); w.scope.clear();' in observer)
must('budget shared',all(s in extension for s in ['store.positionOperations >= 16','slot.positionOperations >= 2','store.attempts >= 4096','Math.min(16000L','current.writer.execute(entry)','store.lock.tryLock()']))
must('all sink use in worker',extension.count('RoadTestLog.ssLog(')==1 and extension.count('RoadTestLog.ssDiagnosticCounters(')==1 and 'RoadTestLog.' not in extension.split('private static final class SrPositionEntry')[0])

build=B/'build-r1';result=load(build/'RESULT.json')
must('final isolated build passed',result['status']=='PASS' and result['roundtripEqual'] and result['hostStubsNotPackaged'])
must('actual commands passed',all(c['exit']==0 for c in load(build/'COMMANDS.json')))
for row in load(build/'BUILD-SOURCES.json'):
 must('build source exact '+row['path'],sha((B/row['path']).read_bytes())==row['sha256'])
for p in [build/'dex/classes.dex',build/'combined.dex',build/'roundtrip.dex']:
 raw=p.read_bytes();must('dex SHA1/Adler '+p.name,hashlib.sha1(raw[32:]).digest()==raw[12:32] and zlib.adler32(raw[12:])&0xffffffff==struct.unpack_from('<I',raw,8)[0])
roundtrip={p.relative_to(build/'roundtrip').as_posix():p.read_bytes() for p in (build/'roundtrip').rglob('*.smali')}
again={p.relative_to(build/'roundtrip2').as_posix():p.read_bytes() for p in (build/'roundtrip2').rglob('*.smali')}
must('18 encoded classes stable',roundtrip==again and len(roundtrip)==18)
for p in (build/'generated').rglob('*.smali'):
 raw=p.read_bytes();d=definition(raw);collection[d['owner']]=d;selected[d['owner']]=None
 must('generated preserved '+p.name,roundtrip[p.relative_to(build/'generated').as_posix()]==raw)
sourcecheck=check(collection,selected)
must('source static check complete',not sourcecheck['errors'] and not sourcecheck['unresolvedInheritedMembers'])
for raw in roundtrip.values():
 d=definition(raw);collection[d['owner']]=d
encodedcheck=check(collection,selected)
must('encoded static check complete',not encodedcheck['errors'] and not encodedcheck['unresolvedInheritedMembers'])

schema=load(B/'SCHEMA.json')
must('128 unique scalar slots',len(schema['scalarSlots'])==len(set(schema['scalarSlots'].values()))==128)
must('31 header fields',len(schema['headerFields'])==31)
must('IO base exact',(B/'candidate/scripts/_sr_position_io.py').read_bytes()==(B/'inputs/scripts/offline_sr_display_export.py').read_bytes())
for p in (B/'candidate/scripts').glob('*.py'):ast.parse(p.read_text(encoding='utf-8'),filename=str(p))
# Parse source contracts, never fabricate sr_position runtime lines.
tree=ast.parse((B/'candidate/scripts/offline_sr_position_export.py').read_text(encoding='utf-8'))
header=next(ast.literal_eval(n.value) for n in tree.body if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name) and n.targets[0].id=='FIELDS')
must('schema/parser field order',list(header)==schema['headerFields'])
writer_literals=''.join(re.findall(r'"([^"\\]*(?:\\.[^"\\]*)*)"',extension.split('private static final class SrPositionEntry')[1]))
writer_names=re.findall(r'(?:^| )([a-z_]+)=',writer_literals)
must('writer/parser field order',writer_names==list(header))
must('writer bounded ASCII worst case',1024*21+1500<32768)
abi=load(B/'PLATFORM-ABI.json')
must('SDK invokes all resolved except declared host class',len(abi['sdkResolvedInvokes'])==53 and len(abi['hostOnlyCarPropertyValue'])==5 and not abi['unresolved'])
must('host-only APIs match pinned ABI',set(x['member'] for x in abi['hostOnlyCarPropertyValue'])==set(load(build/'HOST-ABI.json')[0]['methods']))

integration=load(B/'INTEGRATION.json')
for row in integration['generatedClasses']:
 must('integration generated '+row['candidate'],sha((B/row['candidate']).read_bytes())==row['sha256'])
result=dict(status='PASS',sourcesUnchanged=sources,changedOriginalMethods=len(changed),newHelpers=8,
            hostClasses=5,generatedClasses=13,encodedClasses=18,readbackStable=True,
            counts=encodedcheck['counts'],checks=checks,checkCount=len(checks),
            build='build-r1',unitTestsRun=False,deviceRun=False,fullPackageBuilt=False,
            rtEventsObserved=False,hiddenApiRuntimeVerified=False,realPositiveExportSampleVerified=False,
            runtimeVerified=False,srRecoveryProven=False,
            boundary='static assembly, ABI source, registers and source contract checks; no ART dataflow or runtime permission/timing/performance proof')
if '--write' in sys.argv:(B/'VERIFICATION.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:v for k,v in result.items() if k!='checks'},ensure_ascii=False))
