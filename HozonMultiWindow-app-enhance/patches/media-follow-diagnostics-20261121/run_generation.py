"""Pinned official feature generator, isolated sources/output and no --install. All requires preserved."""
from pathlib import Path
import ast, hashlib, json, sys
P=Path(__file__).resolve().parent
R=P.parents[1]
G=P/"generation"
assert Path.cwd().resolve()==R and R.name=="HozonMultiWindow-app-enhance"
assert sys.dont_write_bytecode and not sys.flags.optimize and sys.argv[1:]==[]
assert Path(sys.executable).resolve()==Path("E:/WorkBuddy/resources/vendor/python/python.exe").resolve()
raw=(R/"scripts/regenerate_features.py").read_bytes()
baseline=json.loads((P/"BASELINE.json").read_bytes())
expected=next(i["sha256"] for i in baseline["files"] if i["path"]=="scripts/regenerate_features.py")
assert hashlib.sha256(raw).hexdigest()==expected
source=raw.decode("utf-8")
edits=[
    ('prefix="feature-generation-", dir=ROOT / ".work"','prefix="f-", dir=ROOT / "'+G.relative_to(R).as_posix()+'"'),
    ('src_root = ROOT / "target/java"','src_root = ROOT / "'+(P/"candidate/target/java").relative_to(R).as_posix()+'"'),
    ('run("javap-features", [toolpaths["javap"], "-p", "-s", *class_files])','run("javap-features", [toolpaths["javap"], "-p", "-s", *(p.relative_to(work) for p in class_files)])'),
    ('"--output", work / "dex", *class_files])','"--output", work / "dex", *(p.relative_to(work) for p in class_files)])'),
    (' + " -XX:-UsePerfData"',' + " -XX:-UsePerfData -Xms16m -Xmx256m -XX:MaxMetaspaceSize=128m -XX:ReservedCodeCacheSize=32m -XX:+UseSerialGC -XX:ActiveProcessorCount=2"'),
]
for before,after in edits:
    assert source.count(before)==1,before
    source=source.replace(before,after)
checks=lambda tree:[ast.dump(n,include_attributes=False) for n in ast.walk(tree) if isinstance(n,ast.Assert) or isinstance(n,ast.Call) and isinstance(n.func,ast.Name) and n.func.id=="require"]
assert checks(ast.parse(raw))==checks(ast.parse(source)),"Original require/assert changed"
adapter={"path":str(Path(__file__).relative_to(R)),"sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),"originalSha256":expected,"allRequiresPreserved":True,"install":False,"productionWrites":False,"onlyAdaptations":["candidate source root","own physical E output","relative class argv for Windows","bounded JVM"]}
marker="    def run(label, command):\n"
assert source.count(marker)==1
source=source.replace(marker,'    report["executionAdapter"] = '+repr(adapter)+"\n"+marker)
sys.path.insert(0,str(R/"scripts"))
sys.argv=[str(R/"scripts/regenerate_features.py")]
exec(compile(source,str(R/"scripts/regenerate_features.py"),"exec"),{"__file__":str(R/"scripts/regenerate_features.py"),"__name__":"__main__"})
