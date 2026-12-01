from pathlib import Path as _MigrationPath
REPORT_ROOT = _MigrationPath(__file__).resolve().parent
WORKSPACE_ROOT = REPORT_ROOT.parents[1]
from pathlib import Path
A=set((REPORT_ROOT / '.ep32.paths.txt').read_text().splitlines()); B=set((REPORT_ROOT / '.ep40.paths.txt').read_text().splitlines())
for name,S in [('EP32-only',A-B),('EP40-only',B-A)]:
 print('\n'+name, len(S))
 for x in sorted(S):
  if any(k in x.lower() for k in ['sr','music','dock','card','nnp','nav','route','split','window','launcher','input','gesture','anim','theme','error','fallback','persist','map','home','phone','call','voice','touch','adas','media']): print(x)
