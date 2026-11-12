from pathlib import Path
from datetime import datetime,timezone,timedelta
import hashlib,json,sys
OUT=Path(__file__).resolve().parent
ROOT=OUT.parent.parent
def sha(path):
    d=hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda:stream.read(1048576),b''):d.update(block)
    return d.hexdigest()
def dependency(directory,digest,expected):
    seal=ROOT/'patches'/directory/'SEAL.json';assert sha(seal)==digest
    rows=json.loads(seal.read_text('utf-8'));assert len(rows)==expected
    bad=[r['path'] for r in rows if not (seal.parent/r['path']).is_file() or sha(seal.parent/r['path'])!=r['sha256']]
    assert not bad,(directory,bad)
    return {'directory':directory,'sealSha256':digest,'files':len(rows),'failures':0}
def main():
    excluded={'SEAL.json','SEAL-VERIFY.json'}
    files=sorted(p for p in OUT.rglob('*') if p.is_file() and p.name not in excluded)
    changes=json.loads((OUT/'CHANGES.json').read_text('utf-8'))
    assert len(changes)==4
    for row in changes:
        assert sha(OUT/row['postimagePath'])==row['afterSha256']
        assert sha(OUT/'before'/row['path'])==row['beforeSha256']
    if len(sys.argv)>1 and sys.argv[1]=='create':
        assert not (OUT/'SEAL.json').exists(),'Do not reseal an existing increment'
        records=[{'path':p.relative_to(OUT).as_posix(),'bytes':p.stat().st_size,'sha256':sha(p)} for p in files]
        (OUT/'SEAL.json').write_text(json.dumps(records,ensure_ascii=False,indent=2)+'\n','utf-8')
    records=json.loads((OUT/'SEAL.json').read_text('utf-8'));names={r['path'] for r in records}
    bad=[r['path'] for r in records if not (OUT/r['path']).is_file()
         or (OUT/r['path']).stat().st_size!=r['bytes'] or sha(OUT/r['path'])!=r['sha256']]
    bad+=['unexpected:'+p.relative_to(OUT).as_posix() for p in files if p.relative_to(OUT).as_posix() not in names]
    deps=[dependency('cross-app-oem-follow-diagnostics-20261113',
          '1ba7e1b7c0faddd61dbe2881ad5bcee8dba94c677767f5966f58de92337b75af',1925),
          dependency('car1-neta-update-coldstart-followup-20261112',
          '0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a',2322),
          dependency('car1-package-update-exporter-r2-20261113',
          '56f777b03398ce16b6afd53b1d2230b9fd4b2357c6b5a5720b3c0f4b14deed79',18)]
    result={'schema':'route-r2-seal-verification-v1','files':len(records),'payloadBytes':sum(r['bytes'] for r in records),
        'sealBytes':(OUT/'SEAL.json').stat().st_size,'sealSha256':sha(OUT/'SEAL.json'),'failures':bad,
        'dependencies':deps,'postimages':[{'path':r['postimagePath'],'bytes':(OUT/r['postimagePath']).stat().st_size,
          'sha256':sha(OUT/r['postimagePath'])} for r in changes],
        'combinedPatchSha256':sha(OUT/'R1-R2.patch'),'newJavaOrDexGenerationExecuted':False,
        'verifiedAt':datetime.now(timezone(timedelta(hours=8))).isoformat()}
    (OUT/'SEAL-VERIFY.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n','utf-8')
    print(json.dumps(result));assert not bad
if __name__=='__main__':main()
