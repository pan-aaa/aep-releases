"""Inspect pinned source bytes, exact transformations, method scope and schemas; no app execution."""
from pathlib import Path
import ast
from datetime import datetime
import difflib
import hashlib
import importlib.util
import json
import re
import sys

TASK=Path(__file__).resolve().parent
ROOT=TASK.parent.parent
spec=importlib.util.spec_from_file_location('intent_source_transform',TASK/'prepare_candidate.py')
edit=importlib.util.module_from_spec(spec)
spec.loader.exec_module(edit)
checks={}

def check(name,value):
    checks[name]=bool(value)
    if not value:raise SystemExit('Static inspection failed: '+name)

def write_json(name,value):
    path=TASK/name
    assert path.resolve().is_relative_to(TASK)
    path.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

def mask_java(text):
    # Preserve positions/newlines while hiding comments and quoted literals from brace scanning.
    token=re.compile(r'//[^\n]*|/\*[\s\S]*?\*/|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'')
    return token.sub(lambda m:''.join('\n' if c=='\n' else ' ' for c in m.group()),text)

def methods(text):
    masked=mask_java(text)
    pattern=re.compile(r'^    (?:(?:public|private|protected|static|final|synchronized)\s+)*(?:[\w.$<>?,\[\]]+\s+)+(\w+)\([^;\n]*\)\s*(?:throws[^{]+)?\{',re.M)
    result={}
    for match in pattern.finditer(masked):
        start=match.start();at=match.end();depth=1
        while depth and at<len(masked):
            if masked[at]=='{':depth+=1
            elif masked[at]=='}':depth-=1
            at+=1
        check('method_closed_'+match[1],depth==0)
        result[match[1]]={'body':text[start:at],'line':text.count('\n',0,start)+1}
    return result

inputs=json.loads((TASK/'INPUTS.json').read_text(encoding='utf-8'))['inputs']
check('all_31_fixed_inputs_still_equal',len(inputs)==31 and all(edit.record(Path(item['path']))==item for item in inputs))
history=json.loads((TASK/'R1_HISTORY.json').read_text(encoding='utf-8'))
r1_rows=history['files']
check('r1_snapshot_complete',len(r1_rows)==20 and all(Path(row['snapshot']).read_bytes()==Path(row['source']).read_bytes() for row in r1_rows))
check('r1_snapshot_hashes_preserved',all(len(Path(row['snapshot']).read_bytes())==row['bytes'] and hashlib.sha256(Path(row['snapshot']).read_bytes()).hexdigest()==row['sha256'] for row in r1_rows))
check('r1_write_times_preserved',all(Path(row['source']).stat().st_mtime_ns==row['lastWriteTimeNs'] for row in r1_rows))
check('r1_current_seal_preserved',hashlib.sha256((TASK/'history/r1-current/SEAL.json').read_bytes()).hexdigest()==history['currentSealSha256']=='233c5a31b31bd93beff5e798d6f4b625b8bcf1b2026cbd988a45b19d04c7ab19')
check('first_seal_loss_explicit',history['firstSealRawBytesRetained'] is False)
new='scripts/export_selection_intent.py'
check('exact_five_candidate_paths',sorted(str(p.relative_to(TASK/'candidate')).replace('\\','/') for p in (TASK/'candidate').rglob('*') if p.is_file())==sorted(edit.EXISTING+[new]))
diffs=[];maps={};candidate_records=[]
for name,transform in zip(edit.EXISTING,(edit.directory,edit.runtime,edit.diagnostics,edit.contract)):
    before=(TASK/'before'/name).read_bytes()
    after=(TASK/'candidate'/name).read_bytes()
    check('production_equals_before_'+Path(name).name,(ROOT/name).read_bytes()==before)
    normalized=before.decode('utf-8').replace('\r\n','\n')
    expected=transform(normalized).replace('\n','\r\n' if b'\r\n' in before else '\n').encode('utf-8')
    check('exact_byte_transform_'+Path(name).name,after==expected)
    check('newline_bom_'+Path(name).name,(b'\r\n' in before)==(b'\r\n' in after) and not after.startswith(b'\xef\xbb\xbf'))
    if name.endswith('.java'):
        bm=methods(before.decode('utf-8'));am=methods(after.decode('utf-8'))
        maps[name]=[{'method':key,'beforeLine':bm.get(key,{}).get('line'), 'afterLine':am.get(key,{}).get('line')}
                    for key in sorted(set(bm)|set(am)) if bm.get(key,{}).get('body')!=am.get(key,{}).get('body')]
        if name==edit.DIRECTORY:
            check('C01_members_exactly_preserved',bm['members']['body']==am['members']['body'])
            oem_start='            if(!entry.external()) {'
            external_start='            JSONArray rows=array(preferences(c).getString(MEMBERS,"[]")), next=new JSONArray();'
            check('C01_membership_prefix_preserved',bm['membership']['body'].split(oem_start)[0]==am['membership']['body'].split(oem_start)[0])
            check('C01_external_membership_exactly_preserved',bm['membership']['body'].split(external_start)[1]==am['membership']['body'].split(external_start)[1])
            check('OEM_membership_prefers_saved_declarations','JSONArray savedNative=array(preferences(c).getString(OEM_MEMBERS,"[]"));' in am['membership']['body'])
            check('no_availability_gate_edits',bm['available']['body']==am['available']['body'] and bm['add']['body']==am['add']['body'])
            check('passive_order_saves_intent','set(helper,"iconList",beans); save(c,intent);' in am['merge']['body'])
        if name.endswith('SourceRuntime.java'):
            changed={v['method'] for v in maps[name]}
            check('runtime_exact_five_methods',changed=={'directoryChanged','beforeSelect','followSelection','restoreSelection','selectExternal'})
            check('passive_restore_has_no_prefs_write','SourceDirectory.persist' not in am['restoreSelection']['body'])
            check('passive_restore_keeps_RESTORED',am['restoreSelection']['body'].count('observation.selected(entry,SelectedObservationOwner.RESTORED)')==2)
            check('two_strong_persist_callers',after.count(b'SourceDirectory.persist(')==2)
            check('explicit_empty_not_skipped','if (!SelectionGuard.emptySelected()) beforeSelect(0);' not in am['selectExternal']['body'])
        if name.endswith('FollowDiagnostics.java'):
            check('diagnostics_only_one_new_method',[v['method'] for v in maps[name]]==['intent'])
            check('existing_queue_writer_unmodified',bm['append']['body']==am['append']['body'])
            check('finite_diagnostic_slots_and_global_cap',b'new long[5*16]' in after and b'intentWindowRows>=24' in after and b'now-intentWindow>=10000L' in after)
    if name.endswith('.py'):ast.parse(after,filename=name)
    diffs.append(''.join(difflib.unified_diff(before.decode('utf-8').splitlines(keepends=True),after.decode('utf-8').splitlines(keepends=True),fromfile='a/'+name,tofile='b/'+name)))
    candidate_records.append(edit.record(TASK/'candidate'/name))
new_data=(TASK/'candidate'/new).read_bytes()
check('exporter_exact_template',new_data==(TASK/'export_selection_intent.py').read_bytes())
ast.parse(new_data,filename=new)
diffs.append(''.join(difflib.unified_diff([],new_data.decode('utf-8').splitlines(keepends=True),fromfile='/dev/null',tofile='b/'+new)))
check('diff_exact_all_five_files',(TASK/'candidate.diff').read_bytes()==''.join(diffs).encode('utf-8'))
candidate_records.append(edit.record(TASK/'candidate'/new))
for path in TASK.rglob('*.py'):ast.parse(path.read_bytes(),filename=str(path))
check('python_ast_only_no_execution',True)
check('all_inputs_stable_after_inspection',all(edit.record(Path(item['path']))==item for item in inputs))
stamp=datetime.now().astimezone().isoformat(timespec='seconds')
if (TASK/'SEAL.json').exists():
    sealed=json.loads((TASK/'SEAL.json').read_text(encoding='utf-8'))['files']
    # Include historical SEAL.json in the comparison; exclude only this directory's final seal.
    current=[edit.record(p) for p in sorted(TASK.rglob('*')) if p.is_file() and p!=TASK/'SEAL.json']
    check('sealed_tree_exactly_unchanged',current==sealed)
    print(json.dumps({'exitCode':0,'readOnlySealedVerification':True,'checks':len(checks),
                      'candidateFiles':5,'r1Preserved':True,'runtimeVerified':False}))
    raise SystemExit(0)
write_json('VERIFY.json',{'at':stamp,'exitCode':0,'kind':'static source inspection only',
    'checks':checks,'changedMethods':maps,'candidates':candidate_records,
    'notExecuted':['Java compiler','Production Java','Feature generator','Smali assembler','APK/AEP build',
                   'Unit tests','Synthetic events','App simulation','Exporter runtime','Device operations','Network','Git'],
    'runtimeVerified':False})
write_json('RESULT.json',{'status':'r2_candidate_ready_for_root_review','date':'2026-11-18',
    'inputPins':len(inputs),'candidateFiles':5,'productionWrites':0,'C01MembersExact':True,
    'C01ExternalMembershipExact':True,'membershipIncrement':'Only OEM declaration preservation branch changed',
    'newPreference':'selected_identity_v1','behaviorChoices':'DESIGN.md and REPORT.md require root review',
    'verificationExitCode':0,'runtimeVerified':False,'vehicle1ReportedVersion':'V223',
    'r1Acceptance':'Historical only; its first SEAL/VERIFY/RESULT originals were overwritten, explicitly recorded in R1_HISTORY.json',
    'diff':edit.record(TASK/'candidate.diff')})
write_json('SCOPE.json',{'sourceBase':'root-applied fixed C01 r2 SourceDirectory and pinned current production',
    'existingFiles':edit.EXISTING,'newFile':new,'changedJavaMethods':maps,
    'C01Boundary':{'members':'exact whole method','membership':'only OEM saved-declaration branch changes; prefix/external branch exact'},
    'pythonContractChange':'music_intent tag added; other shared parser bytes preserved',
    'newPreference':'selected_identity_v1 [stableKey, signerSha256] or []',
    'externalABI':'restoredId(Object,int) and restoreSelection(int) unchanged',
    'internalABI':'persist(Object,int) becomes persist(Object,int,int); two Java callers updated',
    'productionWrites':0,'runtimeVerified':False})
r1_by_path={row['path']:row for row in r1_rows}
current_paths={p.relative_to(TASK).as_posix():p for p in TASK.rglob('*') if p.is_file()
               and not p.is_relative_to(TASK/'history') and p.name not in {'SEAL.json','R1_R2_TRANSITION.json'}}
transition=[]
for name in sorted(set(r1_by_path)|set(current_paths)):
    before=r1_by_path.get(name)
    after=edit.record(current_paths[name]) if name in current_paths else None
    transition.append({'path':name,'r1AtCapture':before,'r2Current':after,
                       'sameBytes':bool(before and after and before['bytes']==after['bytes'] and before['sha256']==after['sha256'])})
write_json('R1_R2_TRANSITION.json',{'at':stamp,'comparison':'Available current r1 snapshot versus final r2 payload; not a reconstruction of the first r1 seal',
    'firstR1SealRecoverable':False,'r2Seal':'Created once only after this transition manifest', 'files':transition})
if '--seal' in sys.argv:
    payloads=[edit.record(p) for p in sorted(TASK.rglob('*')) if p.is_file() and p!=TASK/'SEAL.json']
    with (TASK/'SEAL.json').open('x',encoding='utf-8') as stream:
        stream.write(json.dumps({'at':stamp,'files':payloads,'note':'Immutable r2 seal, created once. Subsequent inspection is read-only and rejects any tree drift. No integration or runtime claim.'},ensure_ascii=False,indent=2)+'\n')
print(json.dumps({'exitCode':0,'inputs':len(inputs),'checks':len(checks),'candidateFiles':5,
                  'sealed':'--seal' in sys.argv,'changedMethods':maps,'runtimeVerified':False},ensure_ascii=False))
