"""Run the existing generator with equivalent short argv for Windows; keep every gate."""
from pathlib import Path
import ast, hashlib, json, sys
P=Path(__file__).resolve().parent
R=P.parent.parent
original=R/'scripts/regenerate_features.py'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert Path.cwd()==R and sys.dont_write_bytecode and not sys.flags.optimize
assert sha(original)=='0e342581d339d355054b6d896626c75c0d16b9f590218dd24303fdfd603ae260'
assert json.loads((R/'metadata/release-plan.json').read_text())['reviewed'] is False
raw=original.read_text(encoding='utf-8'); source=raw
for before,after in [
 ('run("javap-features", [toolpaths["javap"], "-p", "-s", *class_files])',
  'run("javap-features", [toolpaths["javap"], "-p", "-s", *(p.relative_to(work) for p in class_files)])'),
 ('"--output", work / "dex", *class_files])',
  '"--output", work / "dex", *(p.relative_to(work) for p in class_files)])'),
 (' + " -XX:-UsePerfData"',
  ' + " -XX:-UsePerfData -Xms16m -Xmx256m -XX:MaxMetaspaceSize=128m -XX:ReservedCodeCacheSize=32m -XX:+UseSerialGC -XX:ActiveProcessorCount=2"')]:
    assert source.count(before)==1; source=source.replace(before,after)
def gates(s):
    return [ast.dump(n,include_attributes=False) for n in ast.walk(ast.parse(s))
            if isinstance(n,ast.Assert) or isinstance(n,ast.Call) and isinstance(n.func,ast.Name) and n.func.id=='require']
assert gates(raw)==gates(source)
adapter={'path':Path(__file__).relative_to(R).as_posix(),'sha256':sha(Path(__file__)),
         'originalSha256':sha(original),'relativeClassArgv':True,'allOriginalAssertionsPreserved':True,
         'storage':'.work','productionWrites':True,'unitTestsRun':False}
marker='    def run(label, command):\n'
assert source.count(marker)==1
source=source.replace(marker,'    report["executionAdapter"] = '+repr(adapter)+'\n'+marker)
sys.argv=[str(original),'--install']; sys.path.insert(0,str(R/'scripts'))
exec(compile(source,str(original),'exec'),{'__file__':str(original),'__name__':'__main__'})
