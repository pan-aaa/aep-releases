"""Bounded strict sr_display v1 F10 export. No device, causal or rendering inference."""
import collections
import datetime
import hashlib
import json
import os
from pathlib import Path
import re
import stat
import sys

LIMITS = dict(inputs=16, path_chars=1024, read_bytes=32 * 1024 * 1024,
              physical_lines=262144, line_bytes=8192, observations=8192,
              processes=32, owners=512, tasks=4096, rejection_samples=64,
              io_samples=32, output_bytes=16 * 1024 * 1024,
              summary_reserve=256 * 1024, read_chunk=8192)
I32_MIN, I32_MAX, I64_MAX = -(1 << 31), (1 << 31) - 1, (1 << 63) - 1
STAGES = (
    'helper_init_enter', 'helper_init_return', 'loading_applied', 'current_applied',
    'paused_applied', 'helper_destroy_enter', 'helper_destroy_return', 'callback_received',
    'request_captured', 'post_return', 'bridge_enter', 'bridge_return', 'view_init_enter',
    'view_init_return', 'view_pause_enter', 'player_pause_return', 'view_pause_return',
    'view_resume_enter', 'player_resume_return', 'view_resume_return', 'view_destroy_enter',
    'player_destroy_return', 'view_destroy_return', 'focus_call', 'focus_return',
    'surface_visibility_return', 'page_attach', 'page_detach', 'page_request',
    'page_method_return', 'page_field_write')
STAGE_IDS = dict(zip(STAGES, list(range(1, 31)) + [32]))
FIELDS = (
    'v', 'process', 'seq', 'mono_ns', 'wall_ms', 'thread', 'owner', 'owner_epoch',
    'stage', 'request', 'action', 'param', 'param_len', 'state_bits', 'detail',
    'param_scope', 'write_mono_ns', 'observed', 'suppressed', 'lock_dropped',
    'rate_dropped', 'queue_dropped', 'slot_dropped', 'cap_dropped', 'capture_failures',
    'io_failures_before', 'lock_contentions_before', 'rotations_before', 'counters_at',
    'snapshot', 'callback_link', 'native_show_hide', 'native_camera', 'rendered')
CONSTANTS = dict(v='1', counters_at='write', snapshot='non_atomic', callback_link='unknown',
                 native_show_hide='unknown', native_camera='unknown', rendered='unknown')
NUMBERS = {
    'seq': (1, 4096), 'mono_ns': (0, I64_MAX), 'wall_ms': (-I64_MAX - 1, I64_MAX),
    'thread': (1, I64_MAX), 'owner': (1, 65535), 'owner_epoch': (I32_MIN, I32_MAX),
    'request': (0, I64_MAX), 'action': (0, 5), 'param': (I32_MIN, I32_MAX),
    'param_len': (-1, 65534), 'state_bits': (-1, 7), 'detail': (-1, 1),
    **{key: (0, I64_MAX) for key in ('write_mono_ns', 'observed', 'suppressed',
       'lock_dropped', 'rate_dropped', 'queue_dropped', 'slot_dropped', 'cap_dropped',
       'capture_failures', 'io_failures_before', 'lock_contentions_before', 'rotations_before')}}
RECOVERY_REASONS = frozenset((
    'none', 'directory_create', 'lock_path_check', 'lock_path_redirect', 'lock_open',
    'lock_acquire', 'lock_contention', 'log_path_check', 'log_prepare', 'log_rotate',
    'log_write', 'lock_release', 'lock_close'))
REJECTIONS = frozenset((
    'oversized_line', 'unterminated_line', 'read_budget_partial_line', 'read_error_partial_line', 'invalid_encoding',
    'invalid_envelope', 'invalid_timestamp', 'invalid_recovery', 'unknown_recovery_reason',
    'unknown_schema', 'invalid_number', 'number_out_of_range', 'unexpected_constant',
    'invalid_process', 'unknown_stage', 'invalid_time_order', 'invalid_observed_count',
    'invalid_stage_fields', 'invalid_param_length', 'invalid_request', 'process_seq_conflict'))
