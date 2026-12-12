from pathlib import Path
import re,json
P=Path(__file__).resolve().parent
s=(P/'candidate/target/java/com/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics.java').read_text()
rows={}
for category in ['meta','projection','registration','health']:
    tag='music_chain_'+category
    expr=s.split('"'+tag+'",',1)[1].split(');',1)[0]
    lit=sum(len(json.loads(t)) for t in re.findall(r'"(?:[^"\\]|\\.)*"',expr))+len(' queue_drop=')
    # These are conservative primitive widths from the code; no application samples generated.
    if category=='health':
        fields=20+16*20+11+20 # now, 16 long values, one original int reason, queue_drop
        loss=4*(20+1+1+1+1)+3 # seq:kind:cause
        opens=4*(20+1+2+1+3+1+20+1+1)+3 # seq:event:reason:age:gap
        total=lit+fields+loss+opens
    elif category=='meta':total=lit+20*3+11*4 # seq, now, queue + source/play/gate/replay
    elif category=='projection':total=lit+20*6+11*3 # seq/now/selection/connection/queue + conservative spare; source/reason/selected
    else:total=lit+20*3+11*4 # now, observed, queue + binder/callback/state/reused
    rows[category]=dict(literalCharacters=lit,maxCharacters=total)
    assert total<=1024,(category,total)
(P/'SIDECAR-BUDGET.json').write_text(json.dumps(rows,indent=2)+'\n')
print(json.dumps(rows))
