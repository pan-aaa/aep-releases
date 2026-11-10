"""Read-only exact-repair/source/build/CLI audit; never executes target code."""
from pathlib import Path
import hashlib,json,re,subprocess,sys
B=Path(__file__).resolve().parent
OLD=B.parents[1]/'patches/sr-position-observer-candidate-20261110'
sys.path.insert(0,str(B/'inputs/scripts'))
from smali_static_checks import definition
def sha(raw):return hashlib.sha256(raw).hexdigest()
def load(p):return json.loads(p.read_text('utf-8-sig'))
checks=[]
def must(name,result):
 if not result:raise AssertionError(name)
 checks.append(name)

baseline=load(B/'BASELINE.json')
must('fixed original manifest',sha((OLD/'SHA256.json').read_bytes())==baseline['manifestSha256']=='34161ba0a45cb61d910d9f30739fdfd2257531bf6f20d4443d9b634ada47c922')
manifest=load(OLD/'SHA256.json')
actual={p.relative_to(OLD).as_posix() for p in OLD.rglob('*') if p.is_file() and p.name not in ['SHA256.json','SEAL-RECEIPT.json']}
must('original payload file set intact',actual==set(manifest['files']))
for rel,row in manifest['files'].items():
 raw=(OLD/rel).read_bytes();must('original payload intact '+rel,len(raw)==row['bytes'] and sha(raw)==row['sha256'])
must('original seal snapshot exact',(B/'review-inputs/original-SHA256.json').read_bytes()==(OLD/'SHA256.json').read_bytes())
must('fixed accepted finding',sha((B/'review-inputs/FINDINGS.json').read_bytes())==baseline['findingSha256']=='f9d349bc749ec47769b69099efbd7eda8572fc856f055a813d782f3c2cb9f1b0')
must('finding source unchanged',Path(baseline['findingSource']).read_bytes()==(B/'review-inputs/FINDINGS.json').read_bytes())

observer='candidate/target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java'
changed_roots={observer,'SCHEMA.json','READING.md','audit.py','INTEGRATION.json','PLATFORM-ABI.json'}
for row in baseline['files']:
 if row['path'] not in changed_roots:must('copied input stable '+row['path'],sha((B/row['path']).read_bytes())==row['sha256'])
old=(OLD/observer).read_text('utf-8');new=(B/observer).read_text('utf-8')
old_block='        a[at + 3] = page; a[at + 4] = override; a[at + 5] = moving; a[at + 6] = finished;\n'
new_block='''        // Only Card stages read these operands. Signed page/override -1 is a value.
        if (stage >= 1 && stage <= 3) {
            a[at + 3] = page; a[at + 4] = override; a[at + 5] = moving;
            // The host supplies -1 only when no scroller was read; booleans are 0/1.
            if (finished == 0 || finished == 1) a[at + 6] = finished;
        }
'''
must('single exact implementation delta',new.count(new_block)==1 and new.replace(new_block,old_block,1)==old)
must('before image exact',(B/'before/SrSurfacePositionDiagnostics.java').read_bytes()==(OLD/observer).read_bytes())
must('no Card page sentinel conversion','if (page' not in new and 'if (override' not in new)
must('sample initialized missing before values',new.index('Arrays.fill(d.values, at, at + 128, MISSING);')<new.index(new_block))
for expected in ['observe(owner, scope, stage, page, override, moving, finished, stage != 3)',
 'observe(owner, surface, 4, -1, -1, -1, -1, true)',
 'observe(owner, scope, 5, -1, -1, -1, -1, true)',
 'sample(d, this, scope.get(), draws == 1 ? 6 : 7, -1, -1, -1, -1)',
 'if (!ui() || stage < 1 || stage > 3) return;',
 'd.values[at + 2] = 8;',
 'if (d.active != null) finish(d, d.active, 4);']:
 must('entry contract '+expected,expected in new)
finish=new[new.index('    private static void finish('):new.index('    /** Worker-only')]
must('terminal keeps Card slots missing','Arrays.fill(d.values, at, at + 128, MISSING)' in finish and not re.search(r'values\[at \+ [3456]\]',finish))
host=B/'candidate/target/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali'
helper=definition(host.read_bytes())['methods']['sPosition(I)V']['text']
must('host boolean absent branch retained','const/4 v6, -0x1' in helper and 'isFinished()Z' in helper and '.catch Ljava/lang/Throwable;' in helper)
must('host parameter width retained','card(Landroid/view/View;Landroid/view/View;IIIII)V' in helper and '.locals 7' in helper)
export=(B/'candidate/scripts/offline_sr_position_export.py').read_text('utf-8')
must('export only normalizes MIN_VALUE','scalars=[None if x == MISSING else x for x in row]' in export and 'MISSING = -(1 << 63)' in export)
writer=(B/'position-writer.java.txt').read_text('utf-8')
must('serializer preserves signed long','out.append(data[i]);' in writer)
schema=load(B/'SCHEMA.json')
must('schema missing is long minimum',schema['rawMissingSentinel']==-(1<<63) and 'null' in schema['missingExport'])
must('availability contract is explicit','stages1to3' in schema['cardOperandAvailability'] and 'stages4to7' in schema['cardOperandAvailability'] and 'stage8' in schema['cardOperandAvailability'])

