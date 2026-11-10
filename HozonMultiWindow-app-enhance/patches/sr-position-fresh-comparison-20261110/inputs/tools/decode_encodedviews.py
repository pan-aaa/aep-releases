"""Decode actual system DUMP_ENCODED bytes, using pinned framework encoder format.

Not a target emulator: only data parsing, exact offsets, source hashes and CRCs.
"""
from pathlib import Path
import hashlib
import io
import json
import struct
import zipfile

ROOT=Path(__file__).resolve().parent
OUT=ROOT/'analysis/encodedviews-r2'
INPUT=ROOT/'inputs/encodedviews-153639/encodedviews.stdout'
TARGET='965899c com.hozonauto.multiwindow/com.hozonauto.multiwindow.MainActivity'
EXPECTED='3ec5a21035fea001e4f2fcfe968156f215bea0d80826ad248a7f2c2c77d8d772'

def sha(raw):
    return hashlib.sha256(raw).hexdigest()

def save(name,value):
    dest=OUT/name
    dest.parent.mkdir(parents=True,exist_ok=True)
    dest.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

class DataReader:
    def __init__(self,raw):
        self.raw=raw
        self.pos=0
        self.maps=0
        self.values=0

    def take(self,count):
        assert count>=0 and self.pos+count<=len(self.raw),(self.pos,count,len(self.raw))
        value=self.raw[self.pos:self.pos+count]
        self.pos+=count
        return value

    def number(self,fmt):
        return struct.unpack(fmt,self.take(struct.calcsize(fmt)))[0]

    def value(self,depth=0):
        assert depth<200
        start=self.pos
        kind=self.take(1).decode('ascii')
        self.values+=1
        if kind=='S':
            value=self.number('>h')
        elif kind=='I':
            value=self.number('>i')
        elif kind=='F':
            value=self.number('>f')
        elif kind=='Z':
            encoded=self.number('>B')
            assert encoded in (0,1)
            value=bool(encoded)
        elif kind=='R':
            count=self.number('>h')
            assert count>=0
            value=self.take(count).decode('utf-8')
        elif kind=='M':
            value=[]
            self.maps+=1
            while True:
                key=self.value(depth+1)
                assert key['type']=='S',(key['offset'],key['type'])
                if key['value']==0:
                    break
                assert key['value']>0
                data=self.value(depth+1)
                value.append({'keyOffset':key['offset'],'keyId':key['value'],'data':data})
        else:
            raise ValueError(f'Unsupported tag {kind!r} at {start}; do not guess')
        return {'offset':start,'endOffset':self.pos,'type':kind,'value':value}

def resolve_value(value,names):
    result={k:v for k,v in value.items() if k!='value'}
    if value['type']=='M':
        result['properties']=[{'keyOffset':r['keyOffset'],'keyId':r['keyId'],'name':names[r['keyId']],
                               'data':resolve_value(r['data'],names)} for r in value['value']]
    else:
        result['value']=value['value']
    return result

def original_bytes(value):
    tag=value['type']
    if tag=='M':
        return b'M'+b''.join(b'S'+struct.pack('>h',r['keyId'])+original_bytes(r['data']) for r in value['value'])+b'S\0\0'
    if tag=='R':
        raw=value['value'].encode('utf-8')
        return b'R'+struct.pack('>h',len(raw))+raw
    return tag.encode('ascii')+struct.pack({'S':'>h','I':'>i','F':'>f','Z':'>B'}[tag],value['value'])

def flat_properties(node):
    result={}
    for r in node['properties']:
        if r['data']['type']!='M':
            current={'value':r['data']['value'],'type':r['data']['type'],
                     'keyOffset':r['keyOffset'],'valueOffset':r['data']['offset'],'endOffset':r['data']['endOffset']}
            if r['name'] in result:
                previous=result[r['name']]
                current['occurrences']=previous.get('occurrences',[{k:v for k,v in previous.items() if k!='occurrences'}])+[dict(current)]
                current['scalarViewRule']='last occurrence; all original occurrences retained here and in raw tree'
            result[r['name']]=current
    return result

def flatten_views(node,parent=None,path='root'):
    props=flat_properties(node)
    assert 'meta:__name__' in props
    identity=props.get('meta:__hash__',{}).get('value')
    identity_hex=format(identity&0xffffffff,'x') if identity is not None else None
    record={'path':path,'mapOffset':node['offset'],'endOffset':node['endOffset'],'class':props['meta:__name__']['value'],
            'identity':identity_hex,'parentIdentity':parent,'properties':props}
    result=[record]
    children=[r for r in node['properties'] if r['name'].startswith('meta:__child__')]
    count=props.get('meta:__childCount__',{}).get('value',0)
    assert len(children)==count,(identity_hex,count,len(children))
    assert [r['name'] for r in children]==['meta:__child__'+str(i) for i in range(count)]
    for i,child in enumerate(children):
        assert child['data']['type']=='M'
        result.extend(flatten_views(child['data'],identity_hex,path+'/'+str(i)))
    return result

