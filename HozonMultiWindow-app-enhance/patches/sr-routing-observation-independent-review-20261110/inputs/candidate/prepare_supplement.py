"""Pin only the additional callback identity and sink evidence needed for this candidate."""
from pathlib import Path
import json,hashlib,shutil,sys
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent;A=B.parents[1]
rels=['target/java/com/hozonauto/multiwindow/roadtest/RoadTestLog.java']+[
 'target/decoded/smali_classes2/com/hozonauto/multiwindow/'+name+'.smali' for name in [
 '-$$Lambda$MainActivity$10$GAFY3Xj_8m2ETX1xQeS7_92L4B8',
 '-$$Lambda$MainActivity$12$-egD0yZlgzNKaeKt9xDpwzx9i20',
 '-$$Lambda$MainActivity$12$bPezMG0aixCuVnRcOSyLkjwjO54']]
assert not (B/'SUPPLEMENTAL-SOURCE-PINS.json').exists()
pins=[]
for rel in rels:
 src=A/rel;dst=B/'inputs'/rel;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,dst)
 pins.append(dict(source=str(src),snapshot=dst.relative_to(B).as_posix(),bytes=src.stat().st_size,sha256=hashlib.sha256(src.read_bytes()).hexdigest()))
(B/'SUPPLEMENTAL-SOURCE-PINS.json').write_text(json.dumps(pins,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print('pinned',len(pins),'additional sources')
