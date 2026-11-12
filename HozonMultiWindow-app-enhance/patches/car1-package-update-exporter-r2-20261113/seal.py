from pathlib import Path
from datetime import datetime,timezone,timedelta
import hashlib,json,sys
OUT=Path(__file__).resolve().parent
def sha(p):
    d=hashlib.sha256()
    with p.open('rb') as stream:
        for block in iter(lambda:stream.read(1048576),b''):d.update(block)
    return d.hexdigest()
def main():
    excluded={'SEAL.json','SEAL-VERIFY.json'}
    files=sorted(p for p in OUT.rglob('*') if p.is_file() and p.name not in excluded)
    if len(sys.argv)>1 and sys.argv[1]=='create':
        records=[{'path':p.relative_to(OUT).as_posix(),'bytes':p.stat().st_size,'sha256':sha(p)} for p in files]
        (OUT/'SEAL.json').write_text(json.dumps(records,ensure_ascii=False,indent=2)+'\n','utf-8')
    records=json.loads((OUT/'SEAL.json').read_text('utf-8'))
    bad=[r['path'] for r in records if not (OUT/r['path']).is_file() or sha(OUT/r['path'])!=r['sha256']]
    bad+=['unexpected:'+p.relative_to(OUT).as_posix() for p in files if p.relative_to(OUT).as_posix() not in {r['path'] for r in records}]
    old=OUT.parent/'car1-neta-update-coldstart-followup-20261112'
    if sha(old/'SEAL.json')!='0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a':bad.append('original-seal')
    result={'files':len(records),'sealSha256':sha(OUT/'SEAL.json'),'failures':bad,
            'verifiedAt':datetime.now(timezone(timedelta(hours=8))).isoformat()}
    (OUT/'SEAL-VERIFY.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n','utf-8')
    print(json.dumps(result));assert not bad
if __name__=='__main__':main()
