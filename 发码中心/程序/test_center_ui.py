import json
from pathlib import Path
import tempfile
import time
import tkinter as tk
import unittest
from unittest.mock import patch

from alias_maintenance import AliasMaintenance
from app import Ledger, Service, configured_products, load
from center_events import Events
from product_ui import ToolWindow
from test_delivery_version import Backend, VIN


class CenterTests(unittest.TestCase):
    def setUp(self):
        temp=tempfile.TemporaryDirectory();self.addCleanup(temp.cleanup)
        self.root=Path(temp.name);(self.root/'.work').mkdir()
        self.ledger=self.root/'book.xlsx'
        self.ledger.write_bytes((Path(__file__).parent.parent/'台账空白模板.xlsx').read_bytes())
        with patch('app.restrict',lambda path:path.mkdir(parents=True,exist_ok=True)):
            self.service=Service(self.root,self.ledger,Backend(),self.root/'codes')
        self.products=configured_products()
        self.service.catalog=lambda profiles,**kwargs:{key:dict(profile=key,label=key,author='example',
            enhancementId=self.products[key]['enhancementId'],aep='unused',buildId='example',signable=True) for key in profiles}
        self.maintenance=AliasMaintenance(self.service)
        self.setting=patch('app.alias_required',return_value=True).start()
        self.addCleanup(patch.stopall)

    def issue_sample(self,profile='music',alias=''):
        self.setting.return_value=False
        preview=self.service.preview(VIN,[profile],alias=alias,version='1.2.1')
        result=self.service.execute(preview,vehicle_confirmed=True)[0]
        self.setting.return_value=True
        return result

    def test_first_issue_checks_name_model_and_settings(self):
        preview=self.service.preview(VIN,['music'],alias='   ',version='1.2.1')
        with self.assertRaisesRegex(ValueError,'使用人'):self.service.execute(preview,vehicle_confirmed=True)
        preview=self.service.preview(VIN,['music'],alias='小林',version='1.2.1')
        with self.assertRaisesRegex(ValueError,'车型'):self.service.execute(preview)
        self.setting.return_value=False
        with self.assertRaisesRegex(ValueError,'设置'):self.service.execute(preview,vehicle_confirmed=True)
        self.assertEqual(self.service.backend.issues,0)
        with self.assertRaisesRegex(ValueError,'车型'):self.service.preview(VIN,['music'],version='1.2.1',vehicle='ep41')

    def test_conflicting_vehicle_never_issues(self):
        self.issue_sample()
        profile=next(key for key,product in self.products.items() if product['softwareId']=='neta-s-hunter-fresh-desktop')
        preview=self.service.preview(VIN,[profile],alias='小林',version='1.0.0',vehicle='ep41')
        self.assertEqual(preview['vehicleStatus'],'blocked')
        with self.assertRaisesRegex(ValueError,'历史授权'):self.service.execute(preview,vehicle_confirmed=True)
        self.assertEqual(self.service.backend.issues,1)
        self.assertEqual(self.service.preview(VIN,['music'],version='1.3.1')['vehicleStatus'],'matched')
        catalog=self.service.catalog
        self.service.catalog=lambda profiles,**kwargs:{key:dict(item,author='other') for key,item in catalog(profiles).items()}
        self.assertEqual(self.service.preview(VIN,[profile],version='1.0.0')['vehicleStatus'],'blocked')
        other=self.service.preview(VIN,['music'],version='1.2.1',alias='小林')
        with self.assertRaisesRegex(ValueError,'另一作者'):self.service.execute(other,vehicle_confirmed=True)
        self.assertEqual(self.service.backend.issues,1)

    def mixed_history(self):
        wrong=self.issue_sample('full','小林')
        with patch('app.vehicle_check',return_value=('unknown','历史样例')):
            preview=self.service.preview(VIN,['s-shootingbrake-desktop'],alias='小林',version='1.0.0')
            kept=self.service.execute(preview,vehicle_confirmed=True)[0]
        return wrong,kept

    def test_exclude_and_restore_only_wrong_vehicle(self):
        wrong,kept=self.mixed_history()
        protected=[Path(wrong['file']),Path(kept['file']),Path(kept['receipt']),self.ledger]
        before=[path.read_bytes() for path in protected]
        lookup=self.service.lookup_vin(VIN)
        rows={row['vehicle']:row for row in lookup['records']}
        with self.assertRaisesRegex(ValueError,'其他车型'):
            self.service.correct_vehicle(VIN,'ep41',rows['ep41']['scope'],lookup['snapshot'])
        scope=rows['ep32']['scope']
        with self.assertRaises(ValueError):self.service.correct_vehicle('DIFFVIN0000000001','ep41',scope,lookup['snapshot'])
        fresh=self.service.correct_vehicle(VIN,'ep41',scope,lookup['snapshot'])
        self.assertEqual([row['vehicle'] for row in fresh['records'] if row['corrected']],['ep32'])
        archived=self.service.store.root/'台账已移除'/('台账已移除_'+protected[0].name)
        self.assertFalse(protected[0].exists())
        self.assertEqual(archived.read_bytes(),before[0])
        receipt=load(wrong['receipt'])
        self.assertEqual(receipt['codeFile'],str(archived))
        self.assertEqual(receipt['targetFile'],str(archived))
        self.assertEqual(receipt['wrongVehicle']['originalFile'],str(protected[0]))
        self.assertEqual(len(self.maintenance.records(VIN)),1)
        with self.assertRaisesRegex(ValueError,'变化'):
            self.service.correct_vehicle(VIN,'ep41',scope,lookup['snapshot'],restore=True)
        preview=self.service.preview(VIN,['s-hunter-fresh-sr-r1'],alias='小林',version='1.0.0')
        self.assertEqual(preview['vehicleStatus'],'matched')
        self.assertEqual(preview['authorization']['s-hunter-fresh-sr-r1']['action'],'new')
        self.assertEqual(self.service.preview(VIN,['full'],version='1.2.1')['vehicleStatus'],'blocked')
        self.service.correct_vehicle(VIN,'ep41',scope,fresh['snapshot'],restore=True)
        self.assertFalse(archived.exists())
        self.assertEqual(load(wrong['receipt'])['codeFile'],str(protected[0]))
        self.assertEqual(len(self.maintenance.records(VIN)),2)
        with self.assertRaisesRegex(ValueError,'变化'):self.service.execute(preview,vehicle_confirmed=True)
        self.assertEqual(self.service.preview(VIN,['s-hunter-fresh-sr-r1'],version='1.0.0')['vehicleStatus'],'blocked')
        self.assertEqual(before,[path.read_bytes() for path in protected])
        self.assertEqual(self.service.backend.issues,2)

    def test_archive_refuses_both_destination_collisions(self):
        wrong=self.issue_sample('full','小林');source=Path(wrong['file']);raw=source.read_bytes()
        receipt=Path(wrong['receipt']);before=receipt.read_bytes()
        archive=self.service.store.root/'台账已移除'/('台账已移除_'+source.name)
        archive.parent.mkdir();archive.write_bytes(raw)
        lookup=self.service.lookup_vin(VIN);scope=lookup['records'][0]['scope']
        with self.assertRaisesRegex(ValueError,'已存在'):
            self.service.correct_vehicle(VIN,'ep41',scope,lookup['snapshot'])
        self.assertEqual(receipt.read_bytes(),before);self.assertEqual(source.read_bytes(),raw)
        archive.unlink();lookup=self.service.lookup_vin(VIN)
        self.service.correct_vehicle(VIN,'ep41',scope,lookup['snapshot'])
        source.write_bytes(raw);lookup=self.service.lookup_vin(VIN)
        with self.assertRaisesRegex(ValueError,'已存在'):
            self.service.correct_vehicle(VIN,'ep41',scope,lookup['snapshot'],restore=True)
        self.assertTrue(load(receipt)['wrongVehicle']);self.assertEqual(archive.read_bytes(),raw)
        self.assertEqual(source.read_bytes(),raw);self.assertFalse(list(self.service.store.transaction.iterdir()))

    def test_archive_existing_marker_and_resume_after_move(self):
        wrong=self.issue_sample('full','小林');source=Path(wrong['file']);raw=source.read_bytes()
        receipt=Path(wrong['receipt']);previous=load(receipt)
        marker=dict(original='ep32',actual='ep41',action='exclude',ledgerRow=previous['ledgerRow'],at='旧记录')
        previous.update(wrongVehicle=marker,vehicleChanges=[marker])
        receipt.write_text(json.dumps(previous),encoding='utf8')
        lookup=self.service.lookup_vin(VIN);scope=lookup['records'][0]['scope']
        from app import save
        def interrupt(path,value):
            if path==receipt:raise OSError('interrupted')
            save(path,value)
        with patch('vehicle_archive.save',side_effect=interrupt):
            with self.assertRaises(OSError):
                self.service.correct_vehicle(VIN,'ep41',scope,lookup['snapshot'],archive_only=True)
        self.assertFalse(source.exists())
        self.assertTrue((self.service.store.transaction/'vehicle.json').is_file())
        with self.assertRaisesRegex(ValueError,'VIN'):self.service.resume_vehicle('DIFFVIN0000000001')
        fresh=self.service.resume_vehicle(VIN)
        self.assertTrue(fresh['records'][0]['archived'])
        self.assertEqual(load(receipt)['vehicleChanges'][0],marker)
        self.assertFalse(list(self.service.store.transaction.iterdir()))
        self.service.correct_vehicle(VIN,'ep41',scope,fresh['snapshot'],restore=True)
        self.assertEqual(source.read_bytes(),raw);self.assertEqual(self.service.backend.issues,1)

    def test_restore_never_publishes_changed_archive(self):
        wrong=self.issue_sample('full','小林');source=Path(wrong['file'])
        lookup=self.service.lookup_vin(VIN);scope=lookup['records'][0]['scope']
        self.service.correct_vehicle(VIN,'ep41',scope,lookup['snapshot'])
        archive=Path(load(wrong['receipt'])['codeFile'])
        archive.write_bytes(archive.read_bytes()+b' ')
        fresh=self.service.lookup_vin(VIN)
        self.assertFalse(fresh['records'][0]['archived'])
        with self.assertRaisesRegex(ValueError,'归档文件'):
            self.service.correct_vehicle(VIN,'ep41',scope,fresh['snapshot'],restore=True)
        self.assertFalse(source.exists());self.assertTrue(archive.exists())
        self.assertFalse(list(self.service.store.transaction.iterdir()))

    def test_interrupted_move_can_resume_in_history_dialog(self):
        self.issue_sample('full','小林')
        window=tk.Tk();self.addCleanup(window.destroy)
        view=ToolWindow(window,self.service);view.activity=Events(self.root/'ui.log')
        view.choose_vehicle('ep41');view.vin.set(VIN)
        view.correct_button.invoke();self.assertIsNone(view.history_dialog)
        view.lookup_vin();self.wait_for_view(window,view)
        self.assertEqual(view.correct_button.winfo_manager(),'grid')
        view.correct_button.invoke();self.wait_for_view(window,view)
        dialog=view.history_dialog
        with patch('history_dialog.messagebox.askyesno',return_value=True),patch('vehicle_archive.os.rename',side_effect=PermissionError()):
            dialog.apply.invoke();self.wait_for_view(window,view)
        self.assertTrue(self.service.store.vehicle_journal.exists())
        self.assertIn('恢复资料',dialog.notice.get())
        with patch('history_dialog.messagebox.askyesno',return_value=False):dialog.refresh.invoke()
        self.assertTrue(self.service.store.vehicle_journal.exists())
        with patch('history_dialog.messagebox.askyesno',return_value=True):
            dialog.refresh.invoke();self.wait_for_view(window,view)
        self.assertFalse(self.service.store.vehicle_journal.exists())
        self.assertEqual(dialog.action,'restore');self.assertIn('台账已移除',dialog.detail.get())
        self.assertIn('1 份原码已归档',view.output.get('1.0','end'))
        dialog.close()

    def test_batch_allows_two_distinct_hunter_ids_but_never_mixes_models(self):
        profiles=['s-hunter-fresh-r1','s-hunter-fresh-sr-r1']
        with self.assertRaisesRegex(ValueError,'车型'):
            self.service.preview(VIN,profiles+['full'],alias='小林',version='1.0.0')
        self.assertEqual(self.service.backend.issues,0)
        preview=self.service.preview(VIN,profiles,alias='小林',version='1.0.0',vehicle='ep41')
        results=self.service.execute(preview,vehicle_confirmed=True)
        for field in ('enhancementId','licenseId','code','file'):
            self.assertEqual(len({result[field] for result in results}),2)
        rows=self.service.lookup_vin(VIN)['records']
        self.assertEqual({row['product'] for row in rows},set(profiles))
        self.assertEqual({row['package'] for row in self.maintenance.records()},
                         {self.products[key]['label'] for key in profiles})
        retry=self.service.preview(VIN,profiles,alias='小林',version='1.0.0',vehicle='ep41')
        self.assertEqual([retry['authorization'][key]['action'] for key in profiles],['reuse','reuse'])
        self.assertEqual(self.service.backend.issues,2)

    def test_distinct_ids_same_vehicle_are_allowed_after_other_model_is_cleared(self):
        _,kept=self.mixed_history();lookup=self.service.lookup_vin(VIN)
        wrong=next(row for row in lookup['records'] if row['vehicle']=='ep32')
        self.service.correct_vehicle(VIN,'ep41',wrong['scope'],lookup['snapshot'])
        original=Path(kept['file']).read_bytes()
        same=self.service.preview(VIN,['s-hunter-fresh-r1'],alias='小林',version='1.0.0')
        self.assertEqual(same['authorization']['s-hunter-fresh-r1']['action'],'reuse')
        with self.assertRaisesRegex(ValueError,'共用同一增强 ID'):
            self.service.preview(VIN,['s-hunter-fresh-r1','s-shootingbrake-desktop'],version='1.0.0')
        plan=self.service.preview(VIN,['s-hunter-fresh-sr-r1'],alias='小林',version='1.0.0')
        self.assertEqual(plan['vehicleStatus'],'matched')
        self.assertEqual(plan['authorization']['s-hunter-fresh-sr-r1']['action'],'new')
        result=self.service.execute(plan,vehicle_confirmed=True)[0]
        self.assertNotEqual(result['licenseId'],kept['licenseId'])
        self.assertEqual(original,Path(kept['file']).read_bytes())
        retry=self.service.preview(VIN,['s-hunter-fresh-sr-r1'],alias='小林',version='1.0.0')
        self.assertEqual(retry['authorization']['s-hunter-fresh-sr-r1']['action'],'reuse')
        self.assertEqual(self.service.execute(retry)[0]['licenseId'],result['licenseId'])
        self.assertEqual(self.service.backend.issues,3)
        current=self.service.lookup_vin(VIN)
        active=[row for row in current['records'] if not row['corrected']]
        self.assertEqual({row['vehicle'] for row in active},{'ep41'})
        self.assertEqual(len({row['enhancementId'] for row in active}),2)
        with self.assertRaisesRegex(ValueError,'先恢复'):
            self.service.correct_vehicle(VIN,'ep32',active[0]['scope'],current['snapshot'])
        row=next(row for row in self.maintenance.records() if row['row']==active[0]['ledgerRows'][0])
        self.assertEqual(Path(self.maintenance.preview(row,'改名')['source']),Path(kept['file']))

    def test_corrected_vehicle_keeps_issuance_admission_separate(self):
        self.mixed_history();lookup=self.service.lookup_vin(VIN)
        scope=next(row['scope'] for row in lookup['records'] if row['vehicle']=='ep32')
        self.service.correct_vehicle(VIN,'ep41',scope,lookup['snapshot'])
        catalog=self.service.catalog
        self.service.catalog=lambda profiles,**kwargs:{key:dict(item,signable=False) for key,item in catalog(profiles).items()}
        result=self.service.preview(VIN,['s-hunter-fresh-sr-r1'],version='1.0.0')
        self.assertEqual(result['vehicleStatus'],'matched')
        with self.assertRaisesRegex(ValueError,'准入'):self.service.execute(result,vehicle_confirmed=True)
        self.assertEqual(self.service.backend.issues,2)

    def wait_for_view(self,window,view):
        deadline=time.monotonic()+8
        while view.busy and time.monotonic()<deadline:
            window.update();time.sleep(.01)
        window.update();self.assertFalse(view.busy)

    def test_lookup_without_model_distinguishes_same_tail_and_empty_result(self):
        self.issue_sample('music','小林')
        window=tk.Tk();window.withdraw();self.addCleanup(window.destroy)
        view=ToolWindow(window,self.service);view.activity=Events(self.root/'ui.log')
        for vin,expected in [(VIN,'查到 1 条记录'),('A'+VIN[1:],'未查到授权记录')]:
            view.vin.set(vin);view.vin_lookup_button.invoke();self.wait_for_view(window,view)
            self.assertIn(expected,view.output.get('1.0','1.end'))
            self.assertIn(expected,view.status.get())
        self.assertNotIn('音乐增强',view.output.get('1.0','end'))
        events=[json.loads(line) for line in view.activity.path.read_text('utf8').splitlines()]
        self.assertEqual([event['result'] for event in events if event['event']=='vin_lookup'],['found','empty'])

    def test_in_app_correction_and_result_position(self):
        self.mixed_history()
        window=tk.Tk();self.addCleanup(window.destroy)
        view=ToolWindow(window,self.service);view.activity=Events(self.root/'ui.log')
        view.choose_vehicle('ep41');view.vin.set(VIN)
        self.assertEqual(view.vin_lookup_button.winfo_manager(),'grid')
        self.assertEqual(view.correct_button.winfo_manager(),'')
        self.assertEqual(view.history_button.winfo_manager(),'')
        view.open_history('vehicle');self.assertIn('请先查询',view.status.get())
        view.lookup_vin();self.wait_for_view(window,view)
        self.assertEqual(view.correct_button.winfo_manager(),'grid')
        self.assertEqual(view.history_button.winfo_manager(),'grid')
        self.assertEqual(view.auth_button.winfo_manager(),'')
        self.assertTrue(any(event['event']=='button_visibility' for event in
            (json.loads(line) for line in view.activity.path.read_text('utf8').splitlines())))
        self.assertIn('清除错发包',view.authorization_hint.get())
        view.correct_button.invoke();self.wait_for_view(window,view)
        dialog=view.history_dialog;self.assertEqual(dialog.action,'exclude')
        with patch('history_dialog.messagebox.askyesno',return_value=False):dialog.apply.invoke()
        self.assertEqual(dialog.action,'exclude')
        with patch('history_dialog.messagebox.askyesno',return_value=True):dialog.apply.invoke()
        self.wait_for_view(window,view);self.assertIn('已移出',view.output.get('1.0','end'))
        self.assertEqual(dialog.action,'restore')
        kept=next(key for key,(record,_,_) in dialog.rows.items() if record['vehicle']=='ep41')
        dialog.table.selection_set(kept);window.update()
        self.assertEqual(str(dialog.apply['state']),'disabled')
        self.assertEqual(dialog.apply['text'],'同车型 · 保留')
        self.assertIn('不同 ID 可分别发码',dialog.detail.get());dialog.close()
        self.assertNotIn('清除错发包',view.authorization_hint.get())
        view.show('内容\n'*30);window.update();view.output.yview_moveto(1);window.update()
        view.show('新的结果\n'*30);window.update();self.assertEqual(view.output.yview()[0],0)
        self.assertIn('还有内容',view.expand_button.cget('text'))
        view.open_history('links');self.wait_for_view(window,view)
        self.assertIn('没有可显示',view.history_dialog.detail.get());view.history_dialog.close()

    def test_issue_preview_confirmation_and_result_actions(self):
        window=tk.Tk();self.addCleanup(window.destroy)
        view=ToolWindow(window,self.service);view.activity=Events(self.root/'issue-ui.log')
        profile='s-hunter-fresh-sr-r1'
        view.vehicle='ep41';view.vin.set(VIN);view.alias.set('临时测试')
        view.product.set(profile);view.version.set('1.0.0');view.build.set('ui-fixture')
        item=dict(product=profile,profile=profile,buildId='ui-fixture',label='临时测试包',
            enhancementId='test.enhancement',author='test-author',activationMode='vin',available=True,
            signable=True,testOnly=False,features=[],version='1.0.0',aep=str(self.root/'fixture.aep'))
        view.builds={'ui-fixture':item}
        view.authorization_cache=dict(records=[],warnings=[],pending=dict(unresolved=0,matched=0))
        view.authorization_vin=VIN
        view.sync_buttons();window.update()
        self.assertEqual(view.delivery_button.winfo_manager(),'grid')
        self.assertEqual(view.auth_button.winfo_manager(),'grid')
        self.assertEqual(view.open_button.winfo_manager(),'')
        self.assertEqual(view.confirm_button.winfo_manager(),'')
        preview=dict(vin=VIN,alias='临时测试',note='',version='1.0.0',vehicleLabel='猎装',vehicleReason='暂无历史记录',
            vehicleStatus='unknown',needsAlias=False,required=True,recovering=False,
            items=[dict(profile=profile,label='临时测试包',enhancementId='test.enhancement',author='test-author',testOnly=False)],
            authorization={profile:dict(action='new',reason='尚未发码')},outputs={profile:'临时测试码'},
            vinLookup=dict(records=[],warnings=[],pending=dict(unresolved=0,matched=0)))
        with patch.object(self.service,'preview',return_value=preview):
            view.auth_button.invoke();self.wait_for_view(window,view)
        self.assertEqual(view.confirm_button.winfo_manager(),'grid')
        self.assertEqual(str(view.confirm_button['state']),'normal')
        self.assertEqual(view.open_button.winfo_manager(),'')
        authorization_file=self.root/'临时授权.txt';authorization_file.write_text('临时',encoding='utf8')
        result=dict(label='临时测试包',ledgerStatus='临时完成',file=str(authorization_file),code='临时码')
        with patch('product_ui.messagebox.askyesno',return_value=True),patch.object(self.service,'execute',return_value=[result]):
            view.confirm_button.invoke();self.wait_for_view(window,view)
        self.assertEqual(view.confirm_button.winfo_manager(),'')
        self.assertEqual(view.auth_button.winfo_manager(),'')
        self.assertEqual(view.copy_button.winfo_manager(),'grid')
        self.assertEqual(view.open_authorization_button.winfo_manager(),'grid')
        self.assertEqual(str(view.copy_button['state']),'normal')
        self.assertEqual(str(view.open_authorization_button['state']),'normal')
        view.copy_button.invoke()
        self.assertIn('临时码',window.clipboard_get())

    def test_delivery_preview_then_open_directory(self):
        window=tk.Tk();self.addCleanup(window.destroy)
        view=ToolWindow(window,self.service);view.activity=Events(self.root/'delivery-ui.log')
        profile='s-hunter-fresh-sr-r1'
        view.product.set(profile);view.version.set('1.0.0');view.build.set('ui-fixture')
        item=dict(product=profile,profile=profile,buildId='ui-fixture',label='临时软件包',activationMode='vin',
            available=True,signable=True,testOnly=False,features=[],version='1.0.0',aep=str(self.root/'fixture.aep'))
        view.builds={'ui-fixture':item};view.sync_buttons();window.update()
        self.assertEqual(view.delivery_button.winfo_manager(),'grid')
        self.assertEqual(view.open_button.winfo_manager(),'')
        with patch('product_ui.Catalog') as catalog,patch('product_ui.describe',return_value='取包核对完成'):
            catalog.return_value.delivery_preview.return_value=item
            view.delivery_button.invoke();self.wait_for_view(window,view)
            self.assertEqual(view.open_button.winfo_manager(),'grid')
            self.assertEqual(str(view.open_button['state']),'normal')
            catalog.return_value.validate_preview.return_value=item
            with patch('product_ui.os.startfile') as open_folder:
                view.open_button.invoke();self.wait_for_view(window,view)
                open_folder.assert_called_once_with(str(Path(item['aep']).parent))

    def test_high_dpi_compact_window(self):
        window=tk.Tk();self.addCleanup(window.destroy);window.tk.call('tk','scaling',2.0)
        view=ToolWindow(window,None);view.activity=Events(self.root/'ui.log')
        self.assertAlmostEqual(float(window.tk.call('tk','scaling')),1.8,delta=.03)
        for size in ('600x400','1000x790'):
            window.geometry(size);window.update();view.choose_vehicle('ep41');window.update()
            for button in view.action_buttons+view.lookup_actions:
                self.assertTrue(button.winfo_ismapped())
                self.assertLessEqual(button.winfo_rootx()+button.winfo_width(),window.winfo_rootx()+window.winfo_width())
                self.assertGreaterEqual(button.winfo_width(),button.winfo_reqwidth())

    def test_edit_one_preserves_sibling_and_bytes(self):
        result=self.issue_sample();other=self.issue_sample('full','小陈')
        row=self.maintenance.records(VIN)[0];source=Path(result['file']);raw=source.read_bytes()
        other_receipt=Path(other['receipt']).read_bytes()
        before=Ledger(self.ledger.read_bytes()).auth
        plan=self.maintenance.preview(row,' 小/林 ')
        self.assertTrue(source.exists());self.assertEqual(before,Ledger(self.ledger.read_bytes()).auth)
        self.maintenance.apply(plan)
        target=Path(plan['target']);self.assertTrue(target.name.startswith('小_林_'))
        self.assertFalse(source.exists());self.assertEqual(target.read_bytes(),raw)
        after=Ledger(self.ledger.read_bytes()).auth
        before[row['row']]['B']='小/林';self.assertEqual(before,after)
        self.assertEqual(other_receipt,Path(other['receipt']).read_bytes())
        receipt=load(result['receipt']);self.assertEqual(receipt['codeFile'],str(target))
        self.assertEqual(receipt['targetFile'],str(target));self.assertEqual(receipt['alias'],'小/林')
        self.assertEqual(receipt['deliveryVersion'],'1.2.1')
        self.maintenance.apply(self.maintenance.preview(self.maintenance.records()[0],'小林'))
        self.assertEqual(len(load(result['receipt'])['aliasChanges']),2)
        self.assertEqual(self.service.backend.issues,2)

    def test_collision_and_excel_block_rename(self):
        result=self.issue_sample();row=self.maintenance.records()[0]
        plan=self.maintenance.preview(row,'姓名');before=self.ledger.read_bytes()
        collision=Path(plan['target']);collision.write_bytes(b'occupied')
        with self.assertRaises(ValueError):self.maintenance.apply(plan)
        self.assertTrue(Path(result['file']).exists());self.assertEqual(collision.read_bytes(),b'occupied')
        (self.root/'~$book.xlsx').touch()
        with self.assertRaisesRegex(ValueError,'Excel'):self.maintenance.preview(row,'其他')
        self.assertEqual(self.ledger.read_bytes(),before)

    def test_interrupted_rename_can_resume(self):
        result=self.issue_sample();row=self.maintenance.records()[0]
        plan=self.maintenance.preview(row,'小林');raw=Path(result['file']).read_bytes()
        with patch('alias_maintenance.commit_workbook',side_effect=OSError('interrupted')):
            with self.assertRaises(OSError):self.maintenance.apply(plan)
        self.assertTrue(self.maintenance.journal.exists())
        self.maintenance.resume()
        self.assertEqual(Path(plan['target']).read_bytes(),raw)
        self.assertEqual(self.maintenance.records()[0]['alias'],'小林')
        self.assertEqual(list(self.service.store.transaction.iterdir()),[])
        self.assertEqual(self.service.backend.issues,1)

    def test_empty_original_can_resume_after_switch_enabled(self):
        with patch('app.commit_workbook',side_effect=OSError('interrupted')):
            with self.assertRaises(OSError):self.issue_sample()
        self.setting.return_value=True
        preview=self.service.preview(VIN,['music'],version='1.2.1')
        self.assertTrue(preview['recovering']);self.assertFalse(preview['needsAlias'])
        self.service.execute(preview);self.assertEqual(self.service.backend.issues,1)

    def test_settings_roundtrip_and_log_export(self):
        import settings
        path=self.root/'设置.json';path.write_text(json.dumps(dict(schemaVersion=1,custom='kept')),encoding='utf8')
        with patch('settings.CENTER',self.root):
            self.assertTrue(settings.alias_required());settings.set_alias_required(False)
            self.assertFalse(settings.alias_required());self.assertEqual(load(path)['custom'],'kept')
        events=Events(self.root/'activity.log');events.record('form_reset','failed',error=ValueError(VIN))
        events.record('authorization','new',package=dict(product='sr',buildId='sample',vin=VIN,code='secret-code',alias='小林'))
        events.export(self.root/'export.log');text=(self.root/'export.log').read_text('utf8')
        self.assertNotIn(VIN,text);self.assertIn('form_reset',text)
        self.assertNotIn('secret-code',text);self.assertNotIn('小林',text)
        event=json.loads(text.splitlines()[1]);self.assertEqual((event['product'],event['build'],event['result']),('sr','sample','new'))

    def test_window_vehicle_switch_and_clear(self):
        window=tk.Tk();window.withdraw();self.addCleanup(window.destroy)
        view=ToolWindow(window,None);view.activity=Events(self.root/'ui.log')
        self.assertEqual(view.software.get(),'');self.assertEqual(view.build.get(),'')
        view.choose_vehicle('ep41');self.assertEqual(view.version.get(),'1.0.0')
        if len(view.product_box.keys)>1:
            self.assertFalse(view.product.get() or view.build.get())
        view.product.set('s-hunter-fresh-r1');view.select_product()
        self.assertTrue(view.build.get());view.vin.set(VIN);view.alias.set('小林');view.note.set('备注')
        view.choose_vehicle('ep32');self.assertEqual(view.alias.get(),'小林');self.assertEqual(view.version.get(),'')
        view.vin.set('DIFFVIN0000000001');self.assertFalse(view.vehicle or view.alias.get() or view.note.get())
        view.choose_vehicle('ep41');view.clear_form()
        self.assertFalse(view.vin.get() or view.product.get() or view.build.get() or view.vehicle)
        self.assertEqual(str(view.confirm_button['state']),'disabled')
        self.assertEqual(view.correct_button.winfo_manager(),'')
        self.assertEqual(view.clear_footer_button.winfo_manager(),'')

    def test_compact_controls_and_progress(self):
        window=tk.Tk();self.addCleanup(window.destroy)
        view=ToolWindow(window,None);window.geometry('620x470');window.update()
        self.assertEqual(view.choice_columns,1)
        self.assertGreater(view.software_box.winfo_width(),400)
        self.assertFalse(view.progress.winfo_ismapped())
        view.set_busy(True);window.update();self.assertTrue(view.progress.winfo_ismapped())
        view.set_busy(False);window.geometry('1100x800');window.update()
        self.assertFalse(view.progress.winfo_ismapped());self.assertEqual(view.choice_columns,2)
