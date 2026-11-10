"""Read explicit evidence, never invoke writers or create/modify evidence files.

Exit 0: explicitly requested structure/definition review only.
Exit 2: invalid schema/path/digest/bundle. Exit 3: behavior unverified.
Exit 4: a mechanically observed constraint was violated (not a root-cause claim).
No invocation of this CLI yields a behavioral or performance pass.
"""
import argparse
import hashlib
import json
import math
import os
import re
import stat
import sys
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
JSON_LIMIT = 4 * 1024 * 1024
FILE_LIMIT = 64 * 1024 * 1024
TOTAL_LIMIT = 256 * 1024 * 1024
READ_LIMIT = 1024 * 1024 * 1024
TIMING_LIMIT = 200000
VOLUME = 10000000
AGE = 259200000
MAX_FILES = {'F10': 2, 'F1': 5}
RECORD_LIMIT = {'F10': 32768, 'F1': 262144}
F10_PATTERN = r'mutwindown-[0-9]{8}-[0-9]{4}(?:-(?:0[1-9]|[1-9][0-9]+))?\.log'
F1_PATTERN = r'sr_full_log_[0-9_-]+\.txt'
LEGACY_F10 = {'mutwindown_1.log', 'mutwindown_2.log'}
HEADER = b'# Mutwindown rolling log v1 | rotation=2 files | max_bytes=10000000 | line=timestamp | tag | params | output\n'
CASE_IDS = ('capacity_legacy','utf8','clock_collision','age','lock',
            'failure_recovery','path','lifecycle','io_latency')
SCHEMA_KEYS = {'$schema','$id','$defs','$ref','title','description','type','enum',
               'const','properties','required','additionalProperties','items',
               'minItems','maxItems','minLength','maxLength','pattern','minimum',
               'maximum','anyOf'}

class Invalid(ValueError):
    pass

