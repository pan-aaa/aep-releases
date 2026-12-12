from pathlib import Path
import re,json
ROOT=Path(__file__).resolve().parent
rows=[]
pattern=re.compile(r'setRepeatMode|setShuffleModeEnabled|setShuffleMode|onSetRating|onSetRepeatMode|onSetShuffleMode|setRating|isFavorite|toggleFavorite|toggleLike|COMMAND_SET_REPEAT_MODE|COMMAND_SET_SHUFFLE_MODE|favorite|favourite|onConnect|onCustomCommand',re.I)
for p in sorted((ROOT/'.local').glob('zhayou-*-all-dexdump.txt')):
    raw=p.read_text('utf-8',errors='replace')
    for block in re.split(r'(?=^Class #\d+)',raw,flags=re.M):
        m=re.search(r"Class descriptor\s*:\s*'([^']+)'",block)
        if not m:continue
        cls=m[1]
        if cls.startswith(('Landroid','Lkotlin','Lcom/google','Lcom/squareup','Lokhttp','Lretrofit','Lorg/')):continue
        methods=[]
        for chunk in re.split(r'(?=^    #\d+\s+:)',block,flags=re.M):
            n=re.search(r"^      name\s+: '([^']+)'",chunk,re.M)
            t=re.search(r"^      type\s+: '([^']+)'",chunk,re.M)
            if not n or not t:continue
            hits=[(i+1,l) for i,l in enumerate(chunk.splitlines()) if pattern.search(l)]
            if hits:methods.append({'method':n[1]+t[1],'hits':[line.strip().split('|')[-1] for _,line in hits[:12]]})
        if methods:
            rows.append({'dex':p.name,'class':cls,'methods':methods})
            out=ROOT/'zhayou-control-evidence'/(cls[1:-1]+'.txt');out.parent.mkdir(parents=True,exist_ok=True);out.write_text(block,encoding='utf-8')
(ROOT/'ZHAYOU-CONTROL-INDEX.json').write_text(json.dumps(rows,ensure_ascii=False,indent=2),encoding='utf-8')
for row in rows:
    print(row['class'],[(x['method'],len(x['hits'])) for x in row['methods']],flush=True)
actions=7340029
bits={'STOP':1,'PAUSE':2,'PLAY':4,'REWIND':8,'PREVIOUS':16,'NEXT':32,'FAST_FORWARD':64,'SET_RATING':128,'SEEK_TO':256,'PLAY_PAUSE':512,'SET_REPEAT_MODE':262144,'SET_SHUFFLE_MODE':2097152}
print('actions',actions,hex(actions),{k:bool(actions&v) for k,v in bits.items()})
