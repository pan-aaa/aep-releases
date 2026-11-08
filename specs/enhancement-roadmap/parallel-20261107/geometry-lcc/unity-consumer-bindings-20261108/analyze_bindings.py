"""Bounded instruction evidence and exact host snapshots; writes only beside this file."""
from pathlib import Path
import runpy,json,struct,hashlib,re
B=Path(__file__).resolve().parent
g=runpy.run_path(str(B/'export_bindings.py'))
m,e=g['m'],g['e'];save=g['save'];methods=g['selected_methods']
# Only modules containing the target code or framework direct callees.
allowed={'EnvironmentSim.dll','EP40_EnvironmentSim.dll','mscorlib.dll','UnityEngine.CoreModule.dll'}
lookup={}
for i,t in enumerate(m.images):
 image=m.image(t[2]) if t[3] else None
 if not image or image['name'] not in allowed:continue
 mod=g['module'](image)
 for j in mod['methodIndices']:
  r=m.methods[j];a=mod['addresses'][(r[5]&0xffffff)-1]
  if a:
   slot=int(mod['pointerTableVa'],16)+8*((r[5]&0xffffff)-1);assert e.reloc.get(slot)==a
   lookup.setdefault(a,[]).append({'methodIndex':j,'assembly':image['name'],'type':g['typename'](r[1]),'name':m.ss(r[0]),'token':hex(r[5]),'slot':r[8],'moduleVa':mod['moduleVa'],'pointerSlotVa':hex(slot),'relocationKind':1027,'rva':hex(a)})
def signed(v,n):return v-(1<<n) if v&(1<<(n-1)) else v
conds=['eq','ne','hs','lo','mi','pl','vs','vc','hi','ls','ge','lt','gt','le','al','nv']
def decode(w,pc):
 r={'pc':hex(pc),'word':hex(w),'decoded':False}
 def reg(n,width=64):return ('x' if width==64 else 'w')+str(n) if n!=31 else ('xzr' if width==64 else 'wzr')
 sf=64 if w>>31 else 32
 if w&0x7c000000==0x14000000:
  dest=pc+4*signed(w&0x3ffffff,26);r.update(op='bl' if w>>31 else 'b',target=hex(dest),boundMethods=lookup.get(dest,[]))
 elif w&0xff000010==0x54000000:r.update(op='b.'+conds[w&15],target=hex(pc+4*signed((w>>5)&0x7ffff,19)))
 elif w&0x7e000000==0x34000000:r.update(op='cbnz' if w&(1<<24) else 'cbz',register=reg(w&31,sf),target=hex(pc+4*signed((w>>5)&0x7ffff,19)))
 elif w&0x7e000000==0x36000000:r.update(op='tbnz' if w&(1<<24) else 'tbz',register=reg(w&31,64 if w>>31 else 32),bit=((w>>19)&31)|((w>>26)&32),target=hex(pc+4*signed((w>>5)&0x3fff,14)))
 elif w&0xfffffc1f in [0xd61f0000,0xd63f0000,0xd65f0000]:r.update(op={0xd61f0000:'br',0xd63f0000:'blr',0xd65f0000:'ret'}[w&0xfffffc1f],register=reg((w>>5)&31))
 elif w&0x7fe0ffe0==0x2a0003e0:r.update(op='mov',destination=reg(w&31,sf),source=reg((w>>16)&31,sf))
 elif w&0x3b000000==0x39000000 and not w&(1<<26) and ((w>>22)&3) in [0,1]:
  size=w>>30;opc=(w>>22)&3;r.update(op=('ldr' if opc else 'str')+{0:'b',1:'h',2:'',3:''}[size],register=reg(w&31,64 if size==3 else 32),base=reg((w>>5)&31),offset=((w>>10)&4095)*(1<<size),accessBytes=1<<size)
 elif w&0x1f000000==0x11000000:
  sub=bool(w&(1<<30));flags=bool(w&(1<<29));rn=(w>>5)&31;rd=w&31;r.update(op=('cmp' if sub else 'cmn') if flags and rd==31 else ('sub' if sub else 'add')+('s' if flags else ''),destination=('sp' if sf==64 else 'wsp') if rd==31 and not flags else reg(rd,sf),source=('sp' if sf==64 else 'wsp') if rn==31 else reg(rn,sf),immediate=((w>>10)&4095)*(4096 if w&(1<<22) else 1))
 elif w&0x3b000000==0x38000000 and not w&(1<<26) and ((w>>22)&3) in [0,1] and w&0x200000==0 and w&0xc00==0:
  size=w>>30;opc=(w>>22)&3;r.update(op='ldur' if opc else 'stur',register=reg(w&31,64 if size==3 else 32),base=reg((w>>5)&31),offset=signed((w>>12)&511,9),accessBytes=1<<size)
 elif w&0x7f800000==0x52800000:r.update(op='movz',destination=reg(w&31,sf),immediate=((w>>5)&65535)<<(16*((w>>21)&3)))
 elif w&0x7f20001f==0x6b00001f:r.update(op='cmp',left=reg((w>>5)&31,sf),right=reg((w>>16)&31,sf),shiftType=(w>>22)&3,shift=(w>>10)&63)
 else:return r
 r['decoded']=True;return r