IO_OPERATIONS = frozenset(('input_lstat', 'input_open', 'input_fstat_before', 'input_wrap',
    'input_read', 'input_fstat_after', 'input_close', 'output_create', 'output_write_or_flush'))
ENUM_FIELDS = frozenset(('v', 'process', 'stage', 'param_scope', 'counters_at', 'snapshot',
                         'callback_link', 'native_show_hide', 'native_camera', 'rendered'))
DECIMAL = re.compile(r'(?:0|[1-9][0-9]{0,18}|-[1-9][0-9]{0,18})', re.ASCII)
ENVELOPE = re.compile(r'([0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{3}) \| sr_display \| (.+)', re.ASCII)
RECOVERY = re.compile(r'(.+) \[ssLog_recovered failures=([^ ]+) lock_contentions=([^ ]+) last=([a-z_]+)\]', re.ASCII)
PROCESS = re.compile(r'([1-9][0-9]{0,9})-(0|[1-9][0-9]{0,18})', re.ASCII)
TOKEN = re.compile(r'([a-z_]+)=([A-Za-z0-9_,.-]+)', re.ASCII)
BOUNDARY = dict(type='boundary', schema='sr_display_v1', exporter_version=1,
    causalEdgesInferred=False, callbackTaskLink='unknown', nativeShowHide='unknown',
    nativeCamera='unknown', rendered='unknown', runtimeVerified=False,
    missingRowsMayBeSuppressedDroppedOrOutsideWindow=True,
    javaAttemptCap=4096, javaEarliestContinuousCapSeconds=1020, javaTerminalRecord=False,
    javaBudgetExhaustionStatus='unknown', order=['process', 'mono_ns', 'seq', 'input_index', 'byte_offset'],
    counterTime='write', pathNamesExported=False, rawTextExported=False, limits=LIMITS)


class Reject(ValueError):
    """Only fixed safe reason codes may leave the parser."""


def reject(reason):
    if reason not in REJECTIONS:
        raise RuntimeError('invalid_internal_reason')
    raise Reject(reason)


def number(value, low, high):
    if not DECIMAL.fullmatch(value):
        reject('invalid_number')
    parsed = int(value)
    if not low <= parsed <= high:
        reject('number_out_of_range')
    return parsed


def validate_stage(row):
    """Check every recorded operand against the pinned Java call graph, not partial matches."""
    stage = STAGE_IDS[row['stage']]
    action, param, length = row['action'], row['param'], row['param_len']
    request, bits, detail = row['request'], row['state_bits'], row['detail']
    scope = 'request_capture' if 10 <= stage <= 12 else 'local_capture'
    if row['param_scope'] != scope:
        reject('invalid_stage_fields')
    if 1 <= stage <= 7:
        ok = action == 0 and param == -1 and length == -1 and 0 <= bits <= 7 and detail == -1 and request == 0
    elif stage == 8:
        ok = action in (4, 5) and bits == -1 and detail == -1 and request == 0
    elif 9 <= stage <= 12:
        ok = action in (1, 2, 3) and bits == -1 and detail == -1 and request > 0
    elif 13 <= stage <= 25:
        ok = action == 0 and param in (0, 1) and length == -1 and bits == -1 and detail == -1 and request == 0
    elif stage == 26:
        ok = action == 0 and param in (0, 8) and length == -1 and bits == -1 and detail == -1 and request == 0
    else:  # 27..30,32: raw signed Java page integer; no SR-page mapping is inferred.
        ok = action == 0 and length == -1 and bits == -1 and detail in (0, 1) and request == 0
    if not ok:
        reject('invalid_stage_fields')
    if action:
        lengths = {0: -1, 1: 1, 2: 1, 3: 3, 4: 3, 5: 3, 6: 3, 7: 2, 8: 14}
        if param not in range(10) or (param == 9 and length < 0) or (param != 9 and length != lengths[param]):
            reject('invalid_param_length')
    if request:
        task = dict(capture_seq=request >> 40, owner=(request >> 24) & 65535,
                    action=(request >> 20) & 15, param=(request >> 16) & 15,
                    param_len=(request & 65535) - 1)
        if (not 1 <= task['capture_seq'] <= 4096 or task['owner'] != row['owner']
                or any(task[key] != row[key] for key in ('action', 'param', 'param_len'))
                or (stage == 9 and task['capture_seq'] != row['seq'])
                or (stage != 9 and (task['capture_seq'] >= row['seq'] or row['owner_epoch'] != 0))):
            reject('invalid_request')
        return task
    return None


