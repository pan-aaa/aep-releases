#!/usr/bin/env python3
"""Read nav JSONL or MWEnhance logs through an explicit manifest.

Use format=logcat for physical fragments. For a zip_member, bytes/sha256
describe that member. Use one identity_namespace across overlapping inputs.

No device access. Exit 0=complete reading, 3=incomplete, 2=invalid invocation.
Quality findings never establish Unity consumption or screen rendering.
"""
import argparse
import base64
from collections import Counter
from contextlib import ExitStack
import hashlib
from itertools import groupby
import json
import math
from pathlib import Path
import re
import sqlite3
import sys
import zipfile
import zlib

MAX_FILES = 6
MAX_FILE_BYTES = 200_000_000
MAX_TOTAL_BYTES = 1_200_000_000
MAX_LINES = 10_000_000
LINE_BYTES = 32_768
INDEX_BYTES = 256 * 1024 * 1024
OUTPUT_BYTES = 64 * 1024 * 1024
DRIVE_LINE_BYTES = 16384
DRIVE_VOLUME = re.compile(r'sr-drive-[0-3]\.jsonl')
MAX_SESSIONS = 100_000
LEGACY = re.compile(r'navcollect-[0-9a-f]{32}-[0-9]{8}\.jsonl')
V2 = re.compile(r'navcollect-v2-[0-9a-f]{32}-[0-9]{20}\.jsonl')
ENV_REVISIONS = ('sr-environment-20261212-r1', 'sr-environment-20261213-r2', 'sr-environment-20261214-r3')
RIBBON_REVISION = 'sr-ribbon-20261214-r1'
OBSERVE_REVISION = 'sr-drive-observe-20261215-r1'
GROUP_WIDTHS = {'lanes':14, 'decision':3, 'dynamic':10, 'static':5}
LOG_HEADER = re.compile(rb'\bmodule=(nav event=navcollect|sr event=geom_decision_pts) sink=logcat ')
LOG_ESCAPES = {'n':'\n','r':'\r','t':'\t','0':'\0','\\':'\\'}

def pairs(items):
    result = {}
    for key, value in items:
        if key in result:
            raise ValueError('duplicate JSON key')
        result[key] = value
    return result

def finite(text):
    value = float(text)
    if not math.isfinite(value):
        raise ValueError('nonfinite JSON number')
    return value

def reject(text):
    raise ValueError('nonstandard JSON number')

def parse(data):
    return json.loads(data, object_pairs_hook=pairs, parse_float=finite, parse_constant=reject)

def tri(value):
    return 'true' if value is True else 'false' if value is False else 'unknown'

def integer(value):
    return type(value) is int and 0 <= value <= 9_223_372_036_854_775_807

def unpack_drive(envelope, previous):
    codec = envelope.get('codec')
    if (set(envelope) != {'drive_log','codec','data'} or type(envelope['drive_log']) is not int
            or envelope['drive_log'] != 1 or codec not in ('zlib1','zlib1-prev')
            or not isinstance(envelope['data'], str)):
        raise ValueError('drive envelope')
    paired = codec == 'zlib1-prev'
    if paired and previous is None:
        raise ValueError('missing preceding environment')
    packed = base64.b64decode(envelope['data'], validate=True)
    decoder = zlib.decompressobj(zdict=previous[1]) if paired else zlib.decompressobj()
    raw = decoder.decompress(packed, DRIVE_LINE_BYTES + 1)
    if (not decoder.eof or decoder.unused_data or decoder.unconsumed_tail or len(raw) > DRIVE_LINE_BYTES
            or not raw.endswith(b'}\n') or raw.count(b'\n') != 1 or b'\r' in raw):
        raise ValueError('invalid drive line')
    row = parse(raw.decode('utf-8'))
    if not isinstance(row,dict) or row.get('drive_log') != 1 or 'codec' in row:
        raise ValueError('invalid drive body')
    if paired:
        environment = previous[0]
        if (row.get('kind') not in (None,'sample') or row.get('environment_seq') != environment.get('seq')
                or any(row.get(key) != environment.get(key) for key in
                       ('session','generation','drive_window','callback_ms','input','buildId','versionProfile','packageProfile'))):
            raise ValueError('drive pair mismatch')
    return row, raw

def drive_observation(obj):
    gear = obj.get('gear')
    callback = obj.get('callback_ms')
    window = obj.get('drive_window')
    if (not isinstance(gear, dict) or not integer(gear.get('property_id')) or gear['property_id'] != 289408000
            or not integer(callback) or not integer(window) or window == 0):
        return None
    read = gear.get('read_ms')
    if (not integer(read) or not 0 <= callback - read < 2200 or gear.get('state') != 'drive'
            or not integer(gear.get('raw')) or gear['raw'] != 8 or not integer(gear.get('drive_eligible'))
            or gear['drive_eligible'] != 1 or obj.get('drive_eligible') is not True):
        return None
    if obj.get('kind') == 'environment':
        capture = obj.get('capture')
        if (not isinstance(capture, dict) or capture.get('save_pending') is not False
                or any(capture.get(name) is not True for name in ('loaded','intent','accepting'))):
            return None
    elif obj.get('kind') not in (None, 'sample') or not integer(obj.get('environment_seq')):
        return None
    result = {'gear':{name:gear[name] for name in ('property_id','state','raw','read_ms')},
              'drive_eligible':True, 'drive_window':window}
    if 'drive_log' in obj:
        keys = ('buildId','versionProfile','packageProfile')
        if type(obj['drive_log']) is not int or obj['drive_log'] != 1 or not all(bounded_string(obj.get(name)) for name in keys):
            return None
        result.update({name:obj[name] for name in keys})
        result['drive_log'] = 1
    return result

def bounded_string(value, maximum=128):
    return isinstance(value, str) and 0 < len(value) <= maximum

def utf16_length(text):
    return len(text.encode('utf-16-le')) // 2

def log_payload(text, expected):
    def decode(match):
        return LOG_ESCAPES[match[1]]
    raw = re.sub(r'\\(.|$)', decode, text)
    if utf16_length(raw) != expected:
        raise ValueError('log length mismatch')
    return raw

def group_quality(group, part):
    if not isinstance(part, dict) or part.get('present') is False:
        return {'quality':'missing'}
    count, recorded, truncated, rows = (part.get(key) for key in ('count','recorded','truncated','rows'))
    if (part.get('present') is not True or not all(integer(value) for value in (count,recorded,truncated))
            or not isinstance(rows,list) or recorded != len(rows) or count != recorded + truncated
            or recorded > {'lanes':8,'decision':64,'dynamic':64,'static':16}[group]):
        return {'quality':'invalid'}
    complete = part.get('finite_complete') is True
    nonzero = 0
    for row in rows:
        if not isinstance(row,list) or len(row) != GROUP_WIDTHS[group]:
            return {'quality':'invalid'}
        if any(value is not None and type(value) not in (int,float)
               and not (group == 'dynamic' and index == 9 and type(value) is bool)
               for index,value in enumerate(row)):
            return {'quality':'invalid'}
        if None in row:
            complete = False
        elif any(value != 0 for value in row):
            nonzero += 1
    quality = ('empty' if not count else 'truncated' if truncated else 'incomplete' if not complete
               else 'nonzero' if nonzero else 'all_zero')
    return {'quality':quality, 'recorded':recorded, 'truncated':truncated, 'recorded_complete':complete,
            'nonzero_rows':nonzero if complete else None}

