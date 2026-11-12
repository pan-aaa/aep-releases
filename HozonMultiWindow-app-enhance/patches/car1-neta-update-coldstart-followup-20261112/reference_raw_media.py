"""Keep original screenshots/media dumps in .work; delivery carries only external hash references."""
from pathlib import Path
import hashlib,json
OUT=Path(__file__).resolve().parent
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    manifest=json.loads((OUT/'INPUTS.json').read_text('utf-8'))
    refs=json.loads((OUT/'RAW-MEDIA-REFERENCES.json').read_text('utf-8')) if (OUT/'RAW-MEDIA-REFERENCES.json').exists() else []
    for r in manifest:
        p=OUT/r['snapshot']
        if p.suffix.lower() not in ['.png','.jpg'] and 'media_session' not in p.name and 'media-session' not in p.name: continue
        source=Path(r['source'])
        assert source.is_relative_to(Path('E:/muwindown/HozonMultiWindow-app-enhance/.work'))
        assert sha(source)==r['sha256']
        if p.exists():
            assert p.resolve().is_relative_to(OUT.resolve()) and sha(p)==r['sha256']
            p.unlink() # Only this task's duplicate, never the authoritative .work evidence.
        refs.append({**r,'storage':'external-read-only-reference','snapshot':None})
    manifest=[r for r in manifest if not any(x['source']==r['source'] for x in refs)]
    uid=OUT/'inputs/car1/package-uids.txt'
    if not any(r['snapshot']=='inputs/car1/package-uids.txt' for r in manifest):
        manifest.append({'source':'E:/muwindown/HozonMultiWindow-app-enhance/.work/car1-coldstart-2203-20261112/package-uids.txt',
                        'snapshot':'inputs/car1/package-uids.txt','bytes':uid.stat().st_size,'sha256':sha(uid)})
    (OUT/'INPUTS.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n','utf-8')
    (OUT/'RAW-MEDIA-REFERENCES.json').write_text(json.dumps(refs,ensure_ascii=False,indent=2)+'\n','utf-8')
    print(json.dumps({'externalMediaReferences':len(refs),'originalEvidenceUntouched':True}))
if __name__=='__main__': main()
