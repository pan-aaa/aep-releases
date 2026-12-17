import json
import os
from pathlib import Path

from app import atomic, commit_workbook, digest, load, now, save, workbook_guard
from authorization_lookup import Inventory
from ledger_paths import relocate
from ledger_xml import Ledger
from storage import code_bytes, identity, plain, version_label
from version_migration import VersionMigration


class AliasMaintenance:
    def __init__(self,service):
        self.service=service
        self.store=service.store
        self.journal=self.store.transaction/'alias.json'
        self.backup=self.store.transaction/'alias-before.xlsx'
        self.staged=self.store.transaction/'alias-next.xlsx'

    def records(self,vin=''):
        if vin:vin=self.service.backend.normalize(vin)
        inventory=Inventory(self.service)
        rows=[]
        for entry in inventory.rows:
            payload=entry['payload'];values=entry['values']
            if vin and payload['vin']!=vin:continue
            scope=identity(payload['authorKeyFingerprint'],payload['enhancementId'],payload['vin'])
            receipt=inventory.committed_receipt(scope,payload,{})
            if receipt and receipt.get('wrongVehicle'):continue
            key=inventory.product_key(payload['enhancementId'],(receipt or {}).get('codeFile'),values.get('C',''))
            product=inventory.products.get(key)
            software=inventory.config['software'][product['softwareId']] if product else {}
            vehicle=inventory.config['vehicles'].get(software.get('vehicle'),{}).get('label','未识别')
            rows.append(dict(row=entry['row'],scope=scope,tail=payload['vin'][-6:],vehicle=vehicle,
                package=product['label'] if product else values.get('C',''),alias=values.get('B',''),
                version=inventory.receipt_version(receipt),ledger=inventory.ledger_sha))
        return rows

    def preview(self,selection,name):
        with workbook_guard(self.service.ledger):return self._plan(selection,name)

    def _plan(self,selection,name):
        if any(self.store.transaction.iterdir()):raise ValueError('尚有未完成事务，请先恢复。')
        name=name.strip()
        if not name or len(name)>1000 or any(ord(char)<32 for char in name):raise ValueError('请填写有效的使用人。')
        inventory=Inventory(self.service)
        if inventory.ledger_sha!=selection['ledger']:raise ValueError('台账已变化，请重新查询。')
        scope=selection['scope'];number=selection['row']
        rows=[entry for entry in inventory.rows if entry['row']==number]
        if len(rows)!=1 or not rows[0]['consistent']:raise ValueError('原授权行不完整，请核对。')
        entry=rows[0];values=entry['values'];payload=entry['payload']
        if identity(payload['authorKeyFingerprint'],payload['enhancementId'],payload['vin'])!=scope:
            raise ValueError('所选授权身份已变化。')
        if len([row for row in inventory.rows if inventory.same(row['payload'],payload)])!=1:
            raise ValueError('同身份有多条记录，请先核对。')
        if values.get('B','')==name:raise ValueError('使用人没有变化。')
        record=self.store.record(scope)
        if not record.is_file() or values.get('K')!=str(record):raise ValueError('缺少唯一的活动回执，请先核对历史关联。')
        raw=record.read_bytes();receipt=json.loads(raw.decode('utf-8-sig'))
        if receipt.get('wrongVehicle'):raise ValueError('此记录已移除，请先恢复再修改使用人。')
        if (receipt.get('state')!='committed' or receipt.get('ledgerRow')!=number or receipt.get('vin')!=payload['vin']
            or receipt.get('licenseId')!=values['A'] or receipt.get('author')!=payload['authorKeyFingerprint']
            or receipt.get('enhancementId')!=values['D'] or receipt.get('retireFile')
            or receipt.get('alias','')!=values.get('B','')):raise ValueError('台账与活动回执不一致，请先核对。')
        source=plain(Path(receipt['codeFile']))
        profiles=[key for key,item in inventory.products.items() if item['enhancementId']==values['D']
                  and source.parent==plain(self.store.root/self.store.folders[key])]
        if len(profiles)!=1:raise ValueError('没有唯一对应的历史包型。')
        profile=profiles[0];version=version_label(receipt.get('deliveryVersion'))
        if receipt.get('targetFile',str(source))!=str(source):
            raise ValueError('原文件路径与活动回执不一致。')
        suffix=payload['vin']+'_'+version
        prefix,found,tail=source.name.rpartition(suffix)
        if not found or (prefix and not prefix.endswith('_')) or not (tail=='.txt' or tail.startswith('_') and tail.endswith('.txt')):
            raise ValueError('原文件名无法确认历史版本，请先核对。')
        expected=self.store.code(profile,payload['vin'],name,version)
        target=plain(source.with_name(expected.name.rpartition(suffix)[0]+suffix+tail))
        files=[item for item in inventory.files if inventory.same(item['payload'],payload)]
        if (len(files)!=1 or files[0]['source']!=source or files[0]['key']!=entry['key'] or files[0]['payload']!=payload
            or any(Path(item.get('source',''))==source for item in inventory.index_data.get('items',[]))):
            raise ValueError('原码缺失、重复或关联不唯一，已保留原记录。')
        if target!=source and target.exists():raise ValueError('目标文件已存在，不会覆盖。')
        self.store.check_owner(target,scope,load)
        return dict(selection=selection,name=name,previous=values.get('B',''),source=str(source),target=str(target),
                    version=version,recordSha=digest(raw),fileSha=files[0]['sha'],snapshot=inventory.snapshot)

    def apply(self,preview):
        with VersionMigration(self.service).guards():
            if self._plan(preview['selection'],preview['name'])!=preview:raise ValueError('资料已变化，请重新预览。')
            before=self.service.ledger.read_bytes();selection=preview['selection']
            if digest(before)!=selection['ledger']:raise ValueError('台账已变化，请重新预览。')
            pathmap={preview['source']:preview['target']} if preview['source']!=preview['target'] else {}
            candidate=relocate(before,pathmap,{(selection['row'],'B'):preview['name']})
            if Ledger(candidate).auth[selection['row']].get('B')!=preview['name']:raise ValueError('使用人单元格无法更新。')
            record=self.store.record(selection['scope']);raw=record.read_bytes()
            if digest(raw)!=preview['recordSha']:raise ValueError('回执已变化，请重新预览。')
            receipt=json.loads(raw.decode('utf-8-sig'))
            receipt.setdefault('aliasChanges',[]).append(dict(at=now(),previous=preview['previous'],name=preview['name'],
                source=preview['source'],target=preview['target']))
            receipt.update(alias=preview['name'],codeFile=preview['target'],targetFile=preview['target'])
            plan=dict(preview,receipt=receipt,after=digest(candidate),ledgerPath=str(self.service.ledger))
            save(self.journal,plan)
            self._finish(plan)

    def resume(self):
        with VersionMigration(self.service).guards():self._finish(load(plain(self.journal)))

    def _finish(self,plan):
        selection=plan['selection'];scope=selection['scope'];record=self.store.record(scope)
        source=plain(Path(plan['source']));target=plain(Path(plan['target']))
        if (plan['ledgerPath']!=str(self.service.ledger) or source.parent!=target.parent or source.parent.parent!=self.store.root
                or source.parent.name not in self.store.folders.values() or source.suffix!='.txt' or target.suffix!='.txt'):
            raise ValueError('恢复路径与原中心不匹配。')
        plain(source.parent)
        current=self.service.ledger.read_bytes();current_sha=digest(current)
        if current_sha not in (selection['ledger'],plan['after']):raise ValueError('台账已被其他操作修改，保留恢复资料。')
        if digest(record.read_bytes())!=plan['recordSha'] and load(record)!=plan['receipt']:
            raise ValueError('原回执已改变，保留恢复资料。')
        self.store.check_owner(target,scope,load)
        if current_sha==selection['ledger']:
            if not self.backup.exists():atomic(self.backup,current)
            if digest(self.backup.read_bytes())!=selection['ledger']:raise ValueError('台账前像不符，停止恢复。')
            paths={str(source):str(target)} if str(source)!=str(target) else {}
            candidate=relocate(current,paths,{(selection['row'],'B'):plan['name']})
            if digest(candidate)!=plan['after']:raise ValueError('台账更新结果与原计划不符。')
            atomic(self.staged,candidate)
        if source.exists() and str(source)!=str(target):
            if source!=target and target.exists():raise ValueError('目标文件已存在，不会覆盖。')
            if digest(code_bytes(source))!=plan['fileSha']:raise ValueError('原文件已变化，保留恢复资料。')
            if os.name=='nt':os.rename(source,target)
            else:
                os.link(source,target);source.unlink()
        if digest(code_bytes(target))!=plan['fileSha']:raise ValueError('交付文件内容已变化，请核对。')
        if current_sha!=plan['after']:
            if digest(self.service.ledger.read_bytes())!=current_sha:raise ValueError('台账已变化，保留恢复资料。')
            commit_workbook(self.staged,self.service.ledger)
        if digest(record.read_bytes())==plan['recordSha']:save(record,plan['receipt'])
        actual=self.service.ledger.read_bytes()
        if (digest(actual)!=plan['after'] or Ledger(actual).auth[selection['row']].get('B')!=plan['name']
            or load(record)!=plan['receipt'] or digest(code_bytes(target))!=plan['fileSha']
            or (source!=target and source.exists())):raise ValueError('保存后核对失败，保留恢复资料。')
        self.backup.unlink(missing_ok=True);self.staged.unlink(missing_ok=True);self.journal.unlink()
