"""Strict bounded sr_observation v1 reader; explicit IDs only, no temporal joins."""
import collections
import datetime
import re
import sys
import _sr_observation_io as io

MISSING = -(1 << 63)
HEADER = ('request', 'call', 'source', 'stage', 'owner_hash', 'a', 'b', 'depth',
          'capture_start_ns', 'capture_end_ns', 'thread', 'root_source', 'phase',
          'nodes_started', 'nodes_complete', 'chain_end', 'owner_index', 'search_visited',
          'search_flags', 'capture_ordinal', 'request_link', 'event_ordinal', 'geometry_mask',
          'global_visible_result', 'global_visible_left', 'global_visible_top', 'global_visible_right',
          'global_visible_bottom', 'screen_x', 'screen_y', 'shown', 'attached')
NODE = ('identity_hash', 'resource_id', 'class_name_hash', 'parent_view_hash',
        'left', 'top', 'right', 'bottom', 'scroll_x', 'scroll_y', 'translation_x_bits',
        'translation_y_bits', 'scale_x_bits', 'scale_y_bits', 'rotation_bits', 'alpha_bits',
        'visibility', 'attached', 'layout_requested', 'owner_match',
        'matrix0_bits', 'matrix1_bits', 'matrix2_bits', 'matrix3_bits', 'matrix4_bits',
        'matrix5_bits', 'matrix6_bits', 'matrix7_bits', 'matrix8_bits',
        'window_x', 'window_y', 'window_visibility', 'acquired_mask', 'complete')
SOURCES = {0:'unlinked', 1:'sr_pdc_callback', 2:'fault_callback', 3:'small_fault_callback',
           4:'update_fault_state', 5:'set_override_page', 6:'refresh_adapter', 7:'refresh_card40'}
STAGES = {1:'ingress', 2:'dispatch_void_return', 3:'dispatch_throw', 4:'execute_enter',
          5:'execute_return', 6:'execute_throw', 7:'method_enter', 8:'method_exit_site',
          9:'method_throw', 10:'page_user_move_read', 11:'page_current_read',
          12:'page_field_write', 15:'original_predicate_or_exit_site', 17:'ancestry'}
CHAIN_END = {1:'complete_view_chain', 2:'node_cap', 3:'cooperative_time_budget',
             4:'surface_not_found', 5:'search_incomplete_no_surface', 6:'capture_exception', 7:'cycle'}
FIELDS = ('v','process','seq','mono_ns','wall_ms','kind','count','data',
          'request_dropped','event_dropped','scope_dropped','capture_dropped','capture_failed',
          'write_mono_ns','observed','lock_dropped','rate_dropped','queue_dropped','slot_dropped',
          'cap_dropped','capture_failures','io_failures_before','lock_contentions_before',
          'rotations_before','counters_at','local_losses_at','budget','snapshot','vehicle_event',
          'dispatch_acceptance','rt_events','rendered')
CONSTANTS = dict(v='1',counters_at='write',local_losses_at='commit',budget='shared_sr',
                 snapshot='sequential',vehicle_event='unknown',dispatch_acceptance='unknown',
                 rt_events='unknown',rendered='unknown')
ENVELOPE = re.compile(r'([0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{3}) \| sr_observation \| (.+)',re.ASCII)

def require(value, reason='invalid_stage_fields'):
    if not value: io.reject(reason)

def inrange(value, low, high): return low <= value <= high

def route(h):
    r,c,s,t,a,b,depth=h['request'],h['call'],h['source'],h['stage'],h['a'],h['b'],h['depth']
    require(1<=r<=128 and 1<=s<=7 and 1<=h['root_source']<=7 and h['request_link']==1)
    require(1<=h['event_ordinal']<=32 and h['owner_hash']!=MISSING)
    require(all(h[k]==MISSING for k in HEADER[12:20]+HEADER[22:]))
    if t==1:
        require(c==0 and depth==0 and s==h['root_source'])
        require((s in (1,3) and a in (0,1) and b==MISSING) or
                (s in (2,4) and a in (0,1) and b in (0,1)) or
                (s==5 and inrange(a,io.I32_MIN,io.I32_MAX) and b in (0,1)) or
                (s in (6,7) and a==b==MISSING))
    elif t in (2,3):
        require(c==depth==0 and s in (1,2,3) and a==(0 if t==2 else 1) and b==MISSING)
    elif t in (4,5,6):
        # Scope admission may fail on repeated execution; return/throw can then have call0.
        require(s in (1,2,3) and a==b==MISSING and ((1<=c<=16 and depth==1) or (t!=4 and c==depth==0)))
    else:
        require(1<=c<=16 and 1<=depth<=8 and 4<=s<=7)
        if t==7:
            require((s==4 and a in (0,1) and b in (0,1)) or
                    (s==5 and inrange(a,io.I32_MIN,io.I32_MAX) and b in (0,1)) or
                    (s in (6,7) and a==b==MISSING))
        elif t==8: require(1<=a<=({4:4,5:2,6:1,7:2}[s]) and b==MISSING)
        elif t==9: require(a==-1 and b==MISSING)
        elif t in (10,11,12):
            require(s==5 and b==MISSING and (a in (0,1) if t==10 else inrange(a,io.I32_MIN,io.I32_MAX)))
        else: io.reject('invalid_stage_fields')

