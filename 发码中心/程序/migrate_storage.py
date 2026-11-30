"""Bounded, verified migration. Plan is read-only; apply requires an exact plan SHA."""
import argparse
import hashlib
import json
import os
import contextlib
from pathlib import Path
from app import (Backend, DEFAULT_ROOT, DEFAULT_LEDGER, PROFILES, Ledger, load, save,
                 restrict, file_guard, workbook_guard, atomic, commit_workbook, now)
from ledger_paths import relocate
from storage import (Store, DEFAULT_STORAGE, identity, legacy_files, code_bytes,
                     code_key, publish, plain)


def sha(data): return hashlib.sha256(data).hexdigest()


class Migration:
    def __init__(self, root, ledger, destination, backend, ledger_target=None, delivery_version=None):
        self.delivery_version=delivery_version
        self.root, self.ledger = Path(root), Path(ledger)
        self.ledger_target=Path(ledger_target) if ledger_target else self.ledger
        self.store, self.backend = Store(destination), backend

    def plan(self):
        with workbook_guard(self.ledger):
            if (self.store.transaction/'active.json').exists():
                raise ValueError('新存储仍有活动事务，请先恢复，不能覆盖迁移计划。')
            before = self.ledger.read_bytes()
            book = Ledger(before)
            files, journals = legacy_files(self.root/'.local/aep/licenses')
            oldreceipts = {}
            for p in journals:
                r = load(p)
                if r.get('state') != 'committed':
                    raise ValueError('旧回执含未完成状态，请先用原工具恢复。')
                oldreceipts[identity(r['author'], r['enhancementId'], r['vin'])] = (p, r)
            groups, unresolved = {}, []
            for path in files:
                try:
                    data = code_bytes(path)
                    p = self.backend.decode(data.decode('ascii'))
                    vin = self.backend.normalize(p['vin'])
                    profile = next(k for k,v in PROFILES.items() if v[1] == p['enhancementId'])
                except (ValueError, UnicodeError, KeyError, StopIteration):
                    unresolved.append(dict(source=str(path), reason='无法解码或非本工具三包身份'))
                    continue
                scope = identity(p['authorKeyFingerprint'], p['enhancementId'], vin)
                group = groups.setdefault(scope, dict(scope=scope, profile=profile, payload=p, sources=[]))
                if group['payload'] != p:
                    raise ValueError('同稳定身份存在不同授权，请核对后再迁移。')
                group['sources'].append(dict(path=str(path), sha256=sha(data)))
            entries = []
            inspected = {}
            seenrows = set()
            for scope, g in groups.items():
                p = g['payload']; profile = g['profile']; eid = p['enhancementId']
                rows = [(n,r) for n,r in book.auth.items() if r.get('A')==p['licenseId'] and r.get('D')==eid and r.get('N')]
                n, row = rows[0] if len(rows)==1 else (None,{})
                if row and self.backend.decode(row['N']) != p:
                    raise ValueError('正式台账与原文件授权身份不一致。')
                meta = load(self.root/f'metadata/profiles/{profile}/aep.json')
                if meta.get('enhancementId') != eid or meta.get('activationMode') != 'vin':
                    raise ValueError('实际维护 metadata 身份不一致。')
                builds = {r['B'] for r in book.rows('产物').values() if r.get('D')==eid and r.get('B')}
                choices = [(r.get('B',''), j) for j,r in book.rows('附件摘要').items()
                           if r.get('C')=='AEP' and r.get('I')=='本地在册' and r.get('B') in builds]
                if not choices: raise ValueError('没有已接收 AEP 可用于原 verify。')
                aep = book.asset_path(max(choices)[1], self.root, profile)
                if profile not in inspected:
                    h, fingerprint=self.backend.inspect(aep)
                    if h.get('enhancementId')!=eid or h.get('package')!=meta['package'] or h.get('activationMode')!='vin':
                        raise ValueError('实际AEP签名头与维护metadata身份不符。')
                    inspected[profile]=fingerprint
                if inspected[profile]!=p['authorKeyFingerprint']:
                    raise ValueError('旧激活码不是既有作者身份。')
                original = None
                for s in g['sources']:
                    path = Path(s['path'])
                    if self.backend.verify(aep,p['vin'],path) != p:
                        raise ValueError('原 verify 载荷与盘点载荷不同。')
                    data = code_bytes(path)
                    if original is not None and code_key(data) != code_key(original):
                        raise ValueError('同稳定身份存在不同码，拒绝迁移。')
                    if original is None: original = data
                if not row:
                    unresolved.extend(dict(source=s['path'],reason='原 verify 通过，但正式台账未能唯一关联此授权；保留原位',verified=True) for s in g['sources'])
                    continue
                if code_key(row['N'].encode('ascii')) != code_key(original):
                    raise ValueError('正式台账码与原文件不同。')
                prior, receipt = oldreceipts.get(scope, (None, {}))
                alias = receipt.get('alias', row.get('B',''))
                # Historical batch labels and auto-generated masked VIN labels aren't people.
                if alias == 'VIN尾号'+p['vin'][-4:]: alias = ''
                target = self.store.code(profile,p['vin'],alias,receipt.get('deliveryVersion') or self.delivery_version)
                if target.exists() and code_bytes(target) != original:
                    raise ValueError('新位置已存在不同字节的码，保留原件并停止。')
                if self.store.records.exists(): self.store.check_owner(target,scope,load)
                receipt = dict(receipt)
                receipt.update(vin=p['vin'],alias=alias,note=receipt.get('note',row.get('M','')),
                               author=p['authorKeyFingerprint'],enhancementId=eid,licenseId=p['licenseId'],
                               issuedAt=p['issuedAt'],aep=str(aep),buildId=row.get('E',''),
                               deliveryVersion=receipt.get('deliveryVersion') or self.delivery_version,codeFile=str(target),ledger=str(self.ledger_target),ledgerRow=n,state='committed',
                               migratedAt=now(),previousRestrictedRecord=row.get('K',''))
                entries.append(dict(scope=scope,profile=profile,vin=p['vin'],sources=g['sources'],
                    target=str(target),codeSHA256=sha(original),receiptTarget=str(self.store.record(scope)),
                    priorReceipt=str(prior) if prior else None,priorReceiptSHA256=sha(prior.read_bytes()) if prior else None,receipt=receipt,row=n,
                    priorK=row.get('K',''),aep=str(aep)))
                seenrows.add(n)
            # A row without a known original file stays put; don't recreate its bytes from Excel.
            for n,r in book.auth.items():
                if r.get('N') and r.get('D') in {v[1] for v in PROFILES.values()} and n not in seenrows:
                    unresolved.append(dict(row=n,reason='台账授权未找到可核验的旧文件，保留原位'))
            targets = [e['target'].casefold() for e in entries]
            if len(targets) != len(set(targets)): raise ValueError('不同身份映射到同一文件名，拒绝迁移。')
            pathmap = {}
            cells = {}
            for e in entries:
                pathmap.update({s['path']:e['target'] for s in e['sources']})
                for old in (e['priorReceipt'], e['priorK']):
                    if old and Path(old).is_absolute(): pathmap[old] = e['receiptTarget']
                cells[(e['row'],'K')] = e['receiptTarget']
            if self.ledger_target!=self.ledger: pathmap[str(self.ledger)]=str(self.ledger_target)
            candidate = relocate(before,pathmap,cells)
            return dict(schema=2,kind='center-migration',createdAt=now(),ledger=str(self.ledger),ledgerTarget=str(self.ledger_target),maintenanceRoot=str(self.root),
                        beforeSHA256=sha(before),afterSHA256=sha(candidate),destination=str(self.store.root),
                        entries=entries,unresolved=unresolved,pathmap=pathmap,
                        originalsRetained=True,realIssue=False)

    def validate(self,plan):
        if (plan.get('kind'),plan.get('schema'))!=('center-migration',2): raise ValueError('不是本次中心迁移计划。')
        expected=tuple(Path(plan[k]).resolve() for k in ('ledger','ledgerTarget','destination','maintenanceRoot'))
        actual=tuple(p.resolve() for p in (self.ledger,self.ledger_target,self.store.root,self.root))
        if expected != actual:
            raise ValueError('迁移计划路径不一致。')
        if self.ledger==self.ledger_target: raise ValueError('中心迁移必须指定新台账位置。')
        if self.ledger.drive.casefold()!=self.ledger_target.drive.casefold():
            raise ValueError('本批仅支持同卷迁移，请先专门核定跨盘恢复方案。')
        return sha(json.dumps(plan,sort_keys=True,ensure_ascii=False).encode())

    def marker(self): return self.ledger.with_name(self.ledger.name+'.已迁移.json')

    @contextlib.contextmanager
    def guards(self,allow_marked=False):
        # The dispatch must also hold the shared maintenance lock and stop old tool processes.
        with file_guard(self.ledger.with_suffix('.offline-license.lock')),file_guard(self.ledger_target.with_suffix('.offline-license.lock')):
            with contextlib.ExitStack() as stack:
                if self.ledger.exists():
                    if self.marker().exists() and not allow_marked:
                        raise ValueError('旧位置已有迁移标记但台账仍在，请用 --recover-marked 精确恢复。')
                    stack.enter_context(workbook_guard(self.ledger,allow_migrated=allow_marked))
                if self.ledger_target.exists(): stack.enter_context(workbook_guard(self.ledger_target))
                yield

    def check_entries(self,plan,verify=True):
        legacy_files(self.root/'.local/aep/licenses')
        for e in plan['entries']:
            if self.backend.normalize(e['vin'])!=e['vin']:raise ValueError('计划身份未规范化。')
            if self.store.record(e['scope'])!=Path(e['receiptTarget']):raise ValueError('回执路径越界。')
            if self.store.code(e['profile'],e['vin'],e['receipt']['alias'],e['receipt'].get('deliveryVersion'))!=Path(e['target']):raise ValueError('交付路径越界。')
            if e['receipt']['ledger']!=str(self.ledger_target):raise ValueError('回执仍指向旧台账。')
            self.store.check_owner(Path(e['target']),e['scope'],load)
            if e.get('priorReceipt') and sha(Path(e['priorReceipt']).read_bytes())!=e['priorReceiptSHA256']:
                raise ValueError('旧回执在计划后变化，保留并停止。')
            for s in e['sources']:
                p=Path(s['path'])
                if sha(code_bytes(p))!=s['sha256']:raise ValueError('原码在计划后变化。')
                if verify and self.backend.verify(Path(e['aep']),e['vin'],p)['licenseId']!=e['receipt']['licenseId']:
                    raise ValueError('原 verify 授权编号不匹配。')

    def apply(self,plan,recover_marked=False):
        txid=self.validate(plan)
        self.ledger_target.parent.mkdir(parents=True,exist_ok=True)
        # Destination ACL before real workbook/code bytes are written there.
        restrict(self.ledger_target.parent)
        self.store.initialize(restrict)
        recovery=self.store.transaction;active=recovery/'active.json'
        existing=load(active) if active.exists() else None
        if existing and (existing.get('kind'),existing.get('id'))!=('center-migration',txid):
            raise ValueError('另一活动事务未完成，保留恢复资料。')
        if not existing and any(recovery.iterdir()):raise ValueError('存在无活动意图的恢复资料，不能覆盖。')
        mark=self.marker()
        if mark.exists() and self.ledger.exists():
            if not recover_marked or not existing or load(mark).get('planId')!=txid:
                raise ValueError('旧台账标记状态需要显式 --recover-marked，未自动重试。')
        with self.guards(allow_marked=recover_marked):
            backup=recovery/'ledger-before.xlsx'
            if self.ledger.exists():
                before=self.ledger.read_bytes()
                if sha(before)!=plan['beforeSHA256']:raise ValueError('原正式台账摘要变化，禁止覆盖。')
                if existing is None:
                    save(active,dict(kind='center-migration',id=txid,phase='intent',plan=plan))
                    atomic(backup,before)
                elif not backup.exists():atomic(backup,before)
            else:
                if not existing or not backup.exists() or not mark.exists():raise ValueError('旧台账缺失且无完整恢复资料。')
                if load(mark).get('planId')!=txid:raise ValueError('迁移标记与计划不符。')
                before=backup.read_bytes()
            if sha(before)!=plan['beforeSHA256']:raise ValueError('恢复前像不匹配。')
            self.check_entries(plan)
            for e in plan['entries']:
                source=Path(e['sources'][0]['path']);target=Path(e['target'])
                data=code_bytes(source)
                if sha(data)!=e['codeSHA256']:raise ValueError('原始码字节不符。')
                target.parent.mkdir(exist_ok=True)
                if target.exists():
                    if code_bytes(target)!=data:raise ValueError('目标存在不同码，不覆盖。')
                else:
                    stage=recovery/'code.pending.txt'
                    if stage.exists() and code_bytes(stage)!=data:raise ValueError('码暂存冲突。')
                    if not stage.exists():atomic(stage,data)
                    publish(stage,target)
                self.backend.verify(Path(e['aep']),e['vin'],target)
            cells={(e['row'],'K'):e['receiptTarget'] for e in plan['entries']}
            candidate=relocate(before,plan['pathmap'],cells)
            if sha(candidate)!=plan['afterSHA256']:raise ValueError('新台账候选与计划不符。')
            if self.ledger_target.exists():
                if sha(self.ledger_target.read_bytes())!=plan['afterSHA256']:raise ValueError('新位置已有不同台账，不覆盖。')
            else:
                stage=recovery/'ledger-next.xlsx';atomic(stage,candidate)
                os.rename(stage,self.ledger_target)  # Exclusive target creation; same volume.
            if sha(self.ledger_target.read_bytes())!=plan['afterSHA256']:raise ValueError('新台账落盘核对失败。')
            for e in plan['entries']:save(Path(e['receiptTarget']),e['receipt'])
            save(self.store.records/'待关联.json',dict(status='待关联，仍在原位置',items=plan['unresolved'],updatedAt=now()))
            for e in plan['entries']:
                if load(e['receiptTarget'])!=e['receipt']:raise ValueError('回执落盘不符。')
            save(mark,dict(schemaVersion=1,planId=txid,ledger=str(self.ledger_target),
                           ledgerLocation=str(self.ledger_target.parent/'台账位置.json'),afterSHA256=plan['afterSHA256']))
            if self.ledger.exists():
                if sha(self.ledger.read_bytes())!=plan['beforeSHA256'] or sha(backup.read_bytes())!=plan['beforeSHA256']:
                    raise ValueError('原账退役前像守卫不符。')
                # Retire the sole original into the one recovery slot, replacing only its
                # already verified identical preimage. No second active canonical remains.
                os.replace(self.ledger,backup)
            save(active,dict(kind='center-migration',id=txid,phase='awaiting-mainline-reception',plan=plan))
            return dict(status='migrated-awaiting-mainline-reception',migrated=len(plan['entries']),
                        unresolved=len(plan['unresolved']),oldCanonicalRetired=True,
                        sourceCodesRetained=True,licenseIssued=False,ledgerSHA256=sha(self.ledger_target.read_bytes()))
    def finalize(self,plan):
        txid=self.validate(plan);active=self.store.transaction/'active.json'
        with self.guards():
            r=load(active)
            if (r.get('id'),r.get('phase'))!=(txid,'awaiting-mainline-reception'):raise ValueError('没有可接收的完成事务。')
            if self.ledger.exists() or not self.marker().exists():raise ValueError('旧正式台账尚未安全退役。')
            if sha(self.ledger_target.read_bytes())!=plan['afterSHA256']:raise ValueError('接收前新台账变化。')
            self.check_entries(plan,False)
            for e in plan['entries']:
                if sha(code_bytes(e['target']))!=e['codeSHA256'] or load(e['receiptTarget'])!=e['receipt']:
                    raise ValueError('接收前码/回执变化。')
            backup=self.store.transaction/'ledger-before.xlsx'
            if sha(backup.read_bytes())!=plan['beforeSHA256']:raise ValueError('前像守卫不符。')
            for name in ('ledger-before.xlsx','ledger-next.xlsx','code.pending.txt'):
                (self.store.transaction/name).unlink(missing_ok=True)
            active.unlink()
            return dict(status='ready',migrated=len(plan['entries']),unresolved=len(plan['unresolved']),
                        recoveryReleased=True,sourceCodesRetained=True,licenseIssued=False)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root',type=Path,default=DEFAULT_ROOT)
    parser.add_argument('--ledger',type=Path,help='计划时指定当前唯一正式台账；执行时必须与计划一致')
    parser.add_argument('--ledger-target',type=Path,default=DEFAULT_LEDGER)
    parser.add_argument('--destination',type=Path,default=DEFAULT_STORAGE)
    parser.add_argument('--delivery-version',help='新建迁移计划必须显式指定文件名版本；不推断系统版本')
    parser.add_argument('--plan',type=Path,required=True)
    parser.add_argument('--apply-plan-sha256')
    parser.add_argument('--finalize-plan-sha256')
    parser.add_argument('--recover-marked',action='store_true')
    args=parser.parse_args()
    restrict(args.plan.parent)
    if args.apply_plan_sha256 and args.finalize_plan_sha256:parser.error('不能同时提交和接收。')
    backend=Backend(args.root,args.plan.parent)
    expected=args.apply_plan_sha256 or args.finalize_plan_sha256
    if expected:
        if sha(args.plan.read_bytes())!=expected:raise ValueError('计划SHA不匹配。')
        plan=load(args.plan)
        if args.ledger and str(args.ledger)!=plan['ledger']:raise ValueError('CLI原台账与计划不同。')
        migration=Migration(args.root,plan['ledger'],plan['destination'],backend,plan['ledgerTarget'])
        result=migration.apply(plan,args.recover_marked) if args.apply_plan_sha256 else migration.finalize(plan)
    else:
        migration=Migration(args.root,args.ledger or DEFAULT_LEDGER,args.destination,backend,args.ledger_target,args.delivery_version)
        plan=migration.plan();save(args.plan,plan)
        result=dict(status='planned-only',entries=len(plan['entries']),unresolved=len(plan['unresolved']),canonicalWritten=False,licenseIssued=False)
    print(json.dumps(result,ensure_ascii=False,indent=2))


if __name__=='__main__':main()

