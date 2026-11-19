from pathlib import Path
import hashlib, json, shutil

P = Path(__file__).resolve().parent
R = P.parents[1]
rel = 'target/java/com/hozonauto/netahome/dockcard/media/sources/SourceCapabilities.java'
baseline = json.loads((P / 'BASELINE.json').read_bytes())
assert rel not in {row['relative'] for row in baseline['targets']}
def pin(path):
    raw = path.read_bytes()
    return dict(path=str(path.resolve()), bytes=len(raw), sha256=hashlib.sha256(raw).hexdigest())
src = R / rel
for name in ('baseline', 'candidate'):
    dst = P / name / rel
    assert not dst.exists()
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(src, dst)
row = dict(relative=rel, **pin(src), captured=pin(P / 'baseline' / rel))
assert any(item['path'] == str(src.resolve()) and item['sha256'] == row['sha256'] for item in baseline['evidence'])
baseline['targets'].append(row)
baseline['fourthFileAuthorization'] = 'root: explicit origin entry sharing facts/lyricGeneration/refresh; no permission/control/routing changes'
(P / 'BASELINE.json').write_text(json.dumps(baseline, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(row))