def parse_record(raw):
    try: text=raw.decode('utf-8',errors='strict')
    except UnicodeError: io.reject('invalid_encoding')
    require(text.endswith('\n'),'unterminated_line')
    match=ENVELOPE.fullmatch(text[:-1].removesuffix('\r'));require(match,'invalid_envelope')
    timestamp,payload=match.groups()
    try: datetime.datetime.strptime(timestamp,'%Y-%m-%d %H:%M:%S.%f')
    except ValueError: io.reject('invalid_timestamp')
    recovery=None
    if ' [ssLog_recovered' in payload:
        m=io.RECOVERY.fullmatch(payload);require(m,'invalid_recovery')
        payload,failed,contended,reason=m.groups();require(reason in io.RECOVERY_REASONS,'unknown_recovery_reason')
        recovery=dict(failures=io.number(failed,1,io.I64_MAX),lock_contentions=io.number(contended,0,io.I64_MAX),last=reason)
        require(recovery['lock_contentions']<=recovery['failures'],'invalid_recovery')
    words=payload.split(' ');require(len(words)==len(FIELDS),'unknown_schema');v={}
    for name,word in zip(FIELDS,words):
        m=io.TOKEN.fullmatch(word);require(m and m[1]==name,'unknown_schema');v[name]=m[2]
    for name,value in CONSTANTS.items():require(v[name]==value,'unexpected_constant')
    process=io.PROCESS.fullmatch(v['process']);require(process,'invalid_process')
    io.number(process[1],1,io.I32_MAX);initialized=io.number(process[2],0,io.I64_MAX)
    for k in FIELDS:
        if k not in CONSTANTS and k not in ('process','data'):
            v[k]=io.number(v[k],MISSING if k=='wall_ms' else 0,io.I64_MAX)
    require(1<=v['seq']<=4096 and v['kind'] in (1,2) and 32<=v['count']<=848)
    require(v['observed']>=v['seq'],'invalid_observed_count')
    require(initialized<=v['mono_ns']<=v['write_mono_ns'],'invalid_time_order')
    tokens=v.pop('data').split(',');require(len(tokens)==v['count'])
    data=[io.number(t,MISSING,io.I64_MAX) for t in tokens]
    h=dict(zip(HEADER,data[:32]))
    require(0<=h['capture_start_ns']<=h['capture_end_ns']<=v['mono_ns'],'invalid_time_order')
    require(1<=h['thread']<=io.I64_MAX)
    for k in ('owner_hash','a','b'):
        require(h[k]==MISSING or inrange(h[k],io.I32_MIN,io.I32_MAX),'number_out_of_range')
    nodes=[]
    if v['kind']==1:
        require(v['count']==32 and h['stage'] in STAGES and h['stage']!=17)
        if h['stage']==15:
            require(1<=h['request']<=128 and 1<=h['call']<=16 and 1<=h['depth']<=8)
            require(h['root_source']==1 and h['source']==1 and h['request_link']==1)
            require(h['owner_hash']!=MISSING and 1<=h['event_ordinal']<=32)
            require(all(h[k]==MISSING for k in HEADER[12:20]+HEADER[22:]))
            # Original stage24 is the EP32 page index after setOverridePage returns.
            # Keep its page semantics separate from the predicate/argument booleans.
            require((h['a'] in (20,21,22,37) and h['b'] in (0,1)) or
                    (h['a']==24 and h['b'] in (0,1)) or
                    (h['a'] in (101,102) and h['b']==MISSING))
        else:route(h)
    else:
        require(h['stage']==17 and h['phase'] in (1,2) and h['a']==h['b']==h['event_ordinal']==MISSING)
        require(0<=h['nodes_complete']<=h['nodes_started']<=24 and h['chain_end'] in CHAIN_END)
        require(h['nodes_started']-h['nodes_complete'] in (0,1))
        require(v['count']==32+h['nodes_started']*34 and -1<=h['owner_index']<h['nodes_started'])
        require(0<=h['search_visited']<=64 and 0<=h['search_flags']<=7 and 1<=h['capture_ordinal']<=16)
        require(h['owner_hash']!=MISSING)
        gm=h['geometry_mask'];require(0<=gm<512)
        for bit,key in enumerate(HEADER[23:]):
            value=h[key];obtained=bool(gm & 1<<bit)
            require((obtained and inrange(value,io.I32_MIN,io.I32_MAX)) or (not obtained and value==MISSING))
        for key in ('global_visible_result','shown','attached'):require(h[key] in (MISSING,0,1))
        if h['global_visible_result']==0:require((gm & 30)==0)
        if h['global_visible_result']==1:require((gm & 30)==30)
        if h['phase']==2 or h['request']==0:
            require(h['request']==h['call']==h['depth']==h['source']==h['root_source']==h['request_link']==0)
        else:
            require(1<=h['request']<=128 and 1<=h['call']<=16 and h['source']==5 and 1<=h['root_source']<=7
                    and 1<=h['depth']<=8 and h['request_link']==1)
        if h['chain_end']!=6: require(h['nodes_started']==h['nodes_complete'])
        if h['chain_end']==2: require(h['nodes_started']==24)
        if h['chain_end'] in (4,5): require(h['nodes_started']==0 and h['owner_index']==-1)
        for index in range(h['nodes_started']):
            row=data[32+index*34:32+(index+1)*34];mask=row[32];complete=row[33]
            require(0<=mask<1<<32 and complete in (0,1))
            require(complete==(1 if index<h['nodes_complete'] else 0))
            if complete:require(mask==(1<<32)-1)
            for field,value in enumerate(row[:32]):
                obtained=bool(mask & 1<<field)
                require(obtained or value==MISSING)
                require(value==MISSING or inrange(value,io.I32_MIN,io.I32_MAX),'number_out_of_range')
                require(not obtained or value!=MISSING or field==3)
            for field in (17,18,19):require(row[field] in (MISSING,0,1))
            for field in (16,31):require(row[field] in (MISSING,0,4,8))
            if mask & 1<<19:require(row[19]==(1 if index==h['owner_index'] else 0))
            if mask & 1 and index==h['owner_index']:require(row[0]==h['owner_hash'])
            nodes.append(dict(values={k:(None if val==MISSING else val) for k,val in zip(NODE,row)},
                              obtained={k:bool(mask & 1<<i) for i,k in enumerate(NODE[:32])}))
    return dict(fields=v,metadata={k:(None if val==MISSING else val) for k,val in h.items()},nodes=nodes,
                request_key=None if h['request']==0 else [v['process'],h['request']],
                physicalVehicleEvent='unknown',causalEdgesInferred=False,rt_events='unknown',rendered='unknown',
                sink_timestamp_local=timestamp,sink_timezone='unknown',sink_recovery=recovery)

