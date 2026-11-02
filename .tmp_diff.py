from pathlib import Path
A=set(Path('.ep32.paths.txt').read_text().splitlines()); B=set(Path('.ep40.paths.txt').read_text().splitlines())
for name,S in [('EP32-only',A-B),('EP40-only',B-A)]:
 print('\n'+name, len(S))
 for x in sorted(S):
  if any(k in x.lower() for k in ['sr','music','dock','card','nnp','nav','route','split','window','launcher','input','gesture','anim','theme','error','fallback','persist','map','home','phone','call','voice','touch','adas','media']): print(x)
