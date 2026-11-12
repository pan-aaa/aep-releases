"""Export numeric v6 candidate observations from retained local logs, without device access."""
import argparse
import csv
import json
import re
from pathlib import Path

BASE='v process source package selection connection flow request wall_ms mono_ms stage reason count queue_dropped io_failures_before lock_contentions_before rotations_before source_overflow'.split()
HEAD='track_duration_ms returned_bucket candidate_count match_outcome'.split()
ROW='id_group title_pass valid_pass artist_pass duration_ms duration_diff_ms album_relation eligible'.split()
DETAIL=HEAD+[f'c{i}_{key}' for i in range(3) for key in ROW]
FIELDS=BASE+DETAIL
NUM=r'(?:0|[1-9][0-9]{0,18})'
STORE=r' \[ssLog_recovered store=lyrics failures='+NUM+r' lock_contentions='+NUM+r' rotations='+NUM+r' budget_dropped='+NUM+r'\]'
F10=r' \[ssLog_recovered failures='+NUM+r' lock_contentions='+NUM+r' last=[a-z_]+\]'
ENVELOPE=re.compile(r'[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{3} \| music_diag \| (?P<payload>[A-Za-z0-9_.:= -]+?)(?:'+STORE+r')?(?:'+F10+r')?\r?\n',re.ASCII)

def identifiable(line):
    return ' | music_diag | ' in line and re.search(r'(?:^|\s)v=6(?:\s|$)',line.split(' | music_diag | ',1)[1]) is not None

def parse(line):
    if len(line)>2048 or len(line.encode('utf-8'))>2048 or not line.endswith('\n') or ' [truncated]' in line:
        return None,'truncated'
    match=ENVELOPE.fullmatch(line)
    if match is None:return None,'invalid'
    parts=match['payload'].split();row={}
    for part in parts:
        if part.count('=')!=1:return None,'invalid'
        key,value=part.split('=',1)
        if key in row or key not in FIELDS:return None,'invalid'
        row[key]=value
    if len(parts)!=len(FIELDS) or set(row)!=set(FIELDS):return None,'invalid'
    if row['v']!='6' or row['stage']!='search_candidates' or row['reason']!='observed':return None,'invalid'
    if re.fullmatch(r'[0-9]{1,12}-[0-9]{1,22}',row['process']) is None:return None,'invalid'
    source,pkg=row['source'],row['package']
    if source.startswith('app:'):
        if source!='app:'+pkg or len(pkg)>255 or re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+',pkg) is None:return None,'invalid'
    elif source not in 'unknown oem:bluetooth oem:usb oem:fm oem:mini oem:qq oem:ximalaya oem:vohico oem:netease oem:bilibili oem:yunting'.split() or pkg!='none':return None,'invalid'
    numeric=[key for key in FIELDS if key not in ['process','source','package','stage','reason']]
    numbers={}
    for key in numeric:
        value=row[key]
        if re.fullmatch(r'-?(?:0|[1-9][0-9]{0,18})',value) is None:return None,'invalid'
        number=int(value)
        if str(number)!=value or not -(1<<63)<=number<(1<<63):return None,'invalid'
        numbers[key]=number
    if any(numbers[k]<0 for k in BASE if k in numbers) or numbers['request']<=0 or numbers['flow']<=0:return None,'invalid'
    if not 1<=numbers['track_duration_ms']<1<<31 or not 0<=numbers['returned_bucket']<=4:return None,'invalid'
    if numbers['candidate_count']!=min(3,numbers['returned_bucket']) or not 0<=numbers['match_outcome']<=3:return None,'invalid'
    for i in range(3):
        v=[numbers[f'c{i}_{key}'] for key in ROW]
        if i>=numbers['candidate_count'] or v[0]==-1:
            if v!=[-1]*8:return None,'invalid'
            continue
        if not 0<=v[0]<=i+1 or any(v[k] not in [0,1] for k in [1,2,7]) or v[3] not in [-1,0,1]:return None,'invalid'
        if v[4] not in [-1] and not 1<=v[4]<1<<31:return None,'invalid'
        if not -1<=v[5]<1<<31 or v[6] not in [0,1,2] or (v[4]<0)!=(v[5]<0):return None,'invalid'
        if v[4]>0 and abs(v[4]-numbers['track_duration_ms'])!=v[5]:return None,'invalid'
        if v[7]!=int(v[1]==v[2]==v[3]==1 and 0<=v[5]<=8000):return None,'invalid'
    return row,'accepted'

def export(logs,out):
    out=Path(out);out.mkdir(parents=True,exist_ok=True)
    rows=[];seen=set();stats=dict(records=0,invalid=0,truncated=0,over_row_budget=0,input_bytes=0,input_errors=[],duplicate_files=0,skipped_files=0)
    files=0
    for given in map(Path,logs):
        for path in sorted(given.glob('mutwindown-*.log')) if given.is_dir() else [given]:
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
    with (out/'search_candidates.csv').open('x',encoding='utf-8-sig',newline='') as stream:
        writer=csv.DictWriter(stream,fieldnames=FIELDS);writer.writeheader();writer.writerows(rows)
    stats.update(records=len(rows),row_limit=8192,limits='Per-request numeric projection of at most three candidates under unchanged matching. id_group only describes equal positive directory IDs inside that one captured request; it is not a source track ID and cannot join tracks/requests/processes. album_relation: 0 missing or out of bound, 1 equal under existing normalization, 2 different; neither proves recording identity. duration and difference are metadata, not position. outcome 0 can precede selection failure. Partial input, budgets, suppression, queue/I/O failure and rotation can lose rows. No content, raw IDs or candidate names are exported. No runtime correctness is inferred.')
    with (out/'search_candidates_summary.json').open('x',encoding='utf-8',newline='\n') as stream:
        json.dump(stats,stream,ensure_ascii=False,indent=2);stream.write('\n')
    return stats

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('logs',nargs='+',type=Path);parser.add_argument('--out',required=True,type=Path)
    args=parser.parse_args();print(json.dumps(export(args.logs,args.out),ensure_ascii=False))
