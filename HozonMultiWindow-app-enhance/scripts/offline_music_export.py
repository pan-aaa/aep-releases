"""Filter already exported public rolling logs; never connects to a device or copies other log domains."""
import argparse, csv, json, re
from pathlib import Path

FIELDS='v process source package selection connection flow request wall_ms mono_ms stage reason count queue_dropped io_failures_before lock_contentions_before rotations_before source_overflow'.split()
SOURCES=['unknown','oem:bluetooth','oem:usb','oem:fm','oem:mini','oem:qq','oem:ximalaya','oem:vohico','oem:netease','oem:bilibili','oem:yunting','app:com.luna.music.car','app:com.fenghuolun.audio.player']
STAGES='native_received native_accepted native_rejected provider_started provider_ineligible request_started request_failed request_matched document_accepted document_rejected host_present host_no_document host_geometry host_hidden external_route cache_hit sample_rejected view_draw selection availability browser_connect browser_close callback_drop clear capability metadata playback package_change session_compat external_metadata external_playback netease_flag_init netease_flag_change netease_helper netease_directory'.split()
REASONS='observed ok timeout permission identity signer service refused suspended destroyed stale unavailable disabled launch lyrics_unavailable failed cancelled metadata_changed metadata_missing playback_missing candidate_mismatch candidate_ambiguous network queue_busy session_ambiguous session_missing geometry_width geometry_height geometry_disc search_empty title_mismatch candidate_invalid artist_mismatch duration_mismatch flag_missing flag_zero flag_one flag_other helper_enabled helper_disabled source8_present source8_flag_filtered source8_missing'.split()
AVAIL_FIELDS='android_user availability_seq flag_read_seq flag_value helper_before helper_after source8_before source8_after'.split()
AVAIL_ENUMS=set('flag_value helper_before helper_after source8_before source8_after'.split())

def valid_availability(row,parts):
 if set(row)!=set(FIELDS+AVAIL_FIELDS) or len(parts)!=len(FIELDS+AVAIL_FIELDS):return False
 if row.get('v')!='3' or row.get('source')!='oem:netease' or row.get('package')!='none':return False
 if not re.fullmatch(r'[0-9]{1,12}-[0-9]{1,22}',row.get('process','')):return False
 numeric=[f for f in FIELDS+AVAIL_FIELDS if f not in {'process','source','package','stage','reason'}|AVAIL_ENUMS]
 if any(not re.fullmatch(r'[0-9]{1,22}',row.get(f,'')) for f in numeric):return False
 if int(row['availability_seq'])==0 or int(row['flag_read_seq'])>int(row['availability_seq']):return False
 if row['flag_value'] not in ['missing','0','1','other','unobserved']:return False
 if (row['flag_value']=='unobserved')!=(row['flag_read_seq']=='0'):return False
 stage,reason=row.get('stage'),row.get('reason')
 hb,ha,sb,sa=(row[k] for k in ['helper_before','helper_after','source8_before','source8_after'])
 if stage in ['netease_flag_init','netease_flag_change']:
  expected={'missing':'flag_missing','0':'flag_zero','1':'flag_one','other':'flag_other'}.get(row['flag_value'])
  return reason==expected and expected is not None and (hb,ha,sb,sa)==('na','na','na','na')
 if stage=='netease_helper':
  return hb in ['0','1'] and ha in ['0','1'] and sb==sa=='na' and reason==('helper_enabled' if ha=='1' else 'helper_disabled')
 if stage=='netease_directory':
  expected='source8_present' if sa=='1' else 'source8_missing' if ha=='1' else 'source8_flag_filtered'
  return hb=='na' and ha in ['0','1'] and sb in ['0','1','unknown'] and sa in ['0','1'] and reason==expected
 return False
