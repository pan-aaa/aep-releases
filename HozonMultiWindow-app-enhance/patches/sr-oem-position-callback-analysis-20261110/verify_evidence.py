"""Read-only audit of frozen source hashes and bounded existing-byte bindings."""
from pathlib import Path
import hashlib,json,struct,zipfile
ROOT=Path(__file__).resolve().parent
def sha(raw):return hashlib.sha256(raw).hexdigest()
def load(name):return json.loads((ROOT/name).read_text('utf-8-sig'))
checks=[]
def require(name,condition):
 if not condition:raise AssertionError(name)
 checks.append(name)
source_paths={}
for manifest in ['SOURCE-PINS.json','DISCOVERED-SOURCE-PINS.json']:
 for row in load(manifest)['sources']:
  path=Path(row['path']);raw=path.read_bytes()
  require('unchanged source '+str(path),len(raw)==row['bytes'] and sha(raw)==row['sha256'])
  source_paths[str(path)]=row
  if row.get('snapshot'):require('source snapshot exact '+row['snapshot'],(ROOT/row['snapshot']).read_bytes()==raw)
search=load('evidence/file-search.json')
smali=[r for r in search['files'] if r['path'].endswith('.smali')]
archives=[r for r in search['files'] if r['path'].endswith('.jar')]
require('filename search completed',search['exitCode']==0)
require('exact filename inventory',len(search['files'])==18 and len(smali)==14 and len(archives)==4)
require('outer copies only',all(r['declaredClass']=='.class public Landroid/view/SurfaceView;' and not r['targetMethodDeclarationLines'] and r['sha256']=='ee2539439af0fad957b84d61abccc15999477da3824ae0dbfdad3225d2c767c0' for r in smali))
scoped=load('evidence/scoped-text-search.json')
require('scoped search completed',scoped['exitCode']==0 and len(scoped['files'])==14 and sum(len(r['hits']) for r in scoped['files'])==92)
for row in scoped['files']:
 raw=Path(row['path']).read_bytes();require('scoped source unchanged '+row['path'],len(raw)==row['bytes'] and sha(raw)==row['sha256'])
 source_paths[row['path']]=row
require('actual body export discovered',any(r['path'].endswith('framework-format-byte-refs.json') for r in scoped['files']))

binding=load('evidence/callback-byte-bindings.json')
jar=Path(binding['sourceJar']);require('source archive hash',sha(jar.read_bytes())==binding['sourceJarSha256']=='30a861610bd63e3a38335a5be7e04d0ae12e0169059b31af68a19a7c5078516b')
old=load('inputs/existing-framework-format-byte-refs.json')
require('legacy export declares signature boundary',old['status']=='structural-inspection-only-with-explicit-dex-signature-mismatch' and not old['executableValidityClaimed'] and not old['headerBytesRewritten'] and all(not d['sha1SignatureValid'] for d in old['dex']))
require('no new permissive parse claimed',binding['newPermissiveReaderRun'] is False and binding['newTargetDefinitionsParsed'] is False and binding['definitionIdentityIndependentlyStrictVerified'] is False)
with zipfile.ZipFile(jar) as z:
 raw=z.read('classes3.dex');require('actual member digest',sha(raw)==binding['dexSha256']=='1db6eced8960d2cab2d40a0df40fe379e658248db788549ae0b0f9a827dcb30d')
 for b in binding['bindings']:
  m=next(r for r in old['methods'] if r['owner']+'->'+r['name']+r['prototype']==b['identity']);c=m['code'];at=m['codeOffset']
  require('existing mapped offset '+b['identity'],at==b['codeOffset'])
  require('header bytes '+b['identity'],struct.unpack_from('<4H2I',raw,at)==(c['registers'],c['inputs'],c['outputs'],c['tries'],c['debugOffset'],c['codeUnits']))
  body=raw[at+16:at+16+c['codeUnits']*2];require('original instruction SHA '+b['identity'],sha(body)==b['instructionSha256']==c['instructionBytesSha256'])
  data=b'';pc=0
  for insn in c['instructions']:
   piece=struct.pack('<'+'H'*len(insn['raw']),*[int(s,16) for s in insn['raw']])
   require('raw word binding '+b['identity']+' '+str(pc),insn['codeUnit']==pc and insn['fileOffset']==at+16+2*pc and raw[at+16+2*pc:at+16+2*pc+len(piece)]==piece)
   pc+=len(insn['raw']);data+=piece
  require('entire instruction range '+b['identity'],data==body and pc==c['codeUnits'])
  require('no exception-flow overclaim '+b['identity'],b['exceptionHandlersDecoded'] is False)

integrity=load('evidence/fresh-integrity-and-binding.json')
require('all strict failures remain',len(integrity['dex'])==4 and all(r['adler32Valid'] and not r['sha1SignatureValid'] and r['unchangedStrictReader']['status']=='rejected-at-embedded-sha1-assertion' for r in integrity['dex']))
require('strict reader source unchanged',sha(Path(integrity['originalReader']).read_bytes())==integrity['originalReaderSha256'])
for r in integrity['dex']:
 trace=(ROOT/r['unchangedStrictReader']['traceback']).read_text('utf-8')
 require('actual unchanged SHA1 rejection '+r['member'],"assert raw[12:32] == hashlib.sha1(raw[32:]).digest()" in trace and 'AssertionError' in trace)
require('source container does not claim parsing',not integrity['targetMethodsParsed'] and not integrity['targetAndroidCodeExecuted'] and not integrity['signaturesModified'])
classes=load('evidence/reader-class-bindings.json');require('old readers share relevant implementation',classes[0]['classes']==classes[1]['classes'])
for name in ['legacy-driver','independent-driver']:
 text=(ROOT/('evidence/'+name+'.javap.txt')).read_text('utf-8')
 require('actual three-parameter reader '+name,'DexBackedDexFile."<init>":(Lcom/android/tools/smali/dexlib2/Opcodes;[BI)V' in text)
reader=(ROOT/'evidence/dexlib-reader.javap.txt').read_text('utf-8')
require('actual constructor false flag', '1: iconst_0' in reader[reader.index('public com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile(com.android.tools.smali.dexlib2.Opcodes, byte[], int);'):])
require('legacy bypass caveat retained','class StructuralDex(reader.Dex)' in (ROOT/'inputs/existing-inspect_encoder_format.py.txt').read_text('utf-8'))
require('report makes positive discovery','本地已存在两个 OEM 回调' in (ROOT/'REPORT.md').read_text('utf-8'))
result=dict(status='PASS-source-and-record-binding-only',checks=len(checks),uniqueSourcesVerified=len(source_paths),
 filenameInventoryFiles=18,outerSmaliCopies=14,archives=4,scopedTextFiles=14,scopedTextHits=92,
 existingCallbackInstructionRecords=2,existingConstructorInstructionRecords=1,existingRawWordRangesByteEqual=True,
 strictSha1FailuresRetained=4,strictTargetDefinitionCertification=False,exceptionHandlersDecoded=False,
 newPermissiveReaderRun=False,oldViewDecodingRun=False,targetCodeExecuted=False,runtimeVerified=False,srRecoveryProven=False)
print(json.dumps(result,ensure_ascii=False))
