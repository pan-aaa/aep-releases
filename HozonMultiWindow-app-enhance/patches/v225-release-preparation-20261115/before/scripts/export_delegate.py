"""Export fixed music_delegate v1 rows from existing local F10 logs; no device or media content."""
import argparse,json,re,sys
from pathlib import Path
from f10_contract import envelope,export_bounded,serialize

FIELDS=('v pid seq mono_ms selection connection desktop card observation origin result '
        'metadata_changed playback_changed confirmation count suppressed dropped').split()
RESULTS={0:'unchanged',1:'refreshed',2:'waiting_connection',3:'unknown',4:'missing',
         5:'replaced',6:'ambiguous',7:'identity_rejected',8:'public_permission_rejected',9:'stale'}
PAIR=re.compile(r'([a-z_]+)=(-?\d+)(?=\s|$)')
def parse_line(line):
    parsed=envelope(line,'music_delegate')
    if parsed is None:return None
    payload,timestamp,recovery=parsed;pairs=PAIR.findall(payload)
    if PAIR.sub('',payload).strip():raise ValueError('non_numeric_or_trailing')
    if len(pairs)!=len(FIELDS) or len({k for k,v in pairs})!=len(FIELDS) or {k for k,v in pairs}!=set(FIELDS):
        raise ValueError('field_set_or_duplicate')
    row={key:int(value) for key,value in pairs}
    if any(value!=str(row[key]) for key,value in pairs):raise ValueError('integer_not_canonical')
    if any(value<0 or value>=(1<<63) for value in row.values()):raise ValueError('integer_range')
    if row['v']!=1 or row['result'] not in RESULTS:raise ValueError('version_or_result')
    if any(row[k]<=0 for k in ('pid','seq','desktop','count')):raise ValueError('positive_domain')
    if row['origin']>3 or row['confirmation']>2 or row['metadata_changed']>1 or row['playback_changed']>1:
        raise ValueError('enum_domain')
    if row['result'] in (4,5,6):
        if row['confirmation'] not in (1,2):raise ValueError('loss_confirmation_missing')
    elif row['confirmation']!=0:raise ValueError('unexpected_confirmation')
    if row['result']!=1 and (row['metadata_changed'] or row['playback_changed']):raise ValueError('unexpected_change')
    if row['result']==1 and not(row['metadata_changed'] or row['playback_changed']):raise ValueError('missing_change')
    row['result_name']=RESULTS[row['result']];row['f10_timestamp']=timestamp;row['f10_recovery']=recovery
    return row
def export(paths):
    result=export_bounded(paths,'music_delegate',parse_line,'music-delegate-export-v1')
    result['result_counts']={name:sum(row['result']==code for row in result['rows']) for code,name in RESULTS.items()}
    result['evidence']='Only supplied real log rows; sequence gaps/suppressed/shared queue dropped remain visible.'
    return result
def main():
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('inputs',nargs='+')
    parser.add_argument('--output',required=True);args=parser.parse_args()
    destination=Path(args.output)
    if destination.exists():parser.error('Output must not already exist')
    result=export(args.inputs)
    with destination.open('xb') as target:target.write(serialize(result))
    print(json.dumps({'output':str(destination),'rows':len(result['rows']),
        'rejected':result['stats']['rejected_rows'],'partial':result['input_partial']}))
    return 2 if result['stats']['rejected_rows'] or result['input_partial'] else 0
if __name__=='__main__':sys.exit(main())