def main():
    raw=INPUT.read_bytes()
    assert len(raw)==61139 and sha(raw)==EXPECTED and raw[:4]==b'PK\x03\x04'
    inventory=[]
    with zipfile.ZipFile(io.BytesIO(raw)) as archive:
        assert len(archive.infolist())==14 and archive.testzip() is None
        for r in archive.infolist():
            inventory.append({'member':r.filename,'bytes':r.file_size,'compressedBytes':r.compress_size,'crc32':hex(r.CRC)})
        assert TARGET in archive.namelist()
        target=archive.read(TARGET)
    OUT.mkdir(parents=True,exist_ok=True)
    (OUT/'multiwindow.encoded').write_bytes(target)
    reader=DataReader(target)
    items=[]
    while reader.pos<len(target):
        items.append(reader.value())
    assert reader.pos==len(target)
    assert b''.join(original_bytes(r) for r in items)==target,'Decoded data must reconstruct original bytes exactly'
    assert len(items)==6 and [r['type'] for r in items]==['S','I','S','I','M','M'],[r['type'] for r in items]
    dictionary=items[-1]
    assert dictionary['value'][0]['data']['type']=='R' and dictionary['value'][0]['data']['value']=='propertyIndex'
    names={}
    for row in dictionary['value'][1:]:
        assert row['data']['type']=='R' and row['keyId'] not in names
        names[row['keyId']]=row['data']['value']
    assert names[dictionary['value'][0]['keyId']]=='__name__'
    assert len(set(names.values()))==len(names)
    preamble=[{'keyId':items[i]['value'],'name':names[items[i]['value']],
               'keyOffset':items[i]['offset'],'data':items[i+1]} for i in [0,2]]
    root=resolve_value(items[-2],names)
    nodes=flatten_views(root)
    save('zip-and-format-receipt.json',{'source':str(INPUT),'bytes':len(raw),'sha256':EXPECTED,
        'format':'ZIP of ViewHierarchyEncoder typed property maps','zipAllCrcsValid':True,'entries':inventory,
        'targetMember':TARGET,'targetBytes':len(target),'targetSha256':sha(target),'targetAllBytesConsumed':True,
        'exactOriginalByteReconstruction':True,
        'propertyNameCount':len(names),'viewNodeCount':len(nodes),'mapCount':reader.maps,'typedValueCount':reader.values,
        'targetPreamble':preamble,'formatSource':'framework-format-byte-refs.json',
        'formatSourceCaveat':'Hash-pinned actual framework original DEX structurally read; stored SHA1 mismatch explicitly retained, no target execution/header rewrite.'})
    save('property-index.json',{str(k):v for k,v in sorted(names.items())})
    save('multiwindow-decoded-tree.json',{'preamble':preamble,'root':root})
    save('multiwindow-flat-views.json',nodes)
    selected_ids={'f4eb20f','14baa1b','bfb8c2a','6ba8115','6b7dacc','884b764','bbabdcd'}
    selected=[n for n in nodes if n['identity'] in selected_ids]
    assert len(selected)==len(selected_ids)
    byid={n['identity']:n for n in nodes}
    wanted=set(selected_ids)
    for n in list(selected):
        while n['parentIdentity'] is not None:
            n=byid[n['parentIdentity']]
            wanted.add(n['identity'])
    chain=[n for n in nodes if n['identity'] in wanted]
    save('sr-ancestor-chain.json',chain)
    rows=[]
    for n in chain:
        values={k:r['value'] for k,r in n['properties'].items() if k.startswith(('layout:','scrolling:','drawing:')) or
                k in ['id','misc:visibility','misc:transformation.alpha','misc:transitionName']}
        rows.append({'class':n['class'],'identity':n['identity'],'parent':n['parentIdentity'],'offset':n['mapOffset'],**values})
    save('sr-geometry-properties.json',rows)
    summary=[{'identity':r['identity'],'class':r['class'],'id':r.get('id'),'offset':r['offset'],
        'left':r.get('layout:left'),'right':r.get('layout:right'),
        'scrollX':r.get('scrolling:scrollX'),'scrollY':r.get('scrolling:scrollY'),
        'translationX':r.get('drawing:translationX'),'translationY':r.get('drawing:translationY'),
        'scaleX':r.get('drawing:scaleX'),'scaleY':r.get('drawing:scaleY'),
        'clipBounds':r.get('drawing:clipBounds'),'clipChildren':r.get('drawing:clipChildren'),
        'clipToPadding':r.get('drawing:clipToPadding')} for r in rows]
    print(json.dumps({'targetBytes':len(target),'propertyNames':len(names),'viewNodes':len(nodes),'chain':summary},ensure_ascii=False))

if __name__=='__main__':
    main()
