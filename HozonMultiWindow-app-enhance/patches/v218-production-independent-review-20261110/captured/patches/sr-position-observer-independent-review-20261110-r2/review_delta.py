"""Independent exact-delta, compiled-method and contract review; no test inputs."""
from pathlib import Path
import ast
import hashlib
import json
import re
import struct
import sys
import zlib
from review_tools import (ROOT, SNAPSHOT as B, ORIGINAL, PREVIOUS_REVIEW,
                          PIN, OLD_PIN, REVIEW_PIN, FINDING_PIN, load, sha, save)

sys.dont_write_bytecode=True
sys.path.insert(0,str(B/'inputs/scripts'))
from smali_static_checks import definition,check

checks=[]
def must(name,result):
    if not result: raise ValueError(name)
    checks.append(name)
def canonical(text):
    return '\n'.join(line for line in text.splitlines() if not line.strip().startswith('.line '))

must('r2 fixed seal',sha((B/'SHA256.json').read_bytes())==PIN)
must('accepted finding',sha((B/'review-inputs/FINDINGS.json').read_bytes())==FINDING_PIN)
must('original manifest snapshot',(B/'review-inputs/original-SHA256.json').read_bytes()==(ORIGINAL/'SHA256.json').read_bytes())
must('previous REVIEW fixed',sha((ROOT/'prior-review/REVIEW.json').read_bytes())=='e30b385514fb68a4ba936e760b7fa18fe199971209fe750b123d1929acb88ae5')
source_pins=[]
for manifest_name in ('INPUTS.json','SUPPLEMENT.json'):
    for row in load(B/manifest_name)['files']:
        raw=(B/row['path']).read_bytes()
        must('fixed consumed source '+row['path'],len(raw)==row['bytes'] and sha(raw)==row['sha256'])
        must('explicit source stable '+row['path'],Path(row['source']).read_bytes()==raw)
        source_pins.append(dict(manifest=manifest_name,**row))
save('SOURCE-PINS.json',dict(files=source_pins,sourceFiles=len(source_pins)))

observer='target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java'
candidate_old={p.relative_to(ORIGINAL/'candidate').as_posix():p.read_bytes() for p in (ORIGINAL/'candidate').rglob('*') if p.is_file()}
candidate_new={p.relative_to(B/'candidate').as_posix():p.read_bytes() for p in (B/'candidate').rglob('*') if p.is_file()}
must('same nine candidate files',candidate_old.keys()==candidate_new.keys() and len(candidate_new)==9)
changed=[name for name in candidate_new if candidate_new[name]!=candidate_old[name]]
must('only observer source changed',changed==[observer])
old=candidate_old[observer].decode('utf-8')
new=candidate_new[observer].decode('utf-8')
old_block='        a[at + 3] = page; a[at + 4] = override; a[at + 5] = moving; a[at + 6] = finished;\n'
new_block='''        // Only Card stages read these operands. Signed page/override -1 is a value.
        if (stage >= 1 && stage <= 3) {
            a[at + 3] = page; a[at + 4] = override; a[at + 5] = moving;
            // The host supplies -1 only when no scroller was read; booleans are 0/1.
            if (finished == 0 || finished == 1) a[at + 6] = finished;
        }
'''
must('exact single assignment-block change',new.count(new_block)==1 and new.replace(new_block,old_block,1)==old)
must('before Java exact',(B/'before/SrSurfacePositionDiagnostics.java').read_bytes()==candidate_old[observer])
must('initial missing fill precedes gated Card assignments',new.index('Arrays.fill(d.values, at, at + 128, MISSING);')<new.index(new_block))
must('no global page -1 conversion','if (page' not in new and 'if (override' not in new)
must('original Java writer exact',(B/'position-writer.java.txt').read_bytes()==(ORIGINAL/'position-writer.java.txt').read_bytes())
must('original EDITS exact',(B/'EDITS.json').read_bytes()==(ORIGINAL/'EDITS.json').read_bytes())
reader='inputs/.tools/app-enhance/scripts/RuntimeDex.java'
must('strict reader source exact',(B/reader).read_bytes()==(ORIGINAL/reader).read_bytes()==(B/'build-r1/RuntimeDex.java').read_bytes())
driver=(B/reader).read_text('utf-8')
must('reader API28 and default options','new Opcodes(28, -1)' in driver and 'new BaksmaliOptions()' in driver)

edits=load(B/'EDITS.json')
collection,selected={},{}
for path in (B/'inputs/target/decoded').rglob('*.smali'):
    item=definition(path.read_bytes());collection[item['owner']]=item
