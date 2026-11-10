"""Authoring source for the fixed schema, case catalogue and genuine static replay.

Reauthors definitions before sealing only. Does not generate runtime material.
"""
import hashlib
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent

def obj(properties, required=None):
    return {'type': 'object', 'properties': properties,
            'required': list(properties) if required is None else required,
            'additionalProperties': False}

def arr(item, maximum=512, minimum=0):
    return {'type': 'array', 'items': item, 'minItems': minimum, 'maxItems': maximum}

def text(maximum=4096):
    return {'type': 'string', 'minLength': 1, 'maxLength': maximum}

def enum(*values):
    return {'enum': list(values)}

def ref(name):
    return {'$ref': '#/$defs/' + name}

def nullable(value):
    return {'anyOf': [value, {'type': 'null'}]}

IDENT = {'type': 'string', 'pattern': '^[a-zA-Z0-9][a-zA-Z0-9_.-]{0,95}$'}
INT = {'type': 'integer', 'minimum': -9223372036854775808, 'maximum': 9223372036854775807}
NAT = {'type': 'integer', 'minimum': 0, 'maximum': 9223372036854775807}
BOOL = {'type': 'boolean'}
SHA = {'type': 'string', 'pattern': '^[0-9a-f]{64}$'}
ROLES = ['contract', 'static_receipt', 'source_java', 'runtime_dex',
         'generation_source', 'environment', 'command_stdout', 'command_stderr',
         'inventory', 'file_capture', 'sentinel_capture', 'record_input',
         'record_output', 'observations', 'operation_trace', 'timing_raw',
         'recovery', 'review_notes']

COMMON = ['environment + Android/API/ABI/filesystem/storage/app/private-directory',
          'exact two Java files + actual runtime DEX + build/generation provenance + declared path-only differences',
          'real argv + exit code + raw stdout/stderr for preparation/capture/invocation/recovery commands',
          'complete before/after inventories with mtime/size/hash + full captured regular-file bytes',
          'unmatched sentinel bytes/hashes; F10 fixed legacy sentinels; F1 matching legacy volumes stay managed',
          'raw operation trace + structured observations, actual conditions and attribution',
          'raw monotonic timing including entry wait and F1-to-F10 diagnostics; no invented samples',
          'recovery material where required; independent contextual review still required']

