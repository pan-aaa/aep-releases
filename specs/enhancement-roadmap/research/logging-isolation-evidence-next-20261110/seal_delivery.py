"""One-time author seal. Reads only this task plus six explicitly fixed originals.

Generates no runtime evidence; refuses to overwrite the seal/receipt. Run once
after final documentation; never rerun on a sealed directory.
"""
import ast
import hashlib
import json
from datetime import datetime,timezone,timedelta
from pathlib import Path

HERE=Path(__file__).resolve().parent

def sha(data):
    return hashlib.sha256(data).hexdigest()

def write(name,value):
    with (HERE/name).open('x',encoding='utf-8',newline='\n') as stream:
        json.dump(value,stream,ensure_ascii=False,indent=2)
        stream.write('\n')

def main():
    if (HERE/'SHA256.json').exists() or (HERE/'RECEIPT.json').exists():
        raise RuntimeError('already sealed or receipt exists; do not rerun producer')
    syntax=[]
    for name in ('capture_sources.py','define_evidence.py','verify_logging_evidence.py',
                 'record_cli_acceptance.py','verify_seal.py','seal_delivery.py'):
        data=(HERE/name).read_bytes()
        compile(data,str(HERE/name),'exec',dont_inherit=True)
        ast.parse(data)
        syntax.append({'path':name,'sha256':sha(data),'in_memory_syntax':'valid'})
    acceptance=json.loads((HERE/'CLI-ACCEPTANCE-R2.json').read_text(encoding='utf-8'))
    current=sha((HERE/'verify_logging_evidence.py').read_bytes())
    syntax_record=next(r for r in acceptance['syntax'] if r['path']=='verify_logging_evidence.py')
    if syntax_record['sha256']!=current:
        raise RuntimeError('current verifier differs from actual CLI acceptance')
    expected={'help':0,'definitions':0,'static_structure':0,'static_evidence':3,
              'parent_path_rejection':2,'raw_receipt_rejection':2,'missing_manifest_rejection':2}
    for command in acceptance['commands']:
        if command['exit_code']!=expected[command['id']]:
            raise RuntimeError('actual command result does not match documented seam')
        for kind in ('stdout','stderr'):
            item=command[kind]
            data=(HERE/item['path']).read_bytes()
            if sha(data)!=item['sha256'] or len(data)!=item['size_bytes']:
                raise RuntimeError('CLI output changed: '+item['path'])
    final=json.loads((HERE/'cli-acceptance-r2/static_evidence.stdout.txt').read_text(encoding='utf-8'))
    definitions=json.loads((HERE/'cli-acceptance-r2/definitions.stdout.txt').read_text(encoding='utf-8'))
    if final['case_count']!=9 or final['run_count']!=0 or final['behavior']!='unverified':
        raise RuntimeError('static replay boundary mismatch')
    originals=[]
    inputs=json.loads((HERE/'INPUTS.json').read_text(encoding='utf-8'))
    for entry in inputs['inputs']:
        data=Path(entry['original']).read_bytes()
        if sha(data)!=entry['sha256'] or len(data)!=entry['size_bytes']:
            raise RuntimeError('fixed original changed: '+entry['id'])
        originals.append({'id':entry['id'],'sha256':sha(data),'unchanged':True})
    write('FINAL-CHECK.json',{'at':datetime.now(timezone(timedelta(hours=8))).isoformat(),
        'scope':'source/syntax/current CLI output integrity; not unit or runtime tests',
        'syntax':syntax,'originals':originals,'current_verifier_cli_binding':True,
        'actual_cli_seams':7,'actual_exit_codes':expected,
        'case_count':9,'anchors':definitions['anchors_checked'],
        'behavior':'unverified','performance_threshold':'unknown',
        'real_isolation_runs':0,'real_timing_samples':0})
    write('RECEIPT.json',{'at':datetime.now(timezone(timedelta(hours=8))).isoformat(),
        'status':'tool_candidate_sealed_pending_independent_review',
        'scope':'B offline F1/F10 evidence acceptance tooling only; V217 untouched',
        'schema':'evidence.schema.json','cases':'CASES.json','verifier':'verify_logging_evidence.py',
        'sources':'INPUTS.json','actual_cli':'CLI-ACCEPTANCE-R2.json',
        'failures':'SESSION-COMMANDS.json','final_check':'FINAL-CHECK.json',
        'result':'RESULT.md','read_only_seal_verifier':'verify_seal.py',
        'case_count':9,'source_anchors':definitions['anchors_checked'],'fixed_source_files':6,
        'structure_review':'completed; genuine static replay exit 0 in structure-only mode',
        'evidence_review':'genuine static replay exit 3; nine missing/unverified cases',
        'behavior':'unverified','performance_threshold':'unknown','performance':'unverified',
        'runtime_runs':0,'timing_samples':0,'independent_review':'pending',
        'unit_tests_added_or_run':False,'production_or_release_writes':False,
        'device_network_fault_injection_git_new_threads_agents':False,
        'ticket04':'open; untouched','seal':'SHA256.json; digest sent in trusted handoff'})
    files=[]
    # This author's final seal inventory is limited to the sole authorized directory.
    # The evidence CLI and seal verifier do not walk directories.
    for path in sorted(HERE.rglob('*')):
        if path.is_symlink():
            raise RuntimeError('unexpected symlink in delivery')
        if path.is_file():
            data=path.read_bytes()
            files.append({'path':path.relative_to(HERE).as_posix(),'size_bytes':len(data),'sha256':sha(data)})
    write('SHA256.json',{'version':1,'scope':'explicit_payload_only',
        'payload_files':len(files),'payload_bytes':sum(f['size_bytes'] for f in files),
        'files':files,'excluded':['SHA256.json self hash sent in handoff'],
        'behavior':'unverified','independent_review':'pending'})
    print(json.dumps({'seal_sha256':sha((HERE/'SHA256.json').read_bytes()),
        'receipt_sha256':sha((HERE/'RECEIPT.json').read_bytes()),
        'payload_files':len(files),'payload_bytes':sum(f['size_bytes'] for f in files),
        'behavior':'unverified','independent_review':'pending'},ensure_ascii=False,indent=2))

if __name__=='__main__':
    main()
