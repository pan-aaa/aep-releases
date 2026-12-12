"""Exact typed exception coverage at every normalized row boundary, including handler order.

DEX splits nested source ranges into nonoverlapping try items. This representation
retains every non-catch normalized row and every effective ordered handler tuple;
it discards only the syntactic grouping of equivalent adjacent exception ranges.
Only the two explicit host classes use this comparison. No opcode is ignored.
"""
import re

def method_topology(text):
    rows=text.splitlines();body=[];catches=[]
    pattern=re.compile(r'^\.catch (L[^ ]+;)\s+\{\s*:boundary_(\d+)\s*\.\.\s*:boundary_(\d+)\s*\}\s*:boundary_(\d+)$')
    for row in rows:
        if row.startswith('.catch'):
            match=pattern.fullmatch(row)
            assert match,('Unsupported exception syntax',row)
            kind,start,end,target=match.groups();start,end,target=map(int,(start,end,target))
            assert start<end
            catches.append((start,end,kind,target,len(catches)))
        else:body.append(row)
    assert all(end<=len(body) and target<len(body) for start,end,kind,target,order in catches)
    coverage=[]
    for position in range(len(body)):
        active=sorted((v for v in catches if v[0]<=position<v[1]),key=lambda v:(v[1]-v[0],v[4]))
        handlers=tuple((kind,target) for start,end,kind,target,order in active)
        coverage.append(handlers)
    return tuple(body),tuple(coverage)

def class_topology(value):
    owner,fields,methods=value
    return owner,fields,{key:method_topology(text) for key,text in methods.items()}
