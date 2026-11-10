"""Export local retained lyric diagnostics; no device, network or metadata access.

Pass the Mutwindown root, its lyrics subdirectory, or fixed captured log files.
Use the independently reviewed offline_music_export.py separately for the event lane.
"""
from pathlib import Path
from datetime import datetime
import argparse,csv,hashlib,json,re,stat
from offline_music_export import STAGES,REASONS

BASE='v process source package selection connection flow request wall_ms mono_ms'.split()
DETAIL=('holder seq lifecycle trigger route connection_state metadata playback playback_gate capability_state facts_generation status_generation '
 'request_state cache_state cache_entries document rows display last_clear sample_age draw_age draw_current '
 'submitted_count draw_count last_submit_mono_ms last_draw_mono_ms sampler_errors '
 'failure_stage failure_reason failure_first_mono_ms failure_last_mono_ms failure_count '
 'queue_dropped source_overflow store_failures_before store_contentions_before store_rotations_before store_budget_dropped_before '
 'health_budget_dropped_before health_enqueued_before health_queue_rejected_before event_queue_rejected_before '
 'health_appended_before event_appended_before writer_enqueued_before health_attempts_before append_attempts_before '
 'io_backoff_skipped_before store_event_suppressed_before').split()
FIELDS=BASE+DETAIL
ENUMS={
 'lifecycle':['startup','active','unattached','sleep','detached','closed','error'],
 'trigger':['startup','create','interval','window','detach','close','unattached','error','attach','session'],
 'route':['none','oem','external'],
 'connection_state':['unobserved','no_lyric_binding','connected_cached','stale_binding'],
 'metadata':['unobserved','missing','incomplete','ready'],
 'playback':['unobserved','missing','paused','playing','stopped','buffering','other'],
 'playback_gate':['unobserved','ready','state_missing','stopped','buffering','other_state','duration_invalid','position_invalid','timestamp_invalid','speed_invalid','projected_past_duration','await_update','metadata_missing'],
 'capability_state':['no_matching_facts','begin_observed','connected_observed','failed_observed'],
 'request_state':['unobserved','none','inflight','failed_held','document','backoff','idle','closed','await_update'],
 'cache_state':['unobserved','hit','miss','reserved','not_used'],
 'cache_entries':['zero','one','2_to_8','9_to_64','65_plus'],
 'document':['none','native_window','provider','external'],
 'rows':['zero','one','2_to_8','9_to_64','65_plus'],
 'display':['unobserved','lyric_submitted','status','prelude','no_document','row_invalid','row_empty','root_hidden','empty_ui','panel_hidden','unattached','disposed','geometry_width','geometry_height','geometry_disc','exception','cleared'],
 'last_clear':['none','ingress','reserved','source','metadata_removed','seek','missing_track','new_track','external_route','track_read_error','release'],
 'sample_age':['unobserved','0_to_5s','5_to_30s','30_to_120s','over_120s','future','await_progress'],
 'draw_age':['unobserved','0_to_5s','5_to_30s','30_to_120s','over_120s','future'],
 'draw_current':['no','yes'],
 'failure_stage':['none']+STAGES,
 'failure_reason':['none']+REASONS,
}
SOURCES='unknown oem:bluetooth oem:usb oem:fm oem:mini oem:qq oem:ximalaya oem:vohico oem:netease oem:bilibili oem:yunting'.split()

# Exact writer envelopes, not an arbitrary tag substring or an ignored line tail.
# The independent store suffix may precede the optional F10 recovery suffix.
LONG_MAX=9223372036854775807
NUMBER=r'[0-9]{1,19}'
TOKEN=r'[A-Za-z_][A-Za-z0-9_]*=[A-Za-z0-9_.:-]+'
F10_FAILURES=('directory_create','lock_path_check','lock_path_redirect','lock_open','lock_acquire',
 'lock_contention','log_path_check','log_prepare','log_rotate','log_write','lock_release','lock_close')
STORE_SUFFIX=(r' \[ssLog_recovered store=lyrics failures=(?P<store_failures>'+NUMBER+
 r') lock_contentions=(?P<store_contentions>'+NUMBER+r') rotations=(?P<store_rotations>'+NUMBER+
 r') budget_dropped=(?P<store_dropped>'+NUMBER+r')\]')
F10_SUFFIX=(r' \[ssLog_recovered failures=(?P<f10_failures>'+NUMBER+
 r') lock_contentions=(?P<f10_contentions>'+NUMBER+r') last=(?:'+'|'.join(F10_FAILURES)+r')\]')
