"""Read-only VIN/package inventory and exact pending-index correspondence.

Decode is structural metadata parsing, never activation signature verification.
No payload, activation text, full VIN or historical filename leaves this module.
"""
import hashlib
import json
import re
from pathlib import Path
from ledger_xml import Ledger
from storage import bounded, code_bytes, code_key, identity, legacy_files, plain, version_label
from product_catalog import definitions


def digest(data):return hashlib.sha256(data).hexdigest()

def read(path):return json.loads(Path(path).read_text('utf-8-sig'))


class Inventory:
    def __init__(self, service):
        self.service=service;self.ledger_bytes=service.ledger.read_bytes()
        self.ledger_sha=digest(self.ledger_bytes);self.book=Ledger(self.ledger_bytes)
        self.rows=[];self.files=[];self.warnings=[];self.stamps={};self.pending=[]
        self.config=definitions();self.products=self.config['products']
        for n,row in self.book.auth.items():
            if n<7 or not row.get('N'):continue
            try:
                payload=service.backend.decode(row['N'])
                self.validate(payload)
                consistent=row.get('A')==payload['licenseId'] and row.get('D')==payload['enhancementId']
                self.rows.append(dict(row=n,values=row,payload=payload,key=code_key(row['N'].encode('ascii')),consistent=consistent))
            except (ValueError,KeyError,UnicodeError,TypeError):
                self.warnings.append('台账第'+str(n)+'行授权资料无法识别，不能据此判断未发码。')
        index=service.store.records/'待关联.json'
        self.index=index;self.index_bytes=index.read_bytes() if index.exists() else None
        self.index_data=json.loads(self.index_bytes.decode('utf-8-sig')) if self.index_bytes is not None else dict(items=[])
        self.stamps[str(index)]=digest(self.index_bytes) if self.index_bytes is not None else None
        sources=set()
        # Managed product folders, the original bounded legacy root, and indexed originals.
        for folder in set(service.store.folders.values()):
            directory=plain(service.store.root/folder)
            if directory.exists():sources.update(p for p in bounded(directory) if p.is_file() and p.suffix.lower()=='.txt')
        legacy,_=legacy_files(service.root/'.local/aep/licenses');sources.update(legacy)
        for item in self.index_data.get('items',[]):
            if item.get('source'):sources.add(Path(item['source']))
        if len(sources)>10000:raise ValueError('授权文件超过有界查询上限。')
        for source in sorted(sources):
            self.load_file(source)
        self.file_map={str(f['source']):f for f in self.files}
        for item in self.index_data.get('items',[]):self.pending.append(self.association(item))
        self.snapshot=digest(json.dumps(dict(ledger=self.ledger_sha,files=self.stamps,config=self.config),sort_keys=True,ensure_ascii=False).encode())

    @staticmethod
    def validate(payload):
        for key in ('vin','enhancementId','authorKeyFingerprint','licenseId','issuedAt'):
            if not isinstance(payload.get(key),str) or not payload[key]:raise ValueError('授权资料缺字段。')

    def load_file(self,source):
        try:
            source=plain(source);raw=code_bytes(source);self.stamps[str(source)]=digest(raw)
            p=self.service.backend.decode(raw.decode('ascii'));self.validate(p)
            self.files.append(dict(source=source,payload=p,key=code_key(raw),sha=digest(raw)))
        except (OSError,ValueError,UnicodeError,KeyError,TypeError):
            self.stamps[str(source)]=None
            self.warnings.append('有历史授权文件缺失或无法识别，请检查原资料；不能据此直接新签。')

    @staticmethod
    def same(a,b):return all(a[k]==b[k] for k in ('vin','enhancementId','authorKeyFingerprint'))

    def association(self,item):
        source=item.get('source','');f=self.file_map.get(source)
        if not f:return dict(state='conflict',reason='原文件缺失或无法识别，保留原记录。')
        p=f['payload'];scope=identity(p['authorKeyFingerprint'],p['enhancementId'],p['vin'])
        base=dict(scope=scope,enhancementId=p['enhancementId'])
        if f['sha']!=item.get('sha256'):
            return dict(base,state='conflict',reason='原文件摘要与历史清单不同，不能关联。')
        same=[r for r in self.rows if self.same(r['payload'],p)]
        exact=[r for r in same if r['consistent'] and r['payload']==p and r['key']==f['key']]
        if len(same)==1 and len(exact)==1:
            return dict(base,state='matched',reason='与唯一正式授权的身份、授权编号和码内容一致。',
                ledgerRow=exact[0]['row'],ledger=str(self.service.ledger),ledgerSha256=self.ledger_sha)
        if same:return dict(base,state='conflict',reason='同身份台账记录重复或授权内容不同，不能自动关联。')
        return dict(base,state='unresolved',reason='已有历史码，但台账没有对应授权行；禁止据此重复签发。')

    def pending_summary(self):
        matched=sum(a['state']=='matched' for a in self.pending)
        return dict(total=len(self.pending),matched=matched,unresolved=len(self.pending)-matched,
                    conflicts=sum(a['state']=='conflict' for a in self.pending))

    def delivery_version(self,scope,payload,stamps):
        # Delivery metadata is display context, never a new authorization identity.
        record=self.service.store.record(scope)
        try:
            if not record.exists():
                stamps[str(record)]=None
                return ''
            if record.stat().st_size>1024*1024:return ''
            raw=record.read_bytes();stamps[str(record)]=digest(raw)
            receipt=json.loads(raw.decode('utf-8-sig'))
            if receipt.get('state')!='committed' or any(receipt.get(k)!=v for k,v in (
                ('vin',payload['vin']),('author',payload['authorKeyFingerprint']),
                ('enhancementId',payload['enhancementId']),('licenseId',payload['licenseId']))):return ''
            return version_label(receipt.get('deliveryVersion'))
        except (OSError,ValueError,TypeError,AttributeError):return ''

    @staticmethod
    def file_version(source):
        # Display context from an existing, identity-matched file; never an entitlement.
        versions=re.findall(r'_([0-9]{1,4}(?:[.][0-9]{1,4}){2})(?:_|[.]txt$)',source.name)
        return versions[0] if len(versions)==1 else ''

    def query(self,vin):
        groups={}
        for row in self.rows:
            p=row['payload']
            if p['vin']!=vin:continue
            scope=identity(p['authorKeyFingerprint'],p['enhancementId'],vin)
            g=groups.setdefault(scope,dict(payload=p,rows=[],files=[]));g['rows'].append(row)
        for f in self.files:
            p=f['payload']
            if p['vin']!=vin:continue
            scope=identity(p['authorKeyFingerprint'],p['enhancementId'],vin)
            g=groups.setdefault(scope,dict(payload=p,rows=[],files=[]));g['files'].append(f)
        result=[];stamps=dict(self.stamps)
        for scope,g in groups.items():
            p=g['payload'];rows=g['rows'];files=g['files']
            product=next((k for k,v in self.products.items() if v['enhancementId']==p['enhancementId']),None)
            keys={r['key'] for r in rows}|{f['key'] for f in files}
            conflict=len(rows)>1 or len(keys)>1 or any(not r['consistent'] for r in rows)
            pending=[a for a in self.pending if a.get('scope')==scope]
            if any(a['state']=='conflict' for a in pending):conflict=True
            state='conflict' if conflict else ('registered' if rows else 'directory-only')
            values=rows[0]['values'] if len(rows)==1 else {}
            result.append(dict(scope=scope,product=product,label=self.products[product]['label'] if product else '历史未配置包型',
                enhancementId=p['enhancementId'],author=p['authorKeyFingerprint'],state=state,
                ledgerRows=[r['row'] for r in rows],fileCount=len(files),
                fileVersions=sorted({self.file_version(f['source']) for f in files}-{''}),
                deliveryVersion=self.delivery_version(scope,p,stamps),
                issueStatus=values.get('F','未登记'),activationStatus=values.get('H','未知，不能由码文件推断'),
                pendingCount=sum(a['state']!='matched' for a in pending)))
        snapshot=digest(json.dumps(dict(ledger=self.ledger_sha,files=stamps,config=self.config),sort_keys=True,ensure_ascii=False).encode())
        return dict(vehicle='VIN尾号 '+vin[-6:],records=result,warnings=self.warnings,
            pending=self.pending_summary(),snapshot=snapshot,readOnly=True,signatureVerified=False)


