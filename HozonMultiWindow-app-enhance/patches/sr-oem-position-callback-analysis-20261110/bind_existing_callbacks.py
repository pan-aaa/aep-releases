"""Bind already exported OEM callback words to their unchanged archive bytes.

Does not instantiate a permissive reader, discover DEX definitions, or rerun View
decoding. Identity/reference labels come from the pinned existing structural
export; byte-range checks do not turn its SHA1 failure into strict acceptance.
"""
from pathlib import Path
import hashlib,json,struct,zipfile
ROOT=Path(__file__).resolve().parent
APP=ROOT.parents[1]
OLD=APP/'patches/sr-desktop-clip-analysis-20261110'
WORK=APP/'.work/car1-sr-framework-20261110T122639'
def sha(raw):return hashlib.sha256(raw).hexdigest()
def save(name,value):
 p=ROOT/name;p.parent.mkdir(parents=True,exist_ok=True);p.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
assert not (ROOT/'DISCOVERED-SOURCE-PINS.json').exists()
pins=[]
for source,rel in [
 (OLD/'analysis/encodedviews-r2/framework-format-byte-refs.json','inputs/existing-framework-format-byte-refs.json'),
 (OLD/'analysis/encodedviews-r2/framework-format-byte-refs.txt','inputs/existing-framework-format-byte-refs.txt'),
 (OLD/'inspect_encoder_format.py','inputs/existing-inspect_encoder_format.py.txt'),
 (OLD/'analysis/encodedviews-r2/zip-and-format-receipt.json','inputs/existing-format-receipt.json'),
 (WORK/'classes3.dex-scan/fields.tsv',None),
 (WORK/'inspect-classes3.dex.stdout.txt','inputs/legacy-classes3-scan.stdout.txt'),
]:
 raw=source.read_bytes();row=dict(path=str(source),bytes=len(raw),sha256=sha(raw))
 if rel:
  p=ROOT/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(raw);row['snapshot']=rel
 pins.append(row)
