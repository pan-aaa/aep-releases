from pathlib import Path as _MigrationPath
REPORT_ROOT = _MigrationPath(__file__).resolve().parent
WORKSPACE_ROOT = REPORT_ROOT.parents[1]
from pathlib import Path
A=set((REPORT_ROOT / '.ep32.paths.txt').read_text().splitlines()); B=set((REPORT_ROOT / '.ep40.paths.txt').read_text().splitlines())
for name,S in [('EP32-only',A-B),('EP40-only',B-A)]:
 print(name,len(S))
 from collections import Counter
 print('ext',Counter(Path(x).suffix for x in S).most_common())
 for key in ['layout\\','anim','drawable','values','assets\\','classes','lib\\','AndroidManifest']:
  z=[x for x in S if key in x]
  print(key,len(z))
 print('selected:')
 for x in sorted(S):
  lx=x.lower()
  if any(k in lx for k in ['dock_card','split','nnp','sr_','music','launcher','input_dialog','common_input','password_input','verifycode_input','fullscreen','window','map_','navigation','route','theme','mmkv','defaultcard','dock_ep','gesture','touch','phone']): print(' ',x)
