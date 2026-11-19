from pathlib import Path
import hashlib,json,shutil
P=Path(__file__).resolve().parent
H=P/'history/pre-global-split-20261120'
assert not H.exists();H.mkdir(parents=True)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
paths=[P/x for x in ['DESIGN.md','REVIEW-NOTES.md','INPUTS.json','prepare_candidate.py','seal_candidate.py','prepare_generation.py']]
paths+=sorted((P/'candidate').rglob('*'))
rows=[]
for src in paths:
    if not src.is_file():continue
    rel=src.relative_to(P);dst=H/rel;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,dst)
    assert sha(src)==sha(dst)
    rows.append(dict(path=rel.as_posix(),sha256=sha(src),bytes=src.stat().st_size))
out=dict(disposition='Preserved implementation-in-progress before spec identified global read-only connection sync regression risk. Not generated, sealed as candidate, installed, or accepted.',
    date='2026-11-20',productionWrites=False,unitTestsRun=False,syntheticEvents=False,files=rows)
(H/'HISTORY-SEAL.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(files=len(rows),historySealSha256=sha(H/'HISTORY-SEAL.json'))))
