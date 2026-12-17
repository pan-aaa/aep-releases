"""Read-only VIN/package inventory and exact pending-index correspondence.

Decode is structural metadata parsing, never activation signature verification.
No payload, activation text, full VIN or historical filename leaves this module.
"""
import hashlib
import json
import re
from pathlib import Path
from ledger_xml import Ledger
from storage import REMOVED_FOLDER, bounded, code_bytes, code_key, identity, legacy_files, plain, version_label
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
        for folder in set(service.store.folders.values())|{REMOVED_FOLDER}:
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

    def product_key(self,enhancement_id,source=None,label=''):
        candidates=[key for key,product in self.products.items() if product['enhancementId']==enhancement_id]
        if len(candidates)>1 and source:
            folder=Path(source).parent
            matches=[key for key in candidates if folder==self.service.store.root/self.service.store.folders[key]]
            if len(matches)==1:return matches[0]
        if len(candidates)>1:
            for key in candidates:
                product=self.products[key]
                if label==product['label'] or label in product.get('aliases',[]):return key
            candidates=[key for key in candidates if not self.config['software'][self.products[key]['softwareId']].get('retired')]
        return candidates[0] if len(candidates)==1 else None

    def pending_view(self):
        items=[]
        for index,(item,match) in enumerate(zip(self.index_data.get('items',[]),self.pending)):
            source=self.file_map.get(item.get('source',''))
            payload=source['payload'] if source else {}
            product=self.products.get(self.product_key(payload.get('enhancementId'),item.get('source')))
            software=self.config['software'][product['softwareId']] if product else {}
            vehicle=self.config['vehicles'].get(software.get('vehicle'),{}).get('label','未知车型')
            number=match.get('ledgerRow');state=match['state'];reason=match['reason']
            if state=='matched':
                saved=item.get('association',{})
                state='linked' if all(saved.get(key)==match.get(key) for key in ('state','scope','ledgerRow','ledger')) else 'ready'
                reason=f'授权编号和原码均与台账第 {number} 行一致。'+('已保存关联。' if state=='linked' else '可点击「关联所选记录」。')
            elif state=='unresolved':
                others={self.product_key(entry['payload']['enhancementId'],label=entry['values'].get('C',''))
                        for entry in self.rows if entry['consistent'] and entry['payload']['vin']==payload.get('vin')}
                names=[product['label'] for key,product in self.products.items() if key in others]
                reason='找不到同一授权的台账行。'+('同车另有'+ '、'.join(names)+'，不能代替这笔授权。' if names else '')+'请核对原始登记资料，恢复对应行后再刷新。'
            items.append(dict(index=index,tail=payload.get('vin','')[-6:] or '无法读取',vehicle=vehicle,
                label=product['label'] if product else '未识别包型',version=item.get('deliveryVersion') or '未记录',
                state=state,reason=reason,row=number,alias=self.book.auth.get(number,{}).get('B','')))
        return dict(items=items,snapshot=self.snapshot,summary=self.pending_summary())

    def committed_receipt(self,scope,payload,stamps):
        # Delivery metadata is display context, never a new authorization identity.
        record=self.service.store.record(scope)
        try:
            if not record.exists():
                stamps[str(record)]=None
                return None
            if record.stat().st_size>1024*1024:return None
            raw=record.read_bytes();stamps[str(record)]=digest(raw)
            receipt=json.loads(raw.decode('utf-8-sig'))
            if receipt.get('state')!='committed' or any(receipt.get(k)!=v for k,v in (
                ('vin',payload['vin']),('author',payload['authorKeyFingerprint']),
                ('enhancementId',payload['enhancementId']),('licenseId',payload['licenseId']))):return None
            return receipt
        except (OSError,ValueError,TypeError,AttributeError):return None

    @staticmethod
    def receipt_version(receipt):
        try:return version_label(receipt.get('deliveryVersion')) if receipt else ''
        except ValueError:return ''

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
            keys={r['key'] for r in rows}|{f['key'] for f in files}
            conflict=len(rows)>1 or len(keys)>1 or any(not r['consistent'] for r in rows)
            pending=[a for a in self.pending if a.get('scope')==scope]
            if any(a['state']=='conflict' for a in pending):conflict=True
            state='conflict' if conflict else ('registered' if rows else 'directory-only')
            values=rows[0]['values'] if len(rows)==1 else {}
            receipt=self.committed_receipt(scope,p,stamps)
            correction=(receipt or {}).get('wrongVehicle')
            original=correction.get('originalFile') if isinstance(correction,dict) else None
            source=original or (receipt or {}).get('codeFile') or (files[0]['source'] if len(files)==1 else None)
            product=self.product_key(p['enhancementId'],source,values.get('C',''))
            software=self.config['software'][self.products[product]['softwareId']] if product else {}
            vehicle=software.get('vehicle','')
            editable=bool(state=='registered' and vehicle and receipt and receipt.get('ledgerRow')==rows[0]['row']
                          and values.get('K')==str(self.service.store.record(scope)))
            corrected=correction.get('actual','') if editable and isinstance(correction,dict) and correction.get('original')==vehicle else ''
            if corrected not in self.config['vehicles'] or corrected==vehicle:corrected=''
            archived_files=[file for file in files if file['source'].parent==self.service.store.archive]
            archived=bool(corrected and original and len(archived_files)==1
                          and str(archived_files[0]['source'])==receipt.get('codeFile')
                          and archived_files[0]['sha']==correction.get('fileSha256'))
            if archived_files and not corrected and len(archived_files)==len(files):
                state='conflict';editable=False
            result.append(dict(scope=scope,product=product,label=self.products[product]['label'] if product else '历史未配置包型',
                vehicle=vehicle,vehicleLabel=self.config['vehicles'].get(vehicle,{}).get('label','未知车型'),
                editable=editable,archived=archived,corrected=corrected,correctedLabel=self.config['vehicles'].get(corrected,{}).get('label',''),
                enhancementId=p['enhancementId'],author=p['authorKeyFingerprint'],state=state,
                ledgerRows=[r['row'] for r in rows],fileCount=len(files),alias=values.get('B',''),
                fileVersions=sorted({self.file_version(f['source']) for f in files}-{''}),
                deliveryVersion=self.receipt_version(receipt),
                issueStatus=values.get('F','未登记'),activationStatus=values.get('H','未知，不能由码文件推断'),
                pendingCount=sum(a['state']!='matched' for a in pending)))
        snapshot=digest(json.dumps(dict(ledger=self.ledger_sha,files=stamps,config=self.config),sort_keys=True,ensure_ascii=False).encode())
        return dict(vehicle='VIN尾号 '+vin[-6:],records=result,warnings=self.warnings,
            pending=self.pending_summary(),snapshot=snapshot,readOnly=True,signatureVerified=False)


