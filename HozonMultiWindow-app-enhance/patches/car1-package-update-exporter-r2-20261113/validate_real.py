from pathlib import Path
import ast,hashlib,importlib.util,json,subprocess,sys
OUT=Path(__file__).resolve().parent
ROOT=OUT.parent.parent
OLD=ROOT/'patches/car1-neta-update-coldstart-followup-20261112'
def sha(path):
    d=hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda:stream.read(1_048_576),b''):d.update(block)
    return d.hexdigest()
def main():
    v=OUT/'validation';v.mkdir(exist_ok=True)
    for name in ('export_music_identity.py','f10_contract.py'):ast.parse((OUT/name).read_text('utf-8'))
    spec=importlib.util.spec_from_file_location('f10_contract',OUT/'f10_contract.py')
    contract=importlib.util.module_from_spec(spec);spec.loader.exec_module(contract)
    inputs=[ROOT/'.work/car1-coldstart-2203-20261112/f10-music-follow.txt',
            ROOT/'.work/car1-coldstart-2203-20261112/same-window/events.log']
    command=[sys.executable,'-X','utf8','-B',str(OUT/'export_music_identity.py'),*[str(p) for p in inputs]]
    r=subprocess.run(command,capture_output=True,cwd=OUT)
    (v/'real-export.stdout.json').write_bytes(r.stdout)
    (v/'real-export.stderr.txt').write_bytes(r.stderr)
    result=json.loads(r.stdout)
    assert r.returncode==0 and not result['rows'] and not result['rejected'] and not result['input_partial']
    assert len(r.stdout)<=contract.LIMITS['output_bytes']
    # Use actual unchanged F10 lines and their existing tag. Never fabricate/rewrite an identity line.
    accepted=recovered=rejected=0;count=0
    with inputs[0].open('rb') as stream:
        while True:
            raw=stream.readline(contract.LIMITS['line_bytes']+1)
            if not raw:break
            count+=1
            assert len(raw)<=contract.LIMITS['line_bytes'] and raw.endswith(b'\n')
            try:parsed=contract.envelope(raw.decode('utf-8'),'music_follow')
            except ValueError:rejected+=1;continue
            if parsed is not None:accepted+=1;recovered+=parsed[2] is not None
    assert count==483 and accepted==483 and rejected==0
    old_seal=json.loads((OLD/'SEAL.json').read_text('utf-8'))
    old_export=next(row for row in old_seal if row['path']=='export_music_identity.py')
    assert sha(OLD/'export_music_identity.py')==old_export['sha256']
    summary={'status':'exporter-increment-static-and-real-existing-log-checks-passed',
        'E1':'bounded argument/file/actual byte/physical line/line/row/rejection/output budgets implemented',
        'E2':'strict writer envelope and exact known recovery suffix implemented; no arbitrary tail stripping',
        'originalSealSha256':sha(OLD/'SEAL.json'),'originalExporterUnchanged':True,
        'realIdentityRows':len(result['rows']),'realIdentityRejected':len(result['rejected']),
        'existingF10EnvelopeRows':accepted,'existingF10EnvelopeRejected':rejected,
        'realF10RecoveryRowsAvailable':recovered,'identityRecoveryPositiveRuntimeVerified':False,
        'outputBytes':len(r.stdout),'command':command,'exitCode':r.returncode,
        'inputReferences':[{'path':str(p),'bytes':p.stat().st_size,'sha256':sha(p)} for p in inputs],
        'noSyntheticRows':True,'noUnitTests':True,'noJavaGeneration':True,'noDeviceOrApplicationExecution':True,
        'originalCandidateApproved':False,'formalIncrementReviewRequired':True}
    (v/'RESULT.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n','utf-8')
    print(json.dumps({k:summary[k] for k in ['status','existingF10EnvelopeRows','realIdentityRows','realF10RecoveryRowsAvailable','outputBytes','exitCode']}))
if __name__=='__main__':main()
