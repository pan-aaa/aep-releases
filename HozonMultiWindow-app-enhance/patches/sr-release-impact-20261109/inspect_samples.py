"""Inspect geometry and stage observations in retained real samples; no runtime generation."""
from pathlib import Path
import collections, json
HERE=Path(__file__).resolve().parent
stats=collections.Counter();gates=collections.Counter();stages=collections.Counter();output_keys=collections.Counter();ranges={};examples={}
for p in sorted((HERE/'raw').glob('navcollect-*.jsonl')):
    for line in p.open(encoding='utf-8',errors='replace'):
        try:r=json.loads(line)
        except json.JSONDecodeError:stats['invalid_json']+=1;continue
        if 'seq' not in r:continue
        stats['samples']+=1
        for name in ['worker_overlap','valid','input_valid','worker_input_matched','send_returned','worker_returned']:
            stats[name+'='+str(r.get(name))]+=1
        out=r.get('output',{});output_keys.update(out.keys())
        examples.setdefault('outputStructure', {k:type(v).__name__ for k,v in out.items()})
        for name in ['callback_ms','worker_ms','output_ms','send_ms','finish_ms']:
            v=r.get(name)
            if isinstance(v,(int,float)):
                item=ranges.setdefault(name,[v,v]);item[0]=min(item[0],v);item[1]=max(item[1],v)
        for name,a,b in [('worker_delay_ms','callback_ms','worker_ms'),('output_work_ms','worker_ms','output_ms'),('send_return_ms','output_ms','send_ms'),('sample_total_ms','callback_ms','finish_ms')]:
            if isinstance(r.get(a),(int,float)) and isinstance(r.get(b),(int,float)):
                v=r[b]-r[a];item=ranges.setdefault(name,[v,v]);item[0]=min(item[0],v);item[1]=max(item[1],v)
        diagnostics=r.get('diagnostics',{})
        for value in diagnostics.values():
            if isinstance(value,list) and value and isinstance(value[0],list):
                for row in value:
                    if len(row)>5:stages[str(row[5])]+=1
        control=r.get('control',{})
        if isinstance(control,dict):
            for k,v in control.items():
                if isinstance(v,(str,int,bool)) or v is None:gates[k+'='+str(v)]+=1
result=dict(stats=dict(stats),ranges=ranges,outputKeys=dict(output_keys),structure=examples,controlValues=dict(gates),diagnosticStagesInRetainedRings=dict(stages),limits='Ring stage rows can repeat across samples. Stage counts are occurrences in retained windows, not unique events or frame rates. Timing bounds are sampled Java intervals, not Unity frame time.')
(HERE/'SAMPLE-DETAILS.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(result))