def unique_object(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise Invalid('duplicate JSON key: ' + key)
        result[key] = value
    return result

def parse_json(data, label):
    if len(data) > JSON_LIMIT:
        raise Invalid(label + ': JSON exceeds 4 MiB limit')
    try:
        return json.loads(data.decode('utf-8'), object_pairs_hook=unique_object,
                          parse_constant=lambda value: (_ for _ in ()).throw(
                              Invalid('non-finite JSON number: ' + value)))
    except (UnicodeError, ValueError, RecursionError) as error:
        raise Invalid(label + ': ' + str(error)) from error

def no_reparse(path):
    for component in reversed([path] + list(path.parents)):
        meta = component.lstat()
        if stat.S_ISLNK(meta.st_mode) or getattr(meta, 'st_file_attributes', 0) & 0x400:
            raise Invalid('symlink/reparse component rejected: ' + str(component))

def checked_root(value):
    root = Path(value)
    if not root.is_absolute() or str(root).startswith('\\\\'):
        raise Invalid('root must be an absolute local directory (no UNC)')
    no_reparse(root)
    if not root.is_dir():
        raise Invalid('root is not a directory')
    return root.resolve(strict=True)

def safe_name(name):
    if not isinstance(name, str) or not name or name in ('.','..'):
        raise Invalid('empty/dot file name')
    if any(ord(c) < 32 or c in '\\/:*?"<>|' for c in name) or name[-1] in ' .':
        raise Invalid('unsafe portable file name: ' + repr(name))
    base = name.split('.')[0].upper()
    if base in {'CON','PRN','AUX','NUL'} or re.fullmatch(r'(?:COM|LPT)[1-9]',base):
        raise Invalid('reserved file name: ' + name)

def safe_path(root, relative):
    if not isinstance(relative,str) or len(relative)>512 or relative.startswith('/'):
        raise Invalid('invalid evidence relative path')
    parts = relative.split('/')
    for part in parts:
        safe_name(part)
    target = root.joinpath(*parts)
    no_reparse(target)
    resolved = target.resolve(strict=True)
    if not resolved.is_relative_to(root) or not resolved.is_file():
        raise Invalid('path escapes root or is not a regular file: ' + relative)
    return resolved

def read_bounded(path, limit):
    with path.open('rb') as stream:
        if not stat.S_ISREG(os.fstat(stream.fileno()).st_mode):
            raise Invalid('not a regular file: ' + str(path))
        data = stream.read(limit+1)
    if len(data)>limit:
        raise Invalid('file exceeds read budget: ' + str(path))
    return data

def schema_review(node, root):
    if not isinstance(node,dict):
        raise Invalid('schema node is not an object')
    unknown = set(node) - SCHEMA_KEYS
    if unknown:
        raise Invalid('unsupported schema keywords: ' + repr(sorted(unknown)))
    if '$ref' in node:
        target = node['$ref']
        if not isinstance(target,str) or not target.startswith('#/$defs/') or target.count('/')!=2:
            raise Invalid('only direct local $defs references are supported')
        if target[8:] not in root['$defs']:
            raise Invalid('missing schema definition: ' + target)
    for key in ('properties','$defs'):
        for sub in node.get(key,{}).values():
            schema_review(sub,root)
    if 'items' in node:
        schema_review(node['items'],root)
    for sub in node.get('anyOf',[]):
        schema_review(sub,root)

def validate(value, rule, schema, location='$', depth=0):
    if depth>64:
        raise Invalid(location+': nesting limit exceeded')
    if '$ref' in rule:
        validate(value, schema['$defs'][rule['$ref'][8:]], schema, location, depth+1)
        return
    if 'anyOf' in rule:
        for sub in rule['anyOf']:
            try:
                validate(value,sub,schema,location,depth+1)
                break
            except Invalid:
                continue
        else:
            raise Invalid(location+': no anyOf branch matches')
    if 'const' in rule and (type(value) is not type(rule['const']) or value!=rule['const']):
        raise Invalid(location+': wrong constant')
    if 'enum' in rule and not any(type(value) is type(v) and value==v for v in rule['enum']):
        raise Invalid(location+': not in enum')
    types = {'object':dict,'array':list,'string':str,'integer':int,'boolean':bool,'null':type(None)}
    kind = rule.get('type')
    if kind and type(value) is not types[kind]:
        raise Invalid(location+': expected '+kind)
    if isinstance(value,dict):
        required = set(rule.get('required',[])) - set(value)
        if required:
            raise Invalid(location+': missing '+repr(sorted(required)))
        properties = rule.get('properties',{})
        if rule.get('additionalProperties') is False and set(value)-set(properties):
            raise Invalid(location+': unexpected properties '+repr(sorted(set(value)-set(properties))))
        for key in value.keys() & properties.keys():
            validate(value[key],properties[key],schema,location+'.'+key,depth+1)
    if isinstance(value,list):
        if len(value)<rule.get('minItems',0) or len(value)>rule.get('maxItems',10**9):
            raise Invalid(location+': array length out of range')
        if 'items' in rule:
            for index,item in enumerate(value):
                validate(item,rule['items'],schema,location+'['+str(index)+']',depth+1)
    if isinstance(value,str):
        if len(value)<rule.get('minLength',0) or len(value)>rule.get('maxLength',10**9):
            raise Invalid(location+': string length out of range')
        if 'pattern' in rule and re.search(rule['pattern'],value) is None:
            raise Invalid(location+': pattern mismatch')
    if type(value) is int:
        if value<rule.get('minimum',value) or value>rule.get('maximum',value):
            raise Invalid(location+': integer out of range')

def read_definitions():
    schema = parse_json(read_bounded(HERE/'evidence.schema.json',JSON_LIMIT),'schema')
    schema_review(schema,schema)
    cases = parse_json(read_bounded(HERE/'CASES.json',JSON_LIMIT),'CASES')
    inputs = parse_json(read_bounded(HERE/'INPUTS.json',JSON_LIMIT),'INPUTS')
    if [c['id'] for c in cases['cases']] != list(CASE_IDS):
        raise Invalid('case catalogue must have exactly nine fixed cases in contract order')
    c = cases['contracts']
    for key,value in {'volume_bytes':VOLUME,'max_files':MAX_FILES,'record_bytes':RECORD_LIMIT,
        'f1_age_ms':AGE,'f10_managed_pattern':F10_PATTERN,'f1_managed_pattern':F1_PATTERN,
        'f10_exempt_legacy':sorted(LEGACY_F10),'f1_matching_legacy_exempt':False,
        'max_create_attempts':32,'performance_threshold':'unknown','behavior_auto_pass':False,
        'f10_header':HEADER.decode('ascii')}.items():
        if c[key]!=value:
            raise Invalid('catalogue contract mismatch: '+key)
    here_root = checked_root(str(HERE))
    source_map = {}
    for item in inputs['inputs']:
        path = safe_path(here_root,item['path'])
        data = read_bounded(path,FILE_LIMIT)
        if len(data)!=item['size_bytes'] or hashlib.sha256(data).hexdigest()!=item['sha256']:
            raise Invalid('fixed source snapshot changed: '+item['id'])
        source_map[item['id']] = (item,len(data.decode('utf-8-sig').splitlines()))
    anchors = list(cases['common_anchors'])
    for case in cases['cases']:
        if not case['required_materials'] or not case['criteria'] or not case['unknown_boundaries']:
            raise Invalid('incomplete case catalogue: '+case['id'])
        anchors += case['anchors']
    for anchor in anchors:
        item,line_count = source_map[anchor['source_id']]
        if anchor['path']!=item['path'] or anchor['sha256']!=item['sha256'] or not (
                1<=anchor['start']<=anchor['end']<=line_count):
            raise Invalid('bad fixed source anchor: '+repr(anchor))
    receipt = parse_json(read_bounded(safe_path(here_root,source_map['static_receipt'][0]['path']),JSON_LIMIT),'receipt')
    if receipt['runtimeScenariosExecuted']!=[]:
        raise Invalid('selected historical receipt is no longer static-only')
    for source_id,name in [('f10_java','RoadTestLog.java'),('f1_java','SrLogStore.java')]:
        old = [i for i in receipt['currentInputs'] if i['path'].endswith('/'+name)]
        if len(old)!=1 or old[0]['sha256']!=source_map[source_id][0]['sha256']:
            raise Invalid('fixed Java does not match existing real receipt: '+source_id)
    return schema,cases,inputs,{'schema':'valid','case_count':len(CASE_IDS),
        'anchors_checked':len(anchors),'fixed_sources':len(source_map),
        'historical_runtime_scenarios':0,'scope':'syntax/structure/source binding only',
        'behavior':'unverified','performance_threshold':'unknown'}

class Bundle:
    def __init__(self,root,document,schema,expected_java):
        self.root,self.doc,self.schema = root,document,schema
        self.artifacts = {}
        self.paths = set()
        self.total = 0
        self.bytes_read = 0
        self.expected_java = expected_java
        self.missing = []
        self.checks = []
        self.inventory_selection_basis = {}
        self.artifact_results = []
        for artifact in document['artifacts']:
            aid = artifact['id']
            if aid in self.artifacts or artifact['path'].casefold() in self.paths:
                raise Invalid('duplicate artifact id/path: '+aid)
            if artifact['size_bytes']>FILE_LIMIT:
                raise Invalid('artifact exceeds 64 MiB limit: '+aid)
            self.total += artifact['size_bytes']
            if self.total>TOTAL_LIMIT:
                raise Invalid('bundle exceeds 256 MiB total artifact budget')
            self.artifacts[aid] = artifact
            self.paths.add(artifact['path'].casefold())
            self.bytes(aid)
            self.artifact_results.append({'id':aid,'path':artifact['path'],
                'role':artifact['role'],'size_bytes':artifact['size_bytes'],
                'sha256':artifact['sha256'],'integrity':'valid'})

    def bytes(self,aid):
        artifact = self.artifacts[aid]
        path = safe_path(self.root,artifact['path'])
        if self.bytes_read+artifact['size_bytes']>READ_LIMIT:
            raise Invalid('cumulative artifact read budget (1 GiB) exceeded')
        data = read_bounded(path,FILE_LIMIT)
        self.bytes_read += len(data)
        # Content rechecked on every read, not just the initial hash pass.
        if len(data)!=artifact['size_bytes'] or hashlib.sha256(data).hexdigest()!=artifact['sha256']:
            raise Invalid('artifact size/digest mismatch: '+aid)
        return data

    def need(self,aid,role,context):
        if aid is None or aid not in self.artifacts:
            self.missing.append(context+': missing '+str(aid))
            return False
        expected = [role] if isinstance(role,str) else role
        if self.artifacts[aid]['role'] not in expected:
            raise Invalid(context+': artifact '+aid+' has wrong role (expected '+repr(expected)+')')
        if self.artifacts[aid]['size_bytes']==0 and self.artifacts[aid]['role'] in {
                'environment','source_java','runtime_dex','generation_source',
                'operation_trace','recovery','timing_raw'}:
            self.missing.append(context+': empty required material: '+aid)
            return False
        return True

    def structured(self,aid,definition,context):
        if not self.need(aid,definition,context):
            return None
        value = parse_json(self.bytes(aid),context)
        validate(value,self.schema['$defs'][definition],self.schema,context)
        return value

    def check(self,context,name,ok,detail):
        self.checks.append({'context':context,'check':name,
                            'status':'satisfied' if ok else 'violated','detail':detail})

    def inventory(self,aid,run,context):
        value = self.structured(aid,'inventory',context)
        if value is None:
            return None
        commands = {c['id']:c for c in run['commands']}
        command = commands.get(value['capture_command_id'])
        capture_valid = command is not None and command['exit_code']==0
        if command is None or command['exit_code']!=0:
            self.missing.append(context+': successful inventory capture command missing')
        else:
            stdout_valid = self.need(command['stdout_id'],'command_stdout',context+'/capture stdout')
            stderr_valid = self.need(command['stderr_id'],'command_stderr',context+'/capture stderr')
            capture_valid = stdout_valid and stderr_valid
        if not value['complete']:
            self.missing.append(context+': inventory declares incomplete capture')
        names = set()
        captured_regular = set()
        for entry in value['files']:
            safe_name(entry['name'])
            if entry['name'] in names:
                raise Invalid(context+': duplicate inventory file name: '+entry['name'])
            names.add(entry['name'])
            if entry['kind']=='regular':
                if entry['sha256'] is None or not self.need(entry['content_id'],
                        ['file_capture','sentinel_capture'],context+'/'+entry['name']):
                    self.missing.append(context+': full bytes/hash absent: '+entry['name'])
                    continue
                actual = self.artifacts[entry['content_id']]
                if (actual['sha256'],actual['size_bytes'])!=(entry['sha256'],entry['size_bytes']):
                    raise Invalid(context+': inventory differs from captured full file: '+entry['name'])
                captured_regular.add(entry['name'])
        self.inventory_selection_basis[aid] = (value['complete'] and capture_valid,captured_regular)
        return value

    def managed(self,entry,channel):
        pattern = F10_PATTERN if channel=='F10' else F1_PATTERN
        return (re.fullmatch(pattern,entry['name']) is not None and entry['kind']=='regular'
                and entry['canonical_child'])

    def analyze_inventories(self,before,after,obs,run,context):
        channel = run['channel']
        after_map = {f['name']:f for f in after['files']}
        managed_before = [f for f in before['files'] if self.managed(f,channel)]
        managed_after = [f for f in after['files'] if self.managed(f,channel)]
        complete = before['complete'] and after['complete']
        if obs['outcome']=='written' and complete:
            self.check(context,'post_success_managed_count',len(managed_after)<=MAX_FILES[channel],
                {'observed':len(managed_after),'limit':MAX_FILES[channel],
                 'basis':'declared complete inventory; F1 matching legacy included'})
            self.check(context,'post_success_managed_volume_bytes',all(f['size_bytes']<=VOLUME for f in managed_after),
                {'limit_each':VOLUME,'files':[{'name':f['name'],'size_bytes':f['size_bytes']} for f in managed_after]})
        for original in before['files']:
            is_managed = self.managed(original,channel)
            # The sentinel flag never exempts a matching F1 managed volume.
            protected = (not is_managed and original['sentinel']) or (
                channel=='F10' and original['name'] in LEGACY_F10)
            if protected:
                current = after_map.get(original['name'])
                if original['sha256'] is None:
                    self.missing.append(context+': sentinel digest absent: '+original['name'])
                elif complete:
                    self.check(context,'protected_sentinel_unchanged',current is not None and
                        (current['sha256'],current['size_bytes'])==(original['sha256'],original['size_bytes']),
                        {'name':original['name'],'managed':False})
        eligible = obs['append_attempted'] and obs['writer_enabled'] and obs['message_present']
        for deletion in obs['deletions']:
            safe_name(deletion['name'])
            pattern = F10_PATTERN if channel=='F10' else F1_PATTERN
            self.check(context,'deletion_name_is_managed',re.fullmatch(pattern,deletion['name']) is not None,
                       {'name':deletion['name'],'reason':deletion['reason']})
            if deletion['reason']=='age':
                delta = deletion['at_wall_clock_ms']-deletion['mtime_ms']
                self.check(context,'age_delete_strict_and_append_only',channel=='F1' and eligible and delta>AGE,
                           {'name':deletion['name'],'age_ms':delta,'strict_gt_ms':AGE,
                            'future_mtime':delta<0,'note':'other deletion reasons evaluated separately'})
        if channel=='F1' and eligible and obs['outcome']=='written' and complete:
            expired = [f['name'] for f in managed_before if obs['wall_clock_ms']-f['mtime_ms']>AGE]
            attributed = {d['name'] for d in obs['deletions'] if d['reason']=='age' and
                          d['at_wall_clock_ms']-d['mtime_ms']>AGE}
            # The same name may be recreated after deletion. Absence alone is not identity proof.
            remaining_without_trace = [name for name in expired if name in after_map and name not in attributed]
            if remaining_without_trace:
                self.missing.append(context+': expired-name survival/recreation needs deletion attribution: '+repr(remaining_without_trace))
            if not remaining_without_trace:
                self.check(context,'expired_before_files_accounted_for_after_success',True,
                           {'expired_before':expired,'attributed_age_deletions':sorted(attributed),
                            'comparison':'now - mtime > 259200000','same_name_recreation_allowed':True,
                            'assumption':'single attributed append; reviewer must confirm raw trace'})
        expected = None
        before_basis = self.inventory_selection_basis.get(run['before_id'],(False,set()))
        selection_ready = before['complete'] and before_basis[0] and all(
            f['name'] in before_basis[1] for f in managed_before)
        if obs['outcome']=='written' and obs['record_bytes'] is not None and not selection_ready:
            self.missing.append(context+': preexisting volume choice unverified: complete valid before candidate inventory/capture missing')
        if obs['record_bytes'] is not None and selection_ready:
            # Model only preexisting compliant candidates. Oversize/old volumes are pruned first.
            candidates = [f for f in managed_before if f['size_bytes']<=VOLUME and
                          not(channel=='F1' and obs['wall_clock_ms']-f['mtime_ms']>AGE)]
            candidates.sort(key=lambda f:(f['mtime_ms'],f['name']))
            candidates = candidates[-MAX_FILES[channel]:]
            if channel=='F10':
                expected = next((f['name'] for f in reversed(candidates) if
                    f['size_bytes']+obs['record_bytes']+(len(HEADER) if f['size_bytes']==0 else 0)<=VOLUME),None)
            elif candidates and candidates[-1]['size_bytes']+obs['record_bytes']<=VOLUME:
                expected = candidates[-1]['name']
            if obs['outcome']=='written' and expected is not None:
                self.check(context,'preexisting_volume_choice',obs['selected_volume']==expected,
                    {'expected':expected,'observed':obs['selected_volume'],
                     'order':'mtime then Java digit/ASCII filename; newest first for F10, latest only for F1'})
        return {'managed_before':len(managed_before),'managed_after':len(managed_after),
                'managed_bytes_after':sum(f['size_bytes'] for f in managed_after),
                'directory_bytes_after':sum(f['size_bytes'] for f in after['files']),
                'inventory_completeness_is_capture_claim':True,
                'classification':[{'name':f['name'],'managed':self.managed(f,channel),
                    'sentinel_flag_does_not_exempt_managed':f['sentinel'] and self.managed(f,channel)}
                    for f in after['files']]}

    def records(self,obs,run,context):
        channel = run['channel']
        results = []
        if obs['outcome']=='written' and not obs['records']:
            self.missing.append(context+': no exact output record capture')
        for record in obs['records']:
            aid = record['artifact_id']
            if not self.need(aid,'record_output',context+'/record'):
                continue
            if record['kind']!='header':
                self.need(record['input_id'],'record_input',context+'/record input')
            data = self.bytes(aid)
            item = {'id':aid,'kind':record['kind'],'bytes':len(data)}
            if record['kind']=='header':
                self.check(context,'separate_f10_header',channel=='F10' and data==HEADER,
                           {'artifact_id':aid,'bytes':len(data),'record_budget_applies':False})
            elif record['kind']=='partial_failed_record':
                self.check(context,'partial_record_only_for_failed_append',obs['outcome']=='failed',{'artifact_id':aid})
                item['utf8_and_full_line']='unverified; partial failed writes are allowed'
            else:
                try:
                    decoded = data.decode('utf-8',errors='strict')
                    strict = True
                except UnicodeError:
                    decoded,strict = '',False
                self.check(context,'record_utf8_and_line_boundary',strict and data.endswith(b'\n') and
                    data.count(b'\n')==1 and b'\r' not in data,{'artifact_id':aid,'strict_utf8':strict})
                self.check(context,'full_record_byte_budget',len(data)<=RECORD_LIMIT[channel],
                           {'artifact_id':aid,'observed':len(data),'limit':RECORD_LIMIT[channel],
                            'includes_recovery_summary':True,'header_separate':True})
                self.check(context,'record_timestamp_and_tag',re.match(
                    r'^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.\d{3} \| [^\r\n]* \| ',decoded) is not None and
                    (channel!='F1' or re.match(r'^.{23} \| SR \| ',decoded) is not None),{'artifact_id':aid})
                if record['expect_truncated']:
                    self.check(context,'truncation_marker_present',' [truncated]' in decoded,{'artifact_id':aid})
                if record['recovery_summary_expected']:
                    self.check(context,'f10_recovery_summary_preserved',channel=='F10' and re.search(
                        r' \[ssLog_recovered failures=[0-9]+ lock_contentions=[0-9]+ last=[^\]\r\n]+\]\n$',decoded) is not None,
                        {'artifact_id':aid,'summary_within_full_record_budget':True})
                item['strict_utf8']=strict
            results.append(item)
        complete_records = [r for r in obs['records'] if r['kind']=='record' and r['artifact_id'] in self.artifacts]
        if obs['outcome']=='written' and obs['record_bytes'] is not None and len(complete_records)==1:
            self.check(context,'declared_record_bytes_match_capture',
                       self.artifacts[complete_records[0]['artifact_id']]['size_bytes']==obs['record_bytes'],
                       {'declared':obs['record_bytes']})
        return results

    def timings(self,aid,run,context):
        if not self.need(aid,'timing_raw',context):
            return {'sample_count':0,'groups':[],'threshold':'unknown','behavior':'unverified'}
        raw = self.bytes(aid)
        grouped = defaultdict(list)
        seen = set()
        count = 0
        entry_count = 0
        for index,line in enumerate(raw.splitlines(),1):
            if not line.strip():
                raise Invalid(context+': blank timing JSONL line '+str(index))
            if len(line)>16384:
                raise Invalid(context+': timing line exceeds 16 KiB')
            sample = parse_json(line,context+'/'+str(index))
            validate(sample,self.schema['$defs']['timing_sample'],self.schema,context+'/'+str(index))
            count += 1
            if count>TIMING_LIMIT:
                raise Invalid(context+': timing sample count exceeds 200000')
            if sample['sample_id'] in seen:
                raise Invalid(context+': duplicate timing sample id')
            seen.add(sample['sample_id'])
            if sample['end_ns']<sample['start_ns']:
                raise Invalid(context+': monotonic end precedes start')
            if sample['scope']=='entry_total':
                entry_count += 1
                if not sample['includes_wait'] or (run['channel']=='F1' and not sample['includes_f10_diagnostics']):
                    self.missing.append(context+': entry_total omits wait/F1 diagnostics: '+sample['sample_id'])
            key = tuple(sample[k] for k in ('group','thread','clock_domain','scope','stage'))
            grouped[key].append(sample['end_ns']-sample['start_ns'])
        if count==0 or entry_count==0:
            self.missing.append(context+': no complete entry_total monotonic samples')
        results=[]
        for key,values in sorted(grouped.items()):
            values.sort()
            quantile = lambda p: values[max(0,math.ceil(p*len(values))-1)]
            results.append(dict(zip(('group','thread','clock_domain','scope','stage'),key)) |
                {'n':len(values),'p50_ns':quantile(.50),'p95_ns':quantile(.95),
                 'p99_ns':quantile(.99),'max_ns':values[-1]})
        return {'artifact_id':aid,'sha256':self.artifacts[aid]['sha256'],
                'sample_count':count,'entry_total_samples':entry_count,'groups':results,
                'distribution':'original JSONL retained verbatim, each sample traceable by sample_id',
                'quantiles':'nearest rank, ceil(p*n), integer nanoseconds',
                'threshold':'unknown','performance':'unverified'}

    def run(self,run,case,context):
        start_missing,start_checks = len(self.missing),len(self.checks)
        if len(set(run['variant_ids']))!=len(run['variant_ids']) or set(run['variant_ids'])-set(case['variants']):
            raise Invalid(context+': unknown/duplicate variant ids')
        if any(run['channel'] not in case['variant_channels'][variant] for variant in run['variant_ids']):
            raise Invalid(context+': variant is not applicable to this channel')
        command_ids = [command['id'] for command in run['commands']]
        if len(command_ids)!=len(set(command_ids)):
            raise Invalid(context+': duplicate command ids')
        for command in run['commands']:
            self.need(command['stdout_id'],'command_stdout',context+'/command stdout')
            self.need(command['stderr_id'],'command_stderr',context+'/command stderr')
        self.need(run['environment']['artifact_id'],'environment',context+'/environment')
        origin = run['runtime_origin']
        if len(set(origin['java_ids']))!=2:
            raise Invalid(context+': exact two distinct Java sources required')
        for aid in origin['java_ids']:
            self.need(aid,'source_java',context+'/Java')
        observed_java = {self.artifacts[aid]['sha256'] for aid in origin['java_ids'] if aid in self.artifacts}
        origin_binding = 'exact_authoritative_java' if observed_java==self.expected_java else 'unverified_source_equivalence'
        if origin_binding!='exact_authoritative_java':
            self.missing.append(context+': actual Java differs/missing; declared path diff requires independent equivalence review')
        for aid in origin['dex_ids']:
            if self.need(aid,'runtime_dex',context+'/DEX') and not self.bytes(aid).startswith(b'dex\n'):
                raise Invalid(context+': runtime_dex is not a DEX file: '+aid)
        self.need(origin['generation_id'],'generation_source',context+'/build/generation')
        if origin['path_diff_id'] is not None:
            self.need(origin['path_diff_id'],'review_notes',context+'/path-only source differences')
        elif origin_binding!='exact_authoritative_java':
            self.missing.append(context+': path-only difference material missing')
        environment=run['environment']
        if environment['kind']=='emulator' and (environment['api_level']!=30 or environment['abi'] not in ('arm64-v8a','aarch64','ARM64')):
            self.missing.append(context+': emulator environment is outside API30 ARM64 contract')
        for role in case['special_material_roles']:
            if role=='recovery':
                if case['id']!='utf8' or (run['channel']=='F10' and 'recovery_summary' in run['variant_ids']):
                    self.need(run['recovery_id'],'recovery',context+'/recovery')
        before = self.inventory(run['before_id'],run,context+'/before')
        after = self.inventory(run['after_id'],run,context+'/after')
        obs = self.structured(run['observations_id'],'observations',context+'/observations')
        summary,record_results = None,[]
        if obs:
            self.need(obs['trace_id'],'operation_trace',context+'/raw trace')
            if obs['outcome']=='written':
                if not obs['append_attempted'] or (run['channel']=='F1' and
                        (not obs['writer_enabled'] or not obs['message_present'])):
                    raise Invalid(context+': written outcome contradicts append/F1 gate observations')
                if obs['record_bytes'] is None or obs['selected_volume'] is None:
                    self.missing.append(context+': written outcome lacks record length/selected volume')
            if obs['selected_volume'] is not None:
                safe_name(obs['selected_volume'])
            for name in obs['create_attempt_names']:
                safe_name(name)
            self.check(context,'create_attempt_limit',len(obs['create_attempt_names'])<=32,
                       {'observed':len(obs['create_attempt_names']),'max':32})
            if obs['host_exception_observed'] is True:
                self.check(context,'logging_exception_not_propagated',False,{'observed':True})
            elif obs['host_exception_observed'] is None:
                self.missing.append(context+': host exception observation unknown')
            if before and after:
                summary=self.analyze_inventories(before,after,obs,run,context)
            record_results=self.records(obs,run,context)
        timing=self.timings(run['timing_id'],run,context+'/timing')
        if case['id']=='io_latency':
            stages={g['stage'] for g in timing['groups'] if g['scope']=='stage'}
            missing_stages=sorted({'wait','lock','scan','encode','cleanup','write','diagnostics','close'}-stages)
            if missing_stages:
                self.missing.append(context+': timing stages absent (retain even zero/skip observations): '+repr(missing_stages))
            sample_groups={g['group'] for g in timing['groups']}
            for group in set(run['variant_ids'])-sample_groups:
                self.missing.append(context+': declared timing group has no raw sample: '+group)
        local_checks=self.checks[start_checks:]
        failed=any(c['status']=='violated' for c in local_checks)
        return {'id':run['id'],'channel':run['channel'],'declared_variants':run['variant_ids'],
                'materials':'incomplete' if self.missing[start_missing:] else 'present_requires_review',
                'missing_materials':self.missing[start_missing:], 'environment':run['environment'],
                'runtime_origin':origin,'source_binding':origin_binding,'commands':run['commands'],
                'inventory':summary,'records':record_results,'timings':timing,
                'mechanical_constraints':'violated' if failed else ('satisfied_for_available_observations' if local_checks else 'unverified'),
                'checks':local_checks,'behavior':'failed_observation' if failed else 'unverified',
                'note':'Captures/claims need independent contextual review; static/structural validity is not runtime proof.'}

def verify(root,manifest,schema,catalogue,inputs,structure_only):
    manifest_bytes=read_bounded(safe_path(root,manifest),JSON_LIMIT)
    manifest_sha=hashlib.sha256(manifest_bytes).hexdigest()
    document=parse_json(manifest_bytes,'manifest')
    validate(document,schema,schema)
    by_case={c['case_id']:c for c in document['cases']}
    if len(by_case)!=9 or set(by_case)!=set(CASE_IDS):
        raise Invalid('bundle needs each of nine cases exactly once')
    expected_java={item['sha256'] for item in inputs['inputs'] if item['id'] in ('f10_java','f1_java')}
    bundle=Bundle(root,document,schema,expected_java)
    results=[]
    all_run_ids=set()
    for case in catalogue['cases']:
        evidence=by_case[case['id']]
        if (evidence['state']=='not_run' and evidence['runs']) or (
                evidence['state']=='captured' and not evidence['runs']):
            raise Invalid(case['id']+': case state contradicts runs')
        if document['kind']=='static_reference' and evidence['runs']:
            raise Invalid('static_reference must not contain purported runtime runs')
        runs=[]
        for run in evidence['runs']:
            if run['id'] in all_run_ids:
                raise Invalid('duplicate run id: '+run['id'])
            all_run_ids.add(run['id'])
            runs.append(bundle.run(run,case,case['id']+'/'+run['id']))
        covered={(r['channel'],v) for r in runs for v in r['declared_variants']}
        uncovered=[{'channel':channel,'variant':v} for v in case['variants'] for channel in case['variant_channels'][v]
                   if (channel,v) not in covered]
        if not runs:
            bundle.missing.append(case['id']+': no real isolation run materials')
        failed=any(r['behavior']=='failed_observation' for r in runs)
        results.append({'case_id':case['id'],'declared_state':evidence['state'],
            'behavior':'failed_observation' if failed else 'unverified',
            'materials':'incomplete' if not runs or uncovered or any(r['materials']=='incomplete' for r in runs)
                        else 'present_requires_review',
            'uncovered_declared_variants':uncovered, 'runs':runs,
            'unknown_boundaries':case['unknown_boundaries']})
    # Rehash only explicit artifacts; no directory discovery. Detect input change during analysis.
    for aid in bundle.artifacts:
        bundle.bytes(aid)
    if hashlib.sha256(read_bounded(safe_path(root,manifest),JSON_LIMIT)).hexdigest()!=manifest_sha:
        raise Invalid('manifest changed during analysis')
    failed=any(c['status']=='violated' for c in bundle.checks)
    report={'tool':'verify_logging_evidence','version':1,'mode':'structure_only' if structure_only else 'evidence',
        'structure':'valid','integrity':'valid','bundle_kind':document['kind'],
        'root':str(root),'manifest':manifest,'manifest_sha256':manifest_sha,
        'artifacts':bundle.artifact_results,
        'declared_artifact_bytes':bundle.total,'artifact_bytes_read_and_hashed':bundle.bytes_read,
        'explicit_artifacts_and_manifest_final_hash_match_initial':True,
        'cases':results,'case_count':9,'run_count':len(all_run_ids),
        'missing_materials':bundle.missing,'behavior':'failed_observation' if failed else 'unverified',
        'performance_threshold':'unknown','performance':'unverified',
        'mechanical_constraints':'violated' if failed else ('unverified' if not bundle.checks else 'satisfied_for_available_observations'),
        'authenticity':'not established by digest; requires provenance and independent review',
        'limits':{'manifest_json_bytes':JSON_LIMIT,'artifact_bytes':FILE_LIMIT,
                  'total_artifact_bytes':TOTAL_LIMIT,'cumulative_artifact_read_bytes':READ_LIMIT,
                  'timing_samples_per_run':TIMING_LIMIT},
        'scope_limits':['No writer executed; no collection or network; only declared paths read.',
                        'No automatic behavioral pass, TOCTOU elimination, power-loss guarantee or performance pass.',
                        'Inventory completeness, runtime attribution and clock observations are capture claims.']}
    return report,4 if failed else (0 if structure_only else 3)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root',help='Absolute local evidence directory; no scanning')
    parser.add_argument('--manifest',help='Explicit portable relative manifest path under --root')
    parser.add_argument('--structure-only',action='store_true',help='Exit 0 means structure/integrity only')
    parser.add_argument('--check-definition',action='store_true',help='Read fixed schema, catalogue, anchors and six snapshots')
    args=parser.parse_args()
    try:
        schema,catalogue,inputs,definition=read_definitions()
        if args.check_definition:
            if args.root or args.manifest or args.structure_only:
                raise Invalid('--check-definition cannot be combined with evidence arguments')
            report,code=definition,0
        else:
            if not args.root or not args.manifest:
                raise Invalid('--root and --manifest are required for evidence validation')
            report,code=verify(checked_root(args.root),args.manifest,schema,catalogue,inputs,args.structure_only)
        report['exit_code']=code
        print(json.dumps(report,ensure_ascii=False,indent=2,allow_nan=False))
        return code
    except (Invalid,OSError,KeyError,TypeError,RecursionError) as error:
        print(json.dumps({'structure':'invalid','integrity':'not_accepted','behavior':'unverified',
                          'performance_threshold':'unknown','error':str(error),'exit_code':2},
                         ensure_ascii=False,indent=2))
        return 2

if __name__=='__main__':
    sys.exit(main())