class Report:
    def __init__(self, output, locations=False, ribbon=None, environment=False, restore_drive=False, output_budget=OUTPUT_BYTES):
        self.output = output
        self.ribbon = ribbon
        self.ribbon_stream = (output/'RIBBON.jsonl').open('xb') if ribbon else None
        self.environment_stream = (output/'ENVIRONMENT.jsonl').open('xb') if environment else None
        self.drive_stream = (output/'DRIVE.jsonl').open('xb') if restore_drive else None
        self.output_budget = output_budget
        self.counts = Counter()
        self.examples = {}
        self.lengths = {'sample': Counter(), 'health': Counter()}
        self.files = []
        self.storage_metadata = []
        self.incomplete = False
        self.output_bytes = 0
        self.locations = locations
        self.session_count = 0
        self.property_window_count = 0
        self.detail = (output/'LOCATIONS.jsonl').open('xb')
        self.db = sqlite3.connect(output/'index.sqlite')
        self.db.execute('PRAGMA journal_mode=OFF')
        self.db.execute('PRAGMA synchronous=OFF')
        self.db.execute('PRAGMA temp_store=FILE')
        self.db.execute('PRAGMA cache_size=-8192')
        self.db.execute('PRAGMA page_size=4096')
        self.db.execute(f'PRAGMA max_page_count={INDEX_BYTES // 4096}')
        self.db.executescript('''
            CREATE TABLE fragments(namespace TEXT,pid INTEGER,session INTEGER,seq INTEGER,event TEXT,
              part INTEGER,header TEXT,start INTEGER,end INTEGER,payload TEXT,location TEXT,conflict INTEGER DEFAULT 0,
              PRIMARY KEY(namespace,pid,session,seq,event,part)) WITHOUT ROWID;
            CREATE TABLE environment_times(namespace TEXT,session TEXT,generation INTEGER,seq INTEGER,
              callback INTEGER,source INTEGER,digest TEXT,ambiguous INTEGER DEFAULT 0,
              PRIMARY KEY(namespace,session,generation,seq)) WITHOUT ROWID;
            CREATE TABLE identities(namespace TEXT, schema INTEGER, revision TEXT, session TEXT,
              generation INTEGER, seq INTEGER, digest TEXT, observations INTEGER DEFAULT 1,
              PRIMARY KEY(namespace,schema,revision,session,generation,seq,digest)) WITHOUT ROWID;
            CREATE TABLE receipts(namespace TEXT, session TEXT, seq INTEGER, start INTEGER,
              complete INTEGER, duration INTEGER, PRIMARY KEY(namespace,session,seq,start,complete)) WITHOUT ROWID;
            CREATE INDEX receipt_duration ON receipts(duration);
            CREATE TABLE sample_times(namespace TEXT,session TEXT,seq INTEGER,revision TEXT,generation INTEGER,
              queued INTEGER,callback INTEGER,ambiguous INTEGER DEFAULT 0,
              PRIMARY KEY(namespace,session,seq)) WITHOUT ROWID;
            CREATE TABLE property_windows(namespace TEXT, session TEXT, generation INTEGER, epoch INTEGER, property INTEGER,
              observations INTEGER DEFAULT 0, usable INTEGER DEFAULT 0, min_received INTEGER, max_received INTEGER,
              min_wall INTEGER, max_wall INTEGER, min_usable_raw REAL, max_usable_raw REAL,
              last_received INTEGER, last_raw TEXT, last_status INTEGER, min_snapshot INTEGER, max_snapshot INTEGER, health_records INTEGER DEFAULT 0,
              PRIMARY KEY(namespace,session,generation,epoch,property)) WITHOUT ROWID;
            CREATE TABLE sessions(namespace TEXT, session TEXT, samples INTEGER DEFAULT 0,
              health INTEGER DEFAULT 0, min_callback INTEGER, max_callback INTEGER,
              min_health INTEGER, max_health INTEGER, max_dropped INTEGER,
              max_failures INTEGER, max_diag_omitted INTEGER,
              max_diag_overwritten INTEGER, max_diag_slot_overflow INTEGER,
              PRIMARY KEY(namespace,session)) WITHOUT ROWID;
        ''')
        # These cursor queries must remain index scans, not unbudgeted temporary sorts.
        self.query_plans = {}
        for name,sql in {
                'gaps':'SELECT DISTINCT namespace,schema,revision,session,generation,seq FROM identities ORDER BY namespace,schema,revision,session,generation,seq',
                'receipts':'SELECT duration FROM receipts ORDER BY duration',
                'sessions':'SELECT * FROM sessions ORDER BY namespace,session'}.items():
            plan = [row[3] for row in self.db.execute('EXPLAIN QUERY PLAN '+sql)]
            if any('TEMP B-TREE' in row for row in plan):
                raise ValueError('query would use an unbudgeted temporary sort: '+name)
            self.query_plans[name] = plan

    def finding(self, kind, location, incomplete=False):
        self.counts[kind] += 1
        examples = self.examples.setdefault(kind, [])
        if len(examples) < 8:
            examples.append(location)
        self.incomplete |= incomplete

    def emit(self, value):
        if not self.locations:
            return
        self.write_record(self.detail, value)

    def write_record(self, stream, value):
        data = (json.dumps(value, ensure_ascii=False, separators=(',', ':'))+'\n').encode('utf-8')
        self.write_bytes(stream, data)

    def write_bytes(self, stream, data):
        if self.output_bytes + len(data) > self.output_budget - 2*1024*1024:
            self.finding('output_budget', {'bytes': self.output_bytes}, True)
            raise OverflowError('output_budget')
        stream.write(data)
        self.output_bytes += len(data)

    def fragment(self, raw, namespace, location):
        match = LOG_HEADER.search(raw)
        if not match or (match[1].startswith(b'sr ') and not self.ribbon):
            return
        try:
            prefix, separator, data = raw[match.start():].rstrip(b'\r\n').partition(b' | ')
            if not separator or len(prefix) > 1024 or len(data) > 1800:
                raise ValueError('fragment size')
            fields = pairs(token.split('=',1) for token in prefix.decode('ascii').split())
            if fields['encoding'] != 'backslash':
                raise ValueError('encoding')
            for name in ('pid','session','seq','wall_ms','parts','part','chars','escaped_chars','offset','end'):
                number = int(fields[name])
                if not integer(number):
                    raise ValueError('field range')
                fields[name] = number
            part, start, end = (fields.pop(key) for key in ('part','offset','end'))
            payload = data.decode('utf-8')
            if not (1 <= part <= fields['parts'] <= 32 and 0 <= start < end <= fields['escaped_chars'] <= LINE_BYTES
                    and 0 < fields['chars'] <= 16384 and end - start == utf16_length(payload)):
                raise ValueError('fragment bounds')
            key = (namespace, fields['pid'], fields['session'], fields['seq'], fields['event'], part)
            values = (json.dumps(fields,sort_keys=True), start, end, payload)
            inserted = self.db.execute('INSERT OR IGNORE INTO fragments VALUES (?,?,?,?,?,?,?,?,?,?,?,0)',
                                       (*key, *values, json.dumps(location)))
            if not inserted.rowcount:
                changed = self.db.execute('''UPDATE fragments SET conflict=1 WHERE
                    (namespace,pid,session,seq,event,part)=(?,?,?,?,?,?) AND (header,start,end,payload)<>(?,?,?,?)''',
                    (*key,*values))
                self.counts['logcat_conflict' if changed.rowcount else 'logcat_duplicate_part'] += 1
            self.counts['logcat_parts'] += 1
        except (ValueError,KeyError):
            self.finding('logcat_invalid_part',location)

    def assemble(self):
        cursor = self.db.execute('SELECT * FROM fragments ORDER BY namespace,pid,session,seq,event,part')
        for key, parts in groupby(cursor, key=lambda row:row[:5]):
            rows = list(parts)
            header = parse(rows[0][6])
            location = {**parse(rows[0][10]), 'log_seq':key[3], 'pid':key[1], 'log_session':key[2],
                        'log_event':key[4], 'log_wall_ms':header['wall_ms'],
                        'parts':[parse(row[10]) for row in rows]}
            for field in ('versionProfile','buildId','packageProfile','sourceRevision','identity_status'):
                location[field] = header.get(field,'unknown')
            if len(rows) != header['parts']:
                self.finding('logcat_missing_parts',{**location,'expected':header['parts'],'received':[row[5] for row in rows]})
                continue
            if (rows[-1][8] != header['escaped_chars'] or any(row[11] or row[6] != rows[0][6] or
                    row[5] != index+1 or row[7] != (rows[index-1][8] if index else 0) for index,row in enumerate(rows))):
                self.finding('logcat_inconsistent_parts',location)
                continue
            try:
                text = log_payload(''.join(row[9] for row in rows), header['chars'])
            except (ValueError,KeyError):
                self.finding('logcat_invalid_escape_or_length', location)
                continue
            if key[4] == 'geom_decision_pts':
                status, data = self.ribbon.replay(text)
                self.counts['ribbon_' + status] += 1
                if data is None:
                    self.finding('ribbon_rejected', {**location, 'reason':status})
                else:
                    self.write_record(self.ribbon_stream, {**location,**data})
                continue
            if not text.endswith('\n') or '\n' in text[:-1]:
                self.finding('logcat_record_boundary_invalid',location)
                continue
            try:
                obj = parse(text)
            except (ValueError,RecursionError):
                self.finding('logcat_json_invalid',location)
                continue
            self.counts['logcat_nav_reassembled'] += 1
            self.record(obj, text.encode('utf-8'), key[0], location)

    def property_record(self, obj, raw, namespace, location):
        # Separate callback observations from SR health/sample clocks and rendered-state claims.
        self.counts['vehicle_properties_diag'] += 1
        self.counts['vehicle_properties_diag_bytes'] += len(raw)
        if len(raw) > LINE_BYTES:
            self.finding('vehicle_properties_record_budget', location)
            return
        if obj.get('schema_version') != 2 or obj.get('contract_version') != 2:
            self.finding('vehicle_properties_contract_invalid', location)
            return
        session, gen, epoch, now = (obj.get(k) for k in ('session','generation','connection_epoch','snapshot_elapsed_ms'))
        if not bounded_string(session) or not all(integer(v) for v in (gen,epoch,now)):
            self.finding('vehicle_properties_identity_or_clock_invalid', location)
            return
        base = {**location,'namespace':namespace,'session':session,'generation':gen,'connection_epoch':epoch,
                'snapshot_elapsed_ms':now,'kind':'vehicle_properties_diag'}
        events = obj.get('events')
        if not isinstance(events,list) or len(events)>16:
            self.finding('vehicle_properties_events_budget',base)
            return
        # Producer health remains visible even with zero callbacks. Fixed field names avoid unbounded keys.
        health = {k:obj.get(k) for k in ('desired_enabled','connected','state','attempt','probe_token','last_error','register_attempted','received','queue_dropped',
            'discarded_old_run','diagnostic_write_failures','records_written','queue_depth','acquisition','health_period_ms','min_emission_interval_ms')}
        properties = obj.get('properties')
        if properties is not None:
            if not isinstance(properties,list) or len(properties)>3:
                self.finding('vehicle_properties_config_budget',base)
            else:
                health['properties']=properties
        allowed_states=frozenset(('disabled','starting','owner_start_failed','context_missing','connecting','configuring',
            'subscribed','partially_subscribed','subscription_unavailable','service_disconnected','connect_timeout',
            'connect_failed','manager_failed','registration_cleanup_failed','service_binder_changed_or_null'))
        state=obj.get('state')
        self.counts['property_probe_state_'+(state if isinstance(state,str) and state in allowed_states else 'unknown')] += 1
        if isinstance(properties,list) and len(properties)<=3:
            known={0x2140087d:'turn',0x21400590:'hazard',0x2160087b:'steering_angle'}
            seen=set()
            for prop in properties:
                pid=prop.get('property_id') if isinstance(prop,dict) else None
                label=known.get(pid) if type(pid) is int else None
                if label is None or pid in seen:
                    self.finding('vehicle_properties_config_identity_invalid',base)
                    continue
                seen.add(pid)
                for field,allowed in [('config',('not_checked','accepted','rejected','exception')),
                    ('registration',('not_attempted','attempting','registered','returned_false','exception'))]:
                    value=prop.get(field)
                    self.counts[label+'_'+field+'_'+(value if isinstance(value,str) and value in allowed else 'unknown')] += 1
                for field in ('registration_attempts','registration_failures','config_rejections','events_received','callback_errors'):
                    value=prop.get(field)
                    if integer(value): self.counts[label+'_max_'+field]=max(self.counts[label+'_max_'+field],value)
                key=(namespace,session,gen,epoch,pid)
                inserted=self.db.execute('INSERT OR IGNORE INTO property_windows(namespace,session,generation,epoch,property) VALUES (?,?,?,?,?)',key)
                self.property_window_count+=inserted.rowcount
                if self.property_window_count>MAX_SESSIONS: raise OverflowError('property_window_budget')
                self.db.execute('UPDATE property_windows SET health_records=health_records+1, min_snapshot=CASE WHEN min_snapshot IS NULL OR ?<min_snapshot THEN ? ELSE min_snapshot END, max_snapshot=CASE WHEN max_snapshot IS NULL OR ?>max_snapshot THEN ? ELSE max_snapshot END WHERE namespace=? AND session=? AND generation=? AND epoch=? AND property=?',(now,now,now,now,*key))
        for field in ('received','queue_dropped','discarded_old_run','diagnostic_write_failures','records_written','queue_depth'):
            value=obj.get(field)
            if integer(value): self.counts['property_probe_max_'+field]=max(self.counts['property_probe_max_'+field],value)
        self.counts['property_probe_connected_'+tri(obj.get('connected'))] += 1
        self.finding('vehicle_properties_health_observation',{**base,**health})
        if not events:
            self.counts['vehicle_properties_no_event_health'] += 1
        names = {0x2140087d:'turn',0x21400590:'hazard',0x2160087b:'steering_angle'}
        for event in events:
            if not isinstance(event,dict) or len(json.dumps(event,ensure_ascii=False,separators=(',',':')).encode('utf8'))>6144:
                self.finding('vehicle_properties_event_budget',base)
                continue
            pid = event.get('property_id')
            name = names.get(pid) if type(pid) is int else None
            if name is None:
                self.finding('vehicle_properties_unapproved_id',base)
                continue
            self.counts[name+'_event_observations'] += 1
            received, wall, seq, age = (event.get(k) for k in ('received_elapsed_ms','received_wall_ms','event_seq','age_ms'))
            if not all(integer(v) for v in (received,wall,seq,age)) or received>now or age!=now-received:
                self.finding('vehicle_properties_event_clock_invalid',{**base,'property_id':pid})
                continue
            value, raw_type, status, area = (event.get(k) for k in ('raw_value','raw_type','status','area'))
            if isinstance(value,str) and len(value)>64:
                self.finding('vehicle_properties_raw_string_budget',{**base,'property_id':pid})
                value=value[:64]
            typed = (raw_type=='java.lang.Float' and type(value) in (int,float) and abs(value)<=3.4028235e38 and math.isfinite(value)) if name=='steering_angle' else (raw_type=='java.lang.Integer' and type(value) is int and -2147483648<=value<=2147483647)
            valid = type(status) is int and status==0 and type(area) is int and area==0 and typed and type(event.get('connection_epoch')) is int and event.get('connection_epoch')==epoch
            reported = event.get('usable')
            usable = valid and reported is True
            if reported is True and not valid:
                self.finding('vehicle_properties_usable_invalid',{**base,'property_id':pid,'event_seq':seq})
            self.counts[name+'_usable_'+tri(reported)] += 1
            self.counts[name+'_status_'+('available' if type(status) is int and status==0 else 'unavailable' if type(status) is int and status==1 else 'error' if type(status) is int and status==2 else 'unknown')] += 1
            expected='unknown'
            if valid:
                if name=='turn': expected={0:'off',1:'left',2:'right'}.get(value,'unknown')
                elif name=='hazard': expected='on' if value==1 else 'off'
                else: expected='left' if value>0 else 'right' if value<0 else 'center'
            semantic=event.get('semantic')
            if semantic!=expected:
                self.finding('vehicle_properties_semantic_mismatch',{**base,'property_id':pid,'event_seq':seq,'reported':semantic,'expected':expected})
            self.counts[name+'_semantic_'+expected] += 1
            key=(namespace,session,gen,epoch,pid)
            inserted=self.db.execute('INSERT OR IGNORE INTO property_windows(namespace,session,generation,epoch,property) VALUES (?,?,?,?,?)',key)
            self.property_window_count+=inserted.rowcount
            if self.property_window_count>MAX_SESSIONS:
                raise OverflowError('property_window_budget')
            raw_number=value if usable else None
            raw_text=json.dumps(value,ensure_ascii=False,separators=(',',':'))
            self.db.execute('''UPDATE property_windows SET observations=observations+1, usable=usable+?,
                min_received=CASE WHEN min_received IS NULL OR ?<min_received THEN ? ELSE min_received END,
                max_received=CASE WHEN max_received IS NULL OR ?>max_received THEN ? ELSE max_received END,
                min_wall=CASE WHEN min_wall IS NULL OR ?<min_wall THEN ? ELSE min_wall END,
                max_wall=CASE WHEN max_wall IS NULL OR ?>max_wall THEN ? ELSE max_wall END,
                min_usable_raw=CASE WHEN ? IS NOT NULL AND (min_usable_raw IS NULL OR ?<min_usable_raw) THEN ? ELSE min_usable_raw END,
                max_usable_raw=CASE WHEN ? IS NOT NULL AND (max_usable_raw IS NULL OR ?>max_usable_raw) THEN ? ELSE max_usable_raw END,
                last_raw=CASE WHEN last_received IS NULL OR ?>=last_received THEN ? ELSE last_raw END,
                last_status=CASE WHEN last_received IS NULL OR ?>=last_received THEN ? ELSE last_status END,
                last_received=CASE WHEN last_received IS NULL OR ?>last_received THEN ? ELSE last_received END
                WHERE namespace=? AND session=? AND generation=? AND epoch=? AND property=?''',
                (int(usable),received,received,received,received,wall,wall,wall,wall,
                 raw_number,raw_number,raw_number,raw_number,raw_number,raw_number,
                 received,raw_text,received,status if type(status) is int and -9223372036854775808<=status<=9223372036854775807 else None,received,received,*key))
            observed={**base,**{k:event.get(k) for k in ('event_seq','connection_epoch','property_id','area','status','raw_type','float_bits',
                'source_timestamp_raw','received_elapsed_ms','received_wall_ms','age_ms','acquisition','usable','semantic')},
                'raw_value':value,'validated_usable':usable}
            self.finding(name+'_event_example',observed)
            self.emit(observed)
        self.emit({**base,**health,'events_observed':len(events)})

    def record(self, obj, raw, namespace, location):
        if not isinstance(obj, dict):
            self.finding('non_object', location)
            return
        kind = obj.get('kind')
        if obj.get('revision') in (ENV_REVISIONS[-1], RIBBON_REVISION, OBSERVE_REVISION) or 'drive_log' in obj:
            drive = drive_observation(obj)
            revisions = (ENV_REVISIONS[-1],) if kind == 'environment' else (RIBBON_REVISION, OBSERVE_REVISION)
            if drive is None or obj.get('revision') not in revisions:
                self.finding('drive_contract_invalid', location)
                return
            self.counts['drive_eligible_' + tri(drive['drive_eligible'])] += 1
            if 'drive_log' in drive:
                self.counts['drive_file_records'] += 1
                if self.drive_stream:
                    self.write_bytes(self.drive_stream, raw)
            location = {**location, **drive}
        if kind == 'vehicle_properties_diag':
            self.property_record(obj, raw, namespace, location)
            return
        if kind == 'steering_diag':
            self.counts['steering_diag'] += 1
            self.counts['steering_diag_bytes'] += len(raw)
            if len(raw) > 6144:
                self.finding('steering_record_budget', location)
            if obj.get('schema_version') != 1 or obj.get('contract_version') != 1 or obj.get('property_id') != 0x2160087b:
                self.finding('steering_contract_invalid', location)
                return
            if not integer(obj.get('generation')) or not integer(obj.get('connection_epoch')) or not integer(obj.get('snapshot_elapsed_ms')):
                self.finding('steering_identity_invalid', location)
            if obj.get('registration') != 'not_attempted_shared_listener_risk' or obj.get('register_result') is not None:
                self.finding('steering_registration_unexpected', location)
            areas = obj.get('areas')
            if not isinstance(areas, list) or len(areas) > 4:
                self.finding('steering_areas_invalid', location)
                return
            states = frozenset(('connection_not_observed','manager_null','config_pending','disconnected','collection_disabled',
                'connection_flag_false','permission_denied','polling','worker_exception','config_unknown',
                'config_lookup_illegal_argument','not_in_exposed_config','config_identity_mismatch','disconnected_during_config',
                'permission_name_exceeds_budget','config_not_readable','config_type_mismatch','area_count_outside_budget',
                'area_config_inconsistent','ready_no_value','config_or_permission_exception'))
            state = obj.get('state')
            self.counts['steering_state_' + state if isinstance(state,str) and state in states else 'steering_state_invalid'] += 1
            for area in areas:
                if not isinstance(area, dict):
                    self.finding('steering_area_invalid', location)
                    continue
                latest = area.get('latest')
                self.counts['steering_current_usable_' + tri(area.get('current_usable'))] += 1
                if isinstance(latest, dict):
                    if not integer(latest.get('age_ms')) or not integer(latest.get('received_elapsed_ms')):
                        self.finding('steering_time_invalid', location)
                    if area.get('current_usable') is True and (obj.get('connected') is not True or obj.get('poll_allowed') is not True or area.get('stale_by_diagnostic_age') is not False or area.get('last_result') != 'observed' or latest.get('id') != 0x2160087b or latest.get('area') != area.get('requested_area') or latest.get('status') != 0 or latest.get('raw_type') != 'java.lang.Float' or type(latest.get('raw_value')) not in (int,float)):
                        self.finding('steering_usable_invalid', location)
                    if type(latest.get('raw_value')) in (int,float) and latest.get('raw_value') == 0:
                        self.counts['steering_raw_zero'] += 1
                        if area.get('current_usable') is True:
                            self.counts['steering_usable_zero'] += 1
            if self.locations:
                self.emit({**location,'kind':'steering_diag','generation':obj.get('generation'),'connection_epoch':obj.get('connection_epoch'),'sample_seq':obj.get('sample_seq'),'snapshot_elapsed_ms':obj.get('snapshot_elapsed_ms')})
            return

        schema = obj.get('schema_version')
        if type(schema) is not int or schema not in (1, 2):
            self.finding('schema_unknown', location)
            return
        if kind == 'collection_state':
            keys = ('ok','requested','loaded','intent','save_pending','accepting','entry_ready')
            if (schema != 1 or len(raw) > 1024 or obj.get('action') not in ('load','save','gear')
                    or not bounded_string(obj.get('session')) or any(type(obj.get(key)) is not bool for key in keys)
                    or not all(integer(obj.get(key)) for key in ('generation','current_generation','elapsed_ms'))):
                self.finding('collection_state_invalid',location)
                return
            self.counts['collection_' + obj['action'] + '_ok_' + tri(obj['ok'])] += 1
            self.emit({**location, 'kind':kind, **{key:obj[key] for key in keys + ('session','generation',
                       'current_generation','elapsed_ms','action','channel','from_default','default_on',
                       'gear','drive_window','drive_written_ms',
                       'drive_cancelled','drive_failures','gear_skipped','control_log_failures') if key in obj}})
            return
        if kind == 'environment':
            self.counts['environment'] += 1
            self.counts['environment_bytes'] += len(raw)
            if len(raw) > 16384 or schema != 1 or obj.get('revision') not in ENV_REVISIONS:
                self.finding('environment_contract_invalid', location)
                return
            if (not bounded_string(obj.get('session')) or not integer(obj.get('seq'))
                    or not integer(obj.get('generation')) or not integer(obj.get('callback_ms'))
                    or obj.get('association') != 'callback_copy' or obj.get('input_atomic') is not False
                    or obj.get('source_time_unit') != 'unknown' or obj.get('output') is not None
                    or obj.get('unity_ack') is not None or obj.get('rendered') != 'unknown'
                    or type(obj.get('production_send_allowed')) is not bool):
                self.finding('environment_identity_invalid', location)
                return
            if type(obj.get('valid')) is not bool or obj.get('valid') is True and not (integer(obj.get('source_time'))
                    and obj.get('source_advanced') is True and obj.get('input_valid') is True
                    and obj.get('input_stable_copy') is True):
                self.finding('environment_validity_invalid', location)
                return
            self.counts['environment_valid_' + tri(obj.get('valid'))] += 1
            self.counts['environment_production_send_' + tri(obj.get('production_send_allowed'))] += 1
            input_data = obj.get('input')
            groups = {}
            for group in GROUP_WIDTHS:
                part = input_data.get(group) if isinstance(input_data, dict) else None
                self.counts['environment_' + group + '_present_' + tri(part.get('present') if isinstance(part, dict) else None)] += 1
                if isinstance(part, dict) and integer(part.get('truncated')):
                    self.counts['environment_' + group + '_truncated_rows'] += part['truncated']
                quality = group_quality(group, part)
                groups[group] = quality
                self.counts['environment_' + group + '_quality_' + quality['quality']] += 1
                if quality['quality'] == 'invalid' or (obj['revision'] in ENV_REVISIONS[1:] and
                        (not isinstance(part,dict) or part.get('quality') != quality['quality'])):
                    self.finding('environment_group_invalid', {**location, 'group':group})
            source_status = obj.get('source_status')
            if source_status not in ('missing','first','repeated','regressed','advanced',None):
                self.finding('environment_source_status_invalid', location)
                source_status = None
            self.counts['environment_source_' + (source_status or 'unspecified')] += 1
            capture = obj.get('capture') if isinstance(obj.get('capture'),dict) else {}
            switches = ('loaded','intent','accepting','save_pending','entry_ready')
            if obj['revision'] in ENV_REVISIONS[1:]:
                if (not all(type(capture.get(name)) is bool for name in switches) or not source_status
                        or obj.get('source_advanced') is not (source_status == 'advanced')
                        or (capture.get('interval_ms') is not None and not integer(capture['interval_ms']))):
                    self.finding('environment_capture_invalid', location)
            state = obj.get('state') if isinstance(obj.get('state'),dict) else {}
            for name in switches:
                self.counts['environment_' + name + '_' + tri(capture.get(name))] += 1
            for name in ('sLccBandOn','sNnpIconOn','sAdasAlwaysOn'):
                self.counts['environment_' + name + '_' + tri(state.get(name))] += 1
            source = obj.get('source_time')
            digest = hashlib.sha256(raw).hexdigest()
            self.db.execute('''INSERT INTO environment_times(namespace,session,generation,seq,callback,source,digest)
                VALUES (?,?,?,?,?,?,?) ON CONFLICT(namespace,session,generation,seq) DO UPDATE SET ambiguous=CASE
                WHEN callback IS NOT excluded.callback OR source IS NOT excluded.source OR digest IS NOT excluded.digest
                THEN 1 ELSE ambiguous END''',
                (namespace,obj['session'],obj['generation'],obj['seq'],obj['callback_ms'],source if integer(source) else None,digest))
            if self.locations or self.environment_stream:
                observation = {**location, 'kind': 'environment', 'session': obj['session'],
                           'generation': obj['generation'], 'seq': obj['seq'], 'namespace':namespace,
                           'revision':obj['revision'], 'source_time':source if integer(source) else None, 'source_time_unit':'unknown',
                           'source_status':source_status, 'groups':groups, 'sha256':digest,
                           'capture':{name:capture.get(name) for name in switches + ('interval_ms','callbacks',
                               'throttled','backoff_skipped','gear_skipped','busy_skipped','previous_write_seq','previous_write_ms','control_log_failures',
                               'drive_written_ms','drive_cancelled','drive_failures','system_skipped')},
                           'state':{name:state.get(name) for name in ('atomic','observed_ms','sPilotState','sNnpState',
                               'sLccBandOn','sNnpIconOn','sAdasAlwaysOn','sNamingMode')},
                           **{name:obj.get(name) for name in ('source_advanced','input_valid','input_stable_copy','dropped','failures')},
                           'callback_ms': obj['callback_ms'], 'valid': obj.get('valid'),
                           'production_send_allowed': obj['production_send_allowed']}
                self.emit(observation)
                if self.environment_stream:
                    rows = {group:input_data[group]['rows'] if summary['quality'] not in ('missing','invalid') else None
                            for group,summary in groups.items()}
                    self.write_record(self.environment_stream, {**observation, 'schema':'nav-offline-environment-v1',
                                      'wall_ms':obj.get('wall_ms'),'coordinate_frame':'unknown','coordinate_unit':'unknown',
                                      'input_atomic':False,'rows':rows,'output':None,'unity_ack':None,'rendered':'unknown'})
                    self.counts['environment_exported'] += 1
            return
        if kind == 'health' and schema == 2:
            kind, limit = 'health', 512
        elif kind == 'health':
            kind, limit = 'health', 512
        elif kind in (None,'sample') and 'seq' in obj and 'revision' in obj and 'input' in obj and 'output' in obj:
            kind, limit = 'sample', 16384
        else:
            self.finding('kind_unknown', location)
            return
        self.counts[kind] += 1
        self.counts[kind+'_bytes'] += len(raw)
        self.lengths[kind][min(len(raw), LINE_BYTES+1)] += 1
        if len(raw) > limit:
            self.finding(kind+'_record_budget', location)
        if kind == 'sample':
            self.counts['valid_'+tri(obj.get('valid'))] += 1
            output = obj.get('output')
            self.counts['output_valid_'+tri(output.get('valid') if isinstance(output, dict) else None)] += 1
            if isinstance(output, dict):
                rows = output.get('rows')
                if isinstance(rows, list):
                    nums = [n for row in rows if isinstance(row, list) for n in row if type(n) in (int, float)]
                    self.counts['output_nonzero' if any(n != 0 for n in nums) else 'output_zero_or_empty'] += 1
            input_data = obj.get('input')
            for group in ('lanes','decision','dynamic','static'):
                part = input_data.get(group) if isinstance(input_data,dict) else None
                if not isinstance(part,dict):
                    self.counts['input_'+group+'_unknown'] += 1
                elif part.get('present') is False:
                    self.counts['input_'+group+'_absent'] += 1
                elif integer(part.get('truncated')):
                    self.counts['input_'+group+'_truncated_row_observations'] += part['truncated']
                    if part['truncated']:
                        self.counts['input_'+group+'_records_with_truncation'] += 1
                else:
                    self.counts['input_'+group+'_truncation_unknown'] += 1
            for name in ('worker_overlap','worker_input_matched','send_returned','worker_returned'):
                self.counts[name+'_'+tri(obj.get(name))] += 1
        session = obj.get('session')
        if not bounded_string(session) or not integer(obj.get('generation')):
            self.finding('identity_invalid', location)
            return
        inserted = self.db.execute('INSERT OR IGNORE INTO sessions(namespace,session) VALUES (?,?)', (namespace, session))
        self.session_count += inserted.rowcount
        if self.session_count > MAX_SESSIONS:
            raise OverflowError('session_budget')
        time_key = 'callback_ms' if kind == 'sample' else 'elapsed_ms'
        time = obj.get(time_key)
        if not integer(time):
            self.finding('clock_unknown', location)
            time = None
        column = 'callback' if kind == 'sample' else 'health'
        self.db.execute(f'''UPDATE sessions SET {kind if kind == 'health' else 'samples'}={kind if kind == 'health' else 'samples'}+1,
            min_{column}=CASE WHEN min_{column} IS NULL OR ? < min_{column} THEN ? ELSE min_{column} END,
            max_{column}=CASE WHEN max_{column} IS NULL OR ? > max_{column} THEN ? ELSE max_{column} END,
            max_dropped=CASE WHEN ? THEN max(coalesce(max_dropped,0),?) ELSE max_dropped END,
            max_failures=CASE WHEN ? THEN max(coalesce(max_failures,0),?) ELSE max_failures END WHERE namespace=? AND session=?''',
            (time,time,time,time,integer(obj.get('dropped')),obj.get('dropped') if integer(obj.get('dropped')) else 0,
             integer(obj.get('failures')),obj.get('failures') if integer(obj.get('failures')) else 0,namespace,session))
        diag = obj.get('diagnostics')
        if isinstance(diag,dict) and type(diag.get('v')) is int and diag.get('v') == 1:
            values = [diag.get(a,diag.get(b)) for a,b in [('records_omitted','omit'),('overwritten','lost'),('slot_overflow','slots')]]
            self.db.execute('''UPDATE sessions SET
                max_diag_omitted=CASE WHEN ? THEN max(coalesce(max_diag_omitted,0),?) ELSE max_diag_omitted END,
                max_diag_overwritten=CASE WHEN ? THEN max(coalesce(max_diag_overwritten,0),?) ELSE max_diag_overwritten END,
                max_diag_slot_overflow=CASE WHEN ? THEN max(coalesce(max_diag_slot_overflow,0),?) ELSE max_diag_slot_overflow END
                WHERE namespace=? AND session=?''',(*(n for v in values for n in (integer(v),v if integer(v) else 0)),namespace,session))
            for name,value in zip(('record_omission','overwritten_events','slot_overflow'),values):
                self.counts['diagnostic_'+name+('_unknown_observations' if not integer(value) else '_nonzero_observations' if value else '_zero_observations')] += 1
        else:
            self.counts['diagnostics_missing_or_unknown'] += 1
        if kind == 'sample':
            revision, seq = obj.get('revision'), obj.get('seq')
            if not bounded_string(revision) or not integer(seq):
                self.finding('identity_invalid', location)
                return
            key = (namespace, 1, revision, session, obj['generation'], seq)
            digest = hashlib.sha256(raw).hexdigest()
            exists = self.db.execute('SELECT 1 FROM identities WHERE namespace=? AND schema=? AND revision=? AND session=? AND generation=? AND seq=? LIMIT 1', key).fetchone()
            duplicate = self.db.execute('SELECT 1 FROM identities WHERE namespace=? AND schema=? AND revision=? AND session=? AND generation=? AND seq=? AND digest=?', (*key,digest)).fetchone()
            if exists:
                self.finding('identity_duplicate' if duplicate else 'identity_conflict', location)
            self.db.execute('''INSERT INTO identities(namespace,schema,revision,session,generation,seq,digest) VALUES (?,?,?,?,?,?,?)
                ON CONFLICT(namespace,schema,revision,session,generation,seq,digest) DO UPDATE SET observations=observations+1''', (*key, digest))
            queued = obj.get('queued_ms') if integer(obj.get('queued_ms')) else None
            self.db.execute('''INSERT INTO sample_times(namespace,session,seq,revision,generation,queued,callback) VALUES (?,?,?,?,?,?,?)
                ON CONFLICT(namespace,session,seq) DO UPDATE SET ambiguous=CASE
                WHEN revision IS NOT excluded.revision OR generation IS NOT excluded.generation
                  OR queued IS NOT excluded.queued OR callback IS NOT excluded.callback THEN 1 ELSE ambiguous END''',
                (namespace,session,seq,revision,obj['generation'],queued,time))
            location = {**location, 'kind':kind, 'namespace':namespace, 'session':session,'generation':obj['generation'],'seq':seq,'sha256':digest,
                        'environment_seq':obj.get('environment_seq')}
            if revision == RIBBON_REVISION:
                score = obj.get('ribbon_score')
                if isinstance(score, dict) and score.get('v') == 1 and score.get('winner') in ('none','left','right','pair'):
                    self.counts['score_' + score['winner']] += 1
                    location['ribbon_score'] = score
                else:
                    self.finding('ribbon_score_missing_or_invalid', location)
            if revision in (RIBBON_REVISION, OBSERVE_REVISION):
                if self.ribbon_stream:
                    self.write_record(self.ribbon_stream, {**location,'schema':'nav-ribbon-sample-v1',
                        'callback_ms':time,'selection':obj.get('selection'),'output':obj.get('output'),
                        'valid':obj.get('valid'),'send_returned':obj.get('send_returned'),
                        'unity_ack':None,'rendered':'unknown'})
            receipt = tuple(obj.get(k) for k in ('previous_write_seq','previous_write_start_ms','previous_write_complete_ms'))
            if all(integer(v) for v in receipt) and receipt[0] > 0 and receipt[2] >= receipt[1]:
                self.db.execute('INSERT OR IGNORE INTO receipts VALUES (?,?,?,?,?,?)', (namespace,session,*receipt,receipt[2]-receipt[1]))
        else:
            location = {**location,'kind':kind,'namespace':namespace,'session':session,'elapsed_ms':time,
                        'generation':obj['generation'], **{name:obj.get(name) for name in ('gate','initialized','paused','current_sr')}}
        self.emit(location)

    def scan(self, item, totals):
        path = Path(item['path'])
        logcat = item.get('format') == 'logcat'
        info = {'id':item['id'],'path':str(path),'scope':item['scope'],'bytes':0,'lines':0,'sha256':None,
                'format':item.get('format','jsonl'),'zip_member':item.get('zip_member'),
                'volume_format':'drive' if DRIVE_VOLUME.fullmatch(path.name) else 'v2' if V2.fullmatch(path.name) else 'legacy' if LEGACY.fullmatch(path.name) else 'unknown',
                'storage_state':item.get('storage_state','unknown'),
                'storage_state_authority':'manifest assertion only; filename never proves a sealed or active role'}
        self.files.append(info)
        namespace = item.get('identity_namespace', 'input:'+item['id'])
        h = hashlib.sha256()
        try:
            before = path.stat()
            if path.is_symlink() or getattr(path, 'is_junction', lambda:False)():
                raise ValueError('linked input')
            if ('zip_member' not in item and before.st_size != item['bytes']) or before.st_size > MAX_FILE_BYTES:
                self.finding('input_bytes_mismatch_or_budget', {'input':item['id']}, True)
                return
            with ExitStack() as stack:
                if 'zip_member' in item:
                    archive = stack.enter_context(zipfile.ZipFile(path))
                    members = [entry for entry in archive.infolist() if entry.filename == item['zip_member']]
                    if len(members) != 1 or members[0].file_size != item['bytes']:
                        raise ValueError('missing, ambiguous or wrong size zip member')
                    stream = stack.enter_context(archive.open(members[0]))
                else:
                    stream = stack.enter_context(path.open('rb'))
                previous_environment = None
                while True:
                    raw = stream.readline(LINE_BYTES+1)
                    if not raw:
                        break
                    previous, previous_environment = previous_environment, None
                    location = {'input':item['id'],'line':info['lines']+1,'offset':info['bytes']}
                    totals['lines'] += 1
                    info['lines'] += 1
                    size = len(raw)
                    h.update(raw)
                    info['bytes'] += size
                    totals['bytes'] += size
                    if totals['lines'] > MAX_LINES or totals['bytes'] > MAX_TOTAL_BYTES or info['bytes'] > MAX_FILE_BYTES:
                        raise OverflowError('read_budget')
                    if size > LINE_BYTES:
                        # Drain long physical lines in fixed chunks without retaining their payload.
                        while not raw.endswith(b'\n'):
                            raw = stream.readline(LINE_BYTES+1)
                            if not raw: break
                            h.update(raw); info['bytes'] += len(raw); totals['bytes'] += len(raw)
                            if totals['bytes'] > MAX_TOTAL_BYTES or info['bytes'] > MAX_FILE_BYTES: raise OverflowError('read_budget')
                        self.finding('overlong_line', location, info['volume_format'] == 'drive')
                        continue
                    if logcat:
                        self.fragment(raw,namespace,location)
                        continue
                    if not raw.endswith(b'\n'):
                        self.finding('unterminated_tail', location, info['volume_format'] == 'drive')
                        continue
                    try:
                        obj = parse(raw.decode('utf-8',errors='strict'))
                    except (ValueError, UnicodeError, RecursionError):
                        self.finding('json_invalid', location, info['volume_format'] == 'drive')
                        continue
                    if isinstance(obj,dict) and 'codec' in obj and 'drive_log' in obj:
                        codec, stored = obj['codec'], len(raw)
                        try:
                            if stored > DRIVE_LINE_BYTES:
                                raise ValueError('oversize drive envelope')
                            obj, raw = unpack_drive(obj, previous)
                        except (ValueError, RecursionError, zlib.error):
                            self.finding('drive_decode_invalid', location, True)
                            continue
                        self.counts['drive_compressed'] += 1
                        self.counts['drive_paired'] += int(codec == 'zlib1-prev')
                        self.counts['drive_saved_bytes'] += len(raw) - stored
                        location = {**location,'codec':codec,'stored_bytes':stored,'decoded_bytes':len(raw)}
                    if (isinstance(obj,dict) and obj.get('drive_log') == 1 and obj.get('kind') == 'environment'
                            and len(raw) <= DRIVE_LINE_BYTES and obj.get('revision') == ENV_REVISIONS[-1]
                            and drive_observation(obj) is not None):
                        previous_environment = obj, raw
                    self.record(obj, raw, namespace, location)
                    if info['lines'] % 1024 == 0:
                        self.db.commit()
            after = path.stat()
            info['sha256'] = h.hexdigest()
            info['sha256_match'] = info['sha256'] == item['sha256']
            info['stable'] = (before.st_size,before.st_mtime_ns,before.st_ino,before.st_dev) == (after.st_size,after.st_mtime_ns,after.st_ino,after.st_dev)
            if not info['sha256_match'] or not info['stable'] or info['bytes'] != item['bytes']:
                self.finding('input_changed_or_sha_mismatch', {'input':item['id']}, True)
        except (OSError, ValueError, zipfile.BadZipFile) as e:
            self.finding('input_error', {'input':item['id'],'error':str(e)[:256]}, True)

    def metadata(self, item, kind):
        path = Path(item['path'])
        location = {'metadata':str(path),'kind':kind}
        try:
            limit = 32768 if kind == 'state' else 18432
            before = path.stat()
            if path.is_symlink() or getattr(path,'is_junction',lambda:False)() or before.st_size > limit:
                raise ValueError('metadata link or byte budget')
            with path.open('rb') as stream:
                raw = stream.read(limit+1)
            after = path.stat()
            if (len(raw) != item['bytes'] or len(raw) > limit or hashlib.sha256(raw).hexdigest() != item['sha256']
                    or (before.st_dev,before.st_ino,before.st_size,before.st_mtime_ns) != (after.st_dev,after.st_ino,after.st_size,after.st_mtime_ns)):
                raise ValueError('metadata sha/size/stability mismatch')
            if kind == 'state':
                if raw.startswith(b'version='):
                    text=raw.decode('ascii')
                    fields={}
                    for line in text.splitlines():
                        key,sep,value=line.partition('=')
                        if not sep or key in fields: raise ValueError('invalid Properties line/duplicate key')
                        fields[key]=value
                    required=('version','owner','next','active','active_size','generation','checksum')
                    if set(fields)!=set(required) or fields['version']!='2' or not re.fullmatch('[0-9a-f]{32}',fields['owner']):
                        raise ValueError('invalid Properties keys/version/owner')
                    for key in ('next','active_size','generation'):
                        if not re.fullmatch('0|[1-9][0-9]{0,18}',fields[key]) or not integer(int(fields[key])):
                            raise ValueError('invalid Properties numeric field')
                    active=fields['active']
                    if active and (not V2.fullmatch(active) or not active.startswith('navcollect-v2-'+fields['owner']+'-')):
                        raise ValueError('invalid Properties active owner/name')
                    if int(fields['active_size'])>MAX_FILE_BYTES or (not active and fields['active_size']!='0'):
                        raise ValueError('invalid Properties active size')
                    body=''.join(key+'='+fields[key]+'\n' for key in required[:-1])
                    if hashlib.sha256(body.encode('ascii')).hexdigest()!=fields['checksum']:
                        raise ValueError('invalid Properties checksum')
                    state={key:int(fields[key]) if key in ('version','next','active_size','generation') else fields[key] for key in required[:-1]}
                    self.storage_metadata.append({**location,'state_format':'properties-v2','state':state,
                        'authority':'preserved state snapshot only; not proof of payload integrity or sealed-volume completeness'})
                else:
                    obj = parse(raw.decode('utf-8'))
                    revision,body = obj['revision'],obj['body']
                    if not integer(revision) or not isinstance(body,str) or hashlib.sha256((str(revision)+'\n'+body).encode()).hexdigest() != obj['sha256']:
                        raise ValueError('invalid state checksum')
                    state = parse(body)
                    if not isinstance(state,dict):
                        raise ValueError('state body must be an object')
                    entries = state.get('entries')
                    if state.get('schema') != 2 or not isinstance(entries,list) or len(entries)>6:
                        raise ValueError('invalid state schema/entry count')
                    self.storage_metadata.append({**location,'revision':revision,'state':state,
                        'authority':'preserved snapshot only; payload identities must be checked on device under lock'})
            else:
                header,sep,suffix = raw.partition(b'\n')
                if not sep or len(header)>2048 or len(suffix)>16384:
                    raise ValueError('recovery evidence budget/format')
                obj = parse(header.decode('utf-8'))
                if not isinstance(obj,dict):
                    raise ValueError('recovery header must be an object')
                if obj.get('schema') != 2 or obj.get('event') != 'tail_suffix' or hashlib.sha256(suffix).hexdigest() != obj.get('suffix_sha256'):
                    raise ValueError('recovery suffix checksum')
                self.storage_metadata.append({**location,'header':obj,'suffix_bytes':len(suffix),'suffix_verified':True})
        except (OSError,ValueError,KeyError,TypeError,RecursionError) as e:
            self.finding('metadata_invalid',{**location,'error':str(e)[:256]},True)

    def finish(self):
        self.db.commit()
        self.detail.close()
        environment_gaps = Counter()
        previous = None
        for row in self.db.execute('''SELECT namespace,session,generation,seq,callback,source,ambiguous
                FROM environment_times ORDER BY namespace,session,generation,seq'''):
            if row[6]:
                environment_gaps['ambiguous_identity'] += 1
                previous = None
                continue
            if previous is not None and row[:3] == previous[:3]:
                delta = row[4] - previous[4]
                environment_gaps['intervals'] += 1
                environment_gaps['min_ms'] = min(delta,environment_gaps.get('min_ms',delta))
                environment_gaps['max_ms'] = max(delta,environment_gaps.get('max_ms',delta))
                environment_gaps['seq_unobserved'] += row[3] - previous[3] - 1
                environment_gaps['backward_or_equal' if delta <= 0 else 'lt_1000ms' if delta < 1000
                                 else 'le_3000ms' if delta <= 3000 else 'gt_3000ms'] += 1
                source = 'missing' if None in (row[5],previous[5]) else 'advanced' if row[5] > previous[5] else (
                    'repeated' if row[5] == previous[5] else 'regressed')
                environment_gaps['source_' + source] += 1
            previous = row
        sessions_path = self.output/'SESSIONS.jsonl'
        session_count = 0
        with sessions_path.open('xb') as stream:
            for row in self.db.execute('SELECT * FROM sessions ORDER BY namespace,session'):
                session_count += 1
                data = (json.dumps(dict(zip(('namespace','session','samples','health','min_callback_ms','max_callback_ms',
                    'min_health_ms','max_health_ms','max_cumulative_dropped','max_cumulative_failures',
                    'max_cumulative_diag_records_omitted','max_cumulative_diag_overwritten','max_cumulative_diag_slot_overflow'),row)),separators=(',',':'))+'\n').encode()
                if self.output_bytes + len(data) > self.output_budget - 2*1024*1024:
                    self.finding('output_budget',{},True); break
                stream.write(data); self.output_bytes += len(data)
        # SQL cursor order keeps exact gap detection on disk. Never turn unobserved seq into lost frames.
        gaps, previous = 0, None
        for row in self.db.execute('SELECT DISTINCT namespace,schema,revision,session,generation,seq FROM identities ORDER BY namespace,schema,revision,session,generation,seq'):
            if previous and row[:-1] == previous[:-1] and row[-1] > previous[-1]+1:
                gaps += row[-1]-previous[-1]-1
            previous = row
        receipt_count = self.db.execute('SELECT count(*) FROM receipts').fetchone()[0]
        delays = Counter()
        for ns,session,seq,start,complete in self.db.execute('SELECT namespace,session,seq,start,complete FROM receipts'):
            sample = self.db.execute('SELECT queued,callback,ambiguous FROM sample_times WHERE namespace=? AND session=? AND seq=?',(ns,session,seq)).fetchone()
            if not sample or sample[2] or sample[0] is None or start < sample[0]:
                delays['queue_wait_unknown_or_ambiguous'] += 1
            else:
                wait = start - sample[0]
                bucket = 'le_10' if wait<=10 else 'le_100' if wait<=100 else 'le_1000' if wait<=1000 else 'le_3000' if wait<=3000 else 'gt_3000'
                delays['queue_wait_ms_'+bucket] += 1
        callback_gaps = Counter()
        previous_sample = None
        for ns,session,seq,callback,ambiguous in self.db.execute('SELECT namespace,session,seq,callback,ambiguous FROM sample_times ORDER BY namespace,session,seq'):
            if previous_sample and previous_sample[:2] == (ns,session) and callback is not None and not ambiguous:
                gap = callback - previous_sample[2]
                callback_gaps['backward_or_equal' if gap<=0 else 'gt_3000ms' if gap>3000 else 'le_3000ms'] += 1
            previous_sample = (ns,session,callback) if callback is not None and not ambiguous else None
        durations = {}
        if receipt_count:
            for label, fraction in [('min',0),('p50',.5),('p95',.95),('p99',.99),('max',1)]:
                index = max(0, math.ceil(receipt_count*fraction)-1)
                durations[label] = self.db.execute('SELECT duration FROM receipts ORDER BY duration LIMIT 1 OFFSET ?', (index,)).fetchone()[0]
        property_path = self.output/'PROPERTY-WINDOWS.jsonl'
        with property_path.open('xb') as stream:
            for row in self.db.execute('SELECT * FROM property_windows ORDER BY namespace,session,generation,epoch,property'):
                item=dict(zip(('namespace','session','generation','connection_epoch','property_id','event_observations',
                    'validated_usable_observations','min_received_elapsed_ms','max_received_elapsed_ms',
                    'min_received_wall_ms','max_received_wall_ms','min_usable_raw','max_usable_raw',
                    'last_received_elapsed_ms','last_raw_json','last_status','min_snapshot_elapsed_ms','max_snapshot_elapsed_ms','health_records'),row))
                data=(json.dumps(item,ensure_ascii=False,separators=(',',':'))+'\n').encode('utf8')
                if self.output_bytes+len(data)>self.output_budget-2*1024*1024:
                    self.finding('output_budget',{},True); break
                stream.write(data); self.output_bytes+=len(data)
        if self.ribbon_stream:
            self.ribbon_stream.close()
        if self.environment_stream:
            self.environment_stream.close()
        if self.drive_stream:
            self.drive_stream.close()
        self.db.close()
        (self.output/'index.sqlite').unlink() # Temporary exact index is never a required deliverable.
        result = {'schema':'nav-collection-report-v2','complete':not self.incomplete,'counts':dict(self.counts),
                  'line_bytes_histograms':{k:dict(v) for k,v in self.lengths.items()},'examples':self.examples,'files':self.files,
                  'sessions':session_count,'unobserved_sequence_numbers':gaps,'gap_cause':'unknown; never equivalent to dropped frames',
                  'storage_metadata':self.storage_metadata,'sqlite_query_plans':self.query_plans,
                  'observed_queue_wait':dict(delays),'observed_sample_callback_gaps':dict(callback_gaps),
                  'observed_environment_callback_gaps':dict(environment_gaps),
                  'environment_scope':'per namespace/session/generation; zeros describe complete recorded fields only; source time unit unknown',
                  'callback_gap_cause':'unknown; separate from seq gaps, cumulative producer drops, tool budgets and input row truncation',
                  'previous_sample_write_receipts':{'count':receipt_count,'whole_append_ms':durations,'last_missing_receipt':'not failure evidence'},
                  'budgets':{'files':MAX_FILES,'file_bytes':MAX_FILE_BYTES,'total_bytes':MAX_TOTAL_BYTES,'lines':MAX_LINES,
                    'line_bytes':LINE_BYTES,'sqlite_bytes':INDEX_BYTES,'sqlite_cache_bytes':8*1024*1024,'output_bytes':self.output_budget,
                    'sessions':MAX_SESSIONS,'examples_per_category':8},
                  'property_windows':self.property_window_count,
                  'property_scope':'callback observations; no claim of complete events or rendered state; windows separated by namespace/session/generation/connection epoch',
                  'unity_ack':None,'rendered':'unknown','health_time_is_environment_time':False}
        (self.output/'REPORT.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
        return 3 if self.incomplete else 0

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest',required=True,type=Path)
    parser.add_argument('--output',required=True,type=Path)
    parser.add_argument('--ribbon',action='store_true',help='Export offline color mapping from complete generated geom_decision_pts records')
    parser.add_argument('--environment',action='store_true',help='Export original environment rows with provenance and per-group quality')
    parser.add_argument('--restore-drive',action='store_true',help='Restore uncompressed drive records in manifest order to DRIVE.jsonl')
    parser.add_argument('--output-mib',type=int,default=64,help='Maximum report output in MiB (64 to 4096)')
    parser.add_argument('--locations',action='store_true',help='Stream every accepted record location; output budget may stop a large health-only export')
    args = parser.parse_args()
    if not 64 <= args.output_mib <= 4096:
        raise ValueError('output budget must be 64 to 4096 MiB')
    if args.manifest.stat().st_size > 32768:
        raise ValueError('manifest budget')
    manifest = parse(args.manifest.read_text(encoding='utf-8-sig'))
    if not isinstance(manifest,dict):
        raise ValueError('manifest must be an object')
    inputs = manifest.get('inputs')
    if manifest.get('manifest_version') != 1 or not isinstance(inputs,list) or not inputs:
        raise ValueError('manifest_version=1, nonempty inputs required')
    ids = set()
    for item in inputs:
        if (not isinstance(item,dict) or not bounded_string(item.get('id')) or item['id'] in ids
                or not bounded_string(item.get('path'),4096) or not Path(item['path']).is_absolute()
                or not integer(item.get('bytes'))
                or not isinstance(item.get('sha256'),str) or not re.fullmatch('[0-9a-f]{64}',item['sha256'])
                or item.get('scope') not in ('full_file','head','tail','unknown')
                or item.get('format','jsonl') not in ('jsonl','logcat')
                or ('zip_member' in item and not bounded_string(item['zip_member'],512))
                or ('identity_namespace' in item and not bounded_string(item['identity_namespace']))):
            raise ValueError('invalid manifest input')
        ids.add(item['id'])
    for kind,key,limit in [('state','storage_snapshots',2),('recovery','recovery_evidence',8)]:
        items = manifest.get(key,[])
        if not isinstance(items,list) or len(items)>limit:
            raise ValueError('metadata count budget')
        for item in items:
            if (not isinstance(item,dict) or not bounded_string(item.get('path'),4096) or not Path(item['path']).is_absolute()
                    or not integer(item.get('bytes')) or not isinstance(item.get('sha256'),str)
                    or not re.fullmatch('[0-9a-f]{64}',item['sha256'])):
                raise ValueError('invalid metadata manifest')
    ribbon = None
    if args.ribbon:
        import nav_ribbon_replay as ribbon
    args.output.mkdir(parents=True,exist_ok=False)
    report = Report(args.output,args.locations,ribbon,args.environment,args.restore_drive,args.output_mib * 1024 * 1024)
    try:
        if len(inputs)>MAX_FILES or sum(item['bytes'] for item in inputs)>MAX_TOTAL_BYTES or any(item['bytes']>MAX_FILE_BYTES for item in inputs):
            report.finding('manifest_payload_budget',{},True)
            return report.finish()
        for kind,key in [('state','storage_snapshots'),('recovery','recovery_evidence')]:
            for item in manifest.get(key,[]):
                report.metadata(item,kind)
        totals = Counter()
        for item in inputs:
            report.scan(item,totals)
        if not report.incomplete:
            report.assemble()
    except (OverflowError,sqlite3.Error) as e:
        report.finding('index_or_output_budget',{'error':str(e)[:256]},True)
    return report.finish()

if __name__ == '__main__':
    try:
        sys.exit(main())
    except (ValueError,OSError,KeyError,TypeError) as e:
        print('Stopped: '+str(e),file=sys.stderr)
        sys.exit(2)