ENVELOPE=re.compile(r'(?P<timestamp>[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{3})'
 r' \| lyric_health \| (?P<payload>'+TOKEN+r'(?: '+TOKEN+r')*)'
 r'(?:'+STORE_SUFFIX+r')?(?:'+F10_SUFFIX+r')?\r?\n',re.ASCII)
RECOVERY_COUNTS=('store_failures','store_contentions','store_rotations','store_dropped','f10_failures','f10_contentions')
MAX_PATH_ARGUMENTS=64
MAX_CANDIDATES=64
MAX_INPUT_ISSUES=64
MAX_FILES=32
MAX_BYTES=40000000

def parse_row(line):
 match=ENVELOPE.fullmatch(line)
 if match is None:return None
 try:datetime.strptime(match['timestamp'],'%Y-%m-%d %H:%M:%S.%f')
 except ValueError:return None
 if any(match[field] is not None and int(match[field])>LONG_MAX for field in RECOVERY_COUNTS):return None
 parts=match['payload'].split(' ')
 row=dict(part.split('=',1) for part in parts)
 return row if valid(row,parts) else None

def valid(row,parts):
 if set(row)!=set(FIELDS) or len(parts)!=len(FIELDS) or row.get('v')!='1':return False
 if not re.fullmatch(r'[0-9]{1,10}-[0-9]{1,19}',row.get('process','')):return False
 pid,nanos=map(int,row['process'].split('-'))
 if pid>2147483647 or nanos>9223372036854775807:return False
 source,package=row.get('source',''),row.get('package','')
 if source.startswith('app:'):
  if source!='app:'+package or len(package)>255 or not re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+',package):return False
 elif source not in SOURCES or package!='none':return False
 for field in FIELDS:
  if field in ('process','source','package'):continue
  if not re.fullmatch(r'[0-9]{1,19}',row.get(field,'')) or int(row[field])>9223372036854775807:return False
  if field in ENUMS and int(row[field])>=len(ENUMS[field]):return False
 return int(row['seq'])>0

def inputs(paths):
 result=[];seen=set();missing=[];errors=[]
 selection={'supplied_path_arguments':len(paths),'path_arguments_examined':0,'candidate_paths_examined':0,
  'duplicate_input_paths':0,'path_argument_budget_exhausted':len(paths)>MAX_PATH_ARGUMENTS,
  'candidate_budget_exhausted':False,'file_limit_stopped_preflight':False,'issue_budget_exhausted':False}
 def stopped():
  if len(result)>=MAX_FILES:selection['file_limit_stopped_preflight']=True;return True
  if selection['candidate_paths_examined']>=MAX_CANDIDATES:selection['candidate_budget_exhausted']=True;return True
  if len(missing)>=MAX_INPUT_ISSUES or len(errors)>=MAX_INPUT_ISSUES:selection['issue_budget_exhausted']=True;return True
  return False
 for raw in paths[:MAX_PATH_ARGUMENTS]:
  if stopped():break
  selection['path_arguments_examined']+=1
  try:
   path=Path(raw)
   info=path.stat()
   if stat.S_ISDIR(info.st_mode):
    folder=path if path.name=='lyrics' else path/'lyrics'
    candidates=(folder/'lyric-health-0.log',folder/'lyric-health-1.log')
   else:candidates=(path,)
  except FileNotFoundError:
   missing.append(str(raw));continue
  except (OSError,RuntimeError,ValueError):
   errors.append({'file':str(raw),'reason':'path_stat_failed'});continue
  for file in candidates:
   if stopped():break
   selection['candidate_paths_examined']+=1
   try:
    resolved=file.resolve(strict=True)
   except FileNotFoundError:
    missing.append(str(file));continue
   except (OSError,RuntimeError,ValueError):
    errors.append({'file':str(file),'reason':'resolve_failed'});continue
   if resolved in seen:selection['duplicate_input_paths']+=1;continue
   try:info=resolved.stat()
   except (OSError,RuntimeError,ValueError):
    errors.append({'file':str(file),'reason':'resolved_stat_failed'});continue
   if not stat.S_ISREG(info.st_mode):errors.append({'file':str(file),'reason':'not_a_file'});continue
   seen.add(resolved);result.append(resolved)
 selection['path_arguments_not_examined']=len(paths)-selection['path_arguments_examined']
 return result,missing,errors,selection

