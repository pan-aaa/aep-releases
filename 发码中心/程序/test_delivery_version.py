import sys, unittest, tempfile, json, inspect
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
from storage import filename
from app import Service, Ledger, digest
from unittest.mock import patch

VIN='TESTVIN0000000001'
class Backend:
    def normalize(self, vin): return vin
    def decode(self, code): return json.loads(code)
    def verify(self, aep, vin, path): return self.decode(path.read_text('ascii'))
    def issue(self, item, vin, path, license_id, issued_at):
        self.issues += 1
        path.write_text(json.dumps(dict(vin=vin,licenseId=license_id,issuedAt=issued_at,enhancementId=item['enhancementId'],authorKeyFingerprint=item['author'])),encoding='ascii')
    issues=0
class NamingTests(unittest.TestCase):
    def test_explicit_version_and_alias(self):
        self.assertIn('version', inspect.signature(filename).parameters, '文件名尚不支持明确系统版本')
        self.assertEqual(filename('使用人', VIN, '1.2.1','音乐增强'), '使用人_TESTVIN0000000001_1.2.1_音乐增强.txt')
        self.assertEqual(filename('', VIN, '1.3.1','完整增强'), 'TESTVIN0000000001_1.3.1_完整增强.txt')
        for version in ('', '../x', '1/2/1', '1.2.1.txt'):
            with self.assertRaises(ValueError): filename('', VIN, version,'SR增强')
    def test_reuse_and_recover_keep_bytes_identity_and_activation(self):
        self.assertIn('version', inspect.signature(Service.preview).parameters, '预览尚不支持明确系统版本')
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp); (root/'.work').mkdir(exist_ok=True); ledger=root/'book.xlsx'
            ledger.write_bytes((Path(__file__).parent.parent/'台账空白模板.xlsx').read_bytes())
            backend=Backend()
            with patch('app.restrict', lambda p:p.mkdir(parents=True,exist_ok=True)):
                service=Service(root,ledger,backend,root/'codes')
            item=dict(profile='music',label='音乐增强',enhancementId='com.hozonauto.multiwindow.music-enhancement',author='author',aep='unused',buildId='fixed',sha256='fixed')
            service.catalog=lambda profiles=None, **selection: {'music':item}
            item['signable']=True
            first=service.preview(VIN,['music'],alias='原姓名',version='1.2.1')
            self.assertIn('1.2.1', first['outputs']['music'])
            result=service.execute(first,vehicle_confirmed=True)[0]; old=Path(result['file']); raw=old.read_bytes()
            rows=Ledger(ledger.read_bytes()).auth
            second=service.preview(VIN,['music'],alias='新名字',version='1.3.1')
            with patch('app.commit_workbook',side_effect=OSError('interrupted')):
                with self.assertRaises(OSError): service.execute(second)
            wrong=service.preview(VIN,['music'],alias='新名字',version='1.2.1')
            with self.assertRaises(ValueError): service.execute(wrong)
            # A durable file was published before the interrupted ledger commit.
            # Re-preview binds that preserved recovery state instead of accepting an old snapshot.
            with self.assertRaisesRegex(ValueError,'预览'): service.execute(second)
            second=service.preview(VIN,['music'],alias='新名字',version='1.3.1')
            result=service.execute(second)[0]
            self.assertEqual(Path(result['file']).read_bytes(),raw)
            self.assertFalse(old.exists()); self.assertEqual(backend.issues,1)
            after=Ledger(ledger.read_bytes()).auth
            n=next(n for n,r in rows.items() if r.get('A')==result['licenseId'])
            for col in 'ADEFGHIJLMN': self.assertEqual(after[n].get(col), rows[n].get(col))
            self.assertEqual(list(service.store.transaction.iterdir()),[])
