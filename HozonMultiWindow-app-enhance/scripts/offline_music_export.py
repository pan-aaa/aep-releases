"""Filter already exported public rolling logs; never connects to a device or copies other log domains."""
import argparse, csv, json, re
from pathlib import Path
from export_music_arbitration import export as export_arbitration
from neta_control_export import export as export_neta_control
from search_candidate_export import export as export_search_candidates, identifiable as candidate_identifiable
from strict_owner_export import export as export_strict_owner, identifiable as owner_identifiable
from lyric_frame_export import export as export_lyric_frames, identifiable as frame_identifiable, STAGES as FRAME_STAGES
from album_tie_export import export as export_album_tie, identifiable as album_identifiable
from pause_boundary_export import export as export_pause_boundary, identifiable as pause_identifiable

FIELDS='v process source package selection connection flow request wall_ms mono_ms stage reason count queue_dropped io_failures_before lock_contentions_before rotations_before source_overflow'.split()
SOURCES=['unknown','oem:bluetooth','oem:usb','oem:fm','oem:mini','oem:qq','oem:ximalaya','oem:vohico','oem:netease','oem:bilibili','oem:yunting','app:com.luna.music.car','app:com.fenghuolun.audio.player']
STAGES='native_received native_accepted native_rejected provider_started provider_ineligible request_started request_failed request_matched document_accepted document_rejected host_present host_no_document host_geometry host_hidden external_route cache_hit sample_rejected view_draw selection availability browser_connect browser_close callback_drop clear capability metadata playback package_change session_compat external_metadata external_playback netease_flag_init netease_flag_change netease_helper netease_directory search_diagnostic manual_veto_retired selected_recovery native_pause_receipt pause_document_retire pause_display_invalidated desktop_owner_created desktop_owner_closed selected_observation selected_observation_invalidated card_observation_handoff search_candidates strict_owner_begin strict_owner_rejected strict_owner_issued strict_owner_retired strict_owner_boundary'.split()
REASONS='observed ok timeout permission identity signer service refused suspended destroyed stale unavailable disabled launch lyrics_unavailable failed cancelled metadata_changed metadata_missing playback_missing candidate_mismatch candidate_ambiguous network queue_busy session_ambiguous session_missing geometry_width geometry_height geometry_disc search_empty title_mismatch candidate_invalid artist_mismatch duration_mismatch flag_missing flag_zero flag_one flag_other helper_enabled helper_disabled source8_present source8_flag_filtered source8_missing'.split()
STAGES+=FRAME_STAGES
REASONS+='lyric_uncollected lyric_format lyric_business lyric_rate_limit lyric_plain'.split()
FETCH_REASONS={'request_failed':{'lyric_uncollected','lyric_format','lyric_business','lyric_rate_limit'},
               'request_matched':{'lyric_plain'}}
AVAIL_FIELDS='android_user availability_seq flag_read_seq flag_value helper_before helper_after source8_before source8_after'.split()
AVAIL_ENUMS=set('flag_value helper_before helper_after source8_before source8_after'.split())

SEARCH_FIELDS='title_chars artist_chars album_chars title_cf artist_cf album_cf title_controls artist_controls album_controls title_edge_zwsp artist_edge_zwsp album_edge_zwsp returned_bucket examined title_pass valid_pass artist_pass duration_pass match_outcome'.split()

LYRICS_FIELDS=('v process source package selection connection flow request wall_ms mono_ms build profile package_profile '
 'track_epoch attempt provider phase reason event_seq detail_a detail_b detail_c detail_d queue_dropped recovered_drops '
 'legacy_queue_dropped store_budget_dropped store_queue_rejected store_worker_failures api_accepted_before api_rejected_before sink_api durable').split()