body=json.loads((B/'TARGET-BODY-WINDOWS.json').read_text(encoding='utf-8'));out=[]
for b in body['bodies']:
 raw=(B/b['file']).read_bytes();rows=[decode(struct.unpack_from('<I',raw,n)[0],int(b['startRva'],16)+n) for n in range(0,len(raw)-3,4)]
 out.append({'methodIndex':b['methodIndex'],'name':b['name'],'windowBoundary':b['boundary'],'instructions':rows,'decodedCount':sum(r['decoded'] for r in rows),'wordCount':len(rows)})
save('NATIVE-INSTRUCTION-EVIDENCE.json',{'methods':out,'limits':'Constrained decoder only. Unknown words retained verbatim. No floating point/vector operations, exception edges, virtual-target resolution, full CFG, or decompiler claim. Direct method aliases are preserved.'})
save('DIRECT-CALL-BINDINGS.json',{'modulesConsidered':sorted(allowed),'calls':[{'callerMethodIndex':b['methodIndex'],'caller':b['name'],'pc':c['pc'],'targetRva':c['target'],'boundMethods':lookup.get(int(c['target'],16),[])} for b in body['bodies'] for c in b['directCalls']+b['branches'] if c.get('kind') in ['BL','B']],'limits':'Only immediate branch/call targets looked up in four codegen-module pointer tables; empty candidates are unknown native/framework helpers, not a proof of no call.'})
receiver_indices=[29305,29306,29308,29495,29608,29609,29149,29150]
receiver=[]
for j in receiver_indices:
 method=g['method'](j)
 if method['rva'] is None:
  receiver.append({'method':method,'limit':'Null codegen module pointer; generic/inflated entry unresolved, no body or guessed RVA.'});continue
 start=int(method['rva'],16);mod=g['mods'][method['assembly']];higher=[a for a in mod['addresses'] if a>start];end=min(min(higher) if higher else start+4096,start+4096)
 raw=e.b[e.offset(start):e.offset(end-1)+1];rows=[decode(struct.unpack_from('<I',raw,n)[0],start+n) for n in range(0,len(raw)-3,4)]
 receiver.append({'method':method,'windowEndExclusive':hex(end),'windowBytes':len(raw),'windowSha256':hashlib.sha256(raw).hexdigest(),'directCalls':[r for r in rows if r.get('op') in ['bl','b']],'limit':'Next registered method pointer capped4KiB; direct call evidence only. Action literal comparisons and actual Java DTO reads are not bound by this list.'})
save('RECEIVER-EDGE-CANDIDATES.json',{'methods':receiver,'specificActionReceiverProven':False})
root=g['ROOT']/'target/decoded'
hosts=[('smali_classes3/com/hozonauto/sr/util/SrUnityHelper.smali',['sendSRData','sendCarPropertyValue','handleUnityReceiveMessage','sendNnpStateOverride','canSendData2Unity']),('smali_classes2/com/hozonauto/bridge/bean/manager/MultiWindowDataManager.smali',['sendData2Unity']),('smali_classes2/com/hozonauto/bridge/bean/manager/MultiWindowDataManager$2.smali',['run']),('smali_classes3/com/hozonauto/unitymessage/AndroidToUnity.smali',['SendObjToUnity']),('smali_classes3/com/hozonauto/unitymessage/SendObjectToUnity.smali',['SendMsgToUnity'])]
receipts=[]
for rel,names in hosts:
 p=root/rel;raw=p.read_bytes();text=raw.decode('utf-8');lines=text.splitlines(keepends=True)
 for name in names:
  hits=[i for i,line in enumerate(lines) if line.startswith('.method ') and re.search(r'\b'+re.escape(name)+r'\(',line)];assert len(hits)==1,(rel,name,hits)
  start=hits[0];end=next(j for j in range(start,len(lines)) if lines[j].startswith('.end method'))+1
  data=''.join(lines[start:end]).encode('utf-8');stem=p.stem+'--'+name;before=B/'host-before'/(stem+'.smali');before.parent.mkdir(exist_ok=True);before.write_bytes(data)
  diff=B/'host-diff'/(stem+'.diff');diff.parent.mkdir(exist_ok=True);diff.write_bytes(b'')
  receipts.append({'source':str(p),'sourceSha256':hashlib.sha256(raw).hexdigest(),'method':lines[start].strip(),'startLine':start+1,'endLine':end,'before':before.relative_to(B).as_posix(),'beforeSha256':hashlib.sha256(data).hexdigest(),'diff':diff.relative_to(B).as_posix(),'diffBytes':0,'change':'N/A: no host changes requested or made; exact current V211 method snapshot, empty diff'})
save('HOST-METHOD-BEFORE-DIFF.json',{'methods':receipts,'hostChanges':False,'note':'Snapshots are read-only observations of current host. No original host bytes were written.'})
print(json.dumps({'phase':'bounded-native-and-host-evidence','status':'passed','methods':len(out),'hostMethods':len(receipts),'directBoundCalls':sum(bool(r['boundMethods']) for r in json.loads((B/'DIRECT-CALL-BINDINGS.json').read_text(encoding='utf-8'))['calls'])}))
