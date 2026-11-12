"""Export bounded numeric music_route v1 observations from existing local F10 files."""
import argparse, re, sys
from f10_contract import envelope, export_bounded, serialize

MAX_I64=(1<<63)-1
MAX_I32=(1<<31)-1
FIELDS=('v pid mono_ms observed_ms flow seq parent event reason source selected selection connection '
        'captured_selection captured_connection explicit captured_explicit card uid catalog external joined '
        'sessions playing root follower latest lease external_selected main count suppressed dropped').split()
FLAGS=('catalog','external','joined','root','follower','latest','lease','external_selected')
EVENTS={1:'oem_notice_in',2:'oem_pending',3:'oem_delivery',4:'oem_arbitration',5:'oem_commit',
        6:'public_not_joined',7:'public_follow',8:'metadata_in',9:'metadata_delivery',10:'metadata_replay',
        11:'info_gate',12:'holder_gate',13:'snapshot'}
REASONS={
 1:{0:'received',1:'non_oem'},2:{0:'pending'},
 3:{1:'expired',2:'explicit_changed',3:'root_changed',4:'follower_wait',5:'pending_changed',
    6:'superseded_notice',7:'catalog_absent',8:'not_joined',9:'not_latest',10:'arbitration_rejected',11:'lifecycle_clear'},
 5:{0:'follow_oem_returned_true',1:'follow_oem_returned_false'},6:{0:'same_scan_rejected'},
 7:{0:'starting_bind',1:'follower_inactive',2:'not_joined',3:'not_permitted',4:'reused_follow_token',
    5:'reused_explicit_route',6:'same_selected_intent_wait',7:'browser_closed',8:'bind_returned_true',9:'exception'},
 8:{0:'qualified_packet',1:'null_value',2:'source_read_failed',3:'non_oem',4:'metadata_gate_rejected'},
 9:{0:'callback_returned',1:'stamp_stale',2:'metadata_gate_rejected',3:'age_rejected',4:'revision_before_callback',
    5:'revision_after_callback',6:'pending_replaced',7:'cancel'},
 10:{0:'callback_returned',1:'callback_failed'},
 11:{0:'allowed',1:'null_value',2:'external_selected',3:'metadata_gate_rejected',4:'reflection_failed'},
 12:{0:'oem_branch_passthrough',1:'holder_lease_rejected',2:'external_render_branch',3:'holder_mismatch'},
 13:{0:'requested',1:'timeout',2:'callback_returned',3:'cancel',4:'initial_current_rejected',5:'constructor_failed',
     6:'worker_queue_rejected',7:'delivery_freshness_composite',8:'host_identity_binder_composite',
     9:'failed_or_null',10:'source_mismatch',11:'revision_or_latest',12:'reflection_failed',
     13:'worker_preflight_composite',14:'active_superseded'}}
ARBITRATION_FACTS={0:'ok',1:'permission',2:'unreadable',3:'limit',9:'state_missing'}
FLOW_EVENTS={1:{1,2,3,4,5},2:{8,9,10,11,12,13},3:{6,7}}
PAIR=re.compile(r'([a-z_]+)=(-?[0-9]+)(?= |$)',re.ASCII)
GROUP_LIMIT=32
STAGE_LIMIT=16

def require(condition,reason):
    if not condition:raise ValueError(reason)