for row in edits['hosts']:
    path=B/'candidate/target/decoded'/row['path']
    must('unchanged host '+row['path'],path.read_bytes()==(ORIGINAL/'candidate/target/decoded'/row['path']).read_bytes())
    item=definition(path.read_bytes());collection[item['owner']]=item;selected[item['owner']]=row['methods']
must('five unchanged hosts',len(edits['hosts'])==5)

sample_sig='sample(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;Landroid/view/View;IIIII)V'
gen=B/'build-r1/generated';oldgen=ORIGINAL/'build-r3/generated'
generated_changes=[];method_changes=[];android_calls=set();generated_count=0
for path in gen.rglob('*.smali'):
    relative=path.relative_to(gen)
    before_raw=(oldgen/relative).read_bytes();after_raw=path.read_bytes()
    if before_raw!=after_raw:generated_changes.append(relative.as_posix())
    before=definition(before_raw);after=definition(after_raw)
    must('generated member declarations '+relative.as_posix(),before['fields']==after['fields'] and before['methods'].keys()==after['methods'].keys())
    for signature,method in after['methods'].items():
        if canonical(method['text'])!=canonical(before['methods'][signature]['text']):
            method_changes.append(dict(owner=after['owner'],method=signature))
    android_calls.update(re.findall(r'(Landroid/[^;]+;)->([^\s,]+)',
                        '\n'.join(line for line in path.read_text('utf-8').splitlines() if line.strip().startswith('invoke-'))))
    collection[after['owner']]=after;selected[after['owner']]=None;generated_count+=1
must('thirteen generated classes',generated_count==13)
must('only sample executable code changed',method_changes==[dict(owner='Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;',method=sample_sig)])
must('exact three generated files changed',set(generated_changes)=={
     'com/hozonauto/sr/util/SrSurfacePositionDiagnostics.smali',
     'com/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data.smali',
     'com/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window.smali'})
generated_source=definition((gen/'com/hozonauto/sr/util/SrSurfacePositionDiagnostics.smali').read_bytes())
sample=generated_source['methods'][sample_sig]['text'].replace('\r','')
instructions=[line.strip() for line in sample.splitlines() if line.strip() and not line.strip().startswith('.line ')]
must('24-register generated sample','.registers 24' in sample)
for phrase in ('move/from16 v2, p3','move/from16 v3, p7',
               'const-wide/high16 v7, -0x8000000000000000L','Arrays;->fill([JIIJ)V',
               'const/4 v6, 0x3','const/4 v7, 0x1','if-lt v2, v7, :cond_50','if-gt v2, v6, :cond_50',
               'move/from16 v8, p4','move/from16 v8, p5','move/from16 v8, p6',
               'if-eqz v3, :cond_4b','if-ne v3, v7, :cond_50','int-to-long v8, v3'):
    must('encoded predicate/dataflow '+phrase,phrase in sample)
must('missing fill before stage gates',sample.index('Arrays;->fill')<sample.index('if-lt v2, v7'))
must('stage gate before Card assignments',sample.index('if-gt v2, v6')<sample.index('move/from16 v8, p4'))
must('Card value widening is signed',sample.count('int-to-long v8, v8')==3)
accepted_label=re.search(r'(?m)^[ \t]*:cond_4b[ \t]*$',sample).start()
skip_label=re.search(r'(?m)^[ \t]*:cond_50[ \t]*$',sample).start()
must('finished write between accepted label and skip label',accepted_label<sample.index('int-to-long v8, v3')<skip_label)
must('no new platform invokes in sample',re.findall(r'^\s*invoke-[^\n]*? (L[^\s]+)',sample,re.M)==
     re.findall(r'^\s*invoke-[^\n]*? (L[^\s]+)',definition((oldgen/'com/hozonauto/sr/util/SrSurfacePositionDiagnostics.smali').read_bytes())['methods'][sample_sig]['text'],re.M))
with (ROOT/'ENCODED-SAMPLE.smali').open('x',encoding='utf-8',newline='\n') as out:out.write(sample)

