"""Static source/method projection audit only. Does not execute media code or create events."""
from pathlib import Path
import ast,difflib,hashlib,json,re,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
sys.path.insert(0,str(R/"scripts"))
from snapshot_log_methods import parse_methods
from release_contract import outside_methods,method_delta
sha=lambda data:hashlib.sha256(data).hexdigest()
baseline=json.loads((P/"BASELINE.json").read_bytes())
for item in baseline["files"]:
    assert sha((R/item["path"]).read_bytes())==item["sha256"],item["path"]
tree=ast.parse((P/"edit_candidate.py").read_text(encoding="utf-8"))
java=[];patch=[];inverses=[]
for call in tree.body:
    if not isinstance(call,ast.Expr) or not isinstance(call.value,ast.Call) or not isinstance(call.value.func,ast.Name) or call.value.func.id!="edit":continue
    name=ast.literal_eval(call.value.args[0]);changes=ast.literal_eval(call.value.args[1])
    rel="target/java/com/hozonauto/netahome/dockcard/media/sources/"+name
    before=(P/"before"/rel).read_text(encoding="utf-8");after=(P/"candidate"/rel).read_text(encoding="utf-8")
    projected=after
    for old,new in reversed(changes):
        assert projected.count(new)==1,(name,new)
        projected=projected.replace(new,old)
    assert projected==before,"Non-diagnostic source drift: "+name
    java.append({"path":rel,"beforeSha256":sha((P/"before"/rel).read_bytes()),"afterSha256":sha((P/"candidate"/rel).read_bytes()),"diagnosticProjectionEqualsBaseline":True})
    inverses.append({"path":rel,"edits":[{"before":a,"after":b} for a,b in changes]})
    patch.extend(difflib.unified_diff(before.splitlines(True),after.splitlines(True),fromfile="a/"+rel,tofile="b/"+rel))
hosts=[]
for rel in baseline["hostFiles"]:
    old=(P/"before"/rel).read_bytes();new=(P/"candidate"/rel).read_bytes()
    normalized=re.sub(r"\n    # D1_BEGIN .*?    # D1_END [^\n]+\n","",new.decode("utf-8"),flags=re.S)
    if rel.endswith("$2.smali"):
        normalized=normalized.replace("onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V\n    .locals 2","onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V\n    .locals 1")
    assert normalized==old.decode("utf-8").replace("\r\n","\n"),"Host original instructions changed"
    assert outside_methods(old)==outside_methods(new),"Host fields/annotations changed"
    owner,om=parse_methods(old);_,nm=parse_methods(new)
    changed_signatures=[sig for sig in sorted(om.keys()|nm.keys()) if om.get(sig,{}).get("text","").replace("\r\n","\n")!=nm.get(sig,{}).get("text","").replace("\r\n","\n")]
    changes=[row for row in method_delta(old,new) if row["signature"] in changed_signatures]
    for i,change in enumerate(changes):
        sig=change["signature"];out=P/"host-methods"/Path(rel).stem/str(i)
        out.mkdir(parents=True,exist_ok=True)
        (out/"before.smali").write_text(om[sig]["text"],encoding="utf-8")
        (out/"after.smali").write_text(nm[sig]["text"],encoding="utf-8")
        change["beforeMethodFile"]=(out/"before.smali").relative_to(P).as_posix()
        change["afterMethodFile"]=(out/"after.smali").relative_to(P).as_posix()
    hosts.append({"path":rel,"owner":owner,"beforeSha256":sha(old),"afterSha256":sha(new),"methods":changes,"outsideMethodsUnchanged":True,"diagnosticProjectionEqualsBaseline":True})
    patch.extend(difflib.unified_diff(old.decode("utf-8").replace("\r\n","\n").splitlines(True),new.decode("utf-8").replace("\r\n","\n").splitlines(True),fromfile="a/"+rel,tofile="b/"+rel))
for file in (P/"candidate/target/java").rglob("*.java"):
    rel=file.relative_to(P/"candidate").as_posix()
    if any(row["path"]==rel for row in java):continue
    original=P/"before"/rel
    if original.exists():assert file.read_bytes()==original.read_bytes(),"Unrelated source drift"
    else:
        assert file.name=="RouteChainDiagnostics.java"
        patch.extend(difflib.unified_diff([],file.read_text(encoding="utf-8").splitlines(True),fromfile="/dev/null",tofile="b/"+rel))
(P/"candidate.patch").write_text("".join(patch),encoding="utf-8",newline="\n")
(P/"SOURCE-EDITS.json").write_text(json.dumps(inverses,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
(P/"STATIC-REVIEW.json").write_text(json.dumps({"schema":"D1-static-projection-v1","allPinnedProductionInputsUnchanged":True,"java":java,"hosts":hosts,"boundary":"Exact original source/instructions after removing diagnostic-only blocks and observational local capture; not ART/runtime proof. No media code executed."},ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
print(json.dumps({"javaChanged":len(java),"javaAdded":1,"hostMethodsChanged":sum(len(i["methods"])for i in hosts),"productionPinsUnchanged":True,"sourceAndHostProjectionsEqual":True}))
