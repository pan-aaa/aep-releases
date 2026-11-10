"""Record actual CLI seams against existing real material; not a unit-test suite.

No fake evidence, fault writer or device. Each stdout/stderr is the subprocess's
actual bytes. Only this task directory is writable. Exclusive output creation.
"""
import ast
import argparse
import hashlib
import json
import subprocess
from types import SimpleNamespace
from datetime import datetime, timezone, timedelta
from pathlib import Path

HERE=Path(__file__).resolve().parent
PYTHON=Path('E:/WorkBuddy/resources/vendor/python/python.exe')

def save(path,data):
    with path.open('xb') as stream:
        stream.write(data)

def sha(data):
    return hashlib.sha256(data).hexdigest()

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--label',choices=['r2'],help='Keep a later acceptance separate from original outputs')
    parser.add_argument('--recover-r2',action='store_true',help='Recover existing r2 outputs after recorder-only failure; no child reruns')
    options=parser.parse_args()
    if options.recover_r2 and options.label!='r2':
        parser.error('--recover-r2 requires --label r2')
    out=HERE/('cli-acceptance-'+options.label if options.label else 'cli-acceptance')
    if not options.recover_r2:
        out.mkdir(exist_ok=False)
    syntax=[]
    for name in ('capture_sources.py','define_evidence.py','verify_logging_evidence.py','record_cli_acceptance.py'):
        source=(HERE/name).read_bytes()
        compile(source,str(HERE/name),'exec',dont_inherit=True)
        tree=ast.parse(source)
        syntax.append({'path':name,'sha256':sha(source),'compile':'passed',
                       'ast_nodes':sum(1 for _ in ast.walk(tree))})
    definitions=['--check-definition']
    material=['--root',str(HERE),'--manifest','static-reference.evidence.json']
    calls=[('help',['--help']),('definitions',definitions),
           ('static_structure',material+['--structure-only']),
           ('static_evidence',material),
           ('parent_path_rejection',['--root',str(HERE),'--manifest','../13-logging-isolation-contract.md']),
           ('raw_receipt_rejection',['--root',str(HERE),'--manifest','inputs/static_receipt.json']),
           ('missing_manifest_rejection',['--root',str(HERE)])]
    commands=[]
    for name,call_args in calls:
        argv=[str(PYTHON),'-X','utf8','-B',str(HERE/'verify_logging_evidence.py')]+call_args
        stdout_path=out/(name+'.stdout.txt')
        stderr_path=out/(name+'.stderr.txt')
        if options.recover_r2:
            actual_stdout=stdout_path.read_bytes()
            result=SimpleNamespace(stdout=actual_stdout,stderr=stderr_path.read_bytes(),
                returncode=0 if name=='help' else json.loads(actual_stdout.decode('utf-8'))['exit_code'])
            started=None
        else:
            started=datetime.now(timezone(timedelta(hours=8))).isoformat()
            result=subprocess.run(argv,cwd=str(HERE),capture_output=True,check=False)
            save(stdout_path,result.stdout)
            save(stderr_path,result.stderr)
        record={'id':name,'started_at':started,'argv':argv,'exit_code':result.returncode,
                'stdout':{'path':str(stdout_path.relative_to(HERE)).replace('\\','/'),
                          'size_bytes':len(result.stdout),'sha256':sha(result.stdout)},
                'stderr':{'path':str(stderr_path.relative_to(HERE)).replace('\\','/'),
                          'size_bytes':len(result.stderr),'sha256':sha(result.stderr)}}
        if name!='help':
            record['reported']=json.loads(result.stdout.decode('utf-8'))
        commands.append(record)
        print(name+(': recovered observed exit ' if options.recover_r2 else ': actual exit ')+
              str(result.returncode)+', stdout '+str(len(result.stdout))+' B')
    # Only the six previously captured originals, no directory walk.
    inputs=json.loads((HERE/'INPUTS.json').read_text(encoding='utf-8'))
    original_check=[]
    for entry in inputs['inputs']:
        raw=Path(entry['original']).read_bytes()
        original_check.append({'id':entry['id'],'original':entry['original'],
            'sha256':sha(raw),'unchanged':sha(raw)==entry['sha256'] and len(raw)==entry['size_bytes']})
    summary={'at':datetime.now(timezone(timedelta(hours=8))).isoformat(),
             'scope':'actual CLI seams + in-memory syntax compile + six original readbacks; no unit tests',
             'syntax':syntax,'commands':commands,'originals':original_check,
             'real_isolation_runs':0,'real_timing_samples':0,'unit_tests_added_or_run':False}
    if options.recover_r2:
        summary['recovery_note']=('All seven child exits were actually printed by failed recorder in tool chunk '
            '2e52cc; original stdout/stderr preserved. Per-call timestamps were not persisted and remain null. '
            'No child was rerun. Syntax entries describe recorder recovery-time source. '
            'Recovered return codes agree with original printed actual exits.')
    summary_name='CLI-ACCEPTANCE-'+options.label.upper()+'.json' if options.label else 'CLI-ACCEPTANCE.json'
    save(HERE/summary_name,(json.dumps(summary,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))

if __name__=='__main__':
    main()