LYRICS_TEXT=set('process source package build profile package_profile provider phase reason sink_api'.split())
LYRICS_JOURNAL_FIELDS='journal_written_before journal_failures_before journal_dropped_before'.split()
LYRICS_FIELDS+=LYRICS_JOURNAL_FIELDS
LYRICS_PROVIDERS='route netease lrclib soda qq kugou kuwo session bt_title kugou_mobile'.split()
BT_GATES=('missing','untrusted_identity','static_or_invalid','await_title_change','rolling','paused','cleared')
LYRICS_PHASES='start terminal candidates http cooldown retry cache metadata delivery display sink direct_id search detail score version_reject main_terminal fallback_start reuse native timed_gate fallback_terminal'.split()

def lyrics_source_row(line):
 # v12 uses the existing MWEnhance sink directly so its boolean API outcome can be observed.
 # Raw fragments are reassembled by LyricsFragments before this strict field parser.
 if len(line)>4096 or not line.endswith('\n'):return None
 if ' | music_diag | v=12 ' in line:
  payload=line.split(' | music_diag | ',1)[1].strip()
 elif ' event=music_diag ' in line and ' | v=12 ' in line:
  envelope,payload=line.split(' | ',1)
  if not all(re.search(r'(?:^|\s)'+key+r'=1(?:\s|$)',envelope) for key in ['part','parts']):return None
  payload=payload.strip()
 else:return None
 parts=payload.split();row={}
 for part in parts:
  if part.count('=')!=1:return None
  key,value=part.split('=',1)
  if key not in LYRICS_FIELDS or key in row:return None
  row[key]=value
 legacy_fields=set(LYRICS_FIELDS)-set(LYRICS_JOURNAL_FIELDS)
 if set(row)==legacy_fields:
  row.update({key:'-1' for key in LYRICS_JOURNAL_FIELDS})
 elif set(row)!=set(LYRICS_FIELDS):return None
 if row['v']!='12' or row['provider'] not in LYRICS_PROVIDERS or row['phase'] not in LYRICS_PHASES or row['reason'] not in REASONS or row['sink_api'] not in ['host','compat']:return None
 if re.fullmatch(r'[0-9]{1,12}-[0-9]{1,22}',row['process']) is None:return None
 source,pkg=row['source'],row['package']
 if source.startswith('app:'):
  if source!='app:'+pkg or len(pkg)>255 or re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+',pkg) is None:return None
 elif source not in SOURCES or pkg!='none':return None
 if not re.fullmatch(r'[A-Za-z0-9_.-]{1,128}',row['build']) or row['profile'] not in ['unknown','1.2.1','1.3.1'] or row['package_profile'] not in ['unknown','full','music']:return None
 for key in set(LYRICS_FIELDS)-LYRICS_TEXT:
  if re.fullmatch(r'-?(?:0|[1-9][0-9]{0,18})',row[key]) is None:return None
  number=int(row[key])
  if str(number)!=row[key] or not (-2147483648 if key.startswith('detail_') else -1 if key in LYRICS_JOURNAL_FIELDS else 0)<=number<(1<<63):return None
 if not 0<=int(row['attempt'])<=2147483647 or row['durable']!='0' or int(row['event_seq'])<=0:return None
 if row['provider']=='bt_title':
  if source!='oem:bluetooth' or row['phase'] not in ('metadata','start','delivery','terminal','display','sink'):return None
  if row['phase']=='metadata' and not 0<=int(row['detail_a'])<len(BT_GATES):return None
  if row['phase'] in ('start','delivery','terminal') and (int(row['request'])<=0 or int(row['attempt'])<=0 or int(row['detail_a'])<=0):return None
  if row['phase']=='terminal' and row['reason']=='ok' and (row['detail_b']!='1' or int(row['detail_c'])<=0):return None
 return row

