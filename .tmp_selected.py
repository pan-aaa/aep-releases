from pathlib import Path
A=set(Path('.ep32.paths.txt').read_text().splitlines()); B=set(Path('.ep40.paths.txt').read_text().splitlines())
for name,S in [('EP32-only',A-B),('EP40-only',B-A)]:
 print(name)
 for x in sorted(S):
  lx=x.lower()
  if any(k in lx for k in ['dock_card','split','nnp','sr_','music','launcher','input_dialog','common_input','password_input','verifycode_input','fullscreen','window','map_','navigation','route','theme','mmkv','defaultcard','dock_ep','gesture','touch','phone']): print(x)
