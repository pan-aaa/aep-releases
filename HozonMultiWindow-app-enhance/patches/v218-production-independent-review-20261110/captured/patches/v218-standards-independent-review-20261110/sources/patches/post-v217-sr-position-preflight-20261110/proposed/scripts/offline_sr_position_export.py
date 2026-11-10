"""Strict bounded sr_position v1 seam. No device, RT-event or pixel inference.

_sr_position_io.py is the exact pinned original sr_display IO implementation.
Only this process's configuration and subclass hooks select the new schema.
The old sr_display script, tag, schema and 8KiB bound are unchanged.
"""
import collections
import datetime
import json
import re
import sys
import _sr_position_io as io

MISSING = -(1 << 63)
FIELDS = ('v', 'process', 'seq', 'op', 'owner', 'owner_epoch', 'mono_ns', 'wall_ms', 'thread',
          'rows', 'stride', 'data', 'pending_dropped', 'write_mono_ns', 'observed', 'lock_dropped',
          'rate_dropped', 'queue_dropped', 'slot_dropped', 'cap_dropped', 'capture_failures',
          'io_failures_before', 'lock_contentions_before', 'rotations_before', 'counters_at',
          'budget', 'snapshot', 'rt_events', 'native_show_hide', 'native_camera', 'rendered')
CONSTANTS = dict(v='1', stride='128', counters_at='write', budget='shared_sr', snapshot='sequential',
                 rt_events='unknown', native_show_hide='unknown', native_camera='unknown', rendered='unknown')
COUNTERS = ('pending_dropped', 'observed', 'lock_dropped', 'rate_dropped', 'queue_dropped',
            'slot_dropped', 'cap_dropped', 'capture_failures', 'io_failures_before',
            'lock_contentions_before', 'rotations_before')
NUMBERS = {'seq': (1, 4096), 'op': (1, 16), 'owner': (1, 65535),
           'owner_epoch': (io.I32_MIN, io.I32_MAX), 'mono_ns': (0, io.I64_MAX),
           'wall_ms': (MISSING, io.I64_MAX), 'thread': (1, io.I64_MAX),
           'rows': (2, 8), 'write_mono_ns': (0, io.I64_MAX),
           **{k: (0, io.I64_MAX) for k in COUNTERS}}
ENVELOPE = re.compile(r'([0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{3}) \| sr_position \| (.+)', re.ASCII)
STAGES = {1: 'page_applied', 2: 'fling_terminal', 3: 'layout_return', 4: 'surface_show_return',
          5: 'size_animation_end', 6: 'predraw_first', 7: 'predraw_second', 8: 'terminal'}
CACHE_FIELDS = ('mScreenRect', 'mRTLastReportedPosition', 'mRtHandlingPositionUpdates',
                'mWindowSpaceLeft', 'mWindowSpaceTop', 'mSurfaceWidth', 'mSurfaceHeight',
                'mHaveFrame', 'mRtReleaseSurfaces')
CAPABILITIES = {0: 'unprobed', 1: 'access_available', 2: 'field_absent',
                3: 'security_denied', 4: 'read_or_other_failure', 5: 'type_mismatch'}