class MigrationTests(unittest.TestCase):
    def test_migration_conflict_and_interrupted_resume(self):
        import importlib.util
        self.assertIsNotNone(importlib.util.find_spec('version_migration'), '缺少受锁保护的历史文件迁移')
        from version_migration import VersionMigration
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp); (root/'.work').mkdir(exist_ok=True); ledger=root/'book.xlsx'
            ledger.write_bytes((Path(__file__).parent.parent/'台账空白模板.xlsx').read_bytes())
            backend=Backend()
            with patch('app.restrict', lambda p:p.mkdir(parents=True,exist_ok=True)):
                service=Service(root,ledger,backend,root/'codes')
            item=dict(profile='music',label='音乐增强',enhancementId='com.hozonauto.multiwindow.music-enhancement',author='author',aep='unused',buildId='fixed',sha256='fixed')
            service.catalog=lambda profiles=None, **selection: {'music':item}
            item['signable']=True
            result=service.execute(service.preview(VIN,['music'],alias='原姓名',version='1.3.1'),vehicle_confirmed=True)[0]
            old=Path(result['file']); raw=old.read_bytes()
            receipt=json.loads(Path(result['receipt']).read_text('utf8')); row=receipt['ledgerRow']
            migration=VersionMigration(service)
            plan=migration.plan({row:'1.2.1'}, '1.3.1')
            target=Path(plan['entries'][0]['target'])
            target.write_bytes(b'conflict')
            with self.assertRaises(ValueError): migration.apply(plan)
            self.assertTrue(old.exists()); target.unlink()
            with patch('version_migration.commit_workbook',side_effect=OSError('interrupted')):
                with self.assertRaises(OSError): migration.apply(plan)
            migration.apply(plan)
            self.assertFalse(old.exists()); self.assertEqual(target.read_bytes(),raw)
            self.assertEqual(json.loads(Path(result['receipt']).read_text('utf8'))['deliveryVersion'],'1.2.1')
            self.assertEqual(list(service.store.transaction.iterdir()),[])
