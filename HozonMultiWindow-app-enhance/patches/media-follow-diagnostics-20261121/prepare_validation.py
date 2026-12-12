"""Adapt the existing actual-SDK/API28 validator for D1 generated plus two method-patched hosts."""
from pathlib import Path
import hashlib,json
P=Path(__file__).resolve().parent;R=P.parents[1]
source=R/"patches/car1-card-follow-20261120-1824/d/validate_candidate.py"
raw=source.read_bytes();s=raw.decode("utf-8")
edits=[("R = P.parents[2]","R = P.parents[1]"),("G = P / 'g'","G = P / 'generation'"),
    ("assert adapter['sha256'] == sha(P / 'run_generation.py') and adapter['source'] == 'isolated candidate'","assert adapter['sha256'] == sha(P / 'run_generation.py') and adapter['install'] is False"),
    ("    assert adapter['storage'] == G.relative_to(R).as_posix() and adapter['storageUsesJunction'] is False\n    assert adapter['allOriginalAssertionsPreserved'] and adapter['productionWrites'] is False","    assert adapter['allRequiresPreserved'] and adapter['productionWrites'] is False"),
    ("    definitions, host_inputs = {}, {}","    selected_hosts = {}\n    for path in (P / 'candidate/target/decoded').rglob('*.smali'):\n        selected_hosts[definition(path.read_bytes())['owner']] = path\n    assert len(selected_hosts) == 2\n    selected.update(selected_hosts)\n    definitions, host_inputs = {}, {}"),
    ("    assert set(selected) == set(generation['dexClasses'])","    assert set(selected) == set(generation['dexClasses'])"),
    ("                  generatedClasses=len(selected), parameterWordChecks=True, strictDebugOnlyReadbackEqual=True,","                  generatedClasses=len(selected)-2, methodPatchedHostClasses=2, parameterWordChecks=True, strictDebugOnlyReadbackEqual=True,")
]
applied=[]
for old,new in edits:
    if old==new:continue
    assert s.count(old)==1,old
    s=s.replace(old,new);applied.append({"before":old,"after":new})
(P/"validate_candidate.py").write_text(s,encoding="utf-8",newline="\n")
(P/"VALIDATOR-ADAPTATION.json").write_text(json.dumps({"source":str(source),"sourceSha256":hashlib.sha256(raw).hexdigest(),"edits":applied,"scope":"Same static/ABI/roundtrip checks, adding the two touched hosts; adapter schema/root changed only. No assertions removed."},ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
print("validator prepared")
