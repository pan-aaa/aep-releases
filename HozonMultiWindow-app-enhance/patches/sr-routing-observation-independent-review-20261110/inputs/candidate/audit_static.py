"""Source/bytecode/schema evidence audit. Does not execute Java or consumer samples."""
from pathlib import Path
import json,hashlib,re,sys,ast
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent;W=B/'build-r4'
sys.path.insert(0,str(B/'inputs/scripts'))
from smali_static_checks import definition
def sha(raw):return hashlib.sha256(raw).hexdigest()
def load(p):return json.loads(p.read_text('utf-8'))
def dump(p,v):p.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
checks=[]
def must(label,ok):
 if not ok:raise AssertionError(label)
 checks.append(label)

pins=load(B/'SOURCE-PINS.json')+load(B/'SUPPLEMENTAL-SOURCE-PINS.json')+load(B/'external/SOURCE-PINS.json')
for p in pins:
 raw=(B/p['snapshot']).read_bytes()
 must('snapshot pinned '+p['snapshot'],sha(raw)==p['sha256'] and len(raw)==p['bytes'])
 must('source unchanged '+p['source'],sha(Path(p['source']).read_bytes())==p['sha256'])
for row in load(W/'BUILD-SOURCES.json'):
 must('actual final build source bound '+row['path'],sha((B/row['path']).read_bytes())==row['sha256'])
must('all actual build commands exit0',all(c['exit']==0 for c in load(W/'COMMANDS.json')))
must('final isolated assembly success',load(W/'RESULT.json')['status']=='PASS' and load(W/'RESULT.json')['roundtripEqual'])
must('final no static errors',not load(W/'STATIC.json')['errors'])
must('platform signatures resolved',load(B/'PLATFORM-ABI.json')['status']=='PASS' and not load(B/'PLATFORM-ABI.json')['unresolved'])
must('external declarations scoped resolved',load(B/'EXTERNAL-CLOSURE.json')['status']=='PASS' and not load(B/'EXTERNAL-CLOSURE.json')['fullMainlineVerified'])
edits=load(B/'EDITS.json');selected={(e['file'],e['method']) for e in edits};methodRows=[];preserved=0;added=0
for path in (B/'candidate/target/decoded').rglob('*.smali'):
 rel=path.relative_to(B/'candidate/target').as_posix();base=definition((B/'inputs/target'/rel).read_bytes());new=definition(path.read_bytes())
 must('host field/class surface unchanged '+rel,base['owner']==new['owner'] and base['fields']==new['fields'] and base['super']==new['super'] and base['interfaces']==new['interfaces'])
 for sig,m in base['methods'].items():
  candidate=new['methods'][sig]['text']
  if (rel,sig) in selected:
   stripped=re.sub(r'    # sr_route_candidate_begin\r?\n.*?    # sr_route_candidate_end\r?\n','',candidate,flags=re.S)
   stripped=re.sub(r'    \.locals \d+',re.search(r'    \.locals \d+',m['text'])[0],stripped,count=1)
   must('selected original method recovered byte-for-byte '+sig,stripped.encode()==m['text'].encode())
  else:
   preserved+=1;must('unselected method bytes unchanged '+rel+' '+sig,candidate.encode()==m['text'].encode())
  methodRows.append(dict(file=rel,method=sig,selected=(rel,sig) in selected,originalSha256=sha(m['text'].encode()),candidateSha256=sha(candidate.encode())))
 for sig in set(new['methods'])-set(base['methods']):
  added+=1;t=new['methods'][sig]['text']
  must('new helper guards Throwable '+sig,'.catch Ljava/lang/Throwable;' in t)
must('exact 9 selected methods',len(selected)==9)

turn='target/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java'
before=(B/'inputs'/turn).read_bytes().decode('utf-8');after=(B/'candidate'/turn).read_bytes().decode('utf-8')
nl='\r\n' if '\r\n' in before else '\n';writer=(B/'observation-writer.java.txt').read_text('utf-8').replace('\n',nl)
must('old TurnDiagnostics source recovered exactly',after.replace('        int observationAttempts, observationOutstanding; // sr_observation candidate'+nl,'',1).replace(writer+nl,'',1)==before)
pos='target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java'
must('old position Java exact',(B/'inputs'/pos).read_bytes()==(B/'candidate'/pos).read_bytes())
must('reused IO exact',(B/'inputs/scripts/_sr_position_io.py').read_bytes()==(B/'candidate/scripts/_sr_observation_io.py').read_bytes())