def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('logs',nargs='+',type=Path);p.add_argument('--out',required=True,type=Path);a=p.parse_args()
 a.out.mkdir(parents=True,exist_ok=False)
 rows=[]; availability_rows=[]; rejected=0; skipped_files=0; input_bytes=0; files_seen=0; seen_files=set(); input_errors=[]; duplicate_files=0
 for path in a.logs:
  paths=sorted(path.glob('mutwindown-*.log')) if path.is_dir() else [path]
  for file in paths:
   try:
    resolved=file.resolve(strict=True)
    if resolved in seen_files:
     duplicate_files+=1;continue
    seen_files.add(resolved);size=file.stat().st_size
    if not file.is_file():raise OSError('not_a_file')
   except OSError:
    input_errors.append(str(file));continue
   files_seen+=1
   if files_seen>32 or input_bytes+size>40000000:
    skipped_files+=1;continue
   input_bytes+=size
   try: stream=file.open(encoding='utf-8',errors='replace')
   except OSError:
    input_errors.append(str(file));continue
   with stream:
    while True:
     line=stream.readline(65537)
     if not line:break
     if len(line)>65536 or not line.endswith('\n'):
      rejected+=1
      while line and not line.endswith('\n'):line=stream.readline(65537)
      continue
     if ' | music_diag | ' not in line:continue
     text=line.split(' | music_diag | ',1)[1].split(' [ssLog_recovered',1)[0].strip()
     parts=text.split(); row=dict(x.split('=',1) for x in parts if '=' in x)
     if row.get('v')=='3':
      if valid_availability(row,parts):availability_rows.append(row)
      else:rejected+=1
      continue
     numeric=[f for f in FIELDS if f not in ['process','source','package','stage','reason']]
     expected_package=row.get('source','').removeprefix('app:') if row.get('source','').startswith('app:') else 'none'
     expected_fields=FIELDS[:-1] if row.get('v')=='1' else FIELDS
     valid_source=row.get('source') in SOURCES or (row.get('v')=='2' and row.get('source','').startswith('app:') and len(expected_package)<=255 and re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+',expected_package))
     if set(row)!=set(expected_fields) or len(parts)!=len(expected_fields) or row.get('v') not in ['1','2'] or not valid_source or row.get('package')!=expected_package or row.get('stage') not in STAGES[:31] or row.get('reason') not in REASONS[:34] or not re.fullmatch(r'[0-9]{1,12}-[0-9]{1,22}',row.get('process','')) or any(not re.fullmatch(r'[0-9]{1,22}',row.get(f,'')) for f in numeric if f in expected_fields):
      rejected+=1;continue
     row.setdefault('source_overflow','0')
     rows.append(row)
 rows.sort(key=lambda r:(r['process'],int(r['mono_ms']),int(r['wall_ms'])))
 # Bounded input is the existing two-volume 20MB budget. Output contains only allowlisted fields.
 with (a.out/'timeline.csv').open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=FIELDS);w.writeheader();w.writerows(rows)
 availability_rows.sort(key=lambda r:(r['process'],int(r['availability_seq']),int(r['mono_ms'])))
 with (a.out/'netease_availability.csv').open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=FIELDS+AVAIL_FIELDS);w.writeheader();w.writerows(availability_rows)
 groups={}
 for r in rows:
  key=(r['process'],r['source'],r['selection'],r['connection'],r['flow'],r['request']);g=groups.setdefault(key,{'process':key[0],'source':key[1],'selection':key[2],'connection':key[3],'flow':key[4],'request':key[5],'observed_stages':[],'last_stage':None,'last_success_stage':None,'last_failure_stage':None,'last_failure_reason':None,'last_wall_ms':None,'last_mono_ms':None,'reasons':[],'max_queue_dropped':0,'max_io_failures_before':0,'max_source_overflow':0})
  if r['stage'] not in g['observed_stages']:g['observed_stages'].append(r['stage'])
  g['last_stage']=r['stage'];g['last_wall_ms']=r['wall_ms'];g['last_mono_ms']=r['mono_ms']
  if r['reason']=='ok' or r['stage'] in ['native_accepted','request_matched','document_accepted','host_present','view_draw','cache_hit']:g['last_success_stage']=r['stage']
  if r['reason'] not in ['ok','observed']:g['last_failure_reason']=r['reason']
  if r['stage'] in ['native_rejected','provider_ineligible','request_failed','document_rejected','sample_rejected','callback_drop','host_geometry']:
   g['last_failure_stage']=r['stage']
   if r['reason']=='observed':g['last_failure_reason']='unspecified'
  if r['reason'] not in ['ok','observed'] and r['reason'] not in g['reasons']:g['reasons'].append(r['reason'])
  g['max_queue_dropped']=max(g['max_queue_dropped'],int(r['queue_dropped']));g['max_io_failures_before']=max(g['max_io_failures_before'],int(r['io_failures_before']));g['max_source_overflow']=max(g['max_source_overflow'],int(r['source_overflow']))
 result={'records':len(rows),'input_bytes':input_bytes,'input_errors':input_errors,'duplicate_files':duplicate_files,'skipped_files_due_to_budget':skipped_files,'rejected_or_truncated':rejected,'groups':list(groups.values()),'observed_dynamic_sources':sorted({r['source'] for r in rows if r['source'] not in SOURCES}),'unobserved_sources':[s for s in SOURCES[1:] if not any(r['source']==s for r in rows)],'limits':'Unobserved means not observed in retained logs. Dynamic names originate in the installed source catalog; at most 64 additional sources are registered per process, excess counted by source_overflow. Unknown installed sources absent from logs cannot be enumerated. Rate limits, rotation, queue loss, I/O failure, process death and partial export can remove evidence. host_present is submission; view_draw is a draw invocation, not proof of visible pixels or correct text.'}
 (a.out/'summary.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
 availability_groups={}
 for r in availability_rows:
  key=(r['process'],r['android_user']);g=availability_groups.setdefault(key,{'process':key[0],'android_user':key[1],'records':0,'stages':{},'reasons':{},'last_observation':None,'max_queue_dropped':0})
  g['records']+=1;g['stages'][r['stage']]=g['stages'].get(r['stage'],0)+1;g['reasons'][r['reason']]=g['reasons'].get(r['reason'],0)+1
  g['last_observation']={k:r[k] for k in ['stage','reason','wall_ms','mono_ms']+AVAIL_FIELDS}
  g['max_queue_dropped']=max(g['max_queue_dropped'],int(r['queue_dropped']))
 availability_result={'records':len(availability_rows),'groups':list(availability_groups.values()),'rejected_or_truncated':rejected,'limits':'Fixed source8 observations only. flag_read_seq identifies the latest observed OEM read within this process, not a write audit or cross-thread transaction. The process UID determines android_user. unknown is a bounded diagnostic read failure, never absence. Gaps may be rate suppression, queue loss, rotation or missing input; latest row is an observation, not proof of current state or a repair. No installation, account or lyric content is inferred.'}
 (a.out/'netease_availability_summary.json').write_text(json.dumps(availability_result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
 print(json.dumps({'records':len(rows),'availability_records':len(availability_rows),'rejected':rejected}))
if __name__=='__main__':main()