def parse_record(raw):
    """Called only for a complete, bounded LF/CRLF line containing the literal tag."""
    try:
        text = raw.decode('utf-8', errors='strict')
    except UnicodeError:
        reject('invalid_encoding')
    if not text.endswith('\n'):
        reject('unterminated_line')
    text = text[:-1]
    if text.endswith('\r'):
        text = text[:-1]
    envelope = ENVELOPE.fullmatch(text)
    if not envelope:
        reject('invalid_envelope')
    timestamp, payload = envelope.groups()
    try:
        datetime.datetime.strptime(timestamp, '%Y-%m-%d %H:%M:%S.%f')
    except ValueError:
        reject('invalid_timestamp')
    recovery = None
    if ' [ssLog_recovered' in payload:
        matched = RECOVERY.fullmatch(payload)
        if not matched:
            reject('invalid_recovery')
        payload, failures, contentions, reason = matched.groups()
        if reason not in RECOVERY_REASONS:
            reject('unknown_recovery_reason')
        recovery = dict(failures=number(failures, 1, I64_MAX),
                        lock_contentions=number(contentions, 0, I64_MAX), last=reason)
        if recovery['lock_contentions'] > recovery['failures']:
            reject('invalid_recovery')
    chunks = payload.split(' ')
    if len(chunks) != len(FIELDS):
        reject('unknown_schema')
    values = {}
    for expected, chunk in zip(FIELDS, chunks):
        pair = TOKEN.fullmatch(chunk)
        if not pair or pair[1] != expected:
            reject('unknown_schema')
        values[expected] = pair[2]
    for field, expected in CONSTANTS.items():
        if values[field] != expected:
            reject('unexpected_constant')
    matched = PROCESS.fullmatch(values['process'])
    if not matched:
        reject('invalid_process')
    pid = number(matched[1], 1, I32_MAX)
    initialized_ns = number(matched[2], 0, I64_MAX)
    if values['stage'] not in STAGE_IDS:
        reject('unknown_stage')
    for field, bounds in NUMBERS.items():
        values[field] = number(values[field], *bounds)
    if not initialized_ns <= values['mono_ns'] <= values['write_mono_ns']:
        reject('invalid_time_order')
    if values['observed'] < values['seq']:
        reject('invalid_observed_count')
    task = validate_stage(values)
    return dict(fields=values, sink_timestamp_local=timestamp, sink_timezone='unknown',
                pid=pid, diagnostic_initialized_ns=initialized_ns, task_capture=task,
                sink_recovery=recovery)


def encoded(value):
    return (json.dumps(value, ensure_ascii=True, separators=(',', ':'), sort_keys=True) + '\n').encode('ascii')


def safe_errno(error):
    code = getattr(error, 'errno', None)
    return code if isinstance(code, int) and 0 <= code <= I32_MAX else None


