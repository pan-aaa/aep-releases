"""Export anonymous bounded v7 Strict Owner observations from existing local logs only."""
import argparse
import csv
import json
import re
from pathlib import Path

BASE='v process source package selection connection flow request wall_ms mono_ms stage reason count queue_dropped io_failures_before lock_contentions_before rotations_before source_overflow'.split()
DETAIL='desktop_epoch card_epoch owner_revision owner_ticket owner_cause owner_route owner_record owner_pending'.split()
FIELDS=BASE+DETAIL
STAGES='strict_owner_begin strict_owner_rejected strict_owner_issued strict_owner_retired strict_owner_boundary'.split()
CAUSES={0:'attach',1:'notifying',2:'revision_exhausted',3:'reentered',4:'runtime_route',5:'runtime_membership',
        6:'ticket',7:'entry',8:'epoch',9:'holder',10:'lease',11:'process_user',12:'host_identity',
        13:'controller_package',14:'app_identity',15:'app_version',16:'permission',17:'token_missing',
        18:'getter_type',19:'getter_result',20:'token_user',21:'system_unavailable',22:'system_bound',
        23:'system_row',24:'system_package',25:'system_missing',26:'final_ticket',27:'final_stamp',
        28:'final_lease',29:'reflection',30:'package_missing',31:'read_failed',32:'linkage',33:'issued',
        34:'revoked',35:'replaced',36:'route_closed',37:'package_retired',38:'package_unrelated',
        39:'member_removed',40:'member_proof',41:'member_preserved',42:'selection',43:'reconnect',
        45:'context',46:'external',47:'stamp',48:'host_missing',49:'subscriber_failed',50:'begin_route',
        51:'runtime_lifecycle',52:'observation_lifecycle',53:'directory'}
REJECTS=set(range(1,33))|{45,46,47,48,50}
RETIRES={34,35,36,37,39,40,42,43,51,52,53}
NUM=r'(?:0|[1-9][0-9]{0,18})'
STORE=r' \[ssLog_recovered store=lyrics failures='+NUM+r' lock_contentions='+NUM+r' rotations='+NUM+r' budget_dropped='+NUM+r'\]'
F10=r' \[ssLog_recovered failures='+NUM+r' lock_contentions='+NUM+r' last=[a-z_]+\]'
ENVELOPE=re.compile(r'[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{3} \| music_diag \| (?P<payload>[A-Za-z0-9_.:= -]+?)(?:'+STORE+r')?(?:'+F10+r')?\r?\n',re.ASCII)

def identifiable(line):
    return ' | music_diag | ' in line and re.search(r'(?:^|\s)v=7(?:\s|$)',line.split(' | music_diag | ',1)[1]) is not None

def parse(line):
    if len(line)>2048 or len(line.encode('utf-8'))>2048 or not line.endswith('\n') or ' [truncated]' in line:return None,'truncated'
    match=ENVELOPE.fullmatch(line)
    if match is None:return None,'invalid'
    parts=match['payload'].split();row={}
    for part in parts:
        if part.count('=')!=1:return None,'invalid'
        key,value=part.split('=',1)
        if key in row or key not in FIELDS:return None,'invalid'
        row[key]=value
    if len(parts)!=len(FIELDS) or set(row)!=set(FIELDS):return None,'invalid'
    if row['v']!='7' or row['source']!='unknown' or row['package']!='none' or row['stage'] not in STAGES:return None,'invalid'
    if re.fullmatch(r'[0-9]{1,12}-[0-9]{1,22}',row['process']) is None:return None,'invalid'
    numeric=[key for key in FIELDS if key not in ['process','source','package','stage','reason']]
    numbers={}
    for key in numeric:
        value=row[key]
        if re.fullmatch(NUM,value) is None or int(value)>=(1<<63):return None,'invalid'
        numbers[key]=int(value)
    if numbers['flow']!=0 or numbers['request']!=0 or numbers['count']<=0:return None,'invalid'
    cause=numbers['owner_cause'];stage=row['stage']
    if cause not in CAUSES or numbers['owner_route']>3 or numbers['owner_record']>1 or numbers['owner_pending']>1:return None,'invalid'
    if stage=='strict_owner_begin':
        if cause!=0 or row['reason']!='observed':return None,'invalid'
    elif stage=='strict_owner_rejected':
        if cause not in REJECTS or row['reason']!='refused':return None,'invalid'
    elif stage=='strict_owner_issued':
        if cause!=33 or row['reason']!='ok' or numbers['owner_record']!=1 or numbers['owner_pending']!=0:return None,'invalid'
        if numbers['owner_revision']!=numbers['owner_ticket'] or numbers['owner_ticket']<=0 or numbers['owner_route'] not in [1,2]:return None,'invalid'
        if any(numbers[key]<=0 for key in ['selection','connection','desktop_epoch','card_epoch']):return None,'invalid'
    elif stage=='strict_owner_retired':
        if cause not in RETIRES or row['reason']!='stale' or numbers['owner_record']!=0 or numbers['owner_pending']!=0:return None,'invalid'
    elif cause not in [38,41,49] or row['reason']!=('failed' if cause==49 else 'observed'):return None,'invalid'
    return row,'accepted'