class ObservationScan(io.Scan):
    def observe(self,raw,location):
        if b' | sr_observation | ' not in raw:self.ignored+=1;return
        self.targets+=1
        try:row=parse_record(raw)
        except io.Reject as error:self.rejection(error.args[0],location);return
        v=row['fields'];key=(v['process'],v['seq'])
        if key in self.seq_values and self.seq_values[key]!=row:
            self.rejection('process_seq_conflict',location);return
        if v['process'] not in self.processes and len(self.processes)>=io.LIMITS['processes']:
            self.stop='processes_budget';self.stop_location=location;return
        if len(self.rows)>=io.LIMITS['observations']:
            self.stop='observations_budget';self.stop_location=location;return
        self.processes.add(v['process']);self.seq_values[key]=row
        self.rows.append(dict(type='observation',source=location,record=row,causalEdgesInferred=False))
    def summary(self,emitted):
        return dict(type='summary',observations_validated=len(self.rows),observations_emitted=emitted,
                    scanComplete=not self.stop and not self.incomplete and all(r['eof'] for r in self.inputs),
                    validationClean=not self.rejected,stop_reason=self.stop,stop_location=self.stop_location,
                    read_bytes=self.read_bytes,physical_lines=self.lines,ignored_lines=self.ignored,sr_tag_lines=self.targets,
                    inputs=self.inputs,rejected=dict(self.rejected),rejected_samples=self.samples,
                    io_errors=dict(self.io_errors),io_samples=self.io_samples,missingRecords='unknown',
                    causalEdgesInferred=False,runtimeVerified=False,realPositiveSampleVerified=False)

io.LIMITS={**io.LIMITS,'line_bytes':24*1024,'observations':512}
io.BOUNDARY=dict(type='boundary',schema='sr_observation_v1',exporter_version=1,limits=io.LIMITS,
                 snapshot='sequential',requestIdentity='local_callback_or_method_only',vehicle_event='unknown',
                 explicitRequestKeysOnly=True,causalEdgesInferred=False,runtimeVerified=False,
                 rt_events='unknown',rendered='unknown',missingRaw=MISSING,ancestorNodes=24,nodeStride=34)
io.Scan=ObservationScan
if __name__=='__main__':sys.exit(io.main())
