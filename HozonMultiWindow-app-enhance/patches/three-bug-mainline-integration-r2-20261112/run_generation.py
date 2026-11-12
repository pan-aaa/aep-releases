"""Run the unchanged unified generator on production with recorded JDK argument files."""
from pathlib import Path
import hashlib,importlib.util,json,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parent.parent
assert not sys.flags.optimize
original=subprocess.run;calls=[];out=P/'GENERATION-LAUNCH.json';assert not out.exists()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save():out.write_text(json.dumps(dict(generatorSha256=sha(R/'scripts/regenerate_features.py'),calls=calls),ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def launch(args,*pos,**kw):
 intended=list(map(str,args));effective=intended;argfile=None
 if Path(intended[0]).name.lower()=='javap.exe':effective=[str(Path(a).relative_to(kw['cwd'])) if a.endswith('.class') and Path(a).is_relative_to(kw['cwd']) else a for a in intended]
 elif Path(intended[0]).name.lower() in ['java.exe','javac.exe']:
  argfile=Path(kw['cwd'])/'logs'/('jdk-arguments-'+str(len(calls)+1)+'.txt')
  argfile.write_text('\n'.join('"'+a.replace('\\','\\\\').replace('"','\\"')+'"' for a in intended[1:])+'\n',encoding='utf-8');effective=[intended[0],'@'+str(argfile)]
 row=dict(intendedArgv=intended,effectiveArgv=effective,argumentFileSha256=sha(argfile) if argfile else None);calls.append(row);save()
 result=original(effective,*pos,**kw);row['exitCode']=result.returncode;save();return result
sys.path.insert(0,str(R/'scripts'));sys.argv=[str(R/'scripts/regenerate_features.py'),'--install'];subprocess.run=launch
spec=importlib.util.spec_from_file_location('three_bug_production_generation',R/'scripts/regenerate_features.py');mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
sys.exit(mod.main())
