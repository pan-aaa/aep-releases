from pathlib import Path
import hashlib, json, shutil

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
OUT = Path(__file__).resolve().parent
PROJECT = OUT / 'candidate/project'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    assert not PROJECT.exists(), 'Never overwrite frozen candidate input'
    cfg = json.loads((ROOT/'metadata/feature-generation.json').read_text('utf-8'))
    paths = set((ROOT/'target/java').rglob('*.java'))
    paths.update((ROOT/'scripts').glob('*.py'))
    paths.update(ROOT/p for p in ['metadata/feature-generation.json','metadata/local-tools.json',
        '.tools/app-enhance/scripts/RuntimeDex.java','.tools/apktool/apktool-2.12.1.jar'])
    for item in cfg['compileOnlyStubs']:
        paths.update([ROOT/item['path'], ROOT/item['hostPath']])
    paths.update(ROOT/item['path'] for item in cfg['preservedHostClasses'])
    for prefix in cfg['packagePrefixes']:
        paths.update((ROOT/'target/decoded/smali_classes3'/prefix).rglob('*.smali'))
    before = {p:sha(p) for p in sorted(paths)}
    assert len([p for p in paths if p.is_relative_to(ROOT/'target/java') and p.name not in ['RoadTestLog.java','SrLogStore.java']]) == 44
    owner = ROOT/'target/java/com/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner.java'
    assert before[owner] == '564d6953795821a748ef5ba74bb06d5b2fccaa729bc6502ffea47f1461734f82', 'Owner r3前像已变化'
    records=[]
    for p,digest in before.items():
        rel=p.relative_to(ROOT)
        dst=PROJECT/rel
        dst.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(p,dst)
        assert sha(dst)==digest
        records.append({'path':rel.as_posix(),'bytes':p.stat().st_size,'sha256':digest})
    assert all(sha(p)==digest for p,digest in before.items()), 'Production changed during freeze'
    (PROJECT/'.work').mkdir()
    source=OUT/'baseline/target/java'
    shutil.copytree(PROJECT/'target/java',source)
    (OUT/'baseline/INPUTS.json').write_text(json.dumps(records,ensure_ascii=False,indent=2)+'\n','utf-8')
    for rel in ['package-uids.txt']:
        p=ROOT/'.work/car1-coldstart-2203-20261112'/rel
        if p.exists():
            dest=OUT/'inputs/car1'/rel
            dest.parent.mkdir(parents=True,exist_ok=True)
            if dest.exists(): assert sha(p)==sha(dest)
            else: shutil.copyfile(p,dest)
    print(json.dumps({'project':str(PROJECT),'frozenFiles':len(records),'featureSources':44,'ownerSha256':before[owner]}))
if __name__=='__main__': main()