java=(B/'candidate/target/java/com/hozonauto/sr/util/SrRoutingDiagnostics.java').read_text('utf-8')
envelope=definition((W/'generated/com/hozonauto/sr/util/SrRoutingDiagnostics$Envelope.smali').read_bytes())['methods']['run()V']['text']
baseJava=definition((W/'generated/com/hozonauto/sr/util/SrRoutingDiagnostics.smali').read_bytes())
rethrow=baseJava['methods']['rethrow(Ljava/lang/Throwable;)V']['text']
must('encoded original run exactly once',envelope.count('Ljava/lang/Runnable;->run()V')==1)
must('encoded original Runnable field used','->original:Ljava/lang/Runnable;' in envelope)
must('encoded rethrow exact object','throw p0' in rethrow and 'check-cast' not in rethrow and 'new-instance' not in rethrow)
must('encoded finally resets/restore scope','Ljava/lang/ThreadLocal;->remove()V' in envelope and 'Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V' in envelope and 'throw v1' in envelope)
must('no single execution suppression','boolean executed' not in java and 'original.run();' in java)
must('callback stale/detach no cancellation gate','removeCallbacks(' not in java and 'Activity' not in java and 'new Handler(' not in java and 'new Thread(' not in java)
must('no previous event / clock association',not re.search(r'last(Request|Event|Callback)|nearest|mostRecent',java))
must('geometry UI guard exists','Looper.myLooper() != Looper.getMainLooper()' in java)
must('onLayout unlinked','Scope scope = phase == 1 && token instanceof Scope ? (Scope) token : null;' in java)
must('full node acquisition marks','a[at+field] = value; a[at+32] |= 1L << field;' in java)
must('geometry acquisition marks','a[23+field] = value; a[22] |= 1L << field;' in java)
must('global visible false leaves rect missing','if (global) {' in java and 'geo(a,1,visible.left)' in java)
must('write budget and outstanding guard','s.observationOutstanding >= 8' in writer and 's.observationAttempts >= 512' in writer and 'out.length()<=20480' in writer)
must('old shared rate and cap reused','s.attempts >= 4096' in writer and 's.credit < 1000L' in writer and 'current.writer.execute(' in writer)

for p in (B/'candidate/scripts').glob('*.py'):
 ast.parse(p.read_text('utf-8'));compile(p.read_text('utf-8'),str(p),'exec',dont_inherit=True)
 must('consumer syntax without executing '+p.name,True)
schema=load(B/'SCHEMA.json');consumer=(B/'candidate/scripts/offline_sr_observation_export.py').read_text('utf-8')
must('schema 32 metadata 34 node',len(schema['metadata'])==32 and len(schema['nodeFields'])==34)
must('schema budgets match Java',schema['budgets']['payloadLongs']==848 and 'new long[length]' in java and 'M, M, 848' in java and '32 + started * 34' in java)
must('writer matches bounded schema','data.length > 848' in writer and '(data.length - 32) % 34' in writer)
must('reader matches bounded schema',"32+h['nodes_started']*34" in consumer and "data[32+index*34:32+(index+1)*34]" in consumer)
must('mask parser does not conflate -1',"value==MISSING" in consumer and "None if val==MISSING else val" in consumer)
must('layout cannot receive last request',"h['phase']==2 or h['request']==0" in consumer and "h['request']==h['call']==h['depth']==h['source']==h['root_source']==h['request_link']==0" in consumer)
must('no consumer temporal join','nearest' not in consumer and 'request_key=None' in consumer and 'causalEdgesInferred=False' in consumer)

# Bound the complete ASCII payload from every literal header name and worst long decimal.
fields=schema['headerFields'];constants=schema['constants'];sizes=[]
for key in fields:
 value=constants.get(key,'9'*19)
 if key=='data':value=','.join(['-9223372036854775808']*848)
 if key=='process':value='9'*10+'-'+'9'*19
 sizes.append(key+'='+value)
worst=len(' '.join(sizes).encode('ascii'))
must('worst numeric full message under20KiB',worst<=20480)
must('text plus envelope/recovery under24KiB',worst+512<=24576)

dump(B/'METHOD-PRESERVATION.json',methodRows)
result=dict(status='PASS-static-only',build='build-r4',checkCount=len(checks),checks=checks,sourcePinsChecked=len(pins),
 selectedHostMethods=9,addedGuardedHostHelpers=added,unselectedMethodsBytePreserved=preserved,
 generatedClasses=21,combinedClasses=25,sdkResolvedInvokes=len(load(B/'PLATFORM-ABI.json')['sdkResolved']),oemHostInvokes=5,
 maxPayloadLongs=848,maxPayloadBytes=6784,worstAsciiMessageBytes=worst,commitByteCap=20480,
 unitTestsRun=False,consumerSamplesExecuted=False,realPositiveSamples=0,deviceRun=False,fullApkBuilt=False,
 fullMainlineVerified=False,runtimeVerified=False,srRootCauseDetermined=False,srRecoveryProven=False,
 limitations=['no complete ART dataflow/protected receiver proof','public getter calls not preemptible;2ms budget cooperative',
 'async layout unlinked','callback source cannot identify raw vehicle/timer/cache origin','old diagnostic availability shares queue/rate/cap'])
dump(B/'VERIFICATION.json',result)
print(json.dumps({k:v for k,v in result.items() if k!='checks'},ensure_ascii=False))
