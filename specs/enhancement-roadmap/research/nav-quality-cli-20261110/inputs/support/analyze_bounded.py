from pathlib import Path
import json,collections,hashlib
PROJECT=Path(__file__).resolve().parents[4]/'HozonMultiWindow-app-enhance'
RAW=PROJECT/'.work/car1-v213-observation-20261109T132811681'
files=sorted(RAW.glob('*navcollect-*.jsonl-tail.stdout.txt'))
records={};health={};inputs=[];rejected=0
for file in files:
 data=file.read_bytes()
 if len(data)>131072:continue
 inputs.append({'path':str(file.relative_to(PROJECT)),'bytes':len(data),'sha256':hashlib.sha256(data).hexdigest()})
 for line in data.splitlines():
  try:item=json.loads(line)
  except (ValueError,UnicodeError):rejected+=1;continue
  if not isinstance(item,dict):continue
  if 'seq' in item and 'session' in item and 'valid' in item:
   records[(item['session'],item.get('generation'),item['seq'])]=item
  elif item.get('kind')=='health':health[(item.get('session'),item.get('elapsed_ms'))]=item
sessions={}
for (session,gen,seq),item in sorted(records.items()):
 s=sessions.setdefault(session,{'samples':0,'valid':0,'invalid':0,'invalidReasons':{},'workerOverlap':0,'overlapWithParallelThreadEvidence':0,'diagnosticTruncatedOrLost':0,'seqMin':seq,'seqMax':seq})
 s['samples']+=1;s['valid']+=item['valid'] is True;s['invalid']+=item['valid'] is not True
 s['seqMin']=min(s['seqMin'],seq);s['seqMax']=max(s['seqMax'],seq)
 reasons=[]
 for key in ['source_advanced','input_valid','send_returned','worker_returned']:
  if item.get(key) is not True:reasons.append(key)
 if item.get('source_time') is None:reasons.append('source_time_missing')
 if item.get('worker_overlap'):
  reasons.append('worker_overlap');s['workerOverlap']+=1
 for reason in reasons:s['invalidReasons'][reason]=s['invalidReasons'].get(reason,0)+1
 diag=item.get('diagnostics',{})
 events=diag.get('events',[])
 if not isinstance(events,list):events=[]
 # A recorded event with >1 active workers proves observed concurrency at that instant.
 # It does not prove original source timestamp atomicity or which output belongs to each worker.
 threads={event[3] for event in events if isinstance(event,list) and len(event)==15 and event[6]>1}
 if item.get('worker_overlap') and len(threads)>1:s['overlapWithParallelThreadEvidence']+=1
 if diag.get('overwritten',0) or diag.get('omitted',0) or diag.get('records_omitted',0) or diag.get('active_omitted',0):s['diagnosticTruncatedOrLost']+=1
result={'scope':'Existing bounded tail slices only; deduplicated by session/generation/seq; not full-file or whole-trip valid rate.','samples':len(records),'healthRows':len(health),'sessions':sessions,'unparseableFragments':rejected,'inputs':inputs,'productionChanged':False,'deviceActions':False,'unitTestsRun':False,'conclusion':'Concurrent workers conservatively invalidate association. This evidence does not authorize dropping the overlap gate or changing OEM task scheduling. Source capture, global output ownership and worker identity require separate root-cause review.'}
Path(__file__).with_name('RESULT.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'samples':len(records),'sessions':sessions},ensure_ascii=False))
