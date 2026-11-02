import re, pathlib
for label in ['ep32','ep40']:
 p=pathlib.Path('.tmp_'+label)
 out=[]
 for f in p.glob('classes*.dex'):
  b=f.read_bytes()
  out += re.findall(rb'[\x20-\x7e]{4,}',b)
  out += re.findall(rb'(?:[\x20-\x7e]\x00){4,}',b)
 txt='\n'.join(x.decode('utf-16le','ignore') if x.count(b'\0')>len(x)//3 else x.decode('ascii','ignore') for x in out)
 pathlib.Path('.tmp_'+label+'.strings.txt').write_text(txt,encoding='utf-8')
 print(label,len(out),len(txt))
 kws=['music','Music','media','navigation','nnp','NNP','split','window','dock','card','sr','voice','input','layout','home','launcher','theme','persist','mmkv','fallback','error','route','ADAS','speed','animation','pag','touch','gesture','vehicle','bluetooth','phone','call']
 for kw in kws:
  hits=sorted({line for line in txt.splitlines() if kw.lower() in line.lower()})
  print('\n',kw,len(hits), ' | '.join(hits[:8]))
