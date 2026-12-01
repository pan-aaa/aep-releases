from pathlib import Path as _MigrationPath
REPORT_ROOT = _MigrationPath(__file__).resolve().parent
WORKSPACE_ROOT = REPORT_ROOT.parents[1]
import zipfile, hashlib, json, os, re
APKS=['HozonMultiWindow.apk','com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk']
INPUT_LOCATIONS={APKS[0]:'HozonMultiWindow-app-enhance/input/original.apk',APKS[1]:'HozonMultiWindow-app-enhance/input/baselines/originals/application-3.08.16/'+APKS[1]}
out={}
for p in APKS:
  with zipfile.ZipFile(WORKSPACE_ROOT / INPUT_LOCATIONS[p]) as z:
    files={i.filename:{'size':i.file_size,'crc':f'{i.CRC:08x}','sha256':hashlib.sha256(z.read(i)).hexdigest()} for i in z.infolist() if not i.is_dir()}
    groups={}
    for n,v in files.items():
      g='other'
      if n.startswith('lib/'): g='lib'
      elif n.startswith('res/'): g='res'
      elif n.startswith('assets/'): g='assets'
      elif n.startswith('META-INF/'): g='meta-inf'
      elif n.startswith('classes') and n.endswith('.dex'): g='dex'
      elif n in ('AndroidManifest.xml','resources.arsc'): g=n
      groups.setdefault(g,[]).append(n)
    strings=[]
    for n in files:
      if n.endswith(('.dex','.so','.arsc')) or n=='AndroidManifest.xml':
        b=z.read(n)
        strings += re.findall(rb'[ -~]{4,}',b)
    text=b'\n'.join(strings).decode('latin1','ignore')
    terms=['ep32','ep36','ep40','ep41','nnp','sr','music','vehicle','model','carlife','multiwindow','hozon','netahome','panoramic']
    hits={t:sorted(set(x[:200] for x in text.lower().splitlines() if t in x.lower()))[:80] for t in terms}
    out[p]={'size':os.path.getsize(WORKSPACE_ROOT / INPUT_LOCATIONS[p]),'entry_count':len(files),'groups':{k:{'count':len(v),'bytes':sum(files[n]['size'] for n in v),'names':sorted(v)} for k,v in groups.items()},'files':files,'term_hits':hits}
with open(REPORT_ROOT / 'apk-static-analysis.json','w',encoding='utf-8') as f: json.dump(out,f,ensure_ascii=False,indent=2)
names=[set(v['files']) for v in out.values()]
diff={'only_ep32':sorted(names[0]-names[1]),'only_ep40':sorted(names[1]-names[0]),'common_changed':sorted(n for n in names[0]&names[1] if out[APKS[0]]['files'][n]['sha256']!=out[APKS[1]]['files'][n]['sha256'])}
with open(REPORT_ROOT / 'apk-static-diff.json','w',encoding='utf-8') as f: json.dump(diff,f,ensure_ascii=False,indent=2)
print(json.dumps({p:{'size':v['size'],'entry_count':v['entry_count'],'groups':{k:{'count':q['count'],'bytes':q['bytes']} for k,q in v['groups'].items()},'term_hits':{k:len(x) for k,x in v['term_hits'].items()}} for p,v in out.items()},ensure_ascii=False,indent=2))
print('diff counts', {k:len(v) for k,v in diff.items()})