class LyricsFragments:
 """Bounded v12 reassembly of the existing ASCII numeric/token contract, per supplied file."""
 def __init__(self):self.pending={};self.incomplete=0;self.invalid=0;self.orphans=0
 def accept(self,line):
  if ' event=music_diag ' not in line or ' | ' not in line:return False,None
  envelope,payload=line.rstrip('\n').split(' | ',1)
  fields=dict(re.findall(r'(?:^|\s)([a-z_]+)=([^\s]+)',envelope))
  if not all(re.fullmatch(r'[0-9]{1,22}',fields.get(k,'')) for k in ['pid','session','seq','part','parts','offset','end','escaped_chars']):
   if payload.startswith('v=12 '):self.invalid+=1;return True,None
   return False,None
  key=tuple(fields[k] for k in ['pid','session','seq'])
  part,total,start,end,length=(int(fields[k]) for k in ['part','parts','offset','end','escaped_chars'])
  first=part==1 and payload.startswith('v=12 ')
  if not first and key not in self.pending:
   if part>1:self.orphans+=1
   return False,None
  if (len(line)>4096 or not line.endswith('\n') or fields.get('encoding')!='backslash'
      or not 1<=part<=total<=4 or not 0<=start<end<=length<=4096
      or len(payload)!=end-start or not payload.isascii() or '\\' in payload):
   self.pending.pop(key,None);self.invalid+=1;return True,None
  signature=tuple(sorted((k,v) for k,v in fields.items() if k not in ['part','offset','end']))
  if first:
   if key in self.pending:self.incomplete+=1
   if len(self.pending)>=32:self.pending.pop(next(iter(self.pending)));self.incomplete+=1
   self.pending[key]=(signature,total,length,{})
  saved=self.pending[key]
  if signature!=saved[0] or part in saved[3]:
   self.pending.pop(key);self.invalid+=1;return True,None
  saved[3][part]=(start,end,payload)
  if len(saved[3])!=total:return True,None
  self.pending.pop(key)
  position=0;chunks=[]
  for index in range(1,total+1):
   a,b,chunk=saved[3][index]
   if a!=position:self.invalid+=1;return True,None
   position=b;chunks.append(chunk)
  if position!=length:self.invalid+=1;return True,None
  return True,' | music_diag | '+''.join(chunks)+'\n'
 def finish(self):self.incomplete+=len(self.pending);self.pending.clear()

