import json
import os
from pathlib import Path

from app import digest, load, now, save
from authorization_lookup import Inventory
from storage import code_bytes, code_key, identity, plain


class VehicleArchive:
    def __init__(self,service):
        self.service=service
        self.store=service.store
        self.journal=plain(self.store.vehicle_journal)

    def apply(self,inventory,vin,row,vehicle,action,snapshot):
        scope=row['scope'];number=row['ledgerRows'][0]
        record=plain(self.store.record(scope));raw=record.read_bytes()
        receipt=json.loads(raw.decode('utf-8-sig'))
        marker=receipt.get('wrongVehicle',{})
        source=plain(Path(receipt['codeFile']))
        original=Path(marker.get('originalFile',source))
        archived=self.store.archived_code(original)
        restoring=action=='restore'
        if (original.parent!=self.store.root/self.store.folders[row['product']]
                or receipt.get('targetFile',str(source))!=str(source) or receipt.get('retireFile')
                or source!=(archived if restoring and 'originalFile' in marker else original)):
            raise ValueError('原交付路径或回执不一致，请先核对。')
        target=original if restoring else archived
        if target!=source and target.exists():raise ValueError('目标文件已存在，不会覆盖。')
        entry=inventory.file_map.get(str(source))
        if (not entry or row['fileCount']!=1 or source.stat().st_nlink!=1
                or any(Path(item.get('source',''))==source for item in inventory.index_data.get('items',[]))):
            raise ValueError('原码文件缺失、重复或仍被历史清单引用，请先核对。')
        if (entry['payload']['vin']!=vin or entry['payload']['licenseId']!=receipt['licenseId']
                or entry['key']!=code_key(inventory.book.auth[number]['N'].encode('ascii'))):
            raise ValueError('原文件与所选台账行不匹配，未移动。')
        if marker.get('fileSha256',entry['sha'])!=entry['sha']:
            raise ValueError('归档文件与移除时的内容不同，已保留原件。')
        self.store.check_owner(target,scope,load)
        change=dict(original=row['vehicle'],actual=row['corrected'] or vehicle,action=action,at=now(),
                    ledgerRow=number,originalFile=str(original),fileSha256=entry['sha'])
        receipt.setdefault('vehicleChanges',[]).append(change)
        if restoring:receipt.pop('wrongVehicle',None)
        elif action=='archive':receipt['wrongVehicle']=dict(marker,originalFile=str(original),fileSha256=entry['sha'])
        else:receipt['wrongVehicle']=change
        receipt.update(codeFile=str(target),targetFile=str(target))
        plan=dict(scope=scope,ledger=inventory.ledger_sha,before=digest(raw),receipt=receipt,source=str(source))
        if Inventory(self.service).query(vin)['snapshot']!=snapshot:raise ValueError('原资料已变化，请重新查询。')
        if not restoring:archived.parent.mkdir(exist_ok=True)
        save(self.journal,plan)
        return self.resume(vin)

    def resume(self,vin):
        plan=load(self.journal);receipt=plan['receipt'];scope=plan['scope']
        if receipt['vin']!=vin:raise ValueError('请使用原 VIN 继续未完成的错发包处理。')
        change=receipt['vehicleChanges'][-1];restoring=change['action']=='restore'
        original=Path(change['originalFile']);archived=self.store.archived_code(original)
        source=plain(Path(plan['source']));target=plain(Path(receipt['codeFile']))
        record=plain(self.store.record(scope));inventory=Inventory(self.service)
        if (inventory.ledger_sha!=plan['ledger'] or scope!=identity(receipt['author'],receipt['enhancementId'],vin)
                or receipt['targetFile']!=str(target) or target!=(original if restoring else archived)
                or source not in ((archived,original) if restoring else (original,))
                or receipt['ledgerRow']!=change['ledgerRow']):
            raise ValueError('台账或恢复路径已变化，保留恢复资料。')
        current=record.read_bytes()
        if digest(current)!=plan['before'] and load(record)!=receipt:
            raise ValueError('回执已变化，保留恢复资料。')
        self.store.check_owner(target,scope,load)
        if source!=target and source.exists() and target.exists():raise ValueError('目标文件已存在，不会覆盖。')
        location=source if source.exists() else target
        raw=code_bytes(location);row=inventory.book.auth[change['ledgerRow']]
        if (location.stat().st_nlink!=1 or digest(raw)!=change['fileSha256'] or row.get('K')!=str(record)
                or row.get('A')!=receipt['licenseId'] or row.get('D')!=receipt['enhancementId']
                or code_key(raw)!=code_key(row['N'].encode('ascii'))):
            raise ValueError('码文件、台账或原回执不一致，已保留恢复资料。')
        if source!=target and location==source:
            if os.name=='nt':os.rename(source,target)
            else:
                os.link(source,target);source.unlink()
        if digest(code_bytes(target))!=change['fileSha256'] or (source!=target and source.exists()):
            raise ValueError('移动后的文件核对失败，请保留恢复资料。')
        if record.read_bytes()!=current:raise ValueError('回执已变化，保留恢复资料。')
        if digest(current)==plan['before']:save(record,receipt)
        result=Inventory(self.service).query(vin)
        updated=next((item for item in result['records'] if item['scope']==scope),None)
        if (load(record)!=receipt or not updated or not updated['editable'] or updated['fileCount']!=1
                or updated['archived']==restoring or updated['corrected']!=('' if restoring else change['actual'])):
            raise ValueError('未能确认车型与文件归档结果，请保留恢复资料。')
        self.journal.unlink()
        return result
