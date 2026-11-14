"""Bounded local reader for real music_oem_package v2 F10 rows. No device calls."""
from pathlib import Path
from datetime import datetime
import argparse,hashlib,json,re,sys

BASE=('v pid kind seq source event_ms main_ms field_state pkg meta_playing meta_new_state caller_uid callback_main read_us '
      'captured_selected captured_selection captured_connection selected selection connection stamp_same card helper rows '
      'oem_member app_member catalog candidate').split()
CANDIDATE=('candidate_wall_ms candidate_ms delta_ms candidate_origin candidate_reason sessions playing tokens candidate_pkg candidate_uid '
           'candidate_updated candidate_installed candidate_selection candidate_connection candidate_stamp_same package_equal').split()
TAIL=('worker_ms stored_oem_set stored_oem_state stored_oem_member stored_app_state stored_app_member pm pm_uid pm_enabled pm_updated pm_installed uid_equal '
      'updated_equal installed_equal signer_readable signer_match authority suppressed coalesced dropped').split()
PACKAGE=re.compile(r'(?:unknown|(?=[A-Za-z0-9_.]*\.)[A-Za-z0-9_.]+)',re.ASCII)
ENVELOPE=re.compile(r'(\d{4}-\d\d-\d\d \d\d:\d\d:\d\d\.\d{3}) \| music_oem_package \| (.*?)(?: \[ssLog_recovered failures=-?\d+ lock_contentions=-?\d+ last=[a-z_]+\])?\r?\n',re.ASCII)
def parse(line):
    if '| music_oem_package |' not in line:return None
    match=ENVELOPE.search(line)
    if match is None:raise ValueError('envelope_or_incomplete')
    datetime.strptime(match[1],'%Y-%m-%d %H:%M:%S.%f')
    words=match[2].split(' ');pairs=[word.split('=') for word in words]
    if any(len(pair)!=2 for pair in pairs):raise ValueError('field_pair')
    values=dict(pairs)
    if len(values)!=len(pairs):raise ValueError('duplicate')
    if values.get('candidate') not in ['0','1']:raise ValueError('candidate_flag')
    expected=set(BASE+TAIL+(CANDIDATE if values['candidate']=='1' else []))
    if set(values)!=expected:raise ValueError('field_set')
    row={}
    for key,value in values.items():
        if key in ['pkg','candidate_pkg']:
            if len(value)>255 or PACKAGE.fullmatch(value) is None:raise ValueError('package_domain')
            row[key]=value
        else:
            if re.fullmatch(r'-?(?:0|[1-9][0-9]{0,18})',value) is None:raise ValueError('integer')
            number=int(value)
            if not -(1<<63)<=number<(1<<63) or str(number)!=value:raise ValueError('integer_domain')
            row[key]=number
    if row['v']!=2 or row['kind'] not in [0,1] or not 1<=row['source']<=10 or row['field_state'] not in range(10):raise ValueError('schema')
    if row['authority']!=-1:raise ValueError('unexpected_authority')
    for key in ['oem_member','app_member','catalog','stored_oem_set','stored_oem_member','stored_app_member','pm','pm_enabled','uid_equal','updated_equal','installed_equal','signer_readable','signer_match','meta_playing']:
        if row[key] not in [-1,0,1]:raise ValueError('flag_domain')
    if row['kind']==0 and (row['field_state']!=0 or row['pkg']!='unknown' or row['meta_playing']!=-1):raise ValueError('notice_has_metadata')
    if row['field_state']!=9 and row['pkg']!='unknown':raise ValueError('unknown_package')
    if not row['event_ms']<=row['main_ms']<=row['worker_ms']:raise ValueError('clock_order')
    for key in ['stored_oem_state','stored_app_state']:
        if row[key] not in [-1,0,1,2,3]:raise ValueError('preference_state_domain')
    for state,member in [('stored_oem_state','stored_oem_member'),('stored_app_state','stored_app_member')]:
        if row[state]!=3 and row[member]!=-1:raise ValueError('unknown_membership')
    if row['field_state']!=9 and (row['app_member']!=-1 or row['stored_app_member']!=-1):raise ValueError('package_unknown_membership')
    if row['candidate']:
        if row['candidate_origin'] not in [1,2] or row['candidate_stamp_same'] not in [-1,0,1]:raise ValueError('candidate_provenance')
        expected_delta=-1 if row['candidate_ms']<0 else row['event_ms']-row['candidate_ms']
        if row['delta_ms']!=expected_delta:raise ValueError('candidate_delta')
    for equal,worker,candidate in [('uid_equal','pm_uid','candidate_uid'),('updated_equal','pm_updated','candidate_updated'),('installed_equal','pm_installed','candidate_installed')]:
        known=row['candidate'] and row['package_equal']==1 and row['pm']==1 and row[worker]>=0 and row[candidate]>=0
        expected=(1 if row[worker]==row[candidate] else 0) if known else -1
        if row[equal]!=expected:raise ValueError('identity_unknown_or_comparison')
    row['f10_timestamp']=match[1]
    return row
def main():
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('inputs',nargs='+');parser.add_argument('--output',required=True);args=parser.parse_args()
    if len(args.inputs)>16:raise ValueError('input_argument_budget')
    result=dict(schema='music-oem-package-export-v2',rows=[],inputs=[],rejected=[],partial=False,omitted=0,unrelated=0,runtimePositiveSamplesRequired=True)
    remaining=40_000_000;lines=0;seen=set()
    for raw in args.inputs:
        path=Path(raw).resolve(strict=True)
        if path in seen:continue
        seen.add(path);digest=hashlib.sha256();consumed=0;physical=0
        with path.open('rb') as stream:
            while remaining>0 and lines<200000:
                data=stream.readline(min(4097,remaining))
                if not data:break
                digest.update(data);remaining-=len(data);consumed+=len(data);physical+=1;lines+=1
                reason=None
                if len(data)>4096 or not data.endswith(b'\n'):
                    reason='line_budget_or_incomplete'
                    while data and not data.endswith(b'\n') and remaining>0:
                        data=stream.readline(min(4097,remaining));digest.update(data);remaining-=len(data);consumed+=len(data)
                else:
                    try:
                        row=parse(data.decode('utf-8-sig' if physical==1 else 'utf-8'))
                        if row is None:result['unrelated']+=1;continue
                        row.update(input=len(result['inputs']),physical_line=physical)
                        if len(result['rows'])<4096:result['rows'].append(row)
                        else:result['omitted']+=1;result['partial']=True
                    except (ValueError,UnicodeDecodeError):reason='invalid_row'
                if reason:
                    if len(result['rejected'])<128:result['rejected'].append(dict(input=len(result['inputs']),physical_line=physical,reason=reason))
                    result['partial']=True
            if remaining<=0 or lines>=200000:result['partial']=True
        result['inputs'].append(dict(path=str(path),consumedBytes=consumed,sha256= digest.hexdigest(),physicalLines=physical))
    output=Path(args.output);data=(json.dumps(result,ensure_ascii=False,indent=2)+'\n').encode('utf-8')
    if len(data)>8_000_000:raise ValueError('output_budget')
    with output.open('xb') as stream:stream.write(data)
    print(json.dumps(dict(rows=len(result['rows']),rejected=len(result['rejected']),partial=result['partial'],output=str(output))))
if __name__=='__main__':main()