# Unchanged entry/helper/terminal/Throwable contracts were reviewed in r1. Bind
# their actual bytes, then record stage-specific reasoning without simulations.
card_path='smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali'
helper=definition((B/'candidate/target/decoded'/card_path).read_bytes())['methods']['sPosition(I)V']['text']
must('UI guard before host field reads',helper.index('isUiThread()Z')<helper.index('iget-object v1'))
must('absent scroller boolean marker only','const/4 v6, -0x1' in helper and 'isFinished()Z' in helper and '.catch Ljava/lang/Throwable;' in helper)
must('unchanged host operand widths','card(Landroid/view/View;Landroid/view/View;IIIII)V' in helper)
for phrase in ('if (!ui() || stage < 1 || stage > 3) return;',
               'observe(owner, surface, 4, -1, -1, -1, -1, true)',
               'observe(owner, scope, 5, -1, -1, -1, -1, true)',
               'sample(d, this, scope.get(), draws == 1 ? 6 : 7, -1, -1, -1, -1)',
               'catch (Throwable ignored) { failActive(); }'):
    must('unchanged entry '+phrase,phrase in new)
finish=new[new.index('    private static void finish('):new.index('    /** Worker-only')]
must('terminal fills missing and never copies Card operands','Arrays.fill(d.values, at, at + 128, MISSING);' in finish and
     not re.search(r'values\[at \+ [3456]\]',finish))
must('terminal clock still no View reads','d.values[at + 1] = d.values[at];' in finish and 'sample(' not in finish)
must('sample end clock only after geometry',new.index('a[at + 1] = SystemClock.elapsedRealtimeNanos();')>new.index('scope.getBottom()'))

scope=check(collection,selected)
must('selected static checks clean',not scope['errors'] and not scope['unresolvedInheritedMembers'])
full=check(collection,{owner:None for owner in selected})
must('all-class static checks clean',not full['errors'] and not full['unresolvedInheritedMembers'])
must('unchanged counts from prior independently reviewed tool',scope['counts']==load(ROOT/'prior-review/STATIC-REVIEW.json')['selectedCounts'] and
     full['counts']==load(ROOT/'prior-review/STATIC-REVIEW.json')['allClassesCounts'])

abi=load(B/'PLATFORM-ABI.json');oldabi=load(ORIGINAL/'PLATFORM-ABI.json')
must('exact platform invocation set',android_calls=={(r['owner'],r['member']) for r in abi['calls']}=={(r['owner'],r['member']) for r in oldabi['calls']} and len(android_calls)==58)
must('SDK53 OEM5 map unchanged',abi['sdkResolvedInvokes']==oldabi['sdkResolvedInvokes'] and abi['hostOnlyCarPropertyValue']==oldabi['hostOnlyCarPropertyValue'])
must('SDK source pin unchanged',abi['sdkSha256']==oldabi['sdkSha256'])
for channel in ('stdout','stderr'):
    must('actual javap '+channel+' unchanged',(B/abi['command'][channel]).read_bytes()==(ORIGINAL/oldabi['command'][channel]).read_bytes())
tool_pins=[]
for name,row in load(B/'build-r1/TOOLS.json').items():
    must('tool metadata same '+name,row==load(ORIGINAL/'build-r3/TOOLS.json')[name])
    raw=Path(row['path']).read_bytes()
    must('actual tool bytes '+name,len(raw)==row['bytes'] and sha(raw)==row['sha256'])
    tool_pins.append(dict(name=name,**row))
build_sources=[]
for row in load(B/'build-r1/BUILD-SOURCES.json'):
    raw=(B/row['path']).read_bytes()
    must('actual build source '+row['path'],len(raw)==row['bytes'] and sha(raw)==row['sha256'])
    build_sources.append(row)
commands=load(B/'build-r1/COMMANDS.json')
must('twelve actual build commands passed',len(commands)==12 and all(r['exit']==0 for r in commands))
for row in commands:
    must('saved actual build outputs '+row['label'],(B/row['stdout']).is_file() and (B/row['stderr']).is_file())
must('Java8 class set',len(list((B/'build-r1/classes').rglob('*.class')))==13 and
     all(p.read_bytes()[:8]==b'\xca\xfe\xba\xbe\x00\x00\x00\x34' for p in (B/'build-r1/classes').rglob('*.class')))
dexes=[]
for relative,count in (('dex/classes.dex',13),('combined.dex',18),('roundtrip.dex',18)):
    raw=(B/'build-r1'/relative).read_bytes()
    must('DEX exact length '+relative,struct.unpack_from('<I',raw,32)[0]==len(raw))
    must('DEX SHA1 '+relative,hashlib.sha1(raw[32:]).digest()==raw[12:32])
    must('DEX Adler32 '+relative,zlib.adler32(raw[12:])&0xffffffff==struct.unpack_from('<I',raw,8)[0])
    must('DEX class count '+relative,struct.unpack_from('<I',raw,96)[0]==count)
    dexes.append(dict(path='build-r1/'+relative,classes=count,bytes=len(raw),sha256=sha(raw)))
