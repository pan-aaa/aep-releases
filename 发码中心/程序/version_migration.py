"""Explicit historical delivery labels; no signing, inferred version, or identity changes."""
import argparse
import contextlib
import json
from pathlib import Path
from app import (Service, Ledger, PROFILES, file_guard, workbook_guard, load, save,
                 atomic, commit_workbook, digest, now)
from storage import code_bytes, code_key, publish, plain, filename, version_label, identity, FOLDERS
from ledger_paths import relocate

class VersionMigration:
    def __init__(self, service): self.s=service

    @contextlib.contextmanager
    def guards(self):
        # Same absolute file and byte-zero OS lock as package_lifecycle.shared_lock
        # -> build_aep.build_lock. Acquire P before ledger everywhere in this writer.
        s=self.s; work=plain(Path(s.root)/'.work')
        if not work.is_dir(): raise ValueError('维护工程共享锁目录缺失，不能迁移。')
        with file_guard(work/'aep-build.lock'), file_guard(s.ledger.with_suffix('.offline-license.lock')), workbook_guard(s.ledger):
            yield

    def plan(self, row_versions, pending_version):
        s=self.s
        with file_guard(s.ledger.with_suffix('.offline-license.lock')), workbook_guard(s.ledger):
            if any(s.store.transaction.iterdir()): raise ValueError('已有恢复资料，先完成原事务。')
            before=s.ledger.read_bytes(); book=Ledger(before); entries=[]; records=[]; pathmap={}
            used=set()
            for path in sorted(s.store.records.glob('*.json')):
                r=load(path)
                if 'vin' not in r: continue
                n=r['ledgerRow']; row=book.auth[n]
                if n not in row_versions: raise ValueError('正式交付缺少用户明确的版本分类。')
                version=version_label(row_versions[n]); old=plain(Path(r['codeFile']))
                raw=code_bytes(old); payload=s.backend.decode(raw.decode('ascii'))
                if r['state']!='committed' or row.get('A')!=r['licenseId'] or row.get('K')!=str(path) or payload!=s.backend.decode(row['N']):
                    raise ValueError('台账、文件与受限回执关联不一致。')
                if (payload['vin'],payload['enhancementId'],payload['authorKeyFingerprint'],payload['licenseId'])!=(r['vin'],r['enhancementId'],r['author'],r['licenseId']):
                    raise ValueError('原码与回执身份不同。')
                if path!=s.store.record(identity(r['author'],r['enhancementId'],r['vin'])): raise ValueError('受限身份索引不一致。')
                if code_key(row['N'].encode('ascii'))!=code_key(raw): raise ValueError('台账原码不同。')
                if s.backend.verify(Path(r['aep']),r['vin'],old)!=payload: raise ValueError('原 verify 不一致。')
                profile=next((k for k,v in PROFILES.items() if v[1]==r['enhancementId']),None)
                if profile is None: raise ValueError('回执不是中心已知包型，停止猜测。')
                target=s.store.code(profile,r['vin'],r['alias'],version)
                s.store.check_owner(target,path.stem,load)
                if old.parent!=target.parent: raise ValueError('历史交付不在对应包型目录。')
                updated=dict(r,codeFile=str(target),deliveryVersion=version,filenameMigratedAt=now())
                if 'targetFile' in r: updated['targetFile']=str(target)
                if r.get('retireFile'): raise ValueError('受限回执仍有未完成退役文件。')
                records.append(dict(path=str(path),before=r,after=updated))
                entries.append(dict(source=str(old),target=str(target),sha256=digest(raw),row=n,version=version))
                pathmap[str(old)]=str(target); used.add(n)
            if used!=set(row_versions): raise ValueError('分类中包含无实际交付的台账行。')
            actual={str(p) for folder in ('完整增强','SR增强','音乐增强') for p in (s.store.root/folder).glob('*.txt')}
            if actual!={e['source'] for e in entries}: raise ValueError('存在未关联正式交付文件，停止猜测。')
            index=s.store.records/'待关联.json'
            if index.exists():
                r=load(index); updated=json.loads(json.dumps(r))
                for olditem,item in zip(r['items'],updated['items']):
                    old=plain(Path(item['source'])); raw=code_bytes(old)
                    if digest(raw)!=item['sha256']: raise ValueError('待关联原码摘要变化。')
                    version=version_label(pending_version); item['deliveryVersion']=version
                    try:
                        payload=s.backend.decode(raw.decode('ascii')); vin=s.backend.normalize(payload['vin'])
                        profile=next(k for k,v in PROFILES.items() if v[1]==payload['enhancementId'])
                        aep=next(x['before']['aep'] for x in records if x['before']['enhancementId']==payload['enhancementId'])
                        if not item.get('verified') or s.backend.verify(Path(aep),vin,old)!=payload: raise ValueError('未核验')
                    except (ValueError,KeyError,StopIteration,UnicodeError):
                        item['renameBlocked']='身份或核验证据不足；保留原位，不补台账行'; continue
                    target=old.with_name(filename('',vin,version,FOLDERS[profile]))
                    entries.append(dict(source=str(old),target=str(target),sha256=digest(raw),row=None,version=version))
                    item['source']=str(target); pathmap[str(old)]=str(target)
                records.append(dict(path=str(index),before=r,after=updated))
            candidate=relocate(before,pathmap)
            return dict(kind='delivery-version',createdAt=now(),ledger=str(s.ledger),beforeSha256=digest(before),afterSha256=digest(candidate),pathmap=pathmap,entries=entries,records=records)

    def plan_package_suffix(self):
        """Read existing receipts/ledger and bytes only; never inspect AEP, sign or verify."""
        s=self.s
        with file_guard(s.ledger.with_suffix('.offline-license.lock')), workbook_guard(s.ledger):
            if any(s.store.transaction.iterdir()): raise ValueError('已有恢复资料，先完成原事务。')
            before=s.ledger.read_bytes();book=Ledger(before);entries=[];records=[];pathmap={};seen=set()
            for path in sorted(s.store.records.glob('*.json')):
                r=load(path)
                if 'vin' not in r: continue
                n=r['ledgerRow'];row=book.auth[n];old=plain(Path(r['codeFile']));raw=code_bytes(old)
                if n in seen or r['state']!='committed' or row.get('A')!=r['licenseId'] or row.get('D')!=r['enhancementId'] or row.get('K')!=str(path):
                    raise ValueError('台账与回执关联不一致。')
                seen.add(n)
                if path!=s.store.record(identity(r['author'],r['enhancementId'],r['vin'])): raise ValueError('回执身份索引不一致。')
                if code_key(row['N'].encode('ascii'))!=code_key(raw): raise ValueError('台账与交付字节不一致。')
                if r.get('retireFile') or r.get('targetFile',str(old))!=str(old): raise ValueError('回执存在未完成路径操作。')
                version=version_label(r.get('deliveryVersion'))
                profile=next((k for k,v in PROFILES.items() if v[1]==r['enhancementId']),None)
                if profile is None: raise ValueError('历史包型未知，不能猜测。')
                target=s.store.code(profile,r['vin'],r['alias'],version)
                if old.parent!=target.parent: raise ValueError('交付源不在原包型目录。')
                s.store.check_owner(target,path.stem,load)
                updated=dict(r,codeFile=str(target))
                if 'targetFile' in r: updated['targetFile']=str(target)
                records.append(dict(path=str(path),before=r,after=updated))
                entries.append(dict(source=str(old),target=str(target),sha256=digest(raw),row=n,version=version,profile=profile))
                pathmap[str(old)]=str(target)
            if seen!={n for n,r in book.auth.items() if n>=7 and r.get('N')}: raise ValueError('正式授权存在未关联交付，停止。')
            actual={str(p) for folder in ('完整增强','SR增强','音乐增强') for p in (s.store.root/folder).glob('*.txt')}
            held=[dict(source=p,sha256=digest(code_bytes(p)),reason='当前回执未引用；单项保留，禁止擅自移动或删除') for p in sorted(actual-{e['source'] for e in entries})]
            index=s.store.records/'待关联.json'
            if index.exists():
                r=load(index);updated=json.loads(json.dumps(r))
                for item in updated['items']:
                    old=plain(Path(item['source']));raw=code_bytes(old)
                    if digest(raw)!=item['sha256']: raise ValueError('待关联字节摘要变化。')
                    version=version_label(item.get('deliveryVersion'))
                    try:
                        # Parsing the existing frame for its product is not signature verification.
                        payload=s.backend.decode(raw.decode('ascii'))
                        profile=next(k for k,v in PROFILES.items() if v[1]==payload['enhancementId'])
                        target=old.with_name(filename('',payload['vin'],version,FOLDERS[profile]))
                    except (ValueError,KeyError,StopIteration,UnicodeError):
                        item['renameBlocked']='旧码包型不能安全关联，保留原位'; continue
                    item['source']=str(target)
                    entries.append(dict(source=str(old),target=str(target),sha256=digest(raw),row=None,version=version,profile=profile))
                    pathmap[str(old)]=str(target)
                records.append(dict(path=str(index),before=r,after=updated))
            # Known collisions stop only that entry before the durable transaction starts.
            counts={}
            for e in entries: counts[e['target'].casefold()]=counts.get(e['target'].casefold(),0)+1
            blocked=[]
            for e in entries:
                if counts[e['target'].casefold()]>1 or (e['source']!=e['target'] and Path(e['target']).exists()):
                    blocked.append(dict(e,reason='目标已存在或同名碰撞；保留原件，仅暂停本项'))
            for e in blocked:
                pathmap.pop(e['source'],None)
                for record in records:
                    if record['before'].get('codeFile')==e['source']: record['after']=record['before']
                    for item in record['after'].get('items',[]):
                        if item.get('source')==e['target']:
                            item['source']=e['source'];item['renameBlocked']=e['reason']
            entries=[e for e in entries if not any(b['source']==e['source'] for b in blocked)]
            candidate=relocate(before,pathmap)
            return dict(kind='delivery-package',blockedEntries=blocked,heldFiles=held,createdAt=now(),ledger=str(s.ledger),beforeSha256=digest(before),afterSha256=digest(candidate),pathmap=pathmap,entries=entries,records=records)

    def apply(self, plan):
        s=self.s; recovery=s.store.transaction; active=recovery/'active.json'
        plan_sha=digest(json.dumps(plan,ensure_ascii=False,sort_keys=True).encode())
        with self.guards():
            if plan['ledger']!=str(s.ledger): raise ValueError('计划台账路径不同。')
            resuming=active.exists()
            if resuming:
                if load(active)!={'kind':plan['kind'],'planSha256':plan_sha}: raise ValueError('不同活动事务，停止。')
                if load(recovery/'version-plan.json')!=plan: raise ValueError('恢复计划不同。')
            elif any(recovery.iterdir()): raise ValueError('已有恢复资料，停止。')
            current=s.ledger.read_bytes()
            if digest(current) not in (plan['beforeSha256'],plan['afterSha256']): raise ValueError('正式台账已变化，停止。')
            targets=set()
            for e in plan['entries']:
                old,target=plain(Path(e['source'])),plain(Path(e['target']))
                key=str(target).casefold()
                if key in targets: raise ValueError('目标文件名冲突。')
                targets.add(key)
                if old==target:
                    if digest(code_bytes(old))!=e['sha256']: raise ValueError('码文件已变化。')
                    continue
                if target.exists() and (not resuming or old.exists()): raise ValueError('目标已存在；未覆盖。')
                source=old if old.exists() else target
                if not source.exists() or (not resuming and not old.exists()) or digest(code_bytes(source))!=e['sha256']: raise ValueError('原码摘要变化或缺失。')
            for r in plan['records']:
                if load(Path(r['path'])) not in (r['before'],r['after']): raise ValueError('受限回执已变化。')
            if not resuming:
                atomic(recovery/'ledger-before.xlsx',current)
                save(recovery/'version-plan.json',plan)
                save(active,dict(kind=plan['kind'],planSha256=plan_sha))
            before=(recovery/'ledger-before.xlsx').read_bytes()
            if digest(before)!=plan['beforeSha256']: raise ValueError('前像摘要不符。')
            candidate=relocate(before,plan['pathmap'])
            if digest(candidate)!=plan['afterSha256']: raise ValueError('后像摘要不符。')
            for e in plan['entries']:
                old,target=Path(e['source']),Path(e['target'])
                if old!=target and old.exists(): publish(old,target)
                if digest(code_bytes(target))!=e['sha256']: raise ValueError('改名后摘要不符。')
            atomic(recovery/'ledger-next.xlsx',candidate)
            if digest(s.ledger.read_bytes()) not in (plan['beforeSha256'],plan['afterSha256']): raise ValueError('提交前台账变化。')
            commit_workbook(recovery/'ledger-next.xlsx',s.ledger)
            if s.ledger.read_bytes()!=candidate: raise ValueError('台账提交核对失败。')
            for r in plan['records']: save(Path(r['path']),r['after'])
            for e in plan['entries']:
                if digest(code_bytes(e['target']))!=e['sha256']: raise ValueError('最终摘要不符。')
                if e['source']!=e['target'] and Path(e['source']).exists(): raise ValueError('旧正式文件名仍存在。')
            for r in plan['records']:
                if load(Path(r['path']))!=r['after']: raise ValueError('回执提交核对失败。')
            save(s.store.records/('文件名包型迁移.json' if plan['kind']=='delivery-package' else '文件名版本迁移.json'),dict(plan=plan,planSha256=plan_sha,completedAt=now(),verified=True))
            for name in ('ledger-next.xlsx','ledger-before.xlsx','version-plan.json'): (recovery/name).unlink(missing_ok=True)
            active.unlink()
            return dict(deliveries=sum(e['row'] is not None for e in plan['entries']),pending=sum(e['row'] is None for e in plan['entries']),oldVersion=sum(e['version']=='1.2.1' for e in plan['entries']))

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--package-suffix',action='store_true',help='只规划/迁移包型后缀，不调用 issue 或 verify')
    parser.add_argument('--apply-plan-sha256')
    args=parser.parse_args(); s=Service(); migration=VersionMigration(s)
    saved=s.store.transaction/'version-plan.json'
    audit=s.store.records/('文件名包型迁移.json' if args.package_suffix else '文件名版本迁移.json')
    location=s.store.records/('文件名包型迁移计划.json' if args.package_suffix else '文件名版本迁移计划.json')
    if audit.exists() and not saved.exists(): raise ValueError('本次迁移已完成，不能套用历史分类到未来交付。')
    if saved.exists(): plan=load(saved)
    elif args.apply_plan_sha256: plan=load(location)
    elif args.package_suffix: plan=migration.plan_package_suffix()
    else: raise ValueError('系统版本迁移已结束；本轮只支持 --package-suffix，沿用既有版本分类。')
    expected=digest(json.dumps(plan,ensure_ascii=False,sort_keys=True).encode())
    if not args.apply_plan_sha256:
        save(location,plan); print(json.dumps(dict(planSha256=expected,files=len(plan['entries']))))
    else:
        if args.apply_plan_sha256!=expected: raise ValueError('计划 SHA 不同。')
        print(json.dumps(migration.apply(plan)))