def decision(result,item):
    matches=[r for r in result['records'] if r['enhancementId']==item['enhancementId']]
    if result['warnings']:return dict(action='blocked',reason='授权资料存在缺失或无法识别项，先核对历史资料，不能认定尚未发码。')
    if not matches:return dict(action='new',reason='此 VIN 尚未登记这个增强 ID，核对后可首次签发。')
    if len(matches)!=1 or matches[0]['state']=='conflict':
        return dict(action='blocked',reason='该VIN包型的授权记录存在冲突，需先核对关联，禁止重复签发。')
    if matches[0]['author']!=item['author']:
        return dict(action='blocked',reason='这个 VIN 的增强 ID 已由另一作者签发；同 VIN + 同 ID 只能保留一份授权。')
    if matches[0]['state']=='directory-only':
        return dict(action='blocked',reason='该VIN包型已有历史码，尚未关联正式台账；先处理关联，禁止重复签发。')
    if matches[0].get('corrected'):
        return dict(action='blocked',reason='这笔授权已标为车型误发，恢复后才能取回。')
    return dict(action='reuse',reason='该VIN已登记此包型，将沿用原授权，不新签；车端激活状态：'+matches[0]['activationStatus'])


def query_summary(result):
    count=sum(not row.get('corrected') for row in result['records'])
    if result['warnings']:
        return 'incomplete','资料不完整，请核对历史记录'
    if count:return 'found',f'查到 {count} 条记录'
    if result['records']:return 'removed','仅有已移出的误发记录'
    return 'empty','未查到授权记录'


def query_text(result, technical=False, selection=''):
    state,summary=query_summary(result)
    lines=[f"{summary} · {result['vehicle']} · 按完整 17 位 VIN 查询",'']
    if selection:lines.insert(1,'当前选择：'+selection)
    if state=='empty':lines.append('台账和本地码文件均无匹配项。如持有历史码，请先核对 VIN 和原文件。')
    cleared=[row for row in result['records'] if row.get('corrected')]
    for r in result['records']:
        if r.get('corrected'):continue
        status={'registered':'已发码 · 沿用原码','directory-only':'已有历史码，待关联 · 禁止签发','conflict':'记录冲突 · 禁止签发'}[r['state']]
        if r['state']=='registered' and r['issueStatus'] not in ('已签发',''):
            status=r['issueStatus']+' · 已登记'
        prefix=r.get('vehicleLabel','')
        lines.append((prefix+' · ' if prefix else '')+r['label']+'  |  使用人：'+(r.get('alias') or '未填写')+'  |  最近交付版本：'+(r.get('deliveryVersion') or '未记录')+'  |  '+status+'  |  激活：'+r['activationStatus'])
    if cleared:
        archived=sum(bool(row.get('archived')) for row in cleared)
        lines.append(f'已移出 {len(cleared)} 笔误发记录，{archived} 份原码已归档至「{REMOVED_FOLDER}」。可在「清除错发包」中恢复。')
    if len(result['records'])>len(cleared):
        lines.append('交付记录不能证明不同版本的软件包通用或已实车通过。')
    lines+=list(dict.fromkeys(result['warnings']))
    if technical:
        lines+=['','—— 技术详情 ——','按 VIN 和增强ID 查重，取回时核对原作者。查询未重新验码。']
        for r in result['records']:
            lines += [r['label'],'增强ID：'+r['enhancementId'],'作者指纹：'+r['author'],
                '台账行：'+('、'.join(map(str,r['ledgerRows'])) or '无')+'；码文件：'+str(r['fileCount'])+'份',
                '本地原码文件标注版本：'+('、'.join(r.get('fileVersions',[])) or '未标注')]
    return '\n'.join(lines)