sample_sig='sample(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;Landroid/view/View;IIIII)V'
generated=B/'build-r1/generated';oldgen=OLD/'build-r3/generated'
changed=[];calls=set()
def canonical(t):return '\n'.join(s for s in t.splitlines() if not s.strip().startswith('.line '))
for path in generated.rglob('*.smali'):
 a=definition((oldgen/path.relative_to(generated)).read_bytes());z=definition(path.read_bytes())
 must('encoded member set retained '+path.name,a['methods'].keys()==z['methods'].keys() and a['fields']==z['fields'])
 for sig,m in z['methods'].items():
  if canonical(m['text'])!=canonical(a['methods'][sig]['text']):changed.append((z['owner'],sig))
 for owner,member in re.findall(r'(Landroid/[^;]+;)->([^\s,]+)', '\n'.join(s for s in path.read_text('utf-8').splitlines() if s.strip().startswith('invoke-'))):calls.add((owner,member))
must('encoded code delta only sample',changed==[('Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;',sample_sig)])
sample=definition((generated/'com/hozonauto/sr/util/SrSurfacePositionDiagnostics.smali').read_bytes())['methods'][sample_sig]['text']
for op in ['const-wide/high16 v7, -0x8000000000000000L','Arrays;->fill([JIIJ)V','if-lt v2, v7, :cond_50',
 'if-gt v2, v6, :cond_50','move/from16 v8, p4','move/from16 v8, p5','if-eqz v3, :cond_4b','if-ne v3, v7, :cond_50']:
 must('actual encoded gate '+op,op in sample)
abi=load(B/'PLATFORM-ABI.json')
must('generated Android call set exact',calls=={(r['owner'],r['member']) for r in abi['calls']} and len(calls)==58)
oldabi=load(OLD/'PLATFORM-ABI.json')
for channel in ['stdout','stderr']:must('fresh SDK javap '+channel,(B/abi['command'][channel]).read_bytes()==(OLD/oldabi['command'][channel]).read_bytes())
must('fresh ABI host exception preserved',len(abi['sdkResolvedInvokes'])==53 and len(abi['hostOnlyCarPropertyValue'])==5 and not abi['unresolved'])

base=subprocess.run([sys.executable,'-X','utf8','-B',str(B/'audit.py')],cwd=B,capture_output=True)
must('base 174-check audit passed',base.returncode==0)
base_result=json.loads(base.stdout);must('all baseline checks retained',base_result['checkCount']==174 and base_result['sourcesUnchanged']==25)
cli=load(B/'CLI-ACCEPTANCE.json');commands=load(B/'CLI-COMMANDS.json')
must('nine actual CLI expected exits',len(commands)==9 and all(r['exit']==r['expectedExit'] for r in commands) and cli['status']=='PASS')
must('zero positive samples boundary',cli['realPositiveSamples']==0 and not cli['runtimeBranchesDynamicallyExercised'] and cli['noFabricatedRecords'])
log=load(B/'CLI-INPUT.json');must('real log source stable',sha(Path(log['source']).read_bytes())==log['sha256']==sha((B/log['copy']).read_bytes()))
result=dict(status='PASS',finding='SRPOS-SPEC-001',originalPayloadFilesUnchanged=len(actual),sourcesUnchanged=25,
 baselineChecks=174,r2Checks=len(checks),checks=checks,changedCandidateSourceFiles=1,changedEncodedMethods=1,hostHooksChanged=False,
 generatedClasses=13,combinedClasses=18,sdkResolvedInvokes=53,hostOnlyInvokes=5,actualCLICommands=9,
 realPositiveSamples=0,runtimeBranchesDynamicallyExercised=False,unitTestsRun=False,targetCodeExecuted=False,
 runtimeVerified=False,srRecoveryProven=False,independentReviewRequired=True)
if '--write' in sys.argv:(B/'R2-VERIFICATION.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:v for k,v in result.items() if k!='checks'},ensure_ascii=False))