class Scan:
    def __init__(self):
        self.inputs = []
        self.rows = []
        self.rejected = collections.Counter()
        self.samples = []
        self.io_errors = collections.Counter()
        self.io_samples = []
        self.processes, self.owners, self.tasks = set(), set(), set()
        self.seq_values = {}
        self.identities = set()
        self.read_bytes = self.lines = self.ignored = self.targets = 0
        self.stop = None
        self.stop_location = None
        self.incomplete = False

    def io(self, index, operation, error):
        if operation not in IO_OPERATIONS:
            raise RuntimeError('invalid_internal_io_operation')
        self.incomplete = True
        self.io_errors[operation] += 1
        if len(self.io_samples) < LIMITS['io_samples']:
            self.io_samples.append(dict(input_index=index, operation=operation, errno=safe_errno(error)))

    def rejection(self, reason, location):
        if reason not in REJECTIONS:
            raise RuntimeError('invalid_internal_reason')
        self.rejected[reason] += 1
        if len(self.samples) < LIMITS['rejection_samples']:
            self.samples.append(dict(reason=reason, **location))

    def observe(self, raw, location):
        if b'sr_display' not in raw:
            self.ignored += 1
            return
        self.targets += 1
        try:
            row = parse_record(raw)
        except Reject as error:
            self.rejection(error.args[0], location)
            return
        value = row['fields']
        process, owner, task = value['process'], (value['process'], value['owner']), (value['process'], value['request'])
        seq_key = (process, value['seq'])
        previous = self.seq_values.get(seq_key)
        if previous is not None and previous != row:
            self.rejection('process_seq_conflict', location)
            return
        for name, key, group in [('processes', process, self.processes), ('owners', owner, self.owners),
                                 ('tasks', task, self.tasks if value['request'] else None)]:
            if group is not None and key not in group and len(group) >= LIMITS[name]:
                self.stop = name + '_budget'
                self.stop_location = location
                return
        if len(self.rows) >= LIMITS['observations']:
            self.stop = 'observations_budget'
            self.stop_location = location
            return
        self.processes.add(process)
        self.owners.add(owner)
        if value['request']:
            self.tasks.add(task)
        self.seq_values[seq_key] = row
        self.rows.append(dict(type='observation', source=location, record=row,
                              owner_key=list(owner), task_key=list(task) if value['request'] else None,
                              callback_task_link='unknown'))

    def read_input(self, path, index):
        info = dict(input_index=index, path_sha256=hashlib.sha256(os.fsencode(str(path))).hexdigest(),
                    read_bytes=0, physical_lines=0, eof=False, processed_all_read_bytes=True,
                    initial_size=None, stable=None, read_prefix_sha256=None, full_sha256=None,
                    status='not_opened')
        self.inputs.append(info)
        stream, descriptor = None, None
        digest = hashlib.sha256()
        line_digest = hashlib.sha256()
        line_size = line_offset = offset = local_line = 0
        line_buffer = bytearray()
        line_oversized = False
        before = None
        stage = 'input_lstat'
        try:
            named = path.lstat()
            if not stat.S_ISREG(named.st_mode) or getattr(named, 'st_file_attributes', 0) & 0x400:
                info['status'] = 'not_regular_or_reparse'
                self.incomplete = True
                return
            stage = 'input_open'
            flags = os.O_RDONLY | getattr(os, 'O_BINARY', 0) | getattr(os, 'O_NONBLOCK', 0) | getattr(os, 'O_NOFOLLOW', 0)
            descriptor = os.open(path, flags)
            stage = 'input_fstat_before'
            before = os.fstat(descriptor)
            if not stat.S_ISREG(before.st_mode) or getattr(before, 'st_file_attributes', 0) & 0x400:
                info['status'] = 'not_regular_or_reparse'
                self.incomplete = True
                return
            identity = (before.st_dev, before.st_ino)
            if identity in self.identities:
                info['status'] = 'duplicate_input_identity'
                self.incomplete = True
                return
            self.identities.add(identity)
            info['initial_size'] = before.st_size
            stage = 'input_wrap'
            stream = os.fdopen(descriptor, 'rb', buffering=0)
            descriptor = None
            stage = 'input_read'
            info['status'] = 'reading'
            while not self.stop:
                remaining = LIMITS['read_bytes'] - self.read_bytes
                if remaining == 0:
                    self.stop = 'read_bytes_budget'
                    break
                block = stream.read(min(LIMITS['read_chunk'], remaining))
                if not block:
                    info['eof'] = True
                    if line_size:
                        self.rejection('oversized_line' if line_oversized else 'unterminated_line',
                            dict(input_index=index, line=local_line, byte_offset=line_offset,
                                 raw_bytes=line_size, raw_sha256=line_digest.hexdigest(),
                                 line_terminated=False, bytes_scope='eof_tail'))
                    break
                self.read_bytes += len(block)
                info['read_bytes'] += len(block)
                digest.update(block)
                cursor = 0
                while cursor < len(block) and not self.stop:
                    if line_size == 0:
                        if self.lines >= LIMITS['physical_lines']:
                            self.stop = 'physical_lines_budget'
                            break
                        local_line += 1
                        self.lines += 1
                        info['physical_lines'] += 1
                        line_offset = offset
                    end = block.find(b'\n', cursor)
                    stop = len(block) if end < 0 else end + 1
                    part = block[cursor:stop]
                    line_size += len(part)
                    line_digest.update(part)
                    if line_size <= LIMITS['line_bytes']:
                        line_buffer.extend(part)
                    else:
                        line_oversized = True
                        line_buffer.clear()
                    offset += len(part)
                    cursor = stop
                    if end >= 0:
                        location = dict(input_index=index, line=local_line, byte_offset=line_offset,
                                        raw_bytes=line_size, raw_sha256=line_digest.hexdigest(),
                                        line_terminated=True, bytes_scope='line')
                        if line_oversized:
                            self.rejection('oversized_line', location)
                        else:
                            self.observe(bytes(line_buffer), location)
                        line_size = 0
                        line_buffer.clear()
                        line_digest = hashlib.sha256()
                        line_oversized = False
                if cursor < len(block):
                    info['processed_all_read_bytes'] = False
            if self.stop and line_size:
                self.rejection('read_budget_partial_line', dict(input_index=index, line=local_line,
                    byte_offset=line_offset, raw_bytes=line_size, raw_sha256=line_digest.hexdigest(),
                    line_terminated=False, bytes_scope='read_prefix'))
            info['status'] = 'eof' if info['eof'] else self.stop or 'read_stopped'
        except OSError as error:
            self.io(index, stage, error)
            info['status'] = stage + '_error'
            if line_size:
                self.rejection('read_error_partial_line', dict(input_index=index, line=local_line,
                    byte_offset=line_offset, raw_bytes=line_size, raw_sha256=line_digest.hexdigest(),
                    line_terminated=False, bytes_scope='read_prefix'))
        finally:
            opened = stream.fileno() if stream is not None else descriptor
            if opened is not None and before is not None:
                try:
                    after = os.fstat(opened)
                    info['stable'] = all(getattr(before, key) == getattr(after, key)
                                         for key in ('st_dev', 'st_ino', 'st_size', 'st_mtime_ns'))
                    if not info['stable']:
                        self.incomplete = True
                except OSError as error:
                    self.io(index, 'input_fstat_after', error)
            if stream is not None or descriptor is not None:
                try:
                    stream.close() if stream is not None else os.close(descriptor)
                except OSError as error:
                    self.io(index, 'input_close', error)
            info['read_prefix_sha256'] = digest.hexdigest()
            if info['eof'] and info['stable'] and info['processed_all_read_bytes'] and info['read_bytes'] == info['initial_size']:
                info['full_sha256'] = digest.hexdigest()

    def summary(self, emitted):
        processes = []
        groups = collections.defaultdict(list)
        for observation in self.rows:
            groups[observation['record']['fields']['process']].append(observation['record']['fields'])
        for process in sorted(groups):
            rows = groups[process]
            processes.append(dict(process=process, observations=len(rows),
                seq_min=min(row['seq'] for row in rows), seq_max=max(row['seq'] for row in rows),
                unique_seqs=len({row['seq'] for row in rows}),
                mono_ns_min=min(row['mono_ns'] for row in rows), mono_ns_max=max(row['mono_ns'] for row in rows),
                owners=len({row['owner'] for row in rows}), tasks=len({row['request'] for row in rows if row['request']}),
                stage_counts=dict(collections.Counter(row['stage'] for row in rows)),
                max_counters_observed={key: max(row[key] for row in rows) for key in
                    ('observed', 'suppressed', 'lock_dropped', 'rate_dropped', 'queue_dropped',
                     'slot_dropped', 'cap_dropped', 'capture_failures', 'io_failures_before',
                     'lock_contentions_before', 'rotations_before')},
                javaBudgetExhaustionStatus='unknown', nativeShowHide='unknown', nativeCamera='unknown', rendered='unknown'))
        complete = not self.stop and not self.incomplete and all(row['eof'] for row in self.inputs)
        return dict(type='summary', observations_validated=len(self.rows), observations_emitted=emitted,
            realPositiveSampleVerified=False, runtimeVerified=False, scanComplete=complete,
            validationClean=not self.rejected, stop_reason=self.stop,
            stop_location=self.stop_location,
            read_bytes=self.read_bytes, physical_lines=self.lines, ignored_lines=self.ignored,
            process_summary_scope='validated_rows_including_unemitted',
            sr_tag_lines=self.targets, inputs=self.inputs, process_summaries=processes,
            rejected=dict(self.rejected), rejected_samples=self.samples,
            rejected_samples_omitted=sum(self.rejected.values()) - len(self.samples),
            io_errors=dict(self.io_errors), io_samples=self.io_samples,
            io_samples_omitted=sum(self.io_errors.values()) - len(self.io_samples),
            unscanned_input_count=None, causalEdgesInferred=False,
            missingRowsMayBeSuppressedDroppedOrOutsideWindow=True,
            javaBudgetExhaustionStatus='unknown', nativeShowHide='unknown', nativeCamera='unknown', rendered='unknown')


