from pathlib import Path
import hashlib,json,re
from f10_contract import envelope,LIMITS
OUT=Path(__file__).resolve().parent
SOURCE=OUT.parent.parent/'.work/car1-coldstart-2203-20261112/f10-music-follow.txt'
def main():
    digest=hashlib.sha256();rows=[];total=0;window=[]
    with SOURCE.open('rb') as stream:
        while True:
            raw=stream.readline(LIMITS['line_bytes']+1)
            if not raw:break
            total+=1;assert total<=LIMITS['physical_lines'] and len(raw)<=LIMITS['line_bytes'] and raw.endswith(b'\n')
            digest.update(raw)
            parsed=envelope(raw.decode('utf-8'),'music_follow');assert parsed is not None
            payload,timestamp,recovery=parsed
            values={key:int(value) for key,value in re.findall(r'([a-z_]+)=(-?[0-9]+)',payload)}
            if timestamp>='2026-11-12 22:02:00.000':
                item={'line':total,'timestamp':timestamp,**{k:values[k] for k in
                     ('pid','mono_ms','reason','source','selection','connection','count')}}
                window.append(item)
                if values['reason']==11:rows.append(item)
    assert digest.hexdigest()=='ad89bae18bc46f670e2e6474da08d64479cf052a32733e4e45433245b660de0e'
    assert total==483
    data={'source':str(SOURCE),'sha256':digest.hexdigest(),'physicalRows':total,
          'windowStart':'2026-11-12 22:02:00.000','windowRows':len(window),
          'windowReasonCounts':{str(reason):sum(r['reason']==reason for r in window) for reason in sorted({r['reason'] for r in window})},
          'confirmingRows':rows,'publicBoundRows':sum(r['reason']==12 for r in window),
          'oemBoundRows':sum(r['reason']==13 for r in window),
          'confirmingEpochPairs':sorted({(r['selection'],r['connection']) for r in rows}),
          'tokenFactsAvailable':False,'sourceIdPackageMappingProved':False,
          'followPublicInvokedAfterEachConfirmingProved':False,'noRawMetadataCopied':True}
    path=OUT/'validation/confirming-real-log.json'
    path.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n','utf-8')
    print(json.dumps({k:data[k] for k in ('windowRows','windowReasonCounts','publicBoundRows','oemBoundRows','confirmingEpochPairs')}))
if __name__=='__main__':main()
