"""Source-only upper bound; no application code or events executed."""
from pathlib import Path
import json,re
P=Path(__file__).resolve().parent
s=(P/'candidate/target/java/com/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics.java').read_text()
expr=s.split('FollowDiagnostics.chainWrite(0,c.seq,"music_chain",',1)[1].split(');',1)[0]
literals=re.findall(r'"(?:[^"\\]|\\.)*"',expr)
literal_count=sum(len(json.loads(t)) for t in literals)+len(' queue_drop=')
fields=re.findall(r'\bc\.([A-Za-z]+)\b',re.sub(r'"(?:[^"\\]|\\.)*"','',expr))
longs={'seq','at','selection','connection','endSelection','endConnection','explicit','card','desktop','snapshotSeq','snapshotParent','registration','gapAt'}
bounds={f:20 if f in longs else 11 for f in fields}
bounds['mask']=5
# SourceRuntime/fixed host codes and diagnostic sentinel -1; no opaque id narrowing.
for f in ['origin','latest','catalog','joined','root','follower','registrationState','reused','censored','gap','workerEarly']:bounds[f]=2
bounds['terminal']=4 # event<=13 and reason<=127
stages=17+39+26+65+12 # 13 event slots, reason<=127, dt -1 or <=10000
total=literal_count+sum(bounds[f] for f in fields)+20+20+stages # now, queue_drop
result=dict(schema='D1-r3-static-row-budget',literalCharacters=literal_count,fields=bounds,
            fieldOccurrences=fields,nowWidth=20,queueDropWidth=20,stagesWidth=stages,maxCharacters=total,
            limit=1024,boundary='Source type/range arithmetic, not synthetic application execution.')
(P/'ROW-BUDGET.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result))
assert total<=1024,total