class Output:
    def __init__(self, path):
        self.stream = path.open('xb', buffering=0)
        try:
            if not stat.S_ISREG(os.fstat(self.stream.fileno()).st_mode):
                raise OSError('output_not_regular')
        except BaseException:
            self.stream.close()
            raise
        self.bytes = 0
        self.broken = False

    def put(self, value, reserve=True):
        raw = encoded(value)
        cap = LIMITS['output_bytes'] - (LIMITS['summary_reserve'] if reserve else 0)
        if self.bytes + len(raw) > cap:
            return False
        cursor = 0
        try:
            while cursor < len(raw):
                count = self.stream.write(raw[cursor:])
                if not count:
                    raise OSError('short_write')
                self.bytes += count
                cursor += count
        except OSError:
            self.broken = True
            raise
        return True


def reject_windows_path(value):
    if os.name != 'nt':
        return
    # Check before Path/resolve can discard a reserved component or device prefix.
    spelling = str(value).replace('/', '\\')
    drive, tail = os.path.splitdrive(spelling)
    if not re.fullmatch(r'[A-Za-z]:', drive) or not tail.startswith('\\') or ':' in tail:
        raise ValueError('windows_device_or_stream_path')
    reserved = r'(?i:CON|PRN|AUX|NUL|CONIN\$|CONOUT\$|(?:COM|LPT)[1-9¹²³])'
    for part in tail.split('\\'):
        if re.fullmatch(reserved, part.split('.', 1)[0].rstrip(' ')):
            raise ValueError('windows_reserved_component')
    # Use the platform's full reserved-name rules when available (Python 3.13+).
    if getattr(os.path, 'isreserved', lambda path: False)(spelling):
        raise ValueError('windows_reserved_path')


