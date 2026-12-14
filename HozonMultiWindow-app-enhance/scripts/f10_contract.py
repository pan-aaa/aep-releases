"""Bounded F10 envelope reader for local numeric diagnostics. No app/device execution."""
from datetime import datetime
import hashlib, itertools, json, os, re, stat
from pathlib import Path

LIMITS={'path_arguments':32,'path_chars':4096,'files':16,'total_bytes':40_000_000,
        'physical_lines':200_000,'line_bytes':4096,'rows':4096,'rejected_details':256,
        'input_issues':32,'output_bytes':4_000_000,'output_reserve':65_536}
FAILURE_STAGES=('none','directory_create','lock_path_check','lock_path_redirect','lock_open','lock_acquire',
                'lock_contention','log_path_check','log_prepare','log_rotate','log_write','lock_release','lock_close')
NUMBER=r'-?(?:0|[1-9][0-9]{0,18})'
TOKEN=r'[a-z_]+='+NUMBER
PREFIX=(r'(?:(?:/storage/emulated/[0-9]{1,3}|/sdcard)/Download/zq-log/Mutwindown/'
        r'mutwindown-[0-9]{8}-[0-9]{4}(?:-(?:0[1-9]|[1-9][0-9]{0,8}))?\.log:)?')
STAMP=r'(?P<timestamp>[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{3})'
RECOVERY=(r' \[ssLog_recovered failures=(?P<failures>'+NUMBER+r') lock_contentions=(?P<contentions>'+NUMBER+
          r') last=(?P<last>'+'|'.join(FAILURE_STAGES)+r')\]')
ENVELOPES={tag:re.compile(PREFIX+STAMP+r' \| '+tag+r' \| (?P<payload>'+TOKEN+r'(?: '+TOKEN+r')*)'
                         r'(?:'+RECOVERY+r')?\r?\n',re.ASCII)
           for tag in ('music_identity','music_route','music_follow','music_delegate','music_intent','music_arbitration')}
IDENTIFIABLE={tag:re.compile(r'(?<![A-Za-z0-9_])'+tag+r'(?![A-Za-z0-9_])',re.ASCII) for tag in ENVELOPES}

def envelope(line,tag):
    if len(line)>LIMITS['line_bytes'] or len(line.encode('utf-8'))>LIMITS['line_bytes']:
        raise ValueError('line_budget')
    if IDENTIFIABLE[tag].search(line) is None: return None
    if ' [truncated]' in line: raise ValueError('writer_truncated')
    match=ENVELOPES[tag].fullmatch(line)
    if match is None: raise ValueError('f10_envelope_or_recovery_suffix')
    try: datetime.strptime(match['timestamp'],'%Y-%m-%d %H:%M:%S.%f')
    except ValueError: raise ValueError('timestamp_domain') from None
    recovery=None
    if match['failures'] is not None:
        values=[int(match[k]) for k in ('failures','contentions')]
        if any(v<-(1<<63) or v>=(1<<63) for v in values): raise ValueError('recovery_integer_range')
        if any(match[k]!=str(v) for k,v in zip(('failures','contentions'),values)):
            raise ValueError('recovery_noncanonical_integer')
        recovery={'failures':values[0],'lock_contentions':values[1],'last':match['last']}
    return match['payload'],match['timestamp'],recovery

