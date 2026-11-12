"""Export music_identity v1 from existing F10 files; no device access and no raw message output."""
from pathlib import Path
import argparse, hashlib, json, re, sys

FIELDS=('v pid mono_ms kind source desktop observation selection connection expected_uid actual_uid '
        'expected_updated actual_updated expected_installed actual_installed signer count dropped').split()
KINDS={0:'confirming',1:'accepted',2:'unchanged',3:'uid',4:'signer',5:'install_or_rollback',6:'unavailable'}
MARKER=re.compile(r'(?<![a-zA-Z0-9_])music_identity(?![a-zA-Z0-9_])')
PAIR=re.compile(r'([a-z_]+)=(-?\d+)(?=\s|$)')

def parse_line(line):
    marker=MARKER.search(line)
    if marker is None: return None
    tail=line[marker.end():]
    start=re.search(r'(?<![a-z_])v=',tail)
    if start is None: raise ValueError('missing_version')
    payload=tail[start.start():].strip()
    pairs=PAIR.findall(payload)
    if PAIR.sub('',payload).strip(): raise ValueError('non_numeric_or_trailing_data')
    if len(pairs)!=len(FIELDS) or len({k for k,v in pairs})!=len(pairs) or set(k for k,v in pairs)!=set(FIELDS):
        raise ValueError('field_set_or_duplicate')
    row={k:int(v) for k,v in pairs}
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
    return row

def export(paths):
    result={'schema':'music-identity-export-v1','inputs':[],'rows':[],'rejected':[]}
    for index,path in enumerate(paths):
        raw=path.read_bytes()
        result['inputs'].append({'index':index,'name':path.name,'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()})
        for line_no,line in enumerate(raw.decode('utf-8-sig',errors='replace').splitlines(),1):
            try: row=parse_line(line)
            except ValueError as error:
                result['rejected'].append({'input':index,'line':line_no,'reason':str(error)})
                continue
            if row is not None: row.update({'input':index,'line':line_no}); result['rows'].append(row)
    result['counts']={name:sum(row['kind']==kind for row in result['rows']) for kind,name in KINDS.items()}
    return result

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('inputs',nargs='+',type=Path)
    args=parser.parse_args()
    result=export(args.inputs)
    print(json.dumps(result,ensure_ascii=False,indent=2))
    return 2 if result['rejected'] else 0
if __name__=='__main__': sys.exit(main())