def cli(argv):
    # Bounded arguments before constructing an argparse error containing user text.
    if len(argv) > 2 * LIMITS['inputs'] + 2 or len(argv) < 4 or len(argv) % 2:
        raise ValueError('invalid_cli')
    inputs, output = [], None
    for option, value in zip(argv[::2], argv[1::2]):
        if len(value) > LIMITS['path_chars'] or not value or any(ord(c) < 32 for c in value):
            raise ValueError('invalid_path')
        if value.startswith(('\\\\', '//')):
            raise ValueError('nonlocal_path')
        reject_windows_path(value)
        path = Path(value)
        if not path.is_absolute():
            raise ValueError('absolute_path_required')
        if option == '--input' and len(inputs) < LIMITS['inputs']:
            inputs.append(path)
        elif option == '--output' and output is None:
            output = path
        else:
            raise ValueError('invalid_cli')
    if not inputs or output is None:
        raise ValueError('invalid_cli')
    # Resolve at most 17 explicit paths; no glob, directory enumeration or recursion.
    normalized = [path.resolve() for path in inputs]
    destination = output.resolve()
    for path in [*normalized, destination]:
        reject_windows_path(path)
    if destination in normalized or len(set(normalized)) != len(normalized):
        raise ValueError('duplicate_or_output_input_alias')
    return inputs, output


