"""Apply the reviewed paired layout blocks once, checking every input and named view."""
from pathlib import Path
import hashlib, json, re, sys, xml.etree.ElementTree as ET

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[1]
sys.path.insert(0, str(PROJECT / 'scripts'))
from release_contract import current_inputs, require, sha

SOURCE = PROJECT.parent / 'specs/enhancement-roadmap/parallel-20261107/lyrics-incident-20261108/historical-owner/reference-comparison'
require(Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve(), 'Pinned Python required')
baseline = HERE / 'baseline.json'
require(not baseline.exists(), 'Integration baseline already exists; review before reapplying')
baseline.write_text(json.dumps({'commit': '9bfaae1', 'decoded': current_inputs(),
    'java': {p.relative_to(PROJECT).as_posix(): sha(p) for p in sorted((PROJECT/'target/java').rglob('*.java'))}}, indent=2)+'\n', encoding='utf-8')

specs = [
 ('dock_card_item_media.xml', '95622a44eb21537b8837a6edcd21c0239537c28bf4b3d0aa00aa3c154fbd0959', '33841b026221317649e656c5ae1888c18ff6863e88e0a57864e482e7846d109e'),
 ('dock_card_media_cover_or_lyric.xml', '087aede41ae0cb4e276b0d40598bd63d31f1368f8b3e142465397ee647449f55', 'c9dfcdb3c60bf43860e1656100c2b98543ae9b1999a4abc297bf0cbff87ee7f7'),
]
prepared = []
for name, before_hash, after_hash in specs:
    path = PROJECT/'target/decoded/res/layout'/name
    candidate = SOURCE/'candidate/decoded/res/layout'/name
    require(sha(path)==before_hash and sha(candidate)==after_hash, 'Layout input drift: '+name)
    before, after = path.read_bytes(), candidate.read_bytes()
    def ids(raw):
        return {n.attrib['{http://schemas.android.com/apk/res/android}id']: n.tag for n in ET.fromstring(raw).iter()
                if '{http://schemas.android.com/apk/res/android}id' in n.attrib}
    require(ids(before)==ids(after), 'Named view identity/type changed: '+name)
    if name=='dock_card_item_media.xml':
        pattern=rb'    <RelativeLayout android:id="@id/rl_small_content".*?    </RelativeLayout>'
        left=re.search(pattern,before,re.S); right=re.search(pattern,after,re.S)
        require(left is not None and right is not None, 'Missing compact metadata subtree')
        merged=before.replace(left[0],right[0],1)
        needle=b'android:layout_marginBottom="@dimen/px_10"'
        require(merged.count(needle)==1, 'Ambiguous panel margin')
        merged=merged.replace(needle,b'android:layout_marginBottom="10px"',1)
    else:
        old_line=next(line for line in before.splitlines(keepends=True) if b'android:id="@id/media_cover_view"' in line)
        new_line=next(line for line in after.splitlines(keepends=True) if b'android:id="@id/media_cover_view"' in line)
        require(new_line.replace(b' android:translationY="-20px"',b'')==old_line, 'Unexpected cover attributes')
        merged=before.replace(old_line,new_line,1)
    require(merged==after, 'Changes outside reviewed resource blocks: '+name)
    snapshot=HERE/'before/res/layout'/name; snapshot.parent.mkdir(parents=True,exist_ok=True)
    snapshot.write_bytes(before)
    prepared.append((path,merged,{'path':path.relative_to(PROJECT).as_posix(), 'beforeSha256':before_hash,'afterSha256':after_hash,
                                'candidate':str(candidate),'namedViewsPreserved':len(ids(before))}))
for path,raw,_ in prepared: path.write_bytes(raw)
(HERE/'ui-resources.json').write_text(json.dumps([item for _,_,item in prepared],ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'status':'applied','resources':len(prepared),'baseline':str(baseline)},ensure_ascii=False))
