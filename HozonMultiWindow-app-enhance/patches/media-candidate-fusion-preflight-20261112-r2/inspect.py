"""Read sealed candidate method preimages; no production or candidate writes."""
from pathlib import Path
import hashlib,json,re,difflib
P=Path(__file__).resolve().parent
R=P.parent.parent
O=R/'patches/selected-observation-lifecycle-candidate-20261112-r2'
N=R/'patches/neta-mode-favorite-adaptation-20261112'
def sha(b):return hashlib.sha256(b).hexdigest()
assert sha((O/'SEAL.json').read_bytes())=='2333f1bccc19f973d3344e753a780d5bbbdeb16266ef87bb2011fe497040a8c7'
assert sha((N/'SEAL.json').read_bytes())=='4f8816fbc133f02c92bf39f8d4ec02612d81c1bf47f3178931c52c49385c87e8'
# Read the already sealed pure method scanner without running its packaging main.
source=(N/'make_method_patches.py').read_text(encoding='utf-8')
start=source.index('def method(');end=source.index('\nexisting=',start)
scope={'re':re};exec(source[start:end],scope);method=scope['method']
m=json.loads((N/'integration-r2/METHOD-PATCHES.json').read_bytes())
rows=[]
for a in m['actions']:
    p=O/'candidate/project'/a['path']
    # SourceCard is unchanged by observation candidate, still present in that closure.
    current=p.read_bytes().decode('utf-8')
    kind=a['kind']
    row={'path':a['path'],'kind':kind,'header':a.get('header',a.get('anchor'))}
    if kind=='replace-method':
        old=(N/'integration-r2'/a['before']).read_bytes()
        new=(N/'integration-r2'/a['after']).read_bytes()
        assert sha(old)==a['beforeSha256'] and sha(new)==a['afterSha256']
        actual=method(current,a['header']).encode('utf-8')
        normalized_equal=actual.replace(b'\r\n',b'\n')==old.replace(b'\r\n',b'\n')
        row.update(observationMethodSha256=sha(actual),netaPreimageSha256=sha(old),
                   exactPreimageMatches=actual==old,lineEndingNormalizedMatches=normalized_equal,
                   requiresThreeWayFusion=not normalized_equal,
                   requiresExactPreimageRebase=actual!=old)
        # Display-only diff normalizes line endings; hashes above retain exact bytes.
        diff=''.join(difflib.unified_diff(old.decode().replace('\r\n','\n').splitlines(True),actual.decode().replace('\r\n','\n').splitlines(True),fromfile='neta-preimage',tofile='observation-candidate'))
        dest=P/('diff-'+Path(a['path']).stem+'-'+str(len(rows))+'.txt')
        dest.write_text(diff,encoding='utf-8',newline='')
        row['diff']=dest.name
    elif kind=='insert-method-after-anchor':
        actual=method(current,a['anchorHeader']).encode('utf-8')
        row.update(anchorMatches=sha(actual)==a['anchorSha256'],newHeaderAbsent=a['header'] not in current)
    elif kind=='insert-field-after-anchor':
        row.update(anchorCount=current.count(a['anchor']),fieldAbsent=a['after'] not in current)
    else:raise AssertionError(kind)
    rows.append(row)
result={'scope':'preimage conflict inventory only; no merge applied or semantic approval',
        'actions':rows,'threeWayMethodCount':sum(r.get('requiresThreeWayFusion',False) for r in rows),
        'exactPreimageRebaseCount':sum(r.get('requiresExactPreimageRebase',False) for r in rows),
        'productionWrites':False,'candidatesModified':False,'independentReviewsPassed':False}
(P/'RESULT.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'actions':len(rows),'threeWayMethodCount':result['threeWayMethodCount'],'productionWrites':False}))
