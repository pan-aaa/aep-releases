from pathlib import Path
import ast,hashlib,importlib.util,json,subprocess,sys
OUT=Path(__file__).resolve().parent
ROOT=OUT.parent.parent
R2=ROOT/'patches/car1-package-update-exporter-r2-20261113'
def sha(path):
    d=hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda:stream.read(1048576),b''):d.update(block)
    return d.hexdigest()
def write(path,data):
    path.parent.mkdir(parents=True,exist_ok=True)
    path.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n','utf-8')
def main():
    assert sha(R2/'SEAL.json')=='56f777b03398ce16b6afd53b1d2230b9fd4b2357c6b5a5720b3c0f4b14deed79'
    assert sha(OUT/'f10_contract.py')==sha(R2/'f10_contract.py')=='dcc642bc2f4d40a4ba76040fa13573b6cd7da3bbb377f2a3bc286e0c93c0745b'
    for name in ('export_music_route.py','f10_contract.py'):ast.parse((OUT/name).read_text('utf-8'))
    write(OUT/'EXPORTER-DEPENDENCY.json',{'schema':'route-exporter-dependency-v1','r2SealSha256':sha(R2/'SEAL.json'),
        'source':str(R2/'f10_contract.py'),'copiedSha256':sha(OUT/'f10_contract.py'),'byteIdentical':True,
        'r2FormalApprovalClaimed':False})
    spec=importlib.util.spec_from_file_location('f10_contract',OUT/'f10_contract.py')
    helper=importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)
    inputs=[ROOT/'.work/car1-coldstart-2203-20261112/f10-music-follow.txt',
            ROOT/'.work/car1-coldstart-2203-20261112/same-window/events.log']
    command=[sys.executable,'-X','utf8','-B',str(OUT/'export_music_route.py'),*[str(p) for p in inputs]]
    result=subprocess.run(command,cwd=OUT,capture_output=True)
    validation=OUT/'validation';validation.mkdir(exist_ok=True)
    (validation/'real-export.stdout.json').write_bytes(result.stdout)
    (validation/'real-export.stderr.txt').write_bytes(result.stderr)
    data=json.loads(result.stdout)
    assert result.returncode==0 and not data['rows'] and not data['rejected'] and not data['input_partial']
    assert not data['group_summary']['groups'] and len(result.stdout)<=helper.LIMITS['output_bytes']
    accepted=recovered=rejected=0
    with inputs[0].open('rb') as stream:
        for raw in stream:
            assert len(raw)<=helper.LIMITS['line_bytes']
            try:parsed=helper.envelope(raw.decode('utf-8'),'music_follow')
            except ValueError:rejected+=1;continue
            if parsed is not None:accepted+=1;recovered+=parsed[2] is not None
    assert accepted==483 and rejected==0
    report={'status':'static-and-real-existing-log-checks-passed','command':command,'exitCode':result.returncode,
        'musicRouteRows':len(data['rows']),'rejectedRows':data['stats']['rejected_rows'],'outputBytes':len(result.stdout),
        'unchangedRealF10EnvelopeRows':accepted,'unchangedRealF10EnvelopeRejected':rejected,'availableRecoveryRows':recovered,
        'positiveMusicRouteRuntimeVerified':False,'recoverySuffixPositiveRuntimeVerified':False,
        'budgetStressExecuted':False,'noSyntheticRows':True,'noUnitTests':True,'noAppOrDeviceExecution':True,
        'inputs':[{'path':str(p),'bytes':p.stat().st_size,'sha256':sha(p)} for p in inputs]}
    write(validation/'real-log-validation.json',report)
    print(json.dumps({k:report[k] for k in ('status','exitCode','musicRouteRows','rejectedRows','outputBytes','unchangedRealF10EnvelopeRows')}))
if __name__=='__main__':main()