CASE_DATA = [
    ('capacity_legacy', '容量与旧卷', 36, [(25,29),(165,218),(238,254)], [(12,15),(67,71),(95,134)],
     ['empty', 'exact_fit', 'one_byte_short', 'oversize', 'count_limit', 'legacy_and_sentinel'],
     ['前后完整卷清单和所有哨兵完整字节；输入/完整记录字节数；清理/选卷/创建顺序'],
     ['成功写入后每卷<=10000000B，F10<=2卷、F1<=5卷；目录总量不等于受管量',
      'F10固定旧名不删除且不计预算；F1匹配旧卷计入预算',
      'F10从新到旧找任一容纳卷，F1只尝试最新卷；F10空卷须含卷头开销'],
     ['删除失败、外部增写或中断时不套成功预算；不能把不增长当恢复成功']),
    ('utf8', 'UTF-8与超长行', 37, [(149,164),(274,295)], [(92,93),(133,138)],
     ['ascii', 'cjk', 'supplementary', 'cr_lf', 'exact_budget', 'over_budget', 'recovery_summary'],
     ['真实入口原始输入与完整输出记录，截断预期；F10恢复摘要和独立卷头材料'],
     ['严格UTF-8；单条含时间戳/标签/截断标志/换行，F10<=32768B、F1<=262144B',
      'F10恢复摘要包含在32768B内，卷头另计；CR/LF置空格，完整记录仅末尾换行'],
     ['Java孤立代理项可被编码器替换；失败部分末行允许，不冒充完整记录']),
    ('clock_collision', '墙钟回拨与同名', 38, [(177,209),(245,248)], [(104,131)],
     ['clock_rollback', 'mtime_name_tie', 'name_collision', 'conflict_exhaustion_32'],
     ['原始墙钟/mtime控制命令；选卷和创建尝试时序、32次耗尽的退出/诊断'],
     ['mtime后文件名排序；F10分钟/F1秒命名，至多32次创建尝试',
      '耗尽后本次终止并诊断；不能以文件名推断事件时间单调'],
     ['跨进程时间控制与完整重试归属须独立审阅']),
    ('age', '年龄边界', 39, [(165,199)], [(74,75),(94,102)],
     ['below_age', 'equal_age', 'above_age', 'future_mtime', 'disabled', 'no_append'],
     ['准确now与前置mtime；开启/关闭/无追加的操作链；删除原因及时间'],
     ['F1仅开启且非null消息的追加链清理，now-mtime严格>259200000才因年龄过期',
      '等于阈值和未来mtime不因年龄清；F10不做年龄清理',
      '容量/超大等其他删除原因须分别归属，不能把未来mtime解释成绝对禁止删除'],
     ['失败或未获锁追加不保证清理完成；受管容量淘汰与年龄判据分开']),
    ('lock', '文件锁', 40, [(120,145),(224,227),(256,269)], [(61,64),(74,91),(140,145)],
     ['second_process', 'same_process_overlap', 'released_recovery'],
     ['锁持有/释放两进程或线程标识及原始轨迹；失败计数/节流诊断；恢复字节'],
     ['未获锁不写数据，释放后恢复；计数或节流诊断可追溯'],
     ['tryLock不证明synchronized无等待；未遵守协议的写者不受其约束']),
    ('failure_recovery', '写失败与恢复', 41, [(211,227),(256,270),(152,164)], [(34,57),(116,120),(133,150)],
     ['create_denied', 'open_denied', 'delete_denied', 'write_denied', 'restored'],
     ['每个失败条件及恢复命令、宿主返回/异常观测；F10计数和恢复摘要；F1诊断调用链'],
     ['日志异常不传播宿主；F10恢复摘要可对账；F1诊断不递归'],
     ['无每次失败持久回执保证；允许失败部分末行；无事务或fsync保证']),
    ('path', '路径检查', 42, [(123,147),(230,253)], [(22,31),(67,85)],
     ['redirected_child', 'replacement_sequence'],
     ['原始路径/规范路径/链接元数据、专项替换时序、哨兵摘要与原始操作轨迹'],
     ['已存在重定向拒绝或跳过；证据包自身拒绝越界/重解析路径'],
     ['工具路径校验不能证明writer消灭TOCTOU；未复现不等于竞态消除']),
    ('lifecycle', '生命周期', 43, [(31,44),(165,209),(223,226)], [(16,19),(95,134)],
     ['stop', 'resume', 'counter_reset'],
     ['隔离实例PID/代次及终止恢复命令；前后卷和内存计数、恢复材料'],
     ['磁盘按现有规则续写，内存计数不跨进程承诺持久'],
     ['文件出现不等于每条完成；不模拟断电或声称持久性']),
    ('io_latency', 'I/O时延', 44, [(120,145),(165,222),(256,270)], [(34,39),(74,150)],
     ['normal', 'contention', 'failure'],
     ['原始单调时钟样本/实际线程/锁等待/扫描/编码/清理/写入/诊断耗时，正常/争用/故障分组'],
     ['仅报告n/p50/p95/p99/max及可追溯原始分布，nearest-rank整数纳秒',
      'entry_total包含调用前等待到close及诊断返回；stage分布不能冒充端到端'],
     ['性能阈值unknown；无设备预算不输出性能通过或卡顿已解决']),
]

def write(name, data):
    if (HERE / 'SHA256.json').exists():
        raise RuntimeError('sealed outputs must not be regenerated')
    with (HERE / name).open('w', encoding='utf-8', newline='\n') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

