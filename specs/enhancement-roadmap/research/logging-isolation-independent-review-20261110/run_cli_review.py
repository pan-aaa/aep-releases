"""Execute only real static replay and control-metadata acceptance/refusal seams."""
from pathlib import Path
from datetime import datetime, timezone
import copy
import hashlib
import json
import subprocess
import sys

sys.dont_write_bytecode = True
R = Path(__file__).resolve().parent
T = R / 'tool'
B = R / 'bundle'
PYTHON = 'E:/WorkBuddy/resources/vendor/python/python.exe'
TOOL = T / 'verify_logging_evidence.py'
EXPECTED = 'ab924c9b02a337d8e10b9b0749c746c5b50235171c809d923b0063ec35e0a1f8'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_bytes())
def save(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('x', encoding='utf-8') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

def main():
    assert sha(TOOL) == EXPECTED
    before = {p.relative_to(R).as_posix():sha(p) for folder in (T,B) for p in sorted(folder.rglob('*')) if p.is_file()}
    runs = R / 'runs'
    runs.mkdir(exist_ok=False)
    prefix = [PYTHON,'-X','utf8','-B',str(TOOL)]
    calls = []
    def invoke(name, arguments, expected):
        argv = prefix + list(arguments)
        started = datetime.now(timezone.utc).isoformat()
        result = subprocess.run(argv,cwd=R,capture_output=True,timeout=30)
        (runs/(name+'.stdout.txt')).write_bytes(result.stdout)
        (runs/(name+'.stderr.txt')).write_bytes(result.stderr)
        report = json.loads(result.stdout) if name != 'help' else None
        row = {'name':name,'argv':argv,'cwd':R.as_posix(),'startedAt':started,'endedAt':datetime.now(timezone.utc).isoformat(),'expectedExitCode':expected,'actualExitCode':result.returncode,'toolSha256':sha(TOOL),'stdoutSha256':hashlib.sha256(result.stdout).hexdigest(),'stderrSha256':hashlib.sha256(result.stderr).hexdigest()}
        save(runs/(name+'.command.json'),row)
        calls.append(row)
        print(json.dumps({'name':name,'actual':result.returncode,'expected':expected}),flush=True)
        assert result.returncode == expected,(name,result.stdout.decode('utf-8',errors='replace'),result.stderr.decode('utf-8',errors='replace'))
        if report is not None:
            assert report['exit_code'] == expected
            assert report.get('behavior') == 'unverified'
            assert report.get('performance_threshold') == 'unknown'
        return report
    base = ['--root',str(B),'--manifest','static-reference.evidence.json']
    invoke('help',['--help'],0)
    definition = invoke('definitions',['--check-definition'],0)
    assert definition['case_count'] == 9 and definition['anchors_checked'] == 55 and definition['fixed_sources'] == 6
    structure = invoke('static-structure',base+['--structure-only'],0)
    evidence = invoke('static-evidence',base,3)
    assert structure['run_count'] == evidence['run_count'] == 0
    assert structure['performance'] == evidence['performance'] == 'unverified'
    assert len(evidence['artifacts']) == 6 and len(evidence['missing_materials']) == 9
    assert all(x['materials']=='incomplete' and x['behavior']=='unverified' and not x['runs'] for x in evidence['cases'])
    assert evidence['mechanical_constraints'] == 'unverified'
    assert evidence['explicit_artifacts_and_manifest_final_hash_match_initial']
    expected_structure = {k:v for k,v in structure.items() if k not in ('mode','exit_code')}
    assert expected_structure == {k:v for k,v in evidence.items() if k not in ('mode','exit_code')}
    for name, path in [('parent-path','../PLAN.md'),('missing-manifest','absent.evidence.json'),('raw-static-receipt','inputs/static_receipt.json')]:
        invoke(name,['--root',str(B),'--manifest',path],2)
    original = read(B/'static-reference.evidence.json')
    controls = {}
    def mutation(name, modify):
        value = copy.deepcopy(original)
        modify(value)
        controls[name] = value
    mutation('digest-mismatch',lambda d:d['artifacts'][0].update(sha256='0'*64))
    mutation('captured-with-no-runs',lambda d:d['cases'][0].update(state='captured'))
    mutation('unexpected-property',lambda d:d.update(behavior='passed'))
    for name, value in controls.items():
        assert all(not case['runs'] for case in value['cases'])
        save(B/'controls'/(name+'.json'),value)
        invoke(name,['--root',str(B),'--manifest','controls/'+name+'.json'],2)
    for relative, expected in before.items():
        assert sha(R/relative) == expected,relative
    for item in read(R/'SOURCE-BINDINGS.json')['copies']:
        assert sha(R/item['copy']) == item['sha256']
    assert sha(TOOL) == EXPECTED
    save(R/'CLI-REVIEW.json',{'status':'passed-listed-static-and-control-cli-seams','toolSha256':EXPECTED,'toolBase':T.as_posix(),'explicitEvidenceRoot':B.as_posix(),'commands':calls,'commandCount':len(calls),'staticReplay':{'structureExitCode':0,'evidenceExitCode':3,'cases':9,'runtimeRuns':0,'timingSamples':0,'artifacts':6,'eachCaseBehavior':'unverified','performance_threshold':'unknown','performance':'unverified'},'controlMetadataOnly':True,'syntheticLogRecords':0,'syntheticRuntimeRuns':0,'timingSamplesCreated':0,'unitTests':0,'writerInvoked':False,'productionWrites':False,'copiedBaseDependenciesUnchanged':True,'openSemanticFinding':'B-SPEC-001 is static only; CLI run-data branch not exercised'})
    print(json.dumps({'status':'passed-listed-static-and-control-cli-seams','commands':len(calls),'runtimeRuns':0,'timingSamples':0,'behavior':'unverified','productionWrites':False}),flush=True)
    return 0

if __name__=='__main__':
    sys.exit(main())