def lyrics_source_write(out,rows,rejected,over,fragments):
 with (out/'lyrics_sources.csv').open('w',encoding='utf-8-sig',newline='') as stream:
  writer=csv.DictWriter(stream,fieldnames=LYRICS_FIELDS);writer.writeheader();writer.writerows(rows)
 direct=[row for row in rows if row['provider']=='bt_title']
 result=dict(records=len(rows),rejected=rejected,over_row_budget=over,raw_fragments=fragments,
  bt_title=dict(metadata={name:sum(row['phase']=='metadata' and int(row['detail_a'])==index for row in direct)
                          for index,name in enumerate(BT_GATES)},
                terminal={reason:sum(row['phase']=='terminal' and row['reason']==reason for row in direct)
                          for reason in ('ok','timeout','cancelled','failed')},
                missing_detail=['none','no_info','empty_title','placeholder'],
                untrusted_detail=['none','album','artist','album_prefix','singer','ambiguous_separator'],
                limits='Local Bluetooth only. Join build, process, selection, connection, track_epoch, request and attempt. Metadata detail_a is the zero-based gate, b playing, c document, d missing/untrusted detail or clear cause. Start detail_a is document, b title length. Delivery and terminal detail_a/b/c are document, host result and view revision. Only terminal ok confirms the matching onDraw callback. Timeout is a missing timely receipt. A later display ok is a redraw or late draw. Counts are input rows, not unique requests or verified pixels.'),
  providers={name:dict(start=sum(r['provider']==name and r['phase']=='start' for r in rows),
                       terminal=sum(r['provider']==name and r['phase']=='terminal' for r in rows)) for name in LYRICS_PROVIDERS},
  api_receipts=sum(r['phase']=='sink' for r in rows),
  limits='Only supplied real v12 rows. Journal counters are process-local snapshots before this row; -1 means an older row without journal fields. Journal files rotate at 3 x 512 KiB; a closed write is not fsync or power-loss durability. Supply the retrieved Mutwindown/lyrics directory explicitly; upstream ZIP collection is not assumed. Sink detail_b=1 observes Android log API acceptance, not durable export or pixels. Source phase and request outcome differ. Missing/unknown build identity fails build binding; missing rows may be queue/sink/ring/export loss. No lyric text, platform IDs or access keys are exported.')
 (out/'lyrics_sources_summary.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

def valid_search(row,parts):
 if set(row)!=set(FIELDS+SEARCH_FIELDS) or len(parts)!=len(FIELDS+SEARCH_FIELDS):return False
 if row.get('v')!='4' or row.get('stage')!='search_diagnostic' or row.get('reason')!='observed':return False
 if not re.fullmatch(r'[0-9]{1,12}-[0-9]{1,22}',row.get('process','')):return False
 source=row.get('source','');package=row.get('package','')
 if source.startswith('app:'):
  if source!='app:'+package or len(package)>255 or not re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+',package):return False
 elif source not in SOURCES or package!='none':return False
 numeric=[f for f in FIELDS if f not in {'process','source','package','stage','reason'}]
 if any(not re.fullmatch(r'[0-9]{1,22}',row.get(f,'')) for f in numeric):return False
 if int(row['request'])==0:return False
 if any(not re.fullmatch(r'[0-9]{1,3}',row.get(f,'')) for f in SEARCH_FIELDS if f!='returned_bucket'):return False
 if not re.fullmatch(r'-1|[0-4]',row.get('returned_bucket','')):return False
 v=[int(row[f]) for f in SEARCH_FIELDS]
 if any(n>512 for n in v[:12]) or any(v[i]>v[i%3] for i in range(3,12)):return False
 if v[13]>10 or v[18]>3 or (v[13]!=0 if v[12]<0 else v[12]<4 and v[13]>v[12]):return False
 if any(v[i]>v[i-1] for i in range(14,18)):return False
 if v[18] in (2,3) and v[17]==0:return False
 return True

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
FOLLOW_BASE='v pid mono_ms reason source sessions playing tokens selection connection count dropped'.split()
FOLLOW_DETAIL='origin null_source null_known null_index null_uid null_updated'.split()
FOLLOW_FIELDS=FOLLOW_BASE+FOLLOW_DETAIL
FOLLOW_MAX_ROWS=8192
FOLLOW_STAGES='none directory_create lock_path_check lock_path_redirect lock_open lock_acquire lock_contention log_path_check log_prepare log_rotate log_write lock_release lock_close'.split()
FOLLOW_RECOVERY=re.compile(r' \[ssLog_recovered failures=(-?[0-9]{1,19}) lock_contentions=(-?[0-9]{1,19}) last=('+ '|'.join(FOLLOW_STAGES)+r')\]$')
FOLLOW_NUMBER=re.compile(r'-?(?:0|[1-9][0-9]*)$')

def follow_stats():
 return dict(records=0,legacy_records=0,detailed_null_records=0,legacy_reason9_without_identity=0,
             reasons={str(i):0 for i in range(29)},origins={'legacy':0,'1':0,'2':0},known=0,unknown=0,
             recovered_rows=0,invalid=0,truncated=0,invalid_recovery_suffix=0,over_row_budget=0)

def follow_parse(line):
 # A dedicated branch: legacy music_diag suffix handling below is unchanged.
 if len(line)>640 or not line.endswith('\n') or ' [truncated]' in line:return None,'truncated',False
 if len(line.encode('utf-8'))>640:return None,'invalid',False
 payload=line.split(' | music_follow | ',1)[1].rstrip('\r\n');recovered=False
 if ' [ssLog_recovered' in payload:
  suffix=FOLLOW_RECOVERY.search(payload)
  if suffix is None or any(not -(1<<63)<=int(v)<(1<<63) for v in suffix.groups()[:2]):return None,'invalid_recovery_suffix',False
  payload=payload[:suffix.start()];recovered=True
 if not payload.isascii() or len(payload)>384:return None,'invalid',False
 parts=payload.split();row={}
 for part in parts:
  if part.count('=')!=1:return None,'invalid',False
  key,value=part.split('=',1)
  if key in row or len(value)>20 or FOLLOW_NUMBER.fullmatch(value) is None:return None,'invalid',False
  row[key]=value
 detailed=set(row)==set(FOLLOW_FIELDS) and len(parts)==len(FOLLOW_FIELDS)
 if not detailed and (set(row)!=set(FOLLOW_BASE) or len(parts)!=len(FOLLOW_BASE)):return None,'invalid',False
 n={key:int(value) for key,value in row.items()}
 if any(row[key]!=str(value) for key,value in n.items()):return None,'invalid',False
 if n['v']!=1 or not 1<=n['pid']<=(1<<31)-1 or not 0<=n['reason']<=28:return None,'invalid',False
 if not -(1<<31)<=n['source']<(1<<31) or not 0<=n['sessions']<(1<<31):return None,'invalid',False
 if not all(0<=n[k]<(1<<63) for k in ['mono_ms','selection','connection','count','dropped']):return None,'invalid',False
 if not all(0<=n[k]<=64 for k in ['playing','tokens']):return None,'invalid',False
 if detailed:
  if n['reason']!=9 or n['source']!=0 or n['tokens']!=0 or n['origin'] not in [1,2]:return None,'invalid',False
  if not 0<=n['playing']<=n['null_index']<n['sessions']<=64:return None,'invalid',False
  if not -(1<<31)<=n['null_source']<=0 or n['null_known']!=int(n['null_source']<0):return None,'invalid',False
  if not 0<=n['null_uid']<(1<<31) or not 0<=n['null_updated']<(1<<63):return None,'invalid',False
 else:
  for key in FOLLOW_DETAIL:row[key]=''
 return row,'accepted',recovered

def follow_append(line,rows,stats):
 row,kind,recovered=follow_parse(line)
 if row is None:stats[kind]+=1;return
 if len(rows)>=FOLLOW_MAX_ROWS:stats['over_row_budget']+=1;return
 rows.append(row);stats['records']+=1;stats['reasons'][row['reason']]+=1
 if row['origin']:
  stats['detailed_null_records']+=1;stats['origins'][row['origin']]+=1
  stats['known' if row['null_known']=='1' else 'unknown']+=1
 else:
  stats['legacy_records']+=1;stats['origins']['legacy']+=1
  if row['reason']=='9':stats['legacy_reason9_without_identity']+=1
 if recovered:stats['recovered_rows']+=1

def follow_write(out,rows,stats):
 # Retain input order; pid alone cannot identify one process across restarts.
 with (out/'music_follow.csv').open('w',encoding='utf-8-sig',newline='') as stream:
  writer=csv.DictWriter(stream,fieldnames=FOLLOW_FIELDS);writer.writeheader();writer.writerows(rows)
 stats['limits']='First-null identity is observed only on detailed read rows. sessions is deduplicated Watch size, null_index its traversal position, playing a visited prefix, tokens not yet counted. Cached PM UID/update do not prove session-owner UID, focus, global priority or audible playback. Catalog unknown retains UID group; sharedUID requires same-user package mapping and cannot identify a unique package. Legacy origin and null fields are empty. PID reuse, 5s suppression, queue/I/O loss, rotation and incomplete/diag-only capture limit evidence. No row cannot prove no event. No business decision is relaxed.'
 stats['row_limit']=FOLLOW_MAX_ROWS
 (out/'music_follow_summary.json').write_text(json.dumps(stats,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')


OBS_FIELDS='desktop_epoch card_epoch observation_epoch observed_track_epoch intent_origin'.split()
OBS_LIMIT=8192
OBS_REASONS={
 'desktop_owner_created':{'observed'},
 'desktop_owner_closed':{'destroyed','stale'},
 'selected_observation':set('observed ok session_missing session_ambiguous playback_missing metadata_missing permission identity signer failed'.split()),
 'selected_observation_invalidated':set('stale cancelled destroyed permission identity signer'.split()),
 'card_observation_handoff':set('observed session_missing ok stale failed'.split())}
OBS_NUMBER=r'(?:0|[1-9][0-9]{0,18})'
OBS_STORE=r' \[ssLog_recovered store=lyrics failures=('+OBS_NUMBER+r') lock_contentions=('+OBS_NUMBER+r') rotations=('+OBS_NUMBER+r') budget_dropped=('+OBS_NUMBER+r')\]'
OBS_F10=r' \[ssLog_recovered failures=('+OBS_NUMBER+r') lock_contentions=('+OBS_NUMBER+r') last=(?:'+'|'.join(FOLLOW_STAGES)+r')\]'
OBS_ENVELOPE=re.compile(r'[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{3} \| music_diag \| (?P<payload>[A-Za-z0-9_.:= -]+?)(?:'+OBS_STORE+r')?(?:'+OBS_F10+r')?\r?\n',re.ASCII)

def observation_identifiable(line):
 return ' | music_diag | ' in line and re.search(r'(?:^|\s)v=5(?:\s|$)',line.split(' | music_diag | ',1)[1]) is not None

def observation_stats():
 return dict(records=0,invalid=0,truncated=0,invalid_recovery_suffix=0,over_row_budget=0,recovered_rows=0,stages={},reasons={},origins={'0':0,'1':0,'2':0,'3':0})

def observation_parse(line):
 if len(line)>2048 or not line.endswith('\n') or ' [truncated]' in line:return None,'truncated',False
 if len(line.encode('utf-8'))>2048:return None,'invalid',False
 match=OBS_ENVELOPE.fullmatch(line)
 if match is None:return None,'invalid_recovery_suffix' if ' [ssLog_recovered' in line else 'invalid',False
 recovered=any(v is not None for k,v in match.groupdict().items() if k!='payload') or ' [ssLog_recovered' in line
 if any(int(v)>9223372036854775807 for v in match.groups()[1:] if v is not None):return None,'invalid_recovery_suffix',False
 payload=match['payload']
 if len(payload)>1536:return None,'invalid',False
 parts=payload.split();row={}
 for part in parts:
  if part.count('=')!=1:return None,'invalid',False
  key,value=part.split('=',1)
  if key in row:return None,'invalid',False
  row[key]=value
 if set(row)!=set(FIELDS+OBS_FIELDS) or len(parts)!=len(FIELDS+OBS_FIELDS):return None,'invalid',False
 if row['v']!='5' or row['stage'] not in OBS_REASONS or row['reason'] not in OBS_REASONS[row['stage']]:return None,'invalid',False
 process=re.fullmatch(r'([1-9][0-9]{0,9})-('+OBS_NUMBER+r')',row['process'])
 if process is None or int(process[1])>2147483647 or int(process[2])>9223372036854775807:return None,'invalid',False
 source,package=row['source'],row['package']
 if source.startswith('app:'):
  if source!='app:'+package or len(package)>255 or re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+',package) is None:return None,'invalid',False
 elif source not in SOURCES or package!='none':return None,'invalid',False
 for field in FIELDS+OBS_FIELDS:
  if field in {'process','source','package','stage','reason'}:continue
  if re.fullmatch(OBS_NUMBER,row[field]) is None or int(row[field])>9223372036854775807:return None,'invalid',False
 if int(row['desktop_epoch'])<1 or int(row['count'])<1 or row['intent_origin'] not in ['0','1','2','3'] or row['flow']!='0' or row['request']!='0':return None,'invalid',False
 return row,'accepted',recovered

def observation_append(line,rows,stats):
 row,kind,recovered=observation_parse(line)
 if row is None:stats[kind]+=1;return
 if len(rows)>=OBS_LIMIT:stats['over_row_budget']+=1;return
 rows.append(row);stats['records']+=1;stats['origins'][row['intent_origin']]+=1
 for field in ['stage','reason']:
  counts=stats[field+'s'];counts[row[field]]=counts.get(row[field],0)+1
 if recovered:stats['recovered_rows']+=1

def observation_write(out,rows,stats):
 with (out/'selected_observation.csv').open('w',encoding='utf-8-sig',newline='') as stream:
  writer=csv.DictWriter(stream,fieldnames=FIELDS+OBS_FIELDS);writer.writeheader();writer.writerows(rows)
 stats['row_limit']=OBS_LIMIT
 stats['limits']='Activity/card/observation generations are local correlation only. origin: 0 none, 1 explicit, 2 automatic, 3 restored. observed_track_epoch is a bounded metadata descriptor generation, never a player track ID. selected_observation ok proves callback registration; card_observation_handoff ok proves UI acceptance, neither proves lyrics or pixels. Owner1+Browser1+follower<=64 may overlap during handoff. Missing rows can reflect suppression, budgets, rotation, process exit or partial capture. Input order retained. Legacy summaries exclude identifiable v5 rejections.'
 (out/'selected_observation_summary.json').write_text(json.dumps(stats,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('logs',nargs='+',type=Path);p.add_argument('--out',required=True,type=Path);a=p.parse_args()
 a.out.mkdir(parents=True,exist_ok=False)
 rows=[]; availability_rows=[]; search_rows=[]; search_rejected=0; rejected=0; skipped_files=0; input_bytes=0; files_seen=0; seen_files=set(); input_errors=[]; duplicate_files=0
 follow_rows=[];follow_summary=follow_stats()
 observation_rows=[];observation_summary=observation_stats()
 lyrics_rows=[];lyrics_rejected=0;lyrics_over=0
 lyrics_fragments=[]
 for path in a.logs:
  paths=sorted(set(path.glob('mutwindown-*.log')) | set(path.glob('lyric-events-*.log')) | set(path.glob('lyrics/lyric-events-*.log'))) if path.is_dir() else [path]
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
   fragments=LyricsFragments();lyrics_fragments.append(fragments)
   with stream:
    while True:
     line=stream.readline(65537)
     if not line:break
     fragment,complete=fragments.accept(line)
     if fragment and complete is None:continue
     if complete is not None:line=complete
     if re.search(r'(?:^|\s)v=12(?:\s|$)',line) and (' | music_diag | ' in line or ' event=music_diag ' in line):
      parsed=lyrics_source_row(line)
      if parsed is None:lyrics_rejected+=1
      elif len(lyrics_rows)>=8192:lyrics_over+=1
      else:lyrics_rows.append(parsed)
      while line and not line.endswith('\n'):line=stream.readline(65537)
      continue
     if candidate_identifiable(line) or owner_identifiable(line) or frame_identifiable(line) or album_identifiable(line) or pause_identifiable(line):
      while line and not line.endswith('\n'):line=stream.readline(65537)
      continue
     if len(line)>65536 or not line.endswith('\n'):
      if observation_identifiable(line):observation_summary['truncated']+=1
      else:rejected+=1
      if ' | music_follow | ' in line:follow_summary['truncated']+=1
      while line and not line.endswith('\n'):line=stream.readline(65537)
      continue
     if ' | music_follow | ' in line:
      follow_append(line,follow_rows,follow_summary);continue
     if observation_identifiable(line):
      observation_append(line,observation_rows,observation_summary);continue
     if ' | music_diag | ' not in line:continue
     text=line.split(' | music_diag | ',1)[1].split(' [ssLog_recovered',1)[0].strip()
     parts=text.split(); row=dict(x.split('=',1) for x in parts if '=' in x)
     if row.get('v')=='4':
      if valid_search(row,parts):search_rows.append(row)
      else:search_rejected+=1
      continue
     if row.get('v')=='3':
      if valid_availability(row,parts):availability_rows.append(row)
      else:rejected+=1
      continue
     numeric=[f for f in FIELDS if f not in ['process','source','package','stage','reason']]
     expected_package=row.get('source','').removeprefix('app:') if row.get('source','').startswith('app:') else 'none'
     expected_fields=FIELDS[:-1] if row.get('v')=='1' else FIELDS
     valid_source=row.get('source') in SOURCES or (row.get('v')=='2' and row.get('source','').startswith('app:') and len(expected_package)<=255 and re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+',expected_package))
     valid_reason=row.get('reason') in REASONS[:34] or (row.get('v')=='2' and row.get('reason') in FETCH_REASONS.get(row.get('stage'),set()))
     if set(row)!=set(expected_fields) or len(parts)!=len(expected_fields) or row.get('v') not in ['1','2'] or not valid_source or row.get('package')!=expected_package or row.get('stage') not in (STAGES[:31]+STAGES[36:41] if row.get('v')=='2' else STAGES[:31]) or not valid_reason or not re.fullmatch(r'[0-9]{1,12}-[0-9]{1,22}',row.get('process','')) or any(not re.fullmatch(r'[0-9]{1,22}',row.get(f,'')) for f in numeric if f in expected_fields):
      rejected+=1;continue
     row.setdefault('source_overflow','0')
     rows.append(row)
   fragments.finish()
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
  if r['reason'] not in ['ok','observed','lyric_plain']:g['last_failure_reason']=r['reason']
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
 search_rows.sort(key=lambda r:(r['process'],int(r['mono_ms']),int(r['wall_ms'])))
 with (a.out/'search_diagnostics.csv').open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=FIELDS+SEARCH_FIELDS);w.writeheader();w.writerows(search_rows)
 search_result={'records':len(search_rows),'rejected_or_truncated':search_rejected,'outcomes':{name:sum(int(r['match_outcome'])==i for r in search_rows) for i,name in enumerate(['not_completed','no_match','ambiguous','matched'])},'limits':'rejected_or_truncated counts identifiable v4 validation rejections only; global truncated lines remain in legacy summaries. One bounded observation per real search attempt. returned_bucket=-1 means no parsed list; 4 means at least four, not the examined limit. v4 examined/pass counters support up to ten candidates in the new build; older builds examined at most three. v6 per-candidate details still cover only the first three and cannot explain all ten; match_outcome describes the full selection. Character counts use UTF-16 and Unicode format/control properties. Content and IDs are not exported. Partial counts can precede an exception; selection is not lyric availability, current selection, correct lyrics or visible pixels. Missing rows may reflect queue loss, suppression, process exit or retained log limits.'}
 (a.out/'search_diagnostics_summary.json').write_text(json.dumps(search_result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
 follow_write(a.out,follow_rows,follow_summary)
 (a.out/'music_arbitration.json').write_text(json.dumps(export_arbitration(a.logs),ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
 export_neta_control(a.logs,a.out)
 export_search_candidates(a.logs,a.out)
 export_strict_owner(a.logs,a.out)
 export_lyric_frames(a.logs,a.out)
 export_album_tie(a.logs,a.out)
 export_pause_boundary(a.logs,a.out)
 observation_write(a.out,observation_rows,observation_summary)
 lyrics_source_write(a.out,lyrics_rows,lyrics_rejected,lyrics_over,
  {name:sum(getattr(f,name) for f in lyrics_fragments) for name in ['incomplete','invalid','orphans']})
 print(json.dumps({'records':len(rows),'availability_records':len(availability_rows),'search_records':len(search_rows),'search_rejected':search_rejected,'rejected':rejected}))
if __name__=='__main__':main()
