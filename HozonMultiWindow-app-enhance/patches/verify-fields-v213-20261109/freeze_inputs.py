"""Freeze only the independently reviewed two-file V213 verifier repair."""
from pathlib import Path
import hashlib
import json
import sys
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
from release_contract import read_json,sha,require
from reverify_release import inventory,tree_digest,validate
require(not sys.flags.optimize and Path.cwd()==ROOT, 'Wrong execution context')
require(sys.argv[1:] in (['--freeze'],['--check']), 'Use --freeze or --check')
destination=HERE/'FREEZE.json'
audit=ROOT/'.work/release-20261109T114544206'
if sys.argv[1:] == ['--freeze']:
    require(not destination.exists(), 'Preserve repair freeze')
    base=ROOT/'patches/music-ui-next-20261109/FREEZE.json'
    require(sha(base)=='04e20b7c9723b1f80a1dab250cb8eaba1d16362f0a484b1ef8b799ee34981c84', 'Base changed')
    original=read_json(base);current=inventory()
    review_path=HERE/'INDEPENDENT-REVIEW.json';review=read_json(review_path)
    require(review['status']=='passed' and review['inputs']==current, 'Independent repair review missing')
    require(not set(review['artifacts']) & current.keys(), 'Review evidence overlaps production')
    for path,expected in review['artifacts'].items():require(sha(ROOT/path)==expected,'Review evidence changed')
    allowed={'scripts/verify_release.py','scripts/reverify_release.py'}
    changed={p for p in original['inputs'].keys()|current.keys() if original['inputs'].get(p)!=current.get(p)}
    require(changed==allowed,'Repair scope differs')
    actual=read_json(HERE/'ACTUAL-CLASS-CHECK.json')
    require(actual['status']=='passed' and not actual['failed'] and actual['verifierSha256']==current['scripts/verify_release.py'], 'Actual class check changed')
    evidence={p.relative_to(ROOT).as_posix():sha(p) for p in HERE.rglob('*') if p.is_file()}
    failure=ROOT/'patches/music-ui-next-20261109-build/SHA256.json'
    evidence[failure.relative_to(ROOT).as_posix()]=sha(failure)
    for path,expected in read_json(failure).items():
        # The builder seal is an explicit path/hash map.
        target=failure.parent/path
        require(sha(target)==expected,'Failure evidence changed: '+path)
        evidence[target.relative_to(ROOT).as_posix()]=expected
    receipt={'schemaVersion':1,'frozen':True,'scope':'verification-only',
        'baseFreeze':{'path':base.relative_to(ROOT).as_posix(),'sha256':sha(base)},
        'originalAudit':audit.relative_to(ROOT).as_posix(),'originalAuditTree':tree_digest(audit),
        'buildId':'multiwindow-05.33.33-20261109-114613430',
        'changes':{p:{'beforeSha256':original['inputs'][p],'afterSha256':current[p]} for p in sorted(allowed)},
        'inputs':current,'inputSetSha256':hashlib.sha256(json.dumps(current,sort_keys=True,separators=(',',':')).encode()).hexdigest(),
        'independentReview':{'path':review_path.relative_to(ROOT).as_posix(),'sha256':sha(review_path)},
        'evidence':evidence,'artifacts':read_json(audit/'build-result.json')['artifacts'],
        'rule':'Same four unchanged artifacts, original audit preserved, no application change or new build.'}
    destination.write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
validate(audit,destination,'metadata/release-plan.json')
print(json.dumps({'status':'passed','freeze':destination.relative_to(ROOT).as_posix(),'sha256':sha(destination)}))