class ProductTests(unittest.TestCase):
    def test_package_suffix(self):
        self.assertIn('package_label', inspect.signature(filename).parameters)
        self.assertEqual(filename('使用人',VIN,'1.2.1','音乐增强'),'使用人_TESTVIN0000000001_1.2.1_音乐增强.txt')
        self.assertEqual(filename('',VIN,'1.3.1','SR增强'),'TESTVIN0000000001_1.3.1_SR增强.txt')
        with self.assertRaises(ValueError): filename('',VIN,'1.3.1','../x')
    def test_unreleased_product_blocks_before_catalog_or_signing(self):
        self.assertTrue(hasattr(Service,'product_options'))
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp); (root/'.work').mkdir(exist_ok=True); ledger=root/'book.xlsx';ledger.write_bytes((Path(__file__).parent.parent/'台账空白模板.xlsx').read_bytes())
            with patch('app.restrict',lambda p:p.mkdir(parents=True,exist_ok=True)):
                service=Service(root,ledger,Backend(),root/'codes')
            option=next(p for p in service.product_options() if p['software']=='状态栏')
            self.assertFalse(option['signable']); self.assertFalse(option['stableIdentity'])
            self.assertEqual(option['activationMode'],'none')
            before=ledger.read_bytes()
            with patch.object(service,'catalog',side_effect=AssertionError('不应触及制品/授权核验')):
                with self.assertRaisesRegex(ValueError,'未发行'):
                    service.preview(VIN,[option['key']],version='1.3.1')
                with self.assertRaises(ValueError): service.execute(dict(items=[dict(profile=option['key'])]))
            self.assertEqual(ledger.read_bytes(),before)
            self.assertEqual(list(service.store.records.iterdir()),[])
    def test_suffix_plan_never_uses_crypto_and_keeps_original_audit(self):
        from version_migration import VersionMigration
        self.assertTrue(hasattr(VersionMigration,'plan_package_suffix'))
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp); (root/'.work').mkdir(exist_ok=True); ledger=root/'book.xlsx';ledger.write_bytes((Path(__file__).parent.parent/'台账空白模板.xlsx').read_bytes())
            with patch('app.restrict',lambda p:p.mkdir(parents=True,exist_ok=True)):
                service=Service(root,ledger,Backend(),root/'codes')
            item=dict(profile='music',label='音乐增强',enhancementId='com.hozonauto.multiwindow.music-enhancement',author='author',aep='unused',buildId='fixed',sha256='fixed')
            service.catalog=lambda profiles=None, **selection:{'music':item}
            item['signable']=True
            with patch('app.alias_required',return_value=False):
                result=service.execute(service.preview(VIN,['music'],version='1.2.1'),vehicle_confirmed=True)[0]
            receiptpath=Path(result['receipt']);r=json.loads(receiptpath.read_text('utf8'));old=Path(result['file']);raw=old.read_bytes()
            legacy=old.with_name('TESTVIN0000000001_1.2.1.txt');old.rename(legacy);r['codeFile']=r['targetFile']=str(legacy);receiptpath.write_text(json.dumps(r),encoding='utf8')
            audit=service.store.records/'文件名版本迁移.json';audit.write_text('{"frozen":true}',encoding='utf8');frozen=audit.read_bytes()
            with patch.object(service.backend,'verify',side_effect=AssertionError('不能验码')),patch.object(service.backend,'issue',side_effect=AssertionError('不能签发')):
                migration=VersionMigration(service);plan=migration.plan_package_suffix()
                target=Path(plan['entries'][0]['target']);self.assertTrue(target.name.endswith('_1.2.1_音乐增强.txt'))
                with patch('version_migration.commit_workbook',side_effect=OSError('interrupted')):
                    with self.assertRaises(OSError):migration.apply(plan)
                migration.apply(plan)
            self.assertEqual(target.read_bytes(),raw);self.assertFalse(legacy.exists())
            self.assertEqual(audit.read_bytes(),frozen)
            self.assertEqual(json.loads(receiptpath.read_text('utf8'))['codeFile'],str(target))
            self.assertEqual(list(service.store.transaction.iterdir()),[])
    def test_pending_suffix_keeps_unassociated_without_verification(self):
        from version_migration import VersionMigration
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp);(root/'.work').mkdir(exist_ok=True);ledger=root/'book.xlsx';ledger.write_bytes((Path(__file__).parent.parent/'台账空白模板.xlsx').read_bytes())
            with patch('app.restrict',lambda p:p.mkdir(parents=True,exist_ok=True)):
                service=Service(root,ledger,Backend(),root/'codes')
            old=root/'TESTVIN0000000001_1.3.1.txt'
            raw=json.dumps(dict(vin=VIN,enhancementId='com.hozonauto.multiwindow')).encode('ascii');old.write_bytes(raw)
            index=service.store.records/'待关联.json'
            index.write_text(json.dumps(dict(items=[dict(source=str(old),sha256=digest(raw),deliveryVersion='1.3.1',verified=True)])),encoding='utf8')
            before=ledger.read_bytes()
            with patch.object(service.backend,'verify',side_effect=AssertionError('不能验码')),patch.object(service.backend,'issue',side_effect=AssertionError('不能签发')):
                migration=VersionMigration(service);plan=migration.plan_package_suffix()
                target=Path(plan['entries'][0]['target']);self.assertEqual(target.name,'TESTVIN0000000001_1.3.1_完整增强.txt')
                target.write_bytes(b'other')
                with self.assertRaises(ValueError):migration.apply(plan)
                self.assertEqual(old.read_bytes(),raw);target.unlink()
                migration.apply(plan)
            self.assertEqual(target.read_bytes(),raw);self.assertFalse(old.exists())
            self.assertEqual(ledger.read_bytes(),before)
            self.assertEqual(json.loads(index.read_text('utf8'))['items'][0]['source'],str(target))
    def test_extra_unreferenced_file_does_not_block_known_pending(self):
        from version_migration import VersionMigration
        from app import save
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp);(root/'.work').mkdir(exist_ok=True);ledger=root/'book.xlsx';ledger.write_bytes((Path(__file__).parent.parent/'台账空白模板.xlsx').read_bytes())
            with patch('app.restrict',lambda p:p.mkdir(parents=True,exist_ok=True)):
                service=Service(root,ledger,Backend(),root/'codes')
            extra=service.store.root/'音乐增强/unreferenced.txt';extra.parent.mkdir();extra.write_bytes(b'leave-alone')
            old=root/'pending.txt';raw=json.dumps(dict(vin=VIN,enhancementId='com.hozonauto.multiwindow')).encode('ascii');old.write_bytes(raw)
            save(service.store.records/'待关联.json',dict(items=[dict(source=str(old),sha256=digest(raw),deliveryVersion='1.3.1')]))
            plan=VersionMigration(service).plan_package_suffix()
            self.assertEqual(len(plan['entries']),1)
            self.assertEqual(len(plan.get('heldFiles',[])),1)
            self.assertEqual(plan['heldFiles'][0]['source'],str(extra))
            self.assertEqual(extra.read_bytes(),b'leave-alone')