def export(logs,out):
    out=Path(out);out.mkdir(parents=True,exist_ok=True)
    rows=[];seen=set();stats=dict(records=0,invalid=0,truncated=0,over_row_budget=0,input_bytes=0,input_errors=[],duplicate_files=0,skipped_files=0)
    files=0
    for given in map(Path,logs):
        # Include both normal public rolling logs and the owned event retention lane.
        paths=sorted(set(given.glob('mutwindown-*.log'))|set(given.glob('lyric-events-*.log'))) if given.is_dir() else [given]
        for path in paths:
            try:
                resolved=path.resolve(strict=True)
                if resolved in seen:stats['duplicate_files']+=1;continue
                seen.add(resolved);files+=1
                size=path.stat().st_size
                if files>32 or stats['input_bytes']+size>40000000:stats['skipped_files']+=1;continue
                stats['input_bytes']+=size
                with path.open(encoding='utf-8',errors='replace') as stream:
                    while True:
                        line=stream.readline(65537)
                        if not line:break
                        relevant=identifiable(line)
                        if len(line)>65536 or not line.endswith('\n'):
                            if relevant:stats['truncated']+=1
                            while line and not line.endswith('\n'):line=stream.readline(65537)
                            continue
                        if not relevant:continue
                        row,kind=parse(line)
                        if row is None:stats[kind]+=1;continue
                        if len(rows)>=8192:stats['over_row_budget']+=1;continue
                        rows.append(row)
            except OSError:stats['input_errors'].append(str(path))
    with (out/'strict_owner.csv').open('x',encoding='utf-8-sig',newline='') as stream:
        writer=csv.DictWriter(stream,fieldnames=FIELDS);writer.writeheader();writer.writerows(rows)
    stats.update(records=len(rows),row_limit=8192,stages={stage:sum(row['stage']==stage for row in rows) for stage in STAGES},
                 causes={str(cause):dict(name=name,rows=sum(int(row['owner_cause'])==cause for row in rows)) for cause,name in CAUSES.items()},
                 limits='Local static route authority observations only; no token, UID, package identity, account or lyric content. owner_route 0 unknown, 1 fixed QQ app category, 2 other external app, 3 OEM; not a token or package identifier. Revision and ticket correlate only inside one process; ticket may be stale and is not an authorization. A new issued row is a new immutable record, never proof that an old Selection revived. Issued for other apps does not expose a QQ Selection. Missing rows can result from shared 5-second suppression, shared 60-second retention suppression, queue/budget loss, I/O backoff, rotation, death or partial capture. No runtime positive authority or QQ business authorization is inferred. Input order retained; overlapping captures can duplicate records.')
    with (out/'strict_owner_summary.json').open('x',encoding='utf-8',newline='\n') as stream:
        json.dump(stats,stream,ensure_ascii=False,indent=2);stream.write('\n')
    return stats

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('logs',nargs='+',type=Path);parser.add_argument('--out',required=True,type=Path)
    args=parser.parse_args();print(json.dumps(export(args.logs,args.out),ensure_ascii=False))
