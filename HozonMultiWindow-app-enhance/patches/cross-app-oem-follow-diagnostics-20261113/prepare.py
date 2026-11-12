from pathlib import Path
import hashlib,json,shutil
ROOT=Path('E:/muwindown/HozonMultiWindow-app-enhance')
OUT=Path(__file__).resolve().parent
OLD=ROOT/'patches/car1-neta-update-coldstart-followup-20261112'
PROJECT=OUT/'candidate/project'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def write(p,data):
    p.parent.mkdir(parents=True,exist_ok=True)
    p.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n','utf-8')
def main():
    assert not PROJECT.exists(), 'Never overwrite a fixed input project'
    assert sha(OLD/'SEAL.json')=='0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a'
    deps=json.loads((OLD/'CHANGES.json').read_text('utf-8'))
    cfg=json.loads((ROOT/'metadata/feature-generation.json').read_text('utf-8'))
    paths=set((ROOT/'target/java').rglob('*.java'))
    paths.update((ROOT/'scripts').glob('*.py'))
    paths.update(ROOT/p for p in ['metadata/feature-generation.json','metadata/local-tools.json',
        '.tools/app-enhance/scripts/RuntimeDex.java','.tools/apktool/apktool-2.12.1.jar'])
    for row in cfg['compileOnlyStubs']: paths.update([ROOT/row['path'],ROOT/row['hostPath']])
    paths.update(ROOT/row['path'] for row in cfg['preservedHostClasses'])
    for prefix in cfg['packagePrefixes']:
        paths.update((ROOT/'target/decoded/smali_classes3'/prefix).rglob('*.smali'))
    hashes={p:sha(p) for p in sorted(paths)}
    assert len([p for p in paths if p.is_relative_to(ROOT/'target/java') and p.name not in ['RoadTestLog.java','SrLogStore.java']])==45
    for row in deps: assert hashes[ROOT/row['path']] in [row['beforeSha256'],row['afterSha256']], row['path']
    for p,digest in hashes.items():
        dst=PROJECT/p.relative_to(ROOT); dst.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(p,dst); assert sha(dst)==digest
    assert all(sha(p)==digest for p,digest in hashes.items()), 'Input changed during freeze'
    shutil.copytree(PROJECT/'target/java',OUT/'frozen-production/target/java')
    write(OUT/'frozen-production/INPUTS.json',[{'path':p.relative_to(ROOT).as_posix(),'sha256':d,'bytes':p.stat().st_size} for p,d in hashes.items()])
    dependencies=[]
    for row in deps:
        source=OLD/'candidate/project'/row['path']; assert sha(source)==row['afterSha256']
        dst=PROJECT/row['path']; before=sha(dst)
        shutil.copyfile(source,dst)
        dependencies.append({**row,'frozenProductionSha256':before,'dependencySource':str(source),'alreadyPresent':before==row['afterSha256']})
    shutil.copytree(PROJECT/'target/java',OUT/'baseline/target/java')
    write(OUT/'DEPENDENCIES.json',{'schema':'cross-app-route-dependencies-v1','productionFeatureSources':45,
        'productionGeneratedClasses':197,'oldRecoverySealSha256':sha(OLD/'SEAL.json'),'oldRecoverySealPath':str(OLD/'SEAL.json'),
        'overlay':dependencies,'boundary':'Expected dependency only; old recovery still awaits independent approval. No production writes.'})
    (PROJECT/'.work').mkdir()
    # Same isolated Windows argv adapter as the previously verified candidate. No business source change.
    p=PROJECT/'scripts/regenerate_features.py'; t=p.read_text('utf-8')
    before='        result = subprocess.run(command, cwd=work, env=env, capture_output=True)'
    after='''        executed = [os.path.relpath(arg, work) if os.path.isabs(arg) and Path(arg).is_relative_to(ROOT)
                    else arg for arg in command]
        result = subprocess.run(executed, cwd=work, env=env, capture_output=True)'''
    assert t.count(before)==1
    t=t.replace(before,after).replace('"argv": command, "exitCode": result.returncode','"argv": command, "executedArgv": executed, "exitCode": result.returncode')
    p.write_text(t,'utf-8')
    print(json.dumps({'frozenFiles':len(hashes),'featureSources':45,'dependencyOverlay':len(deps),'project':str(PROJECT)}))
if __name__=='__main__': main()
