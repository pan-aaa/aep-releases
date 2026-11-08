"""Audit completed resource link without rerunning compilation or changing its failed expectation report."""
from pathlib import Path
import hashlib,json,sys,zipfile
HERE=Path(__file__).resolve().parent;PROJECT=HERE.parents[1]
sys.path.insert(0,str(PROJECT/'scripts'))
from release_contract import require,sha
work=PROJECT/'.work/resource-link-c280kwwv'
prior=json.loads((work/'report.json').read_text(encoding='utf-8'))
require(len(prior['commands'])==2 and all(c['exitCode']==0 for c in prior['commands']),'Resource compiler did not succeed')
require(all(sha(Path(p))==digest for p,digest in prior['inputs'].items()),'Resource input drift')
previous=PROJECT/'out/multiwindow-05.33.33-20261107-132746239.apk'
changes=[];artifacts={p.relative_to(work/'linked').as_posix():sha(p) for p in (work/'linked').rglob('*') if p.is_file()}
with zipfile.ZipFile(previous) as archive:
    names={n for n in archive.namelist() if n.startswith('res/') and not n.endswith('/')}|{'AndroidManifest.xml','resources.arsc'}
    require(names==artifacts.keys(),'Resource link entry inventory differs')
    for name in sorted(names):
        before=hashlib.sha256(archive.read(name)).hexdigest();after=artifacts[name]
        if before!=after:changes.append({'path':name,'beforeSha256':before,'afterSha256':after})
require({i['path'] for i in changes}=={'res/layout/dock_card_item_media.xml','res/layout/dock_card_media_cover_or_lyric.xml'},'Unexpected compiled resource differences')
report={'status':'passed','compilerReport':str(work/'report.json'),'compilerReportSha256':sha(work/'report.json'),
        'commands':prior['commands'],'inputsUnchanged':True,'resourceEntries':len(artifacts),'linkedArtifacts':artifacts,
        'allowedArchiveChanges':changes,'resourceTableAndManifestUnchanged':True,'fullApkBuilt':False,
        'correction':'The first audit incorrectly required resources.arsc to change. Named IDs and values are unchanged; exact two-layout differences are now required and every other resource entry is byte-equal.'}
path=HERE/'resource-link-audit.json';path.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
(HERE/'resource-verification.json').write_text(json.dumps({'status':'passed','report':str(path),'sha256':sha(path)},indent=2)+'\n',encoding='utf-8')
print(json.dumps({'status':'passed','resourceEntries':len(artifacts),'changes':changes},ensure_ascii=False))