def parse_line(line):
    parsed=envelope(line,'music_route')
    if parsed is None:return None
    payload,timestamp,recovery=parsed
    pairs=PAIR.findall(payload)
    require(not PAIR.sub('',payload).strip(),'non_numeric_or_trailing_data')
    require(len(pairs)==len(FIELDS) and len({k for k,v in pairs})==len(pairs)
            and {k for k,v in pairs}==set(FIELDS),'field_set_or_duplicate')
    row={k:int(v) for k,v in pairs}
    require(all(v==str(row[k]) for k,v in pairs),'noncanonical_integer')
    require(all(-(1<<63)<=v<=MAX_I64 for v in row.values()),'integer_range')
    require(row['v']==1 and row['flow'] in FLOW_EVENTS,'version_or_flow')
    event,reason=row['event'],row['reason']
    require(event in FLOW_EVENTS[row['flow']],'flow_event')
    require(0<row['pid']<=MAX_I32 and row['count']>0,'process_or_count')
    require(all(0<=row[k]<=MAX_I64 for k in ('mono_ms','seq','parent','selection','connection',
                                             'explicit','suppressed','dropped')),'counter_domain')
    require(all(-1<=row[k]<=MAX_I64 for k in ('observed_ms','captured_selection','captured_connection',
                                              'captured_explicit','card')),'capture_domain')
    require(row['observed_ms']==-1 or row['observed_ms']<=row['mono_ms'],'observed_after_record')
    require((row['captured_selection']==-1)==(row['captured_connection']==-1),'capture_pair')
    require(all(-(1<<31)<=row[k]<=MAX_I32 for k in ('source','selected')),'source_domain')
    require(all(-1<=row[k]<=MAX_I32 for k in ('uid','sessions','playing')),'scan_domain')
    require(all(row[k] in (-1,0,1) for k in FLAGS) and row['main'] in (0,1),'flag_domain')
    require(row['main']==1 or row['card']==-1,'off_main_card')
    require(row['sessions']==-1 or row['playing']==-1 or row['playing']<=row['sessions'],'scan_relation')
    require(row['flow']==2 or row['parent']==0,'parent_flow')
    require(event not in (8,9) or row['parent']==0,'native_parent')
    require(row['parent']==0 or row['seq']==0 or row['parent']<row['seq']
            or row['seq']==row['parent']==MAX_I64,'parent_sequence')
    if event==4:
        require(row['external_selected'] in (0,1),'arbitration_external_flag')
        if reason==0:
            name='follower_inactive';row['decision']='rejected';base=None
            require(row['follower']==0 and row['sessions']==row['playing']==-1,'inactive_facts')
        else:
            block,base=divmod(reason,32)
            require(block in (1,2,3) and base in ARBITRATION_FACTS,'arbitration_reason')
            require(block!=2 or base!=0,'external_reject_reason')
            require(row['follower']==1 and row['external_selected'] in (0,1),'arbitration_flags')
            require(row['sessions']>=0 and row['playing']>=0,'arbitration_scan')
            if block==1:require(row['playing']>0 or base!=0,'conflict_facts')
            if block==2:require(row['external_selected']==1,'external_reject_facts')
            if block==3:
                require(row['playing']==0 and (base==0 or row['external_selected']==0),'accepted_facts')
            row['decision']='accepted' if block==3 else 'rejected'
            name={1:'conflict',2:'external_unreadable',3:'accepted'}[block]+'_'+ARBITRATION_FACTS[base]
        row['arbitration_fact']=base
    else:
        require(reason in REASONS[event],'event_reason')
        name=REASONS[event][reason]
    if event==6:
        require(1<=row['sessions']<=64 and row['playing'] in (0,1) and row['uid']>=0,'not_joined_scan')
        require((row['catalog'],row['external'],row['joined']) in ((0,-1,-1),(1,0,-1),(1,1,0)),
                'not_joined_short_circuit')
        require(row['catalog']!=0 or row['source']==0,'absent_catalog_source')
    if event==5:
        require(all(row[k]==1 for k in ('root','follower','latest','catalog','joined')),'commit_guards')
    if event==12:
        require(row['lease']=={0:-1,1:0,2:1,3:1}[reason],'holder_lease_fact')
    row['event_name']=EVENTS[event];row['reason_name']=name
    row['f10_timestamp']=timestamp;row['f10_recovery']=recovery
    row['correlation_unknown']=row['seq']==0
    row['correlation_saturated']=row['seq']==MAX_I64 or row['parent']==MAX_I64
    return row

def summarize(result):
    # At most 32 groups * 16 numeric stage pairs. No row copies or growing sequence maps.
    groups={};untracked=unknown=saturated=0
    for index,row in enumerate(result['rows']):
        if row['seq']==0:unknown+=1;continue
        if row['correlation_saturated']:saturated+=1;continue
        # Never join separate capture files or speculate that a reused PID is one process.
        key=(row['input'],row['pid'],row['flow'],row['seq'])
        group=groups.get(key)
        if group is None:
            if len(groups)>=GROUP_LIMIT:untracked+=1;continue
            group={'input':key[0],'pid':key[1],'flow':key[2],'seq':key[3],
                   'parent':row['parent'],'first_record':index,'last_record':index,
                   'observed_rows':0,'stages':[],'stage_details_omitted':0,'ambiguous':False,
                   'arbitration_accepted_observed':False,'oem_commit_true_observed':False,
                   'public_bind_true_observed':False,'callback_return_observed':False}
            groups[key]=group
        group['last_record']=index;group['observed_rows']+=1
        if group['parent']!=row['parent']:group['ambiguous']=True
        stage=[row['event'],row['reason']]
        if stage not in group['stages']:
            if len(group['stages'])<STAGE_LIMIT:group['stages'].append(stage)
            else:group['stage_details_omitted']+=1
        if row['event']==4 and row.get('decision')=='accepted':group['arbitration_accepted_observed']=True
        if stage==[5,0]:group['oem_commit_true_observed']=True
        if stage==[7,8]:group['public_bind_true_observed']=True
        if stage in ([9,0],[10,0],[13,2]):group['callback_return_observed']=True
    for group in groups.values():
        observed={stage[0] for stage in group['stages']}
        group['stages_not_observed']=sorted(FLOW_EVENTS[group['flow']]-observed)
        group['parent_group_observed']=(group['input'],group['pid'],1,group['parent']) in groups if group['parent'] else False
    result['group_summary']={'group_limit':GROUP_LIMIT,'stage_limit':STAGE_LIMIT,'groups':list(groups.values()),
        'rows_without_group':untracked,'unknown_sequence_rows':unknown,'saturated_sequence_rows':saturated,
        'truncated':bool(untracked or any(g['stage_details_omitted'] for g in groups.values())),
        'pid_reuse_not_excluded':True,'missing_stages_are_not_failure_proof':True,
        'callback_return_is_not_holder_or_pixel_commit':True,'package_mapping_inferred':False}
    return result

def export(paths):
    return summarize(export_bounded(paths,'music_route',parse_line,'music-route-export-v1'))

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('inputs',nargs='+')
    result=export(parser.parse_args().inputs)
    sys.stdout.buffer.write(serialize(result))
    return 2 if result['stats']['rejected_rows'] or result['input_partial'] else 0
if __name__=='__main__':sys.exit(main())
