"""Export bounded v8 lyric display observations from existing local logs only."""
import argparse
import csv
import json
import re
from pathlib import Path
from strict_owner_export import BASE, NUM, STORE

DETAIL='document_seq view_revision frame_kind frame_cause raw_position_ms projected_position_ms sample_age_ms speed_bucket row_index row_count row_time_ms previous_time_ms next_time_ms row_empty previous_text_index next_text_index transition frame_suppressed frame_seq'.split()
FIELDS=BASE+DETAIL
STAGES='lyric_frame_document lyric_frame_clock lyric_frame_host lyric_frame_submit lyric_frame_draw'.split()
KINDS=['none','lyric','rest','status','prelude']
CAUSES='accepted closed ready no_document index hidden geometry invalid_identity invalid_clock clear submitted drawn preview failed detached window disposed'.split()
STAGE_CAUSES=[{0,1},{2,7,8},{2,3,4,5,6,7,8,12},{3,4,5,6,7,8,9,10,12,13,14,15,16},{11}]
UNKNOWN={'raw_position_ms','projected_position_ms','sample_age_ms','row_index','row_time_ms','previous_time_ms','next_time_ms','previous_text_index','next_text_index'}
FOLLOW='none directory_create lock_path_check lock_path_redirect lock_open lock_acquire lock_contention log_path_check log_prepare log_rotate log_write lock_release lock_close'.split()
F10=r' \[ssLog_recovered failures='+NUM+r' lock_contentions='+NUM+r' last=(?:'+'|'.join(FOLLOW)+r')\]'
ENVELOPE=re.compile(r'[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{3} \| music_diag \| (?P<payload>[A-Za-z0-9_.:= -]+?)(?:'+STORE+r')?(?:'+F10+r')?\r?\n',re.ASCII)

def identifiable(line):
    return ' | music_diag | ' in line and re.search(r'(?:^|\s)v=8(?:\s|$)',line.split(' | music_diag | ',1)[1]) is not None

def parse(line):
    if len(line)>2048 or len(line.encode('utf-8'))>2048 or not line.endswith('\n') or ' [truncated]' in line:return None,'truncated'
    match=ENVELOPE.fullmatch(line)
    if match is None:return None,'invalid'
    row={};parts=match['payload'].split()
    for part in parts:
        if part.count('=')!=1:return None,'invalid'
        key,value=part.split('=',1)
        if key in row or key not in FIELDS:return None,'invalid'
        row[key]=value
    if len(parts)!=len(FIELDS) or set(row)!=set(FIELDS):return None,'invalid'
    if row['v']!='8' or row['stage'] not in STAGES or row['reason']!='observed':return None,'invalid'
    if re.fullmatch(r'[0-9]{1,12}-[0-9]{1,22}',row['process']) is None:return None,'invalid'
    source,pkg=row['source'],row['package']
    if source.startswith('app:'):
        if source!='app:'+pkg or len(pkg)>255 or re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+',pkg) is None:return None,'invalid'
    elif source not in 'unknown oem:bluetooth oem:usb oem:fm oem:mini oem:qq oem:ximalaya oem:vohico oem:netease oem:bilibili oem:yunting'.split() or pkg!='none':return None,'invalid'
    n={}
    for key in FIELDS:
        if key in ['process','source','package','stage','reason']:continue
        value=row[key]
        if re.fullmatch(r'-?(?:0|[1-9][0-9]{0,18})',value) is None:return None,'invalid'
        number=int(value)
        if str(number)!=value or not (-1 if key in UNKNOWN else 0)<=number<(1<<63):return None,'invalid'
        n[key]=number
    if n['count']<=0 or n['frame_seq']<=0 or n['frame_kind']>4 or n['frame_cause'] not in STAGE_CAUSES[STAGES.index(row['stage'])] or n['speed_bucket']>6:return None,'invalid'
    count=n['row_count'];index=n['row_index']
    if count>1024 or index>=count or n['row_empty']>1 or n['transition']>1:return None,'invalid'
    before=n['previous_text_index'];after=n['next_text_index']
    if before>=count or after>=count or before>=0 and before>=index or after>=0 and after<=index:return None,'invalid'
    if index<0 and (n['row_empty']!=0 or before!=-1 or after!=-1 or any(n[key]!=-1 for key in ['row_time_ms','previous_time_ms','next_time_ms'])):return None,'invalid'
    if n['frame_kind']==2 and (index<0 or n['row_empty']!=1 or n['row_time_ms']<0):return None,'invalid'
    if row['stage']=='lyric_frame_document' and (n['frame_kind']!=0 or index!=-1):return None,'invalid'
    if row['stage']=='lyric_frame_draw' and n['frame_kind']==0:return None,'invalid'
    return row,'accepted'

def export(logs,out):
    out=Path(out);out.mkdir(parents=True,exist_ok=True)
    rows=[];seen=set();files=0
    stats=dict(records=0,invalid=0,truncated=0,over_row_budget=0,input_bytes=0,input_errors=[],duplicate_files=0,skipped_files=0,observed_store_budget_dropped_max=0)
    for given in map(Path,logs):
        paths=sorted(set(given.glob('mutwindown-*.log'))|set(given.glob('lyric-events-*.log'))) if given.is_dir() else [given]
        for path in paths:
            try:
                resolved=path.resolve(strict=True)
                if resolved in seen:stats['duplicate_files']+=1;continue
                seen.add(resolved);files+=1;size=path.stat().st_size
                if not path.is_file():raise OSError('not_a_file')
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
                        budget=re.search(r' budget_dropped=('+NUM+r')\]',line)
                        if budget:stats['observed_store_budget_dropped_max']=max(stats['observed_store_budget_dropped_max'],int(budget[1]))
            except OSError:stats['input_errors'].append(str(path))
    with (out/'lyric_frames.csv').open('x',encoding='utf-8-sig',newline='') as stream:
        writer=csv.DictWriter(stream,fieldnames=FIELDS);writer.writeheader();writer.writerows(rows)
    stats.update(records=len(rows),row_limit=8192,stages={s:sum(r['stage']==s for r in rows) for s in STAGES},
        kinds={name:sum(int(r['frame_kind'])==i for r in rows) for i,name in enumerate(KINDS)},
        causes={name:sum(int(r['frame_cause'])==i for r in rows) for i,name in enumerate(CAUSES)},
        observed_frame_suppressed_max=max([int(r['frame_suppressed']) for r in rows],default=0),
        observed_queue_dropped_max=max([int(r['queue_dropped']) for r in rows],default=0),
        limits='Display correlation only. Existing source/request/selection/connection trace plus process-local document/revision; no content, candidate IDs, lyric hash or account. The same document serial does not prove identical upstream responses. Raw/projected position and unknown -1 are observations under existing clock gates. Five stages are samples, not a complete frame chain. Shared per-host 2-per-second budget reserves one slot for draw; document accepted/closed are once per identity under shared writer budgets. Frame suppressed is a host-budget observation, not a global loss total. Shared queue, retention budget, backoff, rotation and partial capture may lose rows. Rest and status draws never confirm an actual current lyric. Static export does not prove pixels, smoothness, real v8 delivery, matching or authority. Input order retained; overlapping captures can duplicate rows.')
    with (out/'lyric_frames_summary.json').open('x',encoding='utf-8',newline='\n') as stream:
        json.dump(stats,stream,ensure_ascii=False,indent=2);stream.write('\n')
    return stats

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('logs',nargs='+',type=Path);parser.add_argument('--out',required=True,type=Path)
    args=parser.parse_args();print(json.dumps(export(args.logs,args.out),ensure_ascii=False))