def parse_record(raw):
    try: text = raw.decode('utf-8', errors='strict')
    except UnicodeError: io.reject('invalid_encoding')
    if not text.endswith('\n'): io.reject('unterminated_line')
    matched = ENVELOPE.fullmatch(text[:-1].removesuffix('\r'))
    if not matched: io.reject('invalid_envelope')
    timestamp, payload = matched.groups()
    try: datetime.datetime.strptime(timestamp, '%Y-%m-%d %H:%M:%S.%f')
    except ValueError: io.reject('invalid_timestamp')
    recovery = None
    if ' [ssLog_recovered' in payload:
        matched = io.RECOVERY.fullmatch(payload)
        if not matched: io.reject('invalid_recovery')
        payload, failed, contended, reason = matched.groups()
        if reason not in io.RECOVERY_REASONS: io.reject('unknown_recovery_reason')
        recovery = dict(failures=io.number(failed, 1, io.I64_MAX),
                        lock_contentions=io.number(contended, 0, io.I64_MAX), last=reason)
        if recovery['lock_contentions'] > recovery['failures']: io.reject('invalid_recovery')
    chunks = payload.split(' ')
    if len(chunks) != len(FIELDS): io.reject('unknown_schema')
    values = {}
    for expected, chunk in zip(FIELDS, chunks):
        pair = io.TOKEN.fullmatch(chunk)
        if not pair or pair[1] != expected: io.reject('unknown_schema')
        values[expected] = pair[2]
    for key, expected in CONSTANTS.items():
        if values[key] != expected: io.reject('unexpected_constant')
    process = io.PROCESS.fullmatch(values['process'])
    if not process: io.reject('invalid_process')
    pid = io.number(process[1], 1, io.I32_MAX)
    initialized = io.number(process[2], 0, io.I64_MAX)
    for key, bounds in NUMBERS.items(): values[key] = io.number(values[key], *bounds)
    if not initialized <= values['mono_ns'] <= values['write_mono_ns']: io.reject('invalid_time_order')
    if values['observed'] < values['seq']: io.reject('invalid_observed_count')
    words = values['data'].split(',')
    if len(words) != values['rows'] * 128: io.reject('invalid_stage_fields')
    data = [io.number(word, MISSING, io.I64_MAX) for word in words]
    snapshots = []
    previous_start = initialized
    stages = []
    for offset in range(0, len(data), 128):
        row = data[offset:offset + 128]
        start, end, stage = row[:3]
        if stage not in STAGES: io.reject('unknown_stage')
        if not previous_start <= start <= values['mono_ns']: io.reject('invalid_time_order')
        previous_start = start
        if end != MISSING and not start <= end <= values['mono_ns']: io.reject('invalid_time_order')
        if any(x != MISSING and not io.I32_MIN <= x <= io.I32_MAX for x in row[2:]): io.reject('number_out_of_range')
        caps = row[45:54]
        if any(x != MISSING and x not in CAPABILITIES for x in caps): io.reject('invalid_stage_fields')
        if row[126] != 1: io.reject('invalid_stage_fields')
        if stage == 8:
            if offset != len(data) - 128 or row[58] not in range(1, 7): io.reject('invalid_stage_fields')
        stages.append(stage)
        snapshots.append(dict(stage=STAGES[stage], capture_start_ns=start,
                              capture_end_ns=None if end == MISSING else end,
                              complete=end != MISSING,
                              scalars=[None if x == MISSING else x for x in row],
                              cache_capabilities={name: None if cap == MISSING else CAPABILITIES[cap]
                                                  for name, cap in zip(CACHE_FIELDS, caps)}))
    if stages[0] not in (1, 2, 4, 5) or stages[-1] != 8 or stages.count(8) != 1: io.reject('invalid_stage_fields')
    if any(stages.count(s) > 1 for s in (3, 6, 7)): io.reject('invalid_stage_fields')
    if 7 in stages and (6 not in stages or stages.index(6) > stages.index(7)): io.reject('invalid_stage_fields')
    values.pop('data')
    return dict(fields=values, snapshots=snapshots, sink_timestamp_local=timestamp,
                sink_timezone='unknown', pid=pid, diagnostic_initialized_ns=initialized,
                sink_recovery=recovery)


class PositionScan(io.Scan):
    def observe(self, raw, location):
        if b'sr_position' not in raw:
            self.ignored += 1
            return
        self.targets += 1
        try: row = parse_record(raw)
        except io.Reject as error:
            self.rejection(error.args[0], location)
            return
        v = row['fields']; process = v['process']; owner = (process, v['owner'])
        key = (process, v['seq'])
        if key in self.seq_values and self.seq_values[key] != row:
            self.rejection('process_seq_conflict', location)
            return
        for name, value, group in [('processes', process, self.processes), ('owners', owner, self.owners)]:
            if value not in group and len(group) >= io.LIMITS[name]:
                self.stop = name + '_budget'; self.stop_location = location
                return
        if len(self.rows) >= io.LIMITS['observations']:
            self.stop = 'observations_budget'; self.stop_location = location
            return
        self.processes.add(process); self.owners.add(owner); self.seq_values[key] = row
        self.rows.append(dict(type='observation', source=location, record=row, owner_key=list(owner),
                              causalEdgesInferred=False, rt_events='unknown', rendered='unknown'))

    def summary(self, emitted):
        return dict(type='summary', observations_validated=len(self.rows), observations_emitted=emitted,
                    scanComplete=not self.stop and not self.incomplete and all(r['eof'] for r in self.inputs),
                    validationClean=not self.rejected, stop_reason=self.stop, stop_location=self.stop_location,
                    read_bytes=self.read_bytes, physical_lines=self.lines, ignored_lines=self.ignored,
                    sr_tag_lines=self.targets, inputs=self.inputs, rejected=dict(self.rejected),
                    rejected_samples=self.samples, io_errors=dict(self.io_errors), io_samples=self.io_samples,
                    missingRowsMayBeSuppressedDroppedOrOutsideWindow=True, causalEdgesInferred=False,
                    runtimeVerified=False, realPositiveSampleVerified=False, rt_events='unknown',
                    nativeShowHide='unknown', nativeCamera='unknown', rendered='unknown')


io.LIMITS = {**io.LIMITS, 'line_bytes': 36 * 1024, 'observations': 512}
io.BOUNDARY = dict(type='boundary', schema='sr_position_v1', exporter_version=1,
                   snapshot='sequential', privateAccessNotGuaranteed=True,
                   causalEdgesInferred=False, rt_events='unknown', rendered='unknown',
                   javaOperationsPerProcess=16, javaOperationsPerOwner=2,
                   javaSnapshotsPerOperation=8, javaScalarsPerSnapshot=128,
                   rawMissingSentinel=MISSING, limits=io.LIMITS,
                   fieldMap='SCHEMA.json', runtimeVerified=False, realPositiveSampleVerified=False)
io.Scan = PositionScan

if __name__ == '__main__':
    sys.exit(io.main())