def main():
 parser=argparse.ArgumentParser(description=__doc__)
 # Convert only bounded arguments to Path; duplicate/missing/error arguments consume the same preflight budgets.
 parser.add_argument('logs',nargs='+');parser.add_argument('--out',required=True,type=Path)
 args=parser.parse_args();files,missing,input_errors,selection=inputs(args.logs)
 args.out.mkdir(parents=True,exist_ok=False)
 rows=[];rejected=truncated=over_budget=consumed=0;input_observations=[];budget_exhausted=False
 for file in files:
  digest=hashlib.sha256();file_consumed=0;complete=False
  try:
   with file.open('rb') as stream:
    while True:
     if consumed>=MAX_BYTES:budget_exhausted=True;break
     data=stream.readline(min(65537,MAX_BYTES-consumed))
     if not data:complete=True;break
     consumed+=len(data);file_consumed+=len(data);digest.update(data)
     line=data.decode('utf-8',errors='replace')
     if len(data)>65536 or not line.endswith('\n'):
      truncated+=1
      while data and not data.endswith(b'\n') and consumed<MAX_BYTES:
       data=stream.readline(min(65537,MAX_BYTES-consumed))
       consumed+=len(data);file_consumed+=len(data);digest.update(data)
      continue
     if ' | lyric_health' not in line:continue
     if len(data)>4096:rejected+=1;continue
     row=parse_row(line)
     if row is None:rejected+=1;continue
     if len(rows)>=8192:over_budget+=1;continue
     rows.append(row)
  except OSError:
   input_errors.append({'file':str(file),'reason':'read_failed'})
  input_observations.append({'file':str(file),'bytes_read':file_consumed,'sha256_of_read_bytes':digest.hexdigest(),'read_complete':complete})
  if budget_exhausted:break
 rows.sort(key=lambda r:(r['process'],int(r['mono_ms']),int(r['holder']),int(r['seq'])))
 with (args.out/'lyric_health.csv').open('w',encoding='utf-8-sig',newline='') as output:
  writer=csv.DictWriter(output,fieldnames=FIELDS+[f+'_name' for f in ENUMS]);writer.writeheader()
  for row in rows:writer.writerow(row|{f+'_name':names[int(row[f])] for f,names in ENUMS.items()})
 groups={}
 for row in rows:
  key=(row['process'],row['holder']);group=groups.setdefault(key,{'process':key[0],'holder':key[1],'records':0,'lifecycle_observed':[],'last_snapshot':None})
  group['records']+=1;life=ENUMS['lifecycle'][int(row['lifecycle'])]
  if life not in group['lifecycle_observed']:group['lifecycle_observed'].append(life)
  group['last_snapshot']=row|{f+'_name':names[int(row[f])] for f,names in ENUMS.items()}
 partial=bool(missing or input_errors or budget_exhausted or selection['path_arguments_not_examined']
  or selection['candidate_budget_exhausted'] or selection['file_limit_stopped_preflight']
  or selection['issue_budget_exhausted'] or any(not row['read_complete'] for row in input_observations))
 summary={'records':len(rows),'rejected':rejected,'truncated':truncated,'over_row_budget':over_budget,
  'input_files':len(files),'input_bytes':consumed,'input_observations':input_observations,
  'input_errors':input_errors,'missing_input_paths':missing,'byte_budget_exhausted':budget_exhausted,
  'input_selection':selection,'input_partial':partial,'input_files_not_read':len(files)-len(input_observations),
  'input_limits':{'path_arguments':MAX_PATH_ARGUMENTS,'candidate_paths':MAX_CANDIDATES,
   'missing_paths':MAX_INPUT_ISSUES,'preflight_errors':MAX_INPUT_ISSUES,'read_errors':MAX_FILES,'files':MAX_FILES,'bytes':MAX_BYTES},
  'groups':list(groups.values()),
  'limits':'Opportunity-based, no diagnostic timer. Startup/create/window/close markers confirm only observed wiring. No row cannot prove unwired code or explain a past incident. Silent, sleeping, detached or dead processes do not emit recurring rows. queue/I/O/budget loss, rotation and incomplete capture can remove evidence. display=submitted and draw_current are not pixel or lyric correctness proofs. Cached readiness does not admit a strict lyric source. No content, account or token is exported.'}
 (args.out/'lyric_health_summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
 print(json.dumps({k:summary[k] for k in ['records','rejected','truncated','over_row_budget','input_files','input_bytes']}))
if __name__=='__main__':main()
