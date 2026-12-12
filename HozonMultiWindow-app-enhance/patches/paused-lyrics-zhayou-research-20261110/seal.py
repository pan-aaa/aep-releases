"""Seal this exclusive artifact or audit it with no filesystem/device writes."""
from pathlib import Path
import sys,json,hashlib,datetime
ROOT=Path(__file__).resolve().parent
OWN={'SHA256.json','SEAL-RECEIPT.json'}
def sha(p):
    with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def load(p):return json.loads(p.read_bytes())
def save(p,x):p.write_text(json.dumps(x,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def rows(local=False):
    result=[]
    for p in sorted(ROOT.rglob('*')):
        assert not p.is_symlink() and p.resolve().is_relative_to(ROOT)
        if not p.is_file():continue
        rel=p.relative_to(ROOT).as_posix()
        if rel in OWN or rel.startswith('.local/')!=local:continue
        result.append({'path':rel,'bytes':p.stat().st_size,'sha256':sha(p)})
    return result
def check_rows(items):
    for row in items:
        p=ROOT/row['path'];assert p.resolve().is_relative_to(ROOT)
        assert p.stat().st_size==row['bytes'] and sha(p)==row['sha256'],str(p)
def evidence(origins=False):
    checked=0
    for row in load(ROOT/'INPUTS.json'):
        local=row.get('snapshot',row.get('local'))
        if local:
            p=ROOT/local;assert p.stat().st_size==row['bytes'] and sha(p)==row['sha256'],str(p)
        source=row.get('source',row.get('path',''))
        if not local or origins:
            if source.startswith('device:'):continue
            p=Path(source);assert p.stat().st_size==row['bytes'] and sha(p)==row['sha256'],str(p);checked+=1
        for name,h in row.get('dex',{}).items():assert sha(ROOT/'.local'/row['version']/name)==h
    for row in load(ROOT/'SUPPLEMENTAL-EVIDENCE.json')['bindings']:
        p=Path(row['path']);assert p.stat().st_size==row['bytes'] and sha(p)==row['sha256']
    if (ROOT/'RESULT.json').exists():
        result=load(ROOT/'RESULT.json');assert result['status']=='static_pause_retention_candidate_ready_for_independent_review'
        assert result['runtimeVerified']==result['eventChainVerified']==result['applicationExecuted']==result['unitTestsRun']==False
        index=load(ROOT/'COMMAND-INDEX.json')
        for name in index['trustedFinalStages']:
            report=load(ROOT/name/'REPORT.json');assert report['status']=='passed' and report['inputsUnchanged'] and report['assemblyReadbackEqual']
            assert report['hostClasses']==11199 and report['platformClasses']==6270
            for p,h in report['inputs'].items():assert sha(Path(p))==h,p
            checks=load(ROOT/name/'STATIC-CHECKS.json');assert not checks['errors'] and not checks['unresolvedInheritedMembers']
            assert len(report['commands'])==6 and all(x['exit']==0 for x in report['commands'])
        for row in index['commands']:
            for stream in row['streams'].values():
                p=ROOT/stream['path'];assert sha(p)==stream['sha256'] and p.stat().st_size==stream['bytes']
        for row in load(ROOT/'APPLICATION.json')['sources']:
            assert sha(ROOT/row['before'])==row['beforeSha256'] and sha(ROOT/row['after'])==row['afterSha256']
        art=load(ROOT/'ARTIFACT-REVIEW.json');assert art['historicalRunOnlyObserveChanged'] and art['afterClasses']==89
        return {'kind':'isolated_pause_candidate','fixedInputs':len(load(ROOT/'INPUTS.json')),'originalFilesRechecked':checked,'buildToolCommands':len(index['commands']),'trustedBuildToolCommands':12,'runtimeVerified':False,'independentReviewPending':True}
    commands=[r for name in ['DEVICE-COMMANDS.json','DETAIL-COMMANDS.json','DEX-COMMANDS.json'] for r in load(ROOT/name)]
    assert (ROOT/'.gitignore').read_text(encoding='utf-8').find('.local/')>=0
    for row in load(ROOT/'DEX-COMMANDS.json'):
        assert sha(ROOT/'.local'/(row['label']+'-all-dexdump.txt'))==row['allDumpSha256'] and row['exit']==0
    return {'kind':'readonly_research','fixedInputs':len(load(ROOT/'INPUTS.json')),'originalFilesRechecked':checked,'recordedCommands':len(commands),'nonzeroCommands':sum(r['exit']!=0 for r in commands),'runtimeVerified':False,'thirdPartyControlsImplemented':False}
assert sys.argv[1:] in [['seal'],['audit'],['audit','--sources']]
if sys.argv[1]=='seal':
    assert all(not (ROOT/name).exists() for name in OWN)
    summary=evidence(False)
    raw=rows(True);save(ROOT/'LOCAL-EVIDENCE-SHA256.json',{'files':raw,'scope':'Local raw hashes only. .local is ignored, excluded from public payload, never contains report excerpts.'})
    payload=rows(False)
    save(ROOT/'SHA256.json',{'files':payload,'excludes':sorted(OWN)+['.local/**'],'rawHandling':'Raw bytes remain local/ignored; separate LOCAL-EVIDENCE-SHA256.json binds their exact paths, sizes and hashes.'})
    receipt={'status':'sealed_pending_independent_review' if summary['kind']=='isolated_pause_candidate' else 'sealed_readonly_research',
        'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'files':len(payload),'rawFiles':len(raw),'manifestSha256':sha(ROOT/'SHA256.json'),
        'localIntegrityRecordNotExternalSignature':True,**summary}
    save(ROOT/'SEAL-RECEIPT.json',receipt);print(json.dumps(receipt,ensure_ascii=False),flush=True)
else:
    receipt=load(ROOT/'SEAL-RECEIPT.json');manifest=load(ROOT/'SHA256.json')
    assert sha(ROOT/'SHA256.json')==receipt['manifestSha256']
    expected={r['path'] for r in manifest['files']};actual={r['path'] for r in rows(False)}
    assert actual==expected and len(actual)==receipt['files']
    check_rows(manifest['files'])
    local=load(ROOT/'LOCAL-EVIDENCE-SHA256.json')['files'];assert rows(True)==local and len(local)==receipt['rawFiles']
    summary=evidence('--sources' in sys.argv)
    print(json.dumps({'status':'passed','readOnlyAudit':True,'files':len(actual),'rawFiles':len(local),'manifestSha256':receipt['manifestSha256'],**summary},ensure_ascii=False),flush=True)