class LockTests(unittest.TestCase):
    def test_collect_and_ledger_locks_exclude_and_release_after_errors(self):
        import subprocess
        from app import file_guard,save
        from version_migration import VersionMigration
        self.assertTrue(hasattr(VersionMigration,'guards'),'迁移尚未接通 collect 原锁')
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp);(root/'.work').mkdir();ledger=root/'book.xlsx';ledger.write_bytes((Path(__file__).parent.parent/'台账空白模板.xlsx').read_bytes())
            with patch('app.restrict',lambda p:p.mkdir(parents=True,exist_ok=True)):
                service=Service(root,ledger,Backend(),root/'codes')
            migration=VersionMigration(service)
            p_lock=root/'.work/aep-build.lock'; ledger_lock=ledger.with_suffix('.offline-license.lock')
            # Exercise the real OS lock in another process; this is the same byte collect uses.
            child="import sys,ast,os,contextlib;from pathlib import Path;p=Path(sys.argv[3]);node=next(n for n in ast.parse(p.read_text('utf8')).body if isinstance(n,ast.FunctionDef) and n.name=='build_lock');ns=dict(Path=Path,os=os,contextlib=contextlib);exec(compile(ast.fix_missing_locations(ast.Module(body=[node],type_ignores=[])),str(p),'exec'),ns);g=ns['build_lock'](Path(sys.argv[2]).parent);g.__enter__();print('held',flush=True);sys.stdin.readline();g.__exit__(None,None,None)"
            proc=subprocess.Popen([sys.executable,'-c',child,str(Path(__file__).parent),str(p_lock),str(Path(__file__).resolve().parents[2]/'HozonMultiWindow-app-enhance/.tools/app-enhance/scripts/build_aep.py')],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True)
            try:
                self.assertEqual(proc.stdout.readline().strip(),'held')
                with self.assertRaises(ValueError):
                    with migration.guards():pass
            finally:proc.communicate(chr(10),timeout=10)
            with self.assertRaisesRegex(RuntimeError,'injected'):
                with migration.guards():
                    for lock in (p_lock,ledger_lock):
                        result=subprocess.run([sys.executable,'-c',"""import sys;sys.path.insert(0,sys.argv[1]);from app import file_guard;from pathlib import Path;
try:
 with file_guard(Path(sys.argv[2])):pass
except ValueError:sys.exit(7)""",str(Path(__file__).parent),str(lock)],capture_output=True)
                        self.assertEqual(result.returncode,7)
                    raise RuntimeError('injected')
            with file_guard(p_lock),file_guard(ledger_lock):pass
class CollisionTests(unittest.TestCase):
    def test_one_existing_target_holds_only_that_pending_entry(self):
        from app import save
        from version_migration import VersionMigration
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp);(root/'.work').mkdir();ledger=root/'book.xlsx';ledger.write_bytes((Path(__file__).parent.parent/'台账空白模板.xlsx').read_bytes())
            with patch('app.restrict',lambda p:p.mkdir(parents=True,exist_ok=True)):
                service=Service(root,ledger,Backend(),root/'codes')
            items=[]
            for number,eid in enumerate(('com.hozonauto.multiwindow','com.hozonauto.multiwindow.sr-sample')):
                source=root/('pending'+str(number)+'.txt');raw=json.dumps(dict(vin=VIN,enhancementId=eid)).encode('ascii');source.write_bytes(raw)
                items.append(dict(source=str(source),sha256=digest(raw),deliveryVersion='1.3.1'))
            save(service.store.records/'待关联.json',dict(items=items))
            collision=root/'TESTVIN0000000001_1.3.1_完整增强.txt';collision.write_bytes(b'existing')
            migration=VersionMigration(service);plan=migration.plan_package_suffix()
            self.assertEqual(len(plan['entries']),1)
            self.assertEqual(plan['entries'][0]['profile'],'sr')
            self.assertEqual(len(plan.get('blockedEntries',[])),1)
            migration.apply(plan)
            self.assertEqual(collision.read_bytes(),b'existing')
            self.assertTrue(Path(items[0]['source']).exists())
            self.assertFalse(Path(items[1]['source']).exists())
if __name__=='__main__': unittest.main()
