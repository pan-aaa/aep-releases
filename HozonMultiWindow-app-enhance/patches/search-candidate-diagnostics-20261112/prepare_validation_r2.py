"""Keep the failed first compile record; shorten the second work path and prepare exporter."""
from pathlib import Path
P=Path(__file__).resolve().parent
R=P.parent.parent
source=(P/'generate_candidate.py').read_text(encoding='utf-8')
before='dir=ROOT / "patches/search-candidate-diagnostics-20261112"'
assert source.count(before)==1
source=source.replace(before,'dir=ROOT / ".work"',1)
with (P/'generate_candidate_r2.py').open('x',encoding='utf-8',newline='\n') as stream:stream.write(source)
source=(R/'scripts/offline_music_export.py').read_text(encoding='utf-8')
edits=[
    ('from neta_control_export import export as export_neta_control','from neta_control_export import export as export_neta_control\nfrom search_candidate_export import export as export_search_candidates, identifiable as candidate_identifiable'),
    ('     if observation_identifiable(line):\n','     if candidate_identifiable(line):continue\n     if observation_identifiable(line):\n'),
    (' export_neta_control(a.logs,a.out)',' export_neta_control(a.logs,a.out)\n export_search_candidates(a.logs,a.out)'),
]
for before,after in edits:
    assert source.count(before)==1,before
    source=source.replace(before,after,1)
with (P/'candidate/scripts/offline_music_export.py').open('x',encoding='utf-8',newline='\n') as stream:stream.write(source)
print('Prepared shorter isolated work directory and candidate exporter. No production writes.')