old=json.loads((ROOT/'inputs/existing-framework-format-byte-refs.json').read_text('utf-8'))
jar=WORK/'framework-retry.jar'
assert sha(jar.read_bytes())==old['sourceSha256']=='30a861610bd63e3a38335a5be7e04d0ae12e0169059b31af68a19a7c5078516b'
assert old['status']=='structural-inspection-only-with-explicit-dex-signature-mismatch'
assert not old['targetCodeExecuted'] and not old['headerBytesRewritten'] and not old['executableValidityClaimed']
assert all(not r['sha1SignatureValid'] for r in old['dex'])
selected=[r for r in old['methods'] if r['owner']=='Landroid/view/SurfaceView$1;']
assert {r['name']+r['prototype'] for r in selected}=={'<init>(Landroid/view/SurfaceView;)V','positionChanged(JIIII)V','positionLost(J)V'}
bindings=[]
with zipfile.ZipFile(jar) as z:
 raw=z.read('classes3.dex')
 assert sha(raw)==next(d['sha256'] for d in old['dex'] if d['member']=='classes3.dex')
 for m in selected:
  c=m['code'];at=m['codeOffset'];header=struct.unpack_from('<4H2I',raw,at)
  assert header==(c['registers'],c['inputs'],c['outputs'],c['tries'],c['debugOffset'],c['codeUnits'])
  body=raw[at+16:at+16+c['codeUnits']*2];assert sha(body)==c['instructionBytesSha256']
  words=[];pc=0;branches=[]
  for insn in c['instructions']:
   assert insn['codeUnit']==pc and insn['fileOffset']==at+16+2*pc
   w=[int(s,16) for s in insn['raw']];piece=struct.pack('<'+'H'*len(w),*w)
   assert raw[insn['fileOffset']:insn['fileOffset']+len(piece)]==piece
   assert w[0]&255==int(insn['opcode'],16)
   op=w[0]&255
   if 0x32<=op<=0x3d:
    delta=struct.unpack('<h',struct.pack('<H',w[1]))[0]
    branches.append(dict(fromCodeUnit=pc,toCodeUnit=pc+delta,opcode=insn['opcode'],raw=insn['raw']))
   elif op==0x28:
    delta=struct.unpack('<b',bytes([w[0]>>8]))[0]
    branches.append(dict(fromCodeUnit=pc,toCodeUnit=pc+delta,opcode=insn['opcode'],raw=insn['raw']))
   words.extend(w);pc+=len(w)
  assert pc==c['codeUnits'] and struct.pack('<'+'H'*len(words),*words)==body
  starts={i['codeUnit'] for i in c['instructions']}
  assert all(b['toCodeUnit'] in starts for b in branches)
  # Existing export omits decoded handler lists. Preserve original try_item bytes
  # and ranges without claiming exception-handler semantic verification.
  tries_start=at+16+len(body)+(2 if c['tries'] and c['codeUnits']%2 else 0)
  try_items=[]
  for i in range(c['tries']):
   begin,count,handler=struct.unpack_from('<IHH',raw,tries_start+8*i)
   assert begin in starts and begin+count<=c['codeUnits']
   try_items.append(dict(startCodeUnit=begin,codeUnits=count,handlerListOffset=handler,raw=raw[tries_start+8*i:tries_start+8*i+8].hex()))
  bindings.append(dict(identity=m['owner']+'->'+m['name']+m['prototype'],dex=m['dex'],codeOffset=at,codeOffsetHex=hex(at),
   registers=c['registers'],inputRegisters=c['inputs'],outputRegisters=c['outputs'],codeUnits=c['codeUnits'],
   instructions=len(c['instructions']),instructionSha256=sha(body),rawWordsByteEqual=True,headerByteEqual=True,
   branches=branches,tryItems=try_items,exceptionHandlersDecoded=False,
   identityAndReferenceAuthority='existing StructuralDex export, not an independently strict-accepted definition map'))
save('evidence/existing-callback-methods.json',dict(source='inputs/existing-framework-format-byte-refs.json',methods=selected))
save('evidence/callback-byte-bindings.json',dict(status='existing-structural-export-bound-to-original-byte-ranges',sourceJar=str(jar),sourceJarSha256=sha(jar.read_bytes()),
 dexSha256=sha(raw),bindings=bindings,newPermissiveReaderRun=False,newTargetDefinitionsParsed=False,headerBytesModified=False,
 strictSha1StillRejected=True,definitionIdentityIndependentlyStrictVerified=False,exceptionFlowFullyVerified=False))
outer=(ROOT/'inputs/SurfaceView.smali').read_text('utf-8').splitlines()
names=['access$002(','access$100(','access$200(','access$300(','access$400(','access$402(','releaseSurfaces(','runOnUiThread(','onSetSurfacePositionAndScaleRT(']
methods=[];begin=None
for i,line in enumerate(outer):
 if line.startswith('.method '):begin=i
 if line=='.end method' and begin is not None:
  if any(s in outer[begin] for s in names):methods.append(dict(declaration=outer[begin],startLine=begin+1,endLine=i+1,lines=[dict(line=n+1,text=outer[n]) for n in range(begin,i+1)]))
  begin=None
save('evidence/existing-outer-cleanup-methods.json',dict(source='inputs/SurfaceView.smali',methods=methods,strictMethodVerification=False))
save('DISCOVERED-SOURCE-PINS.json',dict(sources=pins))
print(json.dumps(dict(status='bound-existing-records',methods=len(bindings),callbacks=[dict(name=r['identity'],offset=r['codeOffsetHex'],registers=r['registers'],inputs=r['inputRegisters'],codeUnits=r['codeUnits'],tries=len(r['tryItems'])) for r in bindings],strictSha1StillRejected=True,newTargetParserRun=False)))
