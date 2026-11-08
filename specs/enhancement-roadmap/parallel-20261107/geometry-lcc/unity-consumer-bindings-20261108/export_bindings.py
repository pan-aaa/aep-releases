"""Bounded read-only v27 declarations -> relocated ELF tables -> selected method addresses."""
from pathlib import Path
import datetime,hashlib,json,struct,re
from local_formats import Metadata,Elf
B=Path(__file__).resolve().parent
ROOT=Path('E:/muwindown/HozonMultiWindow-app-enhance')
PRIOR=Path('E:/muwindown/specs/enhancement-roadmap/parallel-20261107/broadcast-ui/model-adas-light-feasibility-20261108')
META=ROOT/'target/decoded/assets/bin/Data/Managed/Metadata/global-metadata.dat'
SO=ROOT/'target/decoded/lib/arm64-v8a/libil2cpp.so'
m=Metadata(META);e=Elf(SO)
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def save(name,obj):(B/name).write_text(json.dumps(obj,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
sources=[]
def source(p,copy=None):
 data=p.read_bytes();row={'path':str(p),'bytes':len(data),'sha256':hashlib.sha256(data).hexdigest()}
 if copy:
  q=B/'inputs'/copy;q.parent.mkdir(parents=True,exist_ok=True);q.write_bytes(data);row['snapshot']=q.relative_to(B).as_posix()
 sources.append(row)
source(META);source(SO)
for p,rel in [(ROOT/'docs/diagnostics-v211-package.md','v211-package.md'),(Path('E:/muwindown/specs/enhancement-roadmap/spec.md'),'spec.md'),(Path('E:/muwindown/specs/enhancement-roadmap/map.md'),'map.md'),(PRIOR/'metadata_survey.py','prior/metadata_survey.py'),(PRIOR/'metadata-types.json','prior/metadata-types.json'),(PRIOR/'RESULT.md','prior/RESULT.md'),(PRIOR/'LAMP-BINDINGS.json','prior/LAMP-BINDINGS.json'),(PRIOR/'asset-objects.json','prior/asset-objects.json'),(PRIOR/'APK-SELECTED-ASSET-BINDING.json','prior/APK-SELECTED-ASSET-BINDING.json'),(Path('E:/muwindown/specs/enhancement-roadmap/parallel-20261107/geometry-lcc/consumer-short-20261108/MISSING-MATERIALS.json'),'prior/MISSING-MATERIALS.json')]:source(p,rel)
# Validate existing declaration layout and image/assembly ownership across tables.
seenm=set();seenf=set();seent=set()
for i,t in enumerate(m.types):
 assert t[25]>>24==2;m.ss(t[0]);m.ss(t[1])
 for j in range(t[9],t[9]+t[16]):
  r=m.methods[j];assert r[1]==i and r[5]>>24==6 and j not in seenm;seenm.add(j);m.ss(r[0])
  for k in range(r[9]):
   p=m.params[r[3]+k];assert p[1]>>24==8;m.ss(p[0])
 for j in range(t[8],t[8]+t[18]):
  r=m.fields[j];assert r[2]>>24==4 and j not in seenf;seenf.add(j);m.ss(r[0])
for ii,img in enumerate(m.images):
 assert 0<=img[1]<len(m.assemblies) and m.assemblies[img[1]][0]==ii
 for ti in range(img[2],img[2]+img[3]):assert ti not in seent;seent.add(ti)
assert len(seenm)==len(m.methods) and len(seenf)==len(m.fields) and len(seent)==len(m.types)
primitives={1:'System.Void',2:'System.Boolean',3:'System.Char',4:'System.SByte',5:'System.Byte',6:'System.Int16',7:'System.UInt16',8:'System.Int32',9:'System.UInt32',10:'System.Int64',11:'System.UInt64',12:'System.Single',13:'System.Double',14:'System.String',22:'System.TypedReference',24:'System.IntPtr',25:'System.UIntPtr',28:'System.Object'}
# Identify registration by exact two type-definition counts then validate every byval type.
regs=[]
for s in e.sections:
 if s['name'] not in ['.data','.data.rel.ro']:continue
 for o in range(s['offset'],s['offset']+s['size']-32,8):
  if struct.unpack_from('<Q',e.b,o)[0]==len(m.types) and struct.unpack_from('<Q',e.b,o+16)[0]==len(m.types):
   base=e.va(o)-80;tc=e.u64(base+48);tp=e.ptr(base+56)
   if not 0<tc<100000:continue
   ok=True
   try:
    for i,t in enumerate(m.types):
     p=e.ptr(tp+t[2]*8);data=e.u64(p);bits=e.u32(p+8);kind=(bits>>16)&255
     fullname=(m.ss(t[1])+'.' if m.ss(t[1]) else '')+m.ss(t[0])
     if data!=i or not (kind in [0x11,0x12] or primitives.get(kind)==fullname):ok=False;break
   except (ValueError,struct.error):ok=False
   if ok:regs.append({'va':base,'typesCount':tc,'typesPointer':tp,'fieldOffsets':e.ptr(base+88),'sizes':e.ptr(base+104)})
assert len(regs)==1,regs
reg=regs[0]
def typeptr(index):
 assert 0<=index<reg['typesCount'];return e.ptr(reg['typesPointer']+8*index)
def typename(ti):
 t=m.types[ti];ns=m.ss(t[1]);return (ns+'.' if ns else '')+m.ss(t[0])
primitives={1:'System.Void',2:'System.Boolean',3:'System.Char',4:'System.SByte',5:'System.Byte',6:'System.Int16',7:'System.UInt16',8:'System.Int32',9:'System.UInt32',10:'System.Int64',11:'System.UInt64',12:'System.Single',13:'System.Double',14:'System.String',22:'System.TypedReference',24:'System.IntPtr',25:'System.UIntPtr',28:'System.Object'}
def resolve_ptr(p,depth=0):
 if depth>8:return {'name':'unknown','reason':'recursion bound'}
 data=e.ptr(p);bits=e.u32(p+8);kind=(bits>>16)&255
 result={'kind':kind,'attributes':bits&65535,'bits':hex(bits),'typePointer':hex(p)}
 if kind in primitives:result['name']=primitives[kind]
 elif kind in [0x11,0x12] and data<len(m.types):result.update({'name':typename(data),'typeDefinitionIndex':data})
 elif kind in [0x0f,0x10,0x1d]:
  child=resolve_ptr(data,depth+1);result.update({'name':child['name']+{15:'*',16:'&',29:'[]'}[kind],'element':child})
 elif kind==0x15:
  # v27 generic class: type pointer, class-inst pointer, method-inst pointer, cached-class.
  child=resolve_ptr(e.ptr(data),depth+1);inst=e.ptr(data+8);argc=e.u32(inst);argv=e.ptr(inst+8)
  if argc>32:raise ValueError('Generic argument bound')
  args=[resolve_ptr(e.ptr(argv+i*8),depth+1) for i in range(argc)]
  result.update({'name':child['name']+'<'+','.join(a['name'] for a in args)+'>','genericType':child,'arguments':args})
 else:result.update({'name':'unknown','rawData':hex(data),'reason':'unsupported type kind; no guessed signature'})
 return result
def resolve(i):
 try:r=resolve_ptr(typeptr(i));r['runtimeTypeIndex']=i;return r
 except (ValueError,struct.error,IndexError) as ex:return {'runtimeTypeIndex':i,'name':'unknown','reason':repr(ex)}
mods={}
def module(image):
 name=image['name']
 if name in mods:return mods[name]
 indices=[j for j,r in enumerate(m.methods) if image['typeStart']<=r[1]<image['typeStart']+image['typeCount']]
 rids=[m.methods[j][5]&0xffffff for j in indices]
 assert sorted(rids)==list(range(1,len(rids)+1))
 candidates=[]
 for nameva in e.exact(name):
  for base in e.reverse.get(nameva,[]):
   if e.u32(base+8)!=len(indices):continue
   table=e.ptr(base+16)
   try:
    addresses=[e.ptr(table+8*i) for i in range(len(indices))]
    if not all(a==0 or (a%4==0 and e.executable(a)) for a in addresses):continue
   except (ValueError,struct.error):continue
   candidates.append({'image':image,'moduleVa':hex(base),'nameVa':hex(nameva),'methodCount':len(indices),'pointerTableVa':hex(table),'executableOrNullPointers':len(addresses),'nullPointers':addresses.count(0),'addresses':addresses,'methodIndices':indices})
 assert len(candidates)==1,(name,candidates)
 mods[name]=candidates[0];return mods[name]
def method(j):
 r=m.methods[j];img=m.image(r[1]);mod=module(img);rid=r[5]&0xffffff;address=mod['addresses'][rid-1]
 if address:assert e.reloc.get(int(mod['pointerTableVa'],16)+8*(rid-1))==address
 params=[]
 for k in range(r[9]):
  p=m.params[r[3]+k];params.append({'index':r[3]+k,'name':m.ss(p[0]),'token':hex(p[1]),'type':resolve(p[2])})
 ret=resolve(r[2]);name=m.ss(r[0]);signature=ret['name']+' '+typename(r[1])+'.'+name+'('+', '.join(p['type']['name']+' '+p['name'] for p in params)+')'
 return {'methodIndex':j,'metadataOffset':m.h[5][0]+j*32,'assembly':img['name'],'assemblyIndex':img['assemblyIndex'],'declaringTypeIndex':r[1],'declaringType':typename(r[1]),'name':name,'token':hex(r[5]),'rid':rid,'flags':hex(r[6]),'iflags':hex(r[7]),'slot':r[8],'genericContainerIndex':r[4],'returnType':ret,'parameters':params,'signature':signature,'rva':hex(address) if address else None,'fileOffset':hex(e.offset(address)) if address else None,'rvaProof':{'moduleVa':mod['moduleVa'],'pointerTableVa':mod['pointerTableVa'],'slotIndex':rid-1,'slotVa':hex(int(mod['pointerTableVa'],16)+8*(rid-1)),'relocationType':1027,'isElfVirtualAddressRelativeToImageBaseZero':True,'runtimeLoadBase':'unknown; not read'}}
targets={'ProcessPilotState','ProcessNNPState','ProcessNNP_State','UpdateLanes','LaneDataValid','ResetPilotLane','GetNNPLine'}
selected_methods=[method(j) for j,r in enumerate(m.methods) if m.ss(r[0]) in targets]
selected_types={x['declaringTypeIndex'] for x in selected_methods}
dto_names={'EnvironmentData','ADASSignal','ADASSignalProcessor','ADASSignalListener','CarMapData','CarAdasValue','SignalBean','AndroidToUnity','SendObjectToUnity','IEnvironmentData','PILOT','Display_Pilot','Display_NNP','FlowLight','FlowLightArgs','CarPropertyValue','MessageProcessor','LaneData','PilotLane'}
for i,t in enumerate(m.types):
 if m.ss(t[0]) in dto_names:selected_types.add(i)
# Bounded receiver search only in existing Unity bridge images; emit method declarations, not guessed call graph.
receiver_types=[]
for i,t in enumerate(m.types):
 img=m.image(i)
 if img['name'] not in ['UnityAndroid.dll','RichFrame.dll','EnvironmentSim.dll','EP40_EnvironmentSim.dll','Assembly-CSharp.dll']:continue
 names=[m.ss(m.methods[j][0]) for j in range(t[9],t[9]+t[16])]
 if any(re.search(r'(Receive.*(?:Message|Data)|(?:Message|Data).*Receive|OnAndroid|OnADAS|ProcessADASSignal|OnEnvironment)',name,re.I) for name in names):
  receiver_types.append({'typeIndex':i,'type':typename(i),'assembly':img['name'],'methods':names});selected_types.add(i)
types=[]
for i in sorted(selected_types):
 t=m.types[i];fields=[];fieldptr=e.ptr(reg['fieldOffsets']+8*i)
 for j in range(t[8],t[8]+t[18]):
  f=m.fields[j];ft=resolve(f[1]);relative=j-t[8]
  offset=struct.unpack_from('<i',e.b,e.offset(fieldptr+4*relative,4))[0] if fieldptr else None
  fields.append({'fieldIndex':j,'metadataOffset':m.h[11][0]+j*12,'name':m.ss(f[0]),'token':hex(f[2]),'type':ft,'nativeOffsetRaw':offset,'storage':'static_or_literal' if ft.get('attributes',0)&0x50 else 'instance','offsetProof':{'table':hex(reg['fieldOffsets']),'typeSlot':i,'entryPointer':hex(fieldptr),'localFieldIndex':relative},'runtimeInstance':'unknown'})
 types.append({'typeIndex':i,'metadataOffset':m.h[19][0]+88*i,'name':typename(i),'token':hex(t[25]),'image':m.image(i),'byvalTypeIndex':t[2],'parent':resolve(t[4]) if t[4]>=0 else None,'fields':fields,'methods':[method(j) for j in range(t[9],t[9]+t[16])]})
literals=[]
lo,ln=m.h[0];data,ds=m.h[1]
for i in range(ln//8):
 length,index=struct.unpack_from('<II',m.b,lo+i*8);assert index+length<=ds
 if length>128:continue
 value=m.b[data+index:data+index+length].decode('utf-8',errors='replace')
 if value in ['ENVIRONMENT_DATA','ADAS_SIGNAL','LISTEN_SIGNAL','Pilot_OnLaneLine','Pilot_Circle','Pilot_CircleColor','NNP_DecisionLine']:
  literals.append({'index':i,'value':value,'metadataRecordOffset':lo+i*8,'literalDataOffset':data+index,'notAnRva':True})
save('TARGET-METHODS.json',{'methods':selected_methods})
save('TARGET-TYPES.json',{'types':types,'receiverDeclarationCandidates':receiver_types,'limits':'Declaration candidates are not proof that a method receives a specific action. Signatures resolved from registered native Il2CppType records; unsupported kinds remain unknown.'})
save('ELF-BINDING.json',{'metadataVersion':27,'typeCount':len(m.types),'methodCount':len(m.methods),'fieldCount':len(m.fields),'parameterCount':len(m.params),'imageCount':len(m.images),'assemblyCount':len(m.assemblies),'allMetadataDeclarationsOwnedExactlyOnce':True,'metadataRegistration':{k:hex(v) if k!='typesCount' else v for k,v in reg.items()},'allByvalNativeTypesMatchMetadata':len(m.types),'modules':[{k:v for k,v in mod.items() if k not in ['addresses','methodIndices']} for mod in mods.values()],'elf':{'class':64,'endian':'little','machine':183,'type':'ET_DYN','sections':e.sections,'relocationKinds':e.relocKinds,'rvaDefinition':'ELF virtual address at preferred image base0, not runtime address; file offsets separately derived through PT_LOAD'}})
save('TARGET-LITERALS.json',{'literals':literals})
# Target method body windows bounded by next registered pointer in same module, max16KiB.
bodydir=B/'method-bodies';bodydir.mkdir(exist_ok=True);bodies=[]
all_addresses={a for mod in mods.values() for a in mod['addresses'] if a}
for methodrow in selected_methods:
 start=int(methodrow['rva'],16);mod=mods[methodrow['assembly']];higher=[a for a in mod['addresses'] if a>start]
 end=min(higher) if higher else start+16384;end=min(end,start+16384)
 raw=e.b[e.offset(start):e.offset(end-1)+1]
 path=bodydir/(str(methodrow['methodIndex'])+'-'+methodrow['name']+'.bin');path.write_bytes(raw)
 calls=[];branches=[]
 for n in range(0,len(raw)-3,4):
  ins=struct.unpack_from('<I',raw,n)[0];pc=start+n
  if ins&0x7c000000==0x14000000:
   imm=ins&0x3ffffff;imm=imm-(1<<26) if imm&(1<<25) else imm;target=pc+imm*4
   row={'pc':hex(pc),'target':hex(target),'instruction':hex(ins),'kind':'BL' if ins&0x80000000 else 'B'}
   (calls if row['kind']=='BL' else branches).append(row)
  elif ins&0xff000010==0x54000000:branches.append({'pc':hex(pc),'instruction':hex(ins),'kind':'B.cond','condition':ins&15})
 bodies.append({'methodIndex':methodrow['methodIndex'],'name':methodrow['name'],'startRva':hex(start),'windowEndExclusive':hex(end),'boundary':'Next strictly greater pointer in same codegen module, capped16KiB; window may contain padding/unregistered thunks; not asserted exact compiler symbol size.','file':path.relative_to(B).as_posix(),'bytes':len(raw),'sha256':sha(path),'directCalls':calls,'branches':branches})
save('TARGET-BODY-WINDOWS.json',{'bodies':bodies,'limits':'Only AArch64 immediate B/BL and B.cond are decoded. No speculative decompiler, indirect-call resolution, control-flow priority or field/material write claims.'})
save('INPUT-SHA256.json',{'at':datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),'sources':sources,'baseline':'Current V2.0.11 received per064e4f3 and current package documentation; no installed-device claim','notModified':True})
print(json.dumps({'phase':'export','status':'passed','targetMethods':len(selected_methods),'selectedTypes':len(types),'modulesBound':len(mods),'runtimeTypesValidated':len(m.types),'literalHits':len(literals),'sources':len(sources),'methods':[{k:r[k] for k in ['methodIndex','assembly','signature','rva']} for r in selected_methods]},ensure_ascii=False))
