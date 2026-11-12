"""Inspect actual retained car1 rows without raw song text or simulated input."""
from pathlib import Path
import csv,datetime,hashlib,json,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
W=R/'.work/car1-bug-followup-root-20261112T2103'
sys.path.insert(0,str(R/'scripts'))
from export_lyric_health import parse_row
def table(rel):
    with (W/rel).open(encoding='utf-8-sig',newline='') as stream:return list(csv.DictReader(stream))
def clock(value):return datetime.datetime.fromtimestamp(int(value)/1000,datetime.timezone(datetime.timedelta(hours=8))).isoformat()
events=table('events-export/timeline.csv');search=table('events-export/search_diagnostics.csv')
health=table('health-export/lyric_health.csv')
key=lambda row:tuple(row[k] for k in ['process','source','selection','connection','flow','request'])
correlated=[]
for row in events:
    if row['stage']!='request_failed':continue
    matches=[x for x in search if key(x)==key(row)]
    correlated.append(dict(at=clock(row['wall_ms']),identity={k:row[k] for k in ['process','source','selection','connection','flow','request']},reason=row['reason'],searchRows=[{k:x[k] for k in ['returned_bucket','examined','title_pass','valid_pass','artist_pass','duration_pass','match_outcome']} for x in matches]))
rejected=[]
for path in sorted((W/'lyrics').glob('*.log')):
    with path.open(encoding='utf-8',errors='replace',newline='') as stream:
        for line_number,line in enumerate(stream,1):
            if ' | lyric_health | ' not in line or parse_row(line) is not None:continue
            rejected.append(dict(path=path.relative_to(R).as_posix(),line=line_number,bytes=len(line.encode('utf-8')),endsWithNewline=line.endswith('\n'),sha256=hashlib.sha256(line.encode('utf-8')).hexdigest(),envelopeTimestamp=line[:23],truncatedMarker='[truncated]' in line))
from collections import Counter
cutoff=int(datetime.datetime(2026,11,12,18,tzinfo=datetime.timezone(datetime.timedelta(hours=8))).timestamp()*1000)
recent=[x for x in health if int(x['wall_ms'])>=cutoff and x['source']=='app:io.neta.music']
states=Counter(tuple(x[k] for k in ['playback_name','display_name','request_state_name','playback_gate_name']) for x in recent)
raw=(W/'lyrics/lyric-health-0.log').read_bytes();offset=raw.find(b'\x00');end=offset
while end<len(raw) and raw[end]==0:end+=1
report=dict(status='actual-car1-log-analysis',requestFailures=correlated,healthRejected=rejected,
    nulRun=dict(offset=offset,length=end-offset,deviceReadOnlyProbe='od -An -tx1 -j369162 -N16 /storage/emulated/0/Download/zq-log/Mutwindown/lyrics/lyric-health-0.log',deviceProbeResult='16 zero bytes',causeProven=False),
    recentNetaHealth=dict(since='2026-11-12T18:00:00+08:00',records=len(recent),states=[dict(playback=k[0],display=k[1],requestState=k[2],playbackGate=k[3],count=v) for k,v in states.most_common()]),
    limitations=['No raw candidate entries in these old search rows','Two eligible candidates does not prove same lyric or album','Historical capture spans processes and versions; not a current V222 runtime acceptance'])
(P/'CAR1-ANALYSIS.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(report,ensure_ascii=False))
