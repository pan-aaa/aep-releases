"""Export music_identity v1 from existing F10 files; no device access and no raw message output."""
import argparse, re, sys
from f10_contract import envelope, export_bounded, serialize

FIELDS=('v pid mono_ms kind source desktop observation selection connection expected_uid actual_uid '
        'expected_updated actual_updated expected_installed actual_installed signer count dropped').split()
KINDS={0:'confirming',1:'accepted',2:'unchanged',3:'uid',4:'signer',5:'install_or_rollback',6:'unavailable'}
PAIR=re.compile(r'([a-z_]+)=(-?\d+)(?=\s|$)')

def parse_line(line):
    parsed=envelope(line,'music_identity')
    if parsed is None: return None
    payload,timestamp,recovery=parsed
    pairs=PAIR.findall(payload)
    if PAIR.sub('',payload).strip(): raise ValueError('non_numeric_or_trailing_data')
    if len(pairs)!=len(FIELDS) or len({k for k,v in pairs})!=len(pairs) or set(k for k,v in pairs)!=set(FIELDS):
        raise ValueError('field_set_or_duplicate')
    row={k:int(v) for k,v in pairs}
    if any(value!=str(row[key]) for key,value in pairs):raise ValueError('noncanonical_integer')
    if any(v<-(1<<63) or v>=(1<<63) for v in row.values()): raise ValueError('integer_range')
    if row['v']!=1 or row['kind'] not in KINDS: raise ValueError('version_or_kind')
    if row['pid']<=0 or row['source']>=0 or row['count']<1: raise ValueError('identity_domain')
    if any(row[k]<0 for k in ['mono_ms','desktop','observation','selection','connection','dropped']):
        raise ValueError('epoch_domain')
    if any(row[k]<-1 for k in ['expected_uid','actual_uid','expected_updated','actual_updated','expected_installed','actual_installed']):
        raise ValueError('anchor_domain')
    if row['signer'] not in [-1,0,1]: raise ValueError('signer_domain')
    if row['kind'] in [0,1,2]:
        if any(row[k]<0 for k in ['expected_uid','actual_uid','expected_updated','actual_updated','expected_installed','actual_installed']):
            raise ValueError('success_anchor_missing')
        if row['expected_uid']!=row['actual_uid'] or row['expected_installed']!=row['actual_installed'] or row['signer']!=1:
            raise ValueError('success_identity_mismatch')
        if row['kind'] in [0,1] and row['actual_updated']<=row['expected_updated']: raise ValueError('version_not_advanced')
        if row['kind']==2 and row['actual_updated']!=row['expected_updated']: raise ValueError('version_not_unchanged')
    row['kind_name']=KINDS[row['kind']]
    row['f10_timestamp']=timestamp;row['f10_recovery']=recovery
    return row

def export(paths):
    return export_bounded(paths,'music_identity',parse_line,'music-identity-export-v2',KINDS)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('inputs',nargs='+')
    args=parser.parse_args()
    result=export(args.inputs)
    sys.stdout.buffer.write(serialize(result))
    return 2 if result['stats']['rejected_rows'] or result['input_partial'] else 0
if __name__=='__main__': sys.exit(main())