def export_bounded(paths,tag,parse_line,schema,counts=None):
    # Consume at most the argument cap plus one sentinel even for a caller-provided iterator.
    given=list(itertools.islice(iter(paths),LIMITS['path_arguments']+1))
    result={'schema':schema,'inputs':[],'rows':[],'rejected':[],'input_issues':[],
            'limits':dict(LIMITS),'input_partial':False,
            'stats':{'arguments_examined':0,'files_read':0,'duplicate_files':0,'input_bytes':0,
                     'physical_lines':0,'rejected_rows':0,'rejected_details_omitted':0,
                     'rows_omitted':0,'recovered_rows':0,'unrelated_lines':0,
                     'byte_limit':False,'line_limit':False,'file_limit':False,'output_limit':False,
                     'argument_limit':len(given)>LIMITS['path_arguments']}}
    stats=result['stats'];variable_bytes=0;seen=set()
    if stats['argument_limit']:result['input_partial']=True
    def append(collection,item):
        nonlocal variable_bytes
        size=len(json.dumps(item,ensure_ascii=True,separators=(',',':')).encode('ascii'))+1
        if variable_bytes+size>LIMITS['output_bytes']-LIMITS['output_reserve']:
            stats['output_limit']=True;result['input_partial']=True;return False
        collection.append(item);variable_bytes+=size;return True
    def issue(index,reason):
        result['input_partial']=True
        if len(result['input_issues'])<LIMITS['input_issues']:
            append(result['input_issues'],{'argument':index,'reason':reason})
    def reject(index,line,reason):
        stats['rejected_rows']+=1
        if len(result['rejected'])<LIMITS['rejected_details']:
            if not append(result['rejected'],{'input':index,'line':line,'reason':reason}):stats['rejected_details_omitted']+=1
        else:stats['rejected_details_omitted']+=1
    for argument,raw in enumerate(given[:LIMITS['path_arguments']]):
        if stats['input_bytes']>=LIMITS['total_bytes'] or stats['physical_lines']>=LIMITS['physical_lines']:break
        stats['arguments_examined']+=1
        if stats['files_read']>=LIMITS['files']:
            stats['file_limit']=True;result['input_partial']=True;break
        try:
            text=os.fspath(raw)
            if not isinstance(text,str) or len(text)>LIMITS['path_chars']:
                issue(argument,'path_budget');continue
            path=Path(text).resolve(strict=True)
            if path in seen:stats['duplicate_files']+=1;continue
            if not stat.S_ISREG(path.stat().st_mode):issue(argument,'not_regular_file');continue
        except (OSError,RuntimeError,ValueError,TypeError):issue(argument,'path_unavailable');continue
        seen.add(path);index=stats['files_read'];stats['files_read']+=1
        digest=hashlib.sha256();consumed=0;physical=0;complete=False
        try:
            with path.open('rb') as stream:
                if not stat.S_ISREG(os.fstat(stream.fileno()).st_mode):issue(argument,'opened_not_regular_file');continue
                def read_chunk():
                    nonlocal consumed
                    remaining=LIMITS['total_bytes']-stats['input_bytes']
                    if remaining<=0: return b''
                    data=stream.readline(min(LIMITS['line_bytes']+1,remaining))
                    digest.update(data);consumed+=len(data);stats['input_bytes']+=len(data)
                    return data
                while True:
                    if stats['input_bytes']>=LIMITS['total_bytes']:
                        stats['byte_limit']=True;result['input_partial']=True;break
                    if stats['physical_lines']>=LIMITS['physical_lines']:
                        stats['line_limit']=True;result['input_partial']=True;break
                    data=read_chunk()
                    if not data:complete=True;break
                    physical+=1;stats['physical_lines']+=1
                    if len(data)>LIMITS['line_bytes'] or not data.endswith(b'\n'):
                        reject(index,physical,'physical_line_budget_or_incomplete')
                        while data and not data.endswith(b'\n') and stats['input_bytes']<LIMITS['total_bytes']:
                            data=read_chunk()
                        continue
                    try:line=data.decode('utf-8-sig' if physical==1 else 'utf-8',errors='strict')
                    except UnicodeDecodeError:
                        if tag.encode('ascii') in data:reject(index,physical,'utf8_invalid')
                        else:stats['unrelated_lines']+=1
                        continue
                    try:row=parse_line(line)
                    except ValueError as error:reject(index,physical,str(error));continue
                    if row is None:stats['unrelated_lines']+=1;continue
                    if row.get('f10_recovery') is not None:stats['recovered_rows']+=1
                    if len(result['rows'])>=LIMITS['rows']:
                        stats['rows_omitted']+=1;result['input_partial']=True;continue
                    row.update({'input':index,'line':physical})
                    if not append(result['rows'],row):stats['rows_omitted']+=1
        except OSError:issue(argument,'read_failed')
        append(result['inputs'],{'index':index,'argument':argument,'name':path.name[:128],
                                'bytes_read':consumed,'sha256_of_read_bytes':digest.hexdigest(),'read_complete':complete})
        if not complete:result['input_partial']=True
    if counts is not None:result['counts']={name:sum(r['kind']==kind for r in result['rows']) for kind,name in counts.items()}
    return result

def serialize(result):
    encoded=(json.dumps(result,ensure_ascii=True,separators=(',',':'))+'\n').encode('ascii')
    if len(encoded)<=LIMITS['output_bytes']:return encoded
    # Defensive last boundary; capped metadata is retained and the loss is explicit.
    result['input_partial']=True
    minimal={'schema':result['schema'],'input_partial':True,'output_budget_exhausted':True,
             'stats':result['stats'],'limits':LIMITS,'rows':[],'rejected':[]}
    return (json.dumps(minimal,ensure_ascii=True,separators=(',',':'))+'\n').encode('ascii')
