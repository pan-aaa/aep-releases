"""Read-only export for the dedicated numeric neta_control v1 schema; no device access."""
import argparse,csv,json,re
from pathlib import Path

FIELDS='v pid process_mono mono_ms stage reason selection connection binding track request command protocol favorite repeat shuffle mode busy count dropped'.split()
STAGES=['capability','request','reply','metadata','timeout','invalidate']
REASONS=['observed','ok','identity','selection','session','endpoint','protocol','track','unknown','busy','stale','malformed','error','dispatched','ack_only','confirmed','expired','closed','io','register','budget']
NUMBER=re.compile(r'-?(?:0|[1-9][0-9]*)\Z')
RECOVERY=re.compile(r' \[ssLog_recovered failures=(-?[0-9]{1,19}) lock_contentions=(-?[0-9]{1,19}) last=(?:none|directory_create|lock_path_check|lock_path_redirect|lock_open|lock_acquire|lock_contention|log_path_check|log_prepare|log_rotate|log_write|lock_release|lock_close)\]$')

def parse(line):
    if len(line)>1024 or len(line.encode('utf-8'))>1024 or not line.endswith('\n') or ' [truncated]' in line:return None,'truncated'
    payload=line.split(' | neta_control | ',1)[1].rstrip('\r\n')
    if ' [ssLog_recovered' in payload:
        match=RECOVERY.search(payload)
        if match is None or any(not -(1<<63)<=int(v)<(1<<63) for v in match.groups()):return None,'invalid_recovery'
        payload=payload[:match.start()]
    parts=payload.split();row={}
    if not payload.isascii() or len(parts)!=len(FIELDS):return None,'invalid'
    for part in parts:
        if part.count('=')!=1:return None,'invalid'
        key,value=part.split('=',1)
        if key in row or key not in FIELDS or len(value)>20 or NUMBER.fullmatch(value) is None:return None,'invalid'
        row[key]=value
    if set(row)!=set(FIELDS):return None,'invalid'
    n={k:int(v) for k,v in row.items()}
    if any(row[k]!=str(v) for k,v in n.items()):return None,'invalid'
    if n['v']!=1 or not 1<=n['pid']<(1<<31) or not 0<=n['stage']<len(STAGES) or not 0<=n['reason']<len(REASONS):return None,'invalid'
    if not all(0<=n[k]<(1<<63) for k in ['process_mono','mono_ms','selection','connection','binding','track','request','dropped']):return None,'invalid'
    if n['mono_ms']<n['process_mono'] or not 1<=n['binding'] or not 1<=n['count']<=512:return None,'invalid'
    if n['command'] not in [0,1,2,3,4] or n['protocol'] not in [0,1] or n['busy'] not in [0,1]:return None,'invalid'
    if not -1<=n['favorite']<=1 or not -1<=n['repeat']<=2 or not -1<=n['shuffle']<=1 or not -1<=n['mode']<=3:return None,'invalid'
    if n['protocol']==0 and any(n[k]!=-1 for k in ['favorite','repeat','shuffle','mode']):return None,'invalid'
    return row,'accepted'

def export(logs,out):
    out=Path(out);out.mkdir(parents=True,exist_ok=True)
    outputs=[out/'neta_control.csv',out/'neta_control_summary.json']
    if any(p.exists() for p in outputs):raise FileExistsError('neta output already exists')
    rows=[];seen=set();stats=dict(schema='neta_control-v1',records=0,input_bytes=0,input_errors=[],duplicate_files=0,skipped_files=0,invalid=0,truncated=0,invalid_recovery=0,over_row_budget=0)
    files_seen=0
    for path in map(Path,logs):
        paths=sorted(path.glob('mutwindown-*.log')) if path.is_dir() else [path]
        for file in paths:
            try:
                resolved=file.resolve(strict=True)
                if resolved in seen:stats['duplicate_files']+=1;continue
                seen.add(resolved);size=file.stat().st_size
                if not file.is_file():raise OSError('not a file')
                files_seen+=1
                if files_seen>32 or stats['input_bytes']+size>40000000:stats['skipped_files']+=1;continue
                stats['input_bytes']+=size
                with file.open(encoding='utf-8',errors='replace') as stream:
                    while True:
                        line=stream.readline(65537)
                        if not line:break
                        relevant=' | neta_control | ' in line
                        if len(line)>65536 or not line.endswith('\n'):
                            if relevant:stats['truncated']+=1
                            while line and not line.endswith('\n'):line=stream.readline(65537)
                            continue
                        if not relevant:continue
                        row,kind=parse(line)
                        if row is None:stats[kind]+=1;continue
                        if len(rows)>=8192:stats['over_row_budget']+=1;continue
                        rows.append(row)
            except OSError:stats['input_errors'].append(str(file))
    with outputs[0].open('w',encoding='utf-8-sig',newline='') as stream:
        writer=csv.DictWriter(stream,fieldnames=FIELDS);writer.writeheader();writer.writerows(rows)
    stats.update(records=len(rows),stages={STAGES[i]:sum(int(r['stage'])==i for r in rows) for i in range(len(STAGES))},reasons={REASONS[i]:sum(int(r['reason'])==i for r in rows) for i in range(len(REASONS))},limits='Read-only retained-log observations. request/track are local generations, not source IDs. completed/dispatch are not success; metadata confirmation is a trusted session snapshot, not proof of receiver causality or end-to-end atomicity. Queue16, 512 per process, 2s suppression, existing F10 rotation/I/O/process death may lose rows. No samples means unobserved. Existing v1-v5 exporters and outputs are independent.',row_limit=8192)
    outputs[1].write_text(json.dumps(stats,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    return stats

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('logs',nargs='+',type=Path);p.add_argument('--out',required=True,type=Path);a=p.parse_args()
    result=export(a.logs,a.out);print(json.dumps({k:result[k] for k in ['records','input_bytes','invalid','truncated']}))
