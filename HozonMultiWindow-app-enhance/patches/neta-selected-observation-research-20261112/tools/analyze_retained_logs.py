"""Count only retained real records; no playback, generated input, app execution or tests."""
from pathlib import Path
from collections import Counter
import json,re
ROOT=Path(__file__).resolve().parents[1]
PROCESS='10370-35497330791230'

def rows(name):
    out=[]
    path=ROOT/'inputs/car1-0731'/name
    for number,line in enumerate(path.read_text(encoding='utf-8-sig').splitlines(),1):
        parts=line.split(' | ',2)
        if len(parts)!=3: continue
        # Recovery-store suffixes are transport metadata, not original event fields.
        payload=parts[2].split(' [ssLog_recovered',1)[0]
        fields=dict(re.findall(r'(?<!\S)([a-zA-Z0-9_]+)=([^\s]+)',payload))
        out.append({'file':name,'line':number,'written_at':parts[0],'tag':parts[1],**fields})
    return out

music=rows('music-current.stdout.txt')
diag=[x for x in music if x['tag']=='music_diag' and x.get('process')==PROCESS]
follow=[x for x in music if x['tag']=='music_follow']
events=[x for x in rows('events-current.stdout.txt') if x.get('process')==PROCESS]
health=[x for x in rows('health-current.stdout.txt') if x.get('process')==PROCESS]
stages=Counter(x.get('stage','')+'/'+x.get('reason','') for x in diag)
important={'request_started','search_diagnostic','request_failed','request_matched','document_accepted','browser_close'}
report={'schema':'neta-retained-observation-v1','target_package':'com.hozonauto.multiwindow','target_process':PROCESS,
 'capture_atomic':False,'music_rows':len(music),'music_diag_target':len(diag),
 'music_diag_stage_reason_counts':dict(sorted(stages.items())),
 'follow_total':len(follow),'follow_pid_reason_counts':dict(sorted(Counter(x.get('pid','')+'/'+x.get('reason','') for x in follow).items())),
 'current_follow_rows':[x for x in follow if x.get('pid')=='10370'],
 'important_music_rows':[x for x in diag if x.get('stage') in important],
 'events_target':len(events),'events_stage_reason_counts':dict(sorted(Counter(x.get('stage','')+'/'+x.get('reason','') for x in events).items())),
 'health_target':len(health),'health_last':health[-1] if health else None,
 'limits':['No exact user cleanup/reopen/click boundary.','No raw metadata or search candidate text.',
           'Old reason9 does not identify the null-state package or its relationship to selection.',
           'playing is a visited-prefix count before first-null return, not a global total.',
           'Draw and submission counters do not prove visible pixels.',
           'Retained bounded stores and tail capture are not a complete process history.']}
(ROOT/'evidence/RETAINED-LOG-ANALYSIS.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:report[k] for k in ['music_rows','music_diag_target','follow_total','follow_pid_reason_counts','events_target','health_target']},ensure_ascii=False))