def decision(result,item):
    matches=[r for r in result['records'] if r['enhancementId']==item['enhancementId'] and r['author']==item['author']]
    if result['warnings']:return dict(action='blocked',reason='授权资料存在缺失或无法识别项，先核对历史资料，不能认定尚未发码。')
    if not matches:return dict(action='new',reason='未找到此VIN、作者与包型的已有授权；确认后才允许首次签发。')
    if len(matches)!=1 or matches[0]['state']=='conflict':
        return dict(action='blocked',reason='该VIN包型的授权记录存在冲突，需先核对关联，禁止重复签发。')
    if matches[0]['state']=='directory-only':
        return dict(action='blocked',reason='该VIN包型已有历史码，尚未关联正式台账；先处理关联，禁止重复签发。')
    return dict(action='reuse',reason='该VIN已登记此包型，将沿用原授权，不新签；车端激活状态：'+matches[0]['activationStatus'])


def query_text(result, technical=False, selection=''):
    lines=[result['vehicle']+' · 已有包型','']
    if selection:lines.insert(1,'当前选择：'+selection)
    if not result['records']:lines.append('未找到记录；如持有历史码，请先核对。')
    for r in result['records']:
        status={'registered':'已发码 · 沿用原码','directory-only':'已有历史码，待关联 · 禁止签发','conflict':'记录冲突 · 禁止签发'}[r['state']]
        if r['state']=='registered' and r['issueStatus'] not in ('已签发',''):
            status=r['issueStatus']+' · 已登记'
        lines.append(r['label']+'  |  最近交付版本：'+(r.get('deliveryVersion') or '未记录')+'  |  '+status+'  |  激活：'+r['activationStatus'])
        lines.append('本地原码文件标注版本：'+('、'.join(r.get('fileVersions',[])) or '未标注')+'；文件：'+str(r['fileCount'])+'份。')
    if selection and result['records']:
        lines.append('交付版本不代表车端已验证；同一包型的稳定ID授权可沿用原码。')
    if result['records']:
        lines.append('原码文件版本仅说明本机已有资料，不代表各版本软件包通用或已实车通过。')
    lines+=list(dict.fromkeys(result['warnings']))
    if technical:
        lines+=['','—— 技术详情 ——','按VIN＋增强ID＋作者身份匹配；本次只读解析，未重新验码。']
        for r in result['records']:
            lines += [r['label'],'增强ID：'+r['enhancementId'],'作者指纹：'+r['author'],
                '台账行：'+('、'.join(map(str,r['ledgerRows'])) or '无')+'；码文件：'+str(r['fileCount'])+'份']
    return '\n'.join(lines)
