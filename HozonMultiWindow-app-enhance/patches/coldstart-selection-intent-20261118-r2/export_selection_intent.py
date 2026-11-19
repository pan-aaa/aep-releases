"""Export numeric music_intent rows from supplied local F10 files; no device access."""
import argparse
import json
from pathlib import Path
import re
import sys
from f10_contract import envelope, export_bounded, serialize

FIELDS=('v pid mono_ms event result desired next selected selection connection card '
        'order visible suspended count suppressed dropped').split()
SOURCES={'desired','next','selected'}
RESULTS={0:'projection',1:'no_saved_choice',2:'saved_empty',3:'saved_visible',
         4:'saved_unavailable',5:'saved_identity_unbound',6:'declaration_removed',
         7:'explicit_apply_returned',8:'automatic_apply_returned',9:'commit_rejected',
         10:'passive_unchanged',11:'passive_changed',12:'passive_lease_rejected'}
EVENT_RESULTS={1:{0},2:{1,2,3,4,5,6},3:{7,8,9},4:{10,11,12}}
PAIR=re.compile(r'([a-z_]+)=(-?\d+)(?=\s|$)')

def parse_line(line):
    parsed=envelope(line,'music_intent')
    if parsed is None:return None
    payload,timestamp,recovery=parsed
    pairs=PAIR.findall(payload)
    if PAIR.sub('',payload).strip():raise ValueError('non_numeric_or_trailing')
    if len(pairs)!=len(FIELDS) or len({k for k,v in pairs})!=len(FIELDS) or {k for k,v in pairs}!=set(FIELDS):
        raise ValueError('field_set_or_duplicate')
    row={key:int(value) for key,value in pairs}
    if any(value!=str(row[key]) for key,value in pairs):raise ValueError('integer_not_canonical')
    if any(value<-(1<<31) or value>=(1<<31) for key,value in row.items() if key in SOURCES):
        raise ValueError('source_integer_range')
    if any(value<0 or value>=(1<<63) for key,value in row.items() if key not in SOURCES):
        raise ValueError('integer_range')
    if row['v']!=1 or row['result'] not in EVENT_RESULTS.get(row['event'],set()):
        raise ValueError('version_event_result')
    if row['pid']<=0 or row['count']<=0:raise ValueError('positive_domain')
    if row['suspended']>row['order']:raise ValueError('suspended_domain')
    if row['event']==4 and any(row[k] for k in ('order','visible','suspended')):
        raise ValueError('passive_counts_are_unsampled')
    row['result_name']=RESULTS[row['result']]
    row['f10_timestamp']=timestamp
    row['f10_recovery']=recovery
    return row

def export(paths):
    result=export_bounded(paths,'music_intent',parse_line,'music-intent-export-v1')
    result['result_counts']={name:sum(row['result']==code for row in result['rows']) for code,name in RESULTS.items()}
    result['evidence']='Intent/projection observations only; not disk durability, media readiness or playback proof. Suppression, shared queue loss and F10 rotation can omit rows.'
    return result

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('inputs',nargs='+')
    parser.add_argument('--output',required=True)
    args=parser.parse_args()
    destination=Path(args.output)
    if destination.exists():parser.error('Output must not already exist')
    result=export(args.inputs)
    with destination.open('xb') as stream:stream.write(serialize(result))
    print(json.dumps({'output':str(destination),'rows':len(result['rows']),
                     'rejected':result['stats']['rejected_rows'],'partial':result['input_partial']}))
    return 2 if result['stats']['rejected_rows'] or result['input_partial'] else 0

if __name__=='__main__':sys.exit(main())
