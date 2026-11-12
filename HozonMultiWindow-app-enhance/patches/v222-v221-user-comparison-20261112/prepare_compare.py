from pathlib import Path
import hashlib,json
root=Path(__file__).resolve().parents[2]
prior=root/'patches/v222-v214-user-comparison-20261112/compare_artifacts.py'
source=prior.read_text(encoding='utf-8')
replacements={
 'record exact V214 to V222 archive differences.':'record exact V221 to V222 archive differences.',
 "OLD = 'multiwindow-05.33.33-20261109-143339633'":"OLD = 'multiwindow-05.33.33-20261112-162212652'",
 '392ecfe99be750dc1e96491e10ee8c923bb1ff0f14f473b2fca1525c6f863dc7':'6759773f4dd202cb2d2a3b578b4a6f7220ff3371808162f3e9b660f8e15b4ddd',
 '2d616c924575a4aca084d7bb561846bbf5b53847de50719f9daa71542d472bec':'2a83d01138e01d8eb6d3714539d16849784cac5ff5f54962ddda68f4fd01b539',
 "'baselineRevision': 'V2.0.14'":"'baselineRevision': 'V2.0.21'",
}
for old,new in replacements.items():
 assert source.count(old)==1,old
 source=source.replace(old,new)
output=Path(__file__).parent/'compare_artifacts.py'
with output.open('x',encoding='utf-8',newline='\n') as f:f.write(source)
origin={'source':str(prior.relative_to(root)),'sourceSha256':hashlib.sha256(prior.read_bytes()).hexdigest(),
 'baseline':'V2.0.21','newRevision':'V2.0.22','reason':'User requested consecutive release comparisons on 2026-11-12',
 'status':'prepared-only-awaiting-final-or-separately-reviewed-recovery-receipt',
 'boundary':'Original comparator success receipt requirements retained; no result fabricated for interrupted entry.'}
with (output.parent/'ORIGIN.json').open('x',encoding='utf-8') as f:json.dump(origin,f,ensure_ascii=False,indent=2)
print(json.dumps(origin,ensure_ascii=False))