def main(argv=None):
    try:
        inputs, destination = cli(sys.argv[1:] if argv is None else argv)
    except (ValueError, OSError, RuntimeError):
        print('{"status":"argument_error","paths_or_raw_text_exported":false}', file=sys.stderr)
        return 3
    output = None
    scan = Scan()
    emitted, code = 0, 3
    try:
        output = Output(destination)
        for index, path in enumerate(inputs):
            if scan.stop:
                break
            scan.read_input(path, index)
        input_stop_reason = scan.stop
        input_stop_location = scan.stop_location
        scan.rows.sort(key=lambda row: (row['record']['fields']['process'], row['record']['fields']['mono_ns'],
                                       row['record']['fields']['seq'], row['source']['input_index'], row['source']['byte_offset']))
        if not output.put(BOUNDARY):
            raise RuntimeError('boundary_budget')
        for row in scan.rows:
            if not output.put(row):
                scan.stop = 'output_bytes_budget'
                scan.stop_location = row['source']
                break
            emitted += 1
        summary = scan.summary(emitted)
        summary['unscanned_input_count'] = len(inputs) - len(scan.inputs)
        summary['input_stop_reason'] = input_stop_reason
        summary['input_stop_location'] = input_stop_location
        summary['output_bytes_before_summary'] = output.bytes
        if not output.put(summary, reserve=False):
            raise RuntimeError('summary_budget')
        output.stream.flush()
        code = 0 if summary['scanComplete'] and summary['validationClean'] else 2
    except OSError as error:
        scan.io(None, 'output_create' if output is None else 'output_write_or_flush', error)
        # A short JSON write may leave a partial line: do not append a misleading valid summary.
        print(json.dumps(dict(status='output_io_error', errno=safe_errno(error),
                              outputMayBePartial=True, observations_emitted=emitted)), file=sys.stderr)
        code = 3
    except RuntimeError:
        print('{"status":"internal_budget_error","outputMayBePartial":true}', file=sys.stderr)
        code = 3
    finally:
        if output is not None:
            try:
                output.stream.close()
            except OSError as error:
                print(json.dumps(dict(status='output_close_error', errno=safe_errno(error), outputMayBePartial=True)), file=sys.stderr)
                code = 3
    print(json.dumps(dict(status='ok' if code == 0 else 'partial' if code == 2 else 'failed',
                          observations_validated=len(scan.rows), observations_emitted=emitted,
                          rejected=dict(scan.rejected), io_errors=dict(scan.io_errors),
                          stop_reason=scan.stop, realPositiveSampleVerified=False)))
    return code


if __name__ == '__main__':
    sys.exit(main())
