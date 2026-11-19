from pathlib import Path
import hashlib, json, shutil

P=Path(__file__).resolve().parent
R=P.parents[2]
U=R/'.work/upstream-neta-music-20261119/source'
HEAD='4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
tree=json.loads((P/'upstream-tree-api.json').read_bytes())
blobs={x['path']:x['sha'] for x in tree['tree'] if x['type']=='blob'}
root_manifest=R/'patches/neta-upstream-contract-audit-20261119/root/UPSTREAM-SNAPSHOT.json'
snapshot=json.loads(root_manifest.read_bytes())
assert snapshot['commit']==HEAD and tree['sha']==HEAD and tree['truncated'] is False
assert set(snapshot['files'])==set(blobs)
for path,row in snapshot['files'].items():
    raw=(U/path).read_bytes()
    blob=hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()
    assert sha(U/path)==row['sha256'] and row['gitBlobSha1']==blob==blobs[path],path
extra=['app/src/main/java/io/neta/music/data/local/LocalLibrary.kt',
       'app/src/main/java/io/neta/music/data/Models.kt',
       'app/src/main/java/io/neta/music/data/native/NativeHttp.kt']
for path in extra:
    dst=P/'evidence'/path
    assert not dst.exists()
    dst.parent.mkdir(parents=True,exist_ok=True)
    shutil.copyfile(U/path,dst)
evidence=[]
for path in sorted((P/'evidence').rglob('*')):
    if not path.is_file():continue
    rel=path.relative_to(P/'evidence').as_posix()
    assert sha(path)==sha(U/rel)
    evidence.append(dict(path=rel,localPath=path.relative_to(P).as_posix(),bytes=path.stat().st_size,
                         sha256=sha(path),gitBlobSha1=blobs[rel],permalink=f'https://github.com/neta-is-ok/neta-car-music/blob/{HEAD}/{rel}'))
production=[]
for rel in ['target/java/com/hozonauto/netahome/dockcard/media/NetaSessionLyrics.java',
            'target/java/com/hozonauto/netahome/dockcard/media/ExternalLyrics.java',
            'target/java/com/hozonauto/netahome/dockcard/media/LyricDocument.java',
            'target/java/com/hozonauto/netahome/dockcard/media/sources/BrowserSession.java']:
    production.append(dict(path=rel,sha256=sha(R/rel),bytes=(R/rel).stat().st_size))
out=dict(repository='https://github.com/neta-is-ok/neta-car-music',head=HEAD,
         commitDateUtc='2026-11-19T14:23:31Z',commitDateBeijing='2026-11-19T22:23:31+08:00',
         rootSnapshot=dict(path=root_manifest.relative_to(R).as_posix(),sha256=sha(root_manifest),files=len(blobs),
                           archiveSha256=snapshot['archiveSha256'],allFileGitBlobsMatchOfficialTree=True,allFileSha256MatchSnapshot=True),
         officialHeadApiSha256=sha(P/'upstream-head-api.json'),officialTreeApiSha256=sha(P/'upstream-tree-api.json'),
         evidence=evidence,productionReadInputs=production,productionWrites=False,upstreamExecuted=False,
         buildRun=False,unitTestsRun=False,deviceOperations=0)
(P/'INPUTS.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(head=HEAD,verifiedFiles=len(blobs),evidenceFiles=len(evidence),inputsSha256=sha(P/'INPUTS.json'))))