def main():
    inputs = json.loads((HERE / 'INPUTS.json').read_text(encoding='utf-8'))
    source_map = {item['id']: item for item in inputs['inputs']}

    def anchor(source, start, end):
        return {'source_id': source, 'path': source_map[source]['path'],
                'sha256': source_map[source]['sha256'], 'start': start, 'end': end}

    cases = []
    for cid, title, line, f10, f1, variants, materials, criteria, unknowns in CASE_DATA:
        cases.append({'id': cid, 'title': title, 'channels': ['F10', 'F1'],
                      'anchors': [anchor('contract', line, line)] +
                      [anchor('f10_java', a, b) for a,b in f10] +
                      [anchor('f1_java', a, b) for a,b in f1],
                      'variants': variants,
                      'variant_channels': {v: (['F10'] if v=='recovery_summary' else
                          ['F1'] if cid=='age' and v in ('disabled','no_append') else ['F10','F1']) for v in variants},
                      'required_materials': COMMON + materials,
                      'criteria': criteria, 'unknown_boundaries': unknowns,
                      'special_material_roles': (['recovery'] if cid in
                          ('utf8','lock','failure_recovery','lifecycle') else [])})
    contracts = {
        'volume_bytes': 10000000, 'max_files': {'F10': 2, 'F1': 5},
        'record_bytes': {'F10': 32768, 'F1': 262144},
        'f1_age_ms': 259200000, 'age_operator': 'strictly_greater',
        'age_trigger': 'F1 enabled, non-null append with lock acquired; successful cleanup',
        'f10_managed_pattern': r'mutwindown-[0-9]{8}-[0-9]{4}(?:-(?:0[1-9]|[1-9][0-9]+))?\.log',
        'f1_managed_pattern': r'sr_full_log_[0-9_-]+\.txt',
        'f10_exempt_legacy': ['mutwindown_1.log', 'mutwindown_2.log'],
        'f1_matching_legacy_exempt': False, 'max_create_attempts': 32,
        'f10_header': '# Mutwindown rolling log v1 | rotation=2 files | max_bytes=10000000 | line=timestamp | tag | params | output\n',
        'performance_threshold': 'unknown', 'behavior_auto_pass': False}
    write('CASES.json', {'version': 1, 'performance_threshold': 'unknown',
                        'contracts': contracts, 'common_anchors': [anchor('contract',13,30),
                        anchor('ticket04',1,29),anchor('recommendation',51,58),
                        anchor('static_receipt',1,124)], 'cases': cases})

    defs = {}
    defs['artifact'] = obj({'id': IDENT, 'path': text(512), 'sha256': SHA,
                            'size_bytes': NAT, 'role': enum(*ROLES)})
    defs['command'] = obj({'id': IDENT, 'argv': arr(text(),128,1), 'exit_code': INT,
                           'purpose': text(), 'stdout_id': IDENT, 'stderr_id': IDENT})
    defs['environment'] = obj({'artifact_id': IDENT, 'os': text(),
        'kind': enum('emulator','dedicated_device'), 'api_level': NAT,
        'abi': text(), 'filesystem': text(), 'storage_medium': text(), 'app_id': text(),
        'isolated_directory': text(), 'isolation_description': text()})
    defs['runtime_origin'] = obj({'java_ids': arr(IDENT,2,2), 'dex_ids': arr(IDENT,16,1),
        'generation_id': IDENT, 'build_description': text(), 'path_diff_id': nullable(IDENT)})
    defs['run'] = obj({'id': IDENT, 'channel': enum('F10','F1'),
        'variant_ids': arr(IDENT,32,1), 'conditions': text(16384),
        'environment': ref('environment'), 'runtime_origin': ref('runtime_origin'),
        'commands': arr(ref('command'),128,1), 'before_id': IDENT, 'after_id': IDENT,
        'observations_id': IDENT, 'timing_id': IDENT, 'recovery_id': nullable(IDENT)})
    defs['case'] = obj({'case_id': enum(*(row[0] for row in CASE_DATA)),
        'state': enum('not_run','captured'), 'note': text(), 'runs': arr(ref('run'),64)})
    defs['inventory_entry'] = obj({'name': text(255),
        'kind': enum('regular','symlink','directory','other'), 'canonical_child': BOOL,
        'size_bytes': NAT, 'mtime_ms': INT, 'sha256': nullable(SHA),
        'content_id': nullable(IDENT), 'sentinel': BOOL})
    defs['inventory'] = obj({'version': {'const': 1}, 'complete': BOOL,
        'capture_command_id': IDENT, 'wall_clock_ms': INT,
        'files': arr(ref('inventory_entry'),4096)})
    defs['deletion'] = obj({'name': text(255), 'reason': enum('age','oversize','capacity'),
        'at_wall_clock_ms': INT, 'mtime_ms': INT})
    defs['record'] = obj({'artifact_id': IDENT, 'input_id': nullable(IDENT),
        'kind': enum('record','header','partial_failed_record'),
        'expect_truncated': BOOL, 'recovery_summary_expected': BOOL})
    defs['observations'] = obj({'version': {'const':1}, 'trace_id': IDENT,
        'append_attempted': BOOL, 'writer_enabled': BOOL, 'message_present': BOOL,
        'outcome': enum('written','skipped','failed','unknown'), 'wall_clock_ms': INT,
        'selected_volume': nullable(text(255)), 'record_bytes': nullable(NAT),
        'create_attempt_names': arr(text(255),256),
        'deletions': arr(ref('deletion'),4096), 'records': arr(ref('record'),4096),
        'host_exception_observed': nullable(BOOL)})
    defs['timing_sample'] = obj({'sample_id': IDENT, 'operation_id': IDENT,
        'group': enum('normal','contention','failure'), 'thread': text(256),
        'clock_domain': text(256), 'scope': enum('entry_total','stage'),
        'stage': text(256), 'start_ns': NAT, 'end_ns': NAT,
        'includes_wait': BOOL, 'includes_f10_diagnostics': BOOL})
    schema = obj({'version': {'const': 'logging-isolation-evidence-v1'},
        'kind': enum('static_reference','isolation_run'), 'description': text(16384),
        'performance_threshold': {'const':'unknown'},
        'artifacts': arr(ref('artifact'),512), 'cases': arr(ref('case'),9,9)})
    schema.update({'$schema':'https://json-schema.org/draft/2020-12/schema',
        '$id':'urn:muwindown:logging-isolation-evidence:v1',
        'title':'Explicit read-only F1/F10 evidence bundle', '$defs': defs})
    write('evidence.schema.json', schema)

    artifacts = []
    for item in inputs['inputs']:
        if item['id'] == 'recommendation' or item['id'] == 'ticket04':
            role = 'review_notes'
        elif item['id'].endswith('_java'):
            role = 'source_java'
        else:
            role = 'static_receipt' if item['id'] == 'static_receipt' else 'contract'
        artifacts.append({k:item[k] for k in ('id','path','sha256','size_bytes')} | {'role':role})
    write('static-reference.evidence.json', {'version':'logging-isolation-evidence-v1',
        'kind':'static_reference', 'description':
        '真实既有静态收据与六个定点来源的原字节回放；未创建运行记录、样本、计时或故障日志。',
        'performance_threshold':'unknown', 'artifacts': artifacts,
        'cases':[{'case_id': row[0], 'state':'not_run', 'runs':[],
                  'note':'只有静态合同，缺真实隔离运行材料；未验证。'} for row in CASE_DATA]})
    print('Created CASES.json, evidence.schema.json and genuine static-reference manifest; zero runtime records.')

if __name__ == '__main__':
    main()