one={p.relative_to(B/'build-r1/roundtrip').as_posix():p.read_bytes() for p in (B/'build-r1/roundtrip').rglob('*.smali')}
two={p.relative_to(B/'build-r1/roundtrip2').as_posix():p.read_bytes() for p in (B/'build-r1/roundtrip2').rglob('*.smali')}
must('18 classes stable sealed readback',len(one)==18 and one==two)

schema=load(B/'SCHEMA.json');prior_schema=load(ORIGINAL/'SCHEMA.json')
must('scalar slots headers and sentinel unchanged',all(schema[key]==prior_schema[key] for key in ('schema','headerFields','stride','scalarSlots','rawMissingSentinel')))
must('availability explicitly distinguishes signed -1',schema['cardOperandAvailability']['stages1to3']['current_page_slot3']=='actual signed int, including -1')
exporter=(B/'candidate/scripts/offline_sr_position_export.py').read_text('utf-8')
must('only MIN maps to null','scalars=[None if x == MISSING else x for x in row]' in exporter)
must('writer keeps signed long serialization','out.append(data[i]);' in (B/'position-writer.java.txt').read_text('utf-8'))
for path in (B/'candidate/scripts').glob('*.py'):ast.parse(path.read_text('utf-8'))
cli=load(B/'CLI-COMMANDS.json')
must('nine recorded actual CLI expected exits',len(cli)==9 and all(r['exit']==r['expectedExit'] for r in cli))
for row in cli:
    must('CLI outputs retained '+row['label'],(B/row['stdout']).is_file() and (B/row['stderr']).is_file())
for name,limit,tag in (('position',36864,'sr_position_v1'),('legacy',8192,'sr_display_v1')):
    lines=[json.loads(line) for line in (B/'cli/output'/f'{name}.ndjson').read_text('utf-8').splitlines()]
    must('actual zero observations '+name,len(lines)==2 and lines[0]['schema']==tag and lines[0]['limits']['line_bytes']==limit and
         lines[-1]['observations_validated']==lines[-1]['observations_emitted']==0 and lines[-1]['scanComplete'] and lines[-1]['validationClean'])
    must('actual real log SHA '+name,lines[-1]['inputs'][0]['full_sha256']=='9f6a83407e9c2c2146ba6d4958f961e579f005d4de0c20d300fb4daa8b357605')
log=load(B/'CLI-INPUT.json')
must('existing real log source unchanged',Path(log['source']).read_bytes()==(B/log['copy']).read_bytes() and sha(Path(log['source']).read_bytes())==log['sha256'])
must('prior independent nine CLI applicable',load(ROOT/'prior-review/CLI-REVIEW.json')['actualCLICommands']==9 and
     candidate_old['scripts/offline_sr_position_export.py']==candidate_new['scripts/offline_sr_position_export.py'] and
     candidate_old['scripts/_sr_position_io.py']==candidate_new['scripts/_sr_position_io.py'])
result=dict(status='passed',checkCount=len(checks),checks=checks,sourceFiles=len(source_pins),
     changedCandidateFiles=changed,unchangedCandidateFiles=8,generatedArtifactFilesChanged=generated_changes,
     changedEncodedMethods=method_changes,selectedCounts=scope['counts'],allClassesCounts=full['counts'],
     sdkInvokes=53,oemInvokes=5,tools=tool_pins,buildSources=build_sources,dexes=dexes,
     reusedPriorReview=dict(manifestSha256=REVIEW_PIN,reviewSha256='e30b385514fb68a4ba936e760b7fa18fe199971209fe750b123d1929acb88ae5',
                           failedFinding=FINDING_PIN,unchangedMechanismsVerifiedByExactBytes=True),
     findingClosure='SRPOS-SPEC-001 resolved in source and compiled sample; no dynamic positive sample',
     actualAuthorBuildCommands=12,actualAuthorCLICommands=9,reusedPriorIndependentCLICommands=9,
     realPositiveSamples=0,targetCodeExecuted=False,unitTestsRun=False,deviceRun=False,
     compilationRun=False,runtimeVerified=False,srRecoveryProven=False)
save('STATIC-DELTA-REVIEW.json',result)
print(json.dumps({key:result[key] for key in ('status','checkCount','sourceFiles','changedCandidateFiles',
      'unchangedCandidateFiles','selectedCounts','allClassesCounts','findingClosure','realPositiveSamples')}))
