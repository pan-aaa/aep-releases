from pathlib import Path
import hashlib,json
P=Path(__file__).resolve().parent;R=P.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
i=json.loads((P/'INPUTS.json').read_bytes())
assert all(sha(R/x['path'])==x['sha256'] for k in ['sourceInputs','hostInputs','watchedFiles','baselineReceipts'] for x in i[k])
i['designInputs']=[dict(path=(P/x).relative_to(R).as_posix(),sha256=sha(P/x),bytes=(P/x).stat().st_size) for x in ['DESIGN.md','REVIEW-NOTES.md']]
i['designRevision']='Global read-only connection sync independent of OEM Plan; prior bytes sealed in history/pre-global-split-20261120'
(P/'INPUTS.json').write_text(json.dumps(i,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(inputsSha256=sha(P/'INPUTS.json'))))
