"""Isolation fixtures: no real ledger, VIN, author key or activation operation."""
import copy
import hashlib
import importlib.util
import json
from pathlib import Path
import struct
import tempfile
import unittest


class CatalogTests(unittest.TestCase):
    def setUp(self):
        self.assertIsNotNone(importlib.util.find_spec('product_catalog'), '缺少按真实底包选择制品的服务')
        from product_catalog import Catalog, SelectionState
        self.Catalog, self.State = Catalog, SelectionState
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.cfg = {
            'schemaVersion': 1, 'revision': 'test-1',
            'software': {'desktop': {'label': '桌面', 'root': '.', 'hostPackage': 'example.desktop',
                'sources': [{'path': 'CURRENT.json', 'kind': 'accepted'}, {'path': 'PHYSICAL.json', 'kind': 'limited'}],
                'systems': [{'version': '1.2.1', 'target': 'base-old', 'stockApkSha256': '1'*64},
                            {'version': '1.3.1', 'target': 'base-new', 'stockApkSha256': '2'*64}]}},
            'features': {'common': {'label': '公共基线', 'requires': [], 'conflicts': []},
                         'music': {'label': '音乐', 'requires': ['common'], 'conflicts': []},
                         'sr': {'label': '色带', 'requires': ['common'], 'conflicts': []}},
            'products': {'music': {'softwareId': 'desktop', 'label': '音乐增强', 'profile': 'music-enhancement',
                'enhancementId': 'example.music', 'activationMode': 'vin', 'stableIdentity': True,
                'features': ['common', 'music'], 'revision': 1, 'deliveryLabel': '音乐增强',
                'collection': '不含采集', 'scopeNote': '固定组合'}}}
        self.write('products.json', self.cfg)
        old = self.release('old', 'base-old', '1'*64)
        new = self.release('new', 'base-new', '2'*64)
        self.write('CURRENT.json', {'schemaVersion': 1, 'successfulBuilds': [old, new]})
        self.write('PHYSICAL.json', {'schemaVersion': 1, 'physicalClassifications': []})

    def write(self, name, value):
        (self.root/name).write_text(json.dumps(value, ensure_ascii=False), encoding='utf-8')

    def release(self, build, target, stock, mode='vin'):
        header = {'releaseId': build, 'package': 'example.desktop', 'enhancementId': 'example.music',
                  'activationMode': mode, 'author': {'publicKey': 'cHVibGlj'},
                  'compatibility': {'stockApkSha256': stock, 'stockPackageVersionName': 'original-1'}}
        raw = json.dumps(header).encode()
        aep = self.root/(build+'.aep')
        aep.write_bytes(struct.pack('>4sBBBBIIQII', b'AEP2', 2, 1, 1, 1, len(raw), 384, 1, 1048576, 1)+raw+b'payload')
        report = {'releaseId': build, 'enhancementId': 'example.music', 'activationMode': mode,
                  'authorKeyFingerprint': hashlib.sha256(b'public').hexdigest(),
                  'headerSha256': hashlib.sha256(raw).hexdigest(), 'sha256': hashlib.sha256(aep.read_bytes()).hexdigest()}
        self.write(build+'.aep.json', report)
        self.write(build+'.json', {'id': build, 'target': target, 'vehicleTested': False})
        arts=[]
        for name in (build+'.aep', build+'.aep.json', build+'.json'):
            p=self.root/name
            arts.append({'path': str(p), 'size': p.stat().st_size, 'sha256': hashlib.sha256(p.read_bytes()).hexdigest()})
        return {'buildId': build, 'profile': 'music-enhancement', 'enhancementId': 'example.music',
                'baseTarget': {'target': target, 'stockApkSha256': stock}, 'accepted': True,
                'successfulAt': '2026-11-29T10:00:00+08:00', 'artifacts': arts}

    def catalog(self):
        return self.Catalog(self.root/'products.json', self.root)

    def test_system_selects_exact_baseline_no_fallback(self):
        c=self.catalog()
        self.assertEqual(c.resolve('music', '1.2.1')['buildId'], 'old')
        self.assertEqual(c.resolve('music', '1.3.1')['buildId'], 'new')
        with self.assertRaises(ValueError): c.resolve('music', '9.9.9')

    def test_metadata_identity_mismatch_blocks_even_same_label(self):
        self.cfg['products']['music']['enhancementId']='another.identity'
        self.write('products.json', self.cfg)
        with self.assertRaises(ValueError): self.catalog().resolve('music', '1.2.1')

    def test_limited_and_experimental_never_signable(self):
        limited=self.release('limited', 'base-old', '1'*64)
        limited.pop('accepted')
        limited.update(status='offline-full-verification-incomplete', localOfflineVerified=False, testOnly=True)
        self.write('PHYSICAL.json', {'schemaVersion':1, 'physicalClassifications':[limited]})
        c=self.catalog()
        records=c.records('music', '1.2.1', include_other=True)
        item=next(r for r in records if r['buildId']=='limited')
        self.assertFalse(item['signable'])
        with self.assertRaises(ValueError): c.resolve('music', '1.2.1', 'limited', signing=True)
        self.cfg['products']['music']['stableIdentity']=False
        self.write('products.json', self.cfg)
        with self.assertRaises(ValueError): self.catalog().resolve('music', '1.2.1', signing=True)

    def test_explicit_test_only_vin_build_is_issuable_without_formal_acceptance(self):
        current=json.loads((self.root/'CURRENT.json').read_text())
        current['successfulBuilds'][0].update(accepted=False,testOnly=True)
        self.write('CURRENT.json',current)
        item=self.catalog().resolve('music','1.2.1','old',signing=True)
        self.assertTrue(item['signable'])
        self.assertTrue(item['testOnly'])
        self.assertFalse(item['accepted'])
        self.assertEqual(item['signingMode'],'test')
        self.assertIn('测试',item['status'])

    def test_unaccepted_build_without_explicit_test_only_marker_stays_blocked(self):
        current=json.loads((self.root/'CURRENT.json').read_text())
        current['successfulBuilds'][0]['accepted']=False
        current['successfulBuilds'][0].pop('testOnly',None)
        self.write('CURRENT.json',current)
        item=next(r for r in self.catalog().records('music','1.2.1') if r['buildId']=='old')
        self.assertFalse(item['signable'])
        with self.assertRaisesRegex(ValueError,'未正式VIN发行'):
            self.catalog().resolve('music','1.2.1','old',signing=True)

    def test_test_only_flag_does_not_override_unstable_identity(self):
        current=json.loads((self.root/'CURRENT.json').read_text())
        current['successfulBuilds'][0].update(accepted=False,testOnly=True)
        self.write('CURRENT.json',current)
        self.cfg['products']['music']['stableIdentity']=False
        self.write('products.json',self.cfg)
        item=next(r for r in self.catalog().records('music','1.2.1') if r['buildId']=='old')
        self.assertFalse(item['signable'])
        self.assertIn('仍未正式验收',item['status'])
        self.assertNotIn('可签发',item['status'])

    def test_missing_combination_and_dependency_conflict(self):
        c=self.catalog()
        self.assertEqual(c.match_features('desktop','1.2.1',['common','music','sr']), [])
        self.cfg['products']['music']['features']=['music']
        self.write('products.json',self.cfg)
        with self.assertRaisesRegex(ValueError,'依赖'): self.catalog()
        self.cfg['products']['music']['features']=['common','music','sr']
        self.cfg['features']['music']['conflicts']=['sr']
        self.write('products.json',self.cfg)
        with self.assertRaisesRegex(ValueError,'互斥'): self.catalog()

    def test_config_only_new_software_and_product(self):
        self.cfg['software']['second']=copy.deepcopy(self.cfg['software']['desktop'])
        self.cfg['software']['second']['label']='第二软件'
        self.cfg['products']['second-music']=copy.deepcopy(self.cfg['products']['music'])
        self.cfg['products']['second-music']['softwareId']='second'
        self.cfg['products']['second-music']['deliveryLabel']='第二音乐'
        self.write('products.json',self.cfg)
        c=self.catalog()
        self.assertEqual(c.resolve('second-music','1.2.1')['buildId'],'old')
        self.assertIn('second', c.software)

    def test_preview_binds_config_and_artifact_bytes(self):
        c=self.catalog()
        preview=c.delivery_preview('music','1.2.1')
        self.cfg['revision']='test-2';self.write('products.json',self.cfg)
        with self.assertRaisesRegex(ValueError,'预览'): self.catalog().validate_preview(preview)
        c=self.catalog(); preview=c.delivery_preview('music','1.2.1')
        p=self.root/'old.aep';data=p.read_bytes();p.write_bytes(data[:-1]+b'X')
        with self.assertRaises(ValueError): self.catalog().validate_preview(preview)

    def test_header_baseline_mismatch_not_accepted_by_filename(self):
        self.cfg['software']['desktop']['systems'][0]['stockApkSha256']='3'*64
        self.write('products.json',self.cfg)
        with self.assertRaises(ValueError): self.catalog().resolve('music','1.2.1')

    def test_selection_invalidates_lower_choices_and_late_result(self):
        s=self.State(); s.choose('software','desktop');s.choose('version','1.2.1');s.choose('product','music')
        generation=s.generation
        self.assertTrue(s.accept(generation,{'buildId':'old'}))
        s.choose('version','1.3.1')
        self.assertIsNone(s.preview);self.assertEqual(s.values.get('product'),'')
        self.assertFalse(s.accept(generation,{'buildId':'old'}))

    def test_history_current_by_received_time_not_build_name(self):
        b=self.release('zzz-older','base-old','1'*64); b['successfulAt']='2026-11-28T10:00:00+08:00'
        data=json.loads((self.root/'CURRENT.json').read_text());data['successfulBuilds'].append(b)
        self.write('CURRENT.json',data)
        rows=self.catalog().records('music','1.2.1')
        self.assertEqual([(r['buildId'],r['window']) for r in rows],[('old','当前'),('zzz-older','上一个')])
        self.assertNotIn('全量通过',rows[0]['status'])

    def test_new_build_common_collection_requires_release_declaration(self):
        c=self.catalog()
        self.assertEqual(c.resolve('music','1.2.1')['collection'],'不含采集')
        release=json.loads((self.root/'old.json').read_text())
        release['capabilities']={'collection':{'included':True,'defaultEnabled':False}}
        self.write('old.json',release)
        data=json.loads((self.root/'CURRENT.json').read_text())
        row=data['successfulBuilds'][0]
        for a in row['artifacts']:
            if a['path'].endswith('old.json'):
                a['size']=(self.root/'old.json').stat().st_size
                a['sha256']=hashlib.sha256((self.root/'old.json').read_bytes()).hexdigest()
        self.write('CURRENT.json',data)
        item=self.catalog().resolve('music','1.2.1')
        self.assertIn('已含公共采集',item['collection'])
        self.assertIn('默认关闭',item['collection'])

    def test_equal_receive_time_demands_explicit_build(self):
        b=self.release('ambiguous','base-old','1'*64)
        data=json.loads((self.root/'CURRENT.json').read_text());data['successfulBuilds'].append(b)
        self.write('CURRENT.json',data)
        with self.assertRaisesRegex(ValueError,'明确选择'): self.catalog().resolve('music','1.2.1')

    def test_duplicate_keys_and_path_escape_rejected(self):
        (self.root/'products.json').write_text('{"schemaVersion":1,"schemaVersion":1}')
        with self.assertRaises(ValueError): self.catalog()
        self.cfg['software']['desktop']['sources'][0]['path']='../outside.json'
        self.write('products.json',self.cfg)
        with self.assertRaises(ValueError): self.catalog().records('music','1.2.1')

    def test_authorization_requires_explicit_system_and_exact_build(self):
        from app import Service
        self.assertIn('builds', __import__('inspect').signature(Service.preview).parameters,
                      '授权预览尚未绑定系统和明确构建')

    def test_native_window_cascades_and_keeps_planned_version_unsigned(self):
        self.assertIsNotNone(importlib.util.find_spec('product_ui'), '尚无级联取包窗口')
        from product_ui import ToolWindow
        import tkinter as tk
        root=tk.Tk();root.withdraw()
        self.addCleanup(root.destroy)
        view=ToolWindow(root, None, self.catalog())
        view.software.set('desktop');view.select_software()
        view.version.set('1.2.1');view.select_version()
        view.product.set('music');view.select_product()
        self.assertIn('old', view.builds)
        view.state.accept(view.state.generation,{'some':'old-preview'})
        view.version.set('1.3.1');view.select_version()
        self.assertIsNone(view.state.preview)
        self.assertIn('new',view.builds)
        view.alias.set('改名也使预览失效')
        self.assertIsNone(view.state.preview)

    def test_delivery_name_configuration_keeps_original_id(self):
        from storage import filename
        self.assertIn('allowed_labels', __import__('inspect').signature(filename).parameters,
                      '命名仍由写死包型决定')
        self.assertEqual(filename('', 'TESTVIN0000000001','1.2.1','新产品',allowed_labels={'新产品'}),
                         'TESTVIN0000000001_1.2.1_新产品.txt')

    def test_storage_folder_cannot_escape_when_display_name_is_valid(self):
        self.cfg['products']['music']['storageFolder']='../elsewhere'
        self.write('products.json',self.cfg)
        with self.assertRaisesRegex(ValueError,'目录'):self.catalog()

    def test_ledger_asset_uses_only_selected_canonical_path_after_relocation(self):
        from ledger_xml import Ledger
        import inspect
        self.assertIn('canonical',inspect.signature(Ledger.asset_path).parameters,
                      '台账附件尚未支持精确已选制品路径')
        selected=self.root/'out/1.2.1/full/same.aep'
        other=self.root/'out/1.3.1/full/same.aep'
        selected.parent.mkdir(parents=True);other.parent.mkdir(parents=True)
        selected.write_bytes(b'selected');other.write_bytes(b'other-system')
        # A still-existing historic hyperlink must not override the selected build.
        book=Ledger.__new__(Ledger);book.sheets={'附件摘要':'xl/worksheets/asset.xml'}
        book.parts={'xl/worksheets/asset.xml':b'<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><hyperlinks><hyperlink ref="D7" r:id="old"/></hyperlinks></worksheet>',
            'xl/worksheets/_rels/asset.xml.rels':('<Relationships><Relationship Id="old" Target="'+other.as_uri()+'"/></Relationships>').encode()}
        book.rows=lambda _: {7:{'D':'same.aep'}}
        self.assertEqual(book.asset_path(7,self.root,'full',canonical=selected),selected)
        self.assertEqual(selected.read_bytes(),b'selected')
        with self.assertRaises(ValueError):book.asset_path(7,self.root,'full',canonical=self.root.parent/'same.aep')
        with self.assertRaises(ValueError):book.asset_path(7,self.root,'full',canonical=selected.with_name('renamed.aep'))
        selected.unlink()
        with self.assertRaises(ValueError):book.asset_path(7,self.root,'full',canonical=selected)

    def test_installed_smoke_window_needs_no_authorization_service(self):
        from product_ui import ToolWindow
        import tkinter as tk
        root=tk.Tk();root.withdraw();self.addCleanup(root.destroy)
        try: view=ToolWindow(root,None)
        except AttributeError: self.fail('只读取包窗口不应依赖授权服务才能启动')
        self.assertEqual(str(view.auth_button['state']),'disabled')

    def test_small_window_keeps_actions_visible_and_page_scrolls(self):
        from product_ui import ToolWindow
        import tkinter as tk
        root=tk.Tk();self.addCleanup(root.destroy)
        view=ToolWindow(root,None,self.catalog())
        root.tk.call('tk','scaling',2.0)
        for size in ('700x480','600x400','940x760'):
            root.geometry(size);root.update()
            for button in view.action_buttons:
                self.assertTrue(button.winfo_ismapped())
                self.assertLessEqual(button.winfo_rooty()+button.winfo_height(),
                                     root.winfo_rooty()+root.winfo_height(), '小窗口按钮被挤出可见区域')
                self.assertLessEqual(button.winfo_rootx()+button.winfo_width(),root.winfo_rootx()+root.winfo_width())
        root.geometry('700x480');root.update()
        self.assertTrue(hasattr(view,'page_canvas'),'缺少整页滚动区域')
        self.assertLess(view.page_canvas.yview()[1],1.0,'内容超出窗口却不能滚动')

    def test_request_is_readable_and_filters_other_software(self):
        from product_ui import ToolWindow
        import tkinter as tk
        root=tk.Tk();root.withdraw();self.addCleanup(root.destroy)
        view=ToolWindow(root,None,self.catalog())
        view.features['music'].set(True);view.request()
        shown=view.output.get('1.0','end')
        self.assertIn('音乐',shown)
        self.assertNotIn('softwareId',shown)
        self.assertNotIn('matchingProducts',shown)

    def test_summary_hides_machine_details_until_requested(self):
        from product_catalog import describe
        c=self.catalog();item=c.resolve('music','1.2.1')
        summary=describe(item,c)
        self.assertNotIn('example.music',summary)
        self.assertNotIn('1'*64,summary)
        self.assertIn('example.music',describe(item,c,technical=True))

    def test_optional_queries_have_separate_collapsed_section(self):
        from product_ui import ToolWindow
        import tkinter as tk
        root=tk.Tk();self.addCleanup(root.destroy)
        view=ToolWindow(root,None,self.catalog());root.update()
        self.assertTrue(hasattr(view,'auxiliary'),'辅助查询尚未独立分组')
        self.assertFalse(view.auxiliary_body.winfo_ismapped(),'辅助查询应默认收起')
        self.assertNotEqual(view.product_box.master.master,view.auxiliary_body)
        self.assertEqual(view.history_toggle.master,view.auxiliary_body)
        self.assertEqual(view.feature_frame.master,view.auxiliary_body)
        view.show_auxiliary.set(True);view.toggle_auxiliary();root.update()
        self.assertTrue(view.auxiliary_body.winfo_ismapped())
        self.assertGreater(view.auxiliary.winfo_y(),view.output.master.winfo_y())
        self.assertLessEqual(view.confirm_button.winfo_rooty()+view.confirm_button.winfo_height(),
                             root.winfo_rooty()+root.winfo_height())

    def test_vin_lookup_entry_is_separate_and_blocked_preview_cannot_confirm(self):
        from product_ui import ToolWindow
        import tkinter as tk
        from types import SimpleNamespace
        root=tk.Tk();self.addCleanup(root.destroy)
        service=SimpleNamespace(pending_text=lambda:'历史资料',store=SimpleNamespace(records=self.root))
        view=ToolWindow(root,service,self.catalog())
        self.assertTrue(hasattr(view,'vin_lookup_button'),'缺少VIN包型查询按钮')
        self.assertEqual(view.pending_frame.master,view.auxiliary_body)
        view.auth={'authorization':{'music':{'action':'blocked'}}}
        view.state.preview=view.auth;view.sync_buttons()
        self.assertEqual(str(view.confirm_button['state']),'disabled')

    def test_lookup_technical_toggle_actually_controls_visible_fields(self):
        from product_ui import ToolWindow
        import tkinter as tk
        root=tk.Tk();root.withdraw();self.addCleanup(root.destroy)
        view=ToolWindow(root,None,self.catalog())
        view.lookup_result=dict(vehicle='VIN尾号 000001',records=[dict(label='音乐',state='registered',
            issueStatus='已签发',activationStatus='待确认',enhancementId='example.music',author='public-author',
            ledgerRows=[7],fileCount=1,deliveryVersion='1.3.1')],warnings=[],pending={'unresolved':1,'matched':1})
        view.render()
        self.assertNotIn('example.music',view.output.get('1.0','end'))
        self.assertIn('当前选择：桌面 / 车机系统 1.2.1',view.output.get('1.0','end'))
        self.assertIn('最近交付版本：1.3.1',view.output.get('1.0','end'))
        view.technical.set(True);view.render()
        self.assertIn('example.music',view.output.get('1.0','end'))
        view.technical.set(False);view.render()
        self.assertNotIn('台账行',view.output.get('1.0','end'))

    def test_lookup_drives_selected_product_buttons_and_does_not_grant_full(self):
        from product_ui import ToolWindow
        import tkinter as tk
        from types import SimpleNamespace
        root=tk.Tk();root.withdraw();self.addCleanup(root.destroy)
        service=SimpleNamespace(pending_text=lambda:'历史资料',store=SimpleNamespace(records=self.root))
        view=ToolWindow(root,service,self.catalog());view.vin.set('TESTVIN0000000001')
        item=view.builds[view.build.get()]
        result=dict(vehicle='VIN尾号 000001',records=[dict(label='音乐',enhancementId=item['enhancementId'],author=item['author'],
            state='registered',activationStatus='待确认',issueStatus='已签发',ledgerRows=[7],fileCount=1)],
            warnings=[],pending={'unresolved':0,'matched':0})
        root.after_cancel(view.after_id)
        view.events.put((view.state.generation,'lookup',result));view.poll()
        self.assertIn('原授权',str(view.auth_button['text']))
        self.assertNotIn('签发',str(view.confirm_button['text']))
        self.assertEqual(str(view.confirm_button['state']),'disabled')
        self.assertIn('已授权',view.authorization_hint.get())
        self.assertIn('1.2.1',view.authorization_hint.get())
        view.version.set('1.3.1');view.select_version()
        self.assertIn('原授权',str(view.auth_button['text']))
        self.assertIn('1.3.1',view.authorization_hint.get())
        view.alias.set('新使用人')
        self.assertIn('原授权',str(view.auth_button['text']))
        self.assertEqual(str(view.confirm_button['state']),'disabled')
        item=view.builds[view.build.get()]
        # Another independent enhancement identity is not covered by the existing one.
        item['enhancementId']='independent.full';view.sync_buttons()
        self.assertIn('首次授权',str(view.auth_button['text']))
        self.assertIn('未登记',view.authorization_hint.get())
        # The masked suffix may be identical; it must never bind the query.
        view.vin.set('DIFFVIN0000000001')
        self.assertNotIn('首次授权',str(view.auth_button['text']))
        self.assertEqual(view.authorization_hint.get(),'')

    def test_authorization_folder_follows_last_success_and_survives_selection_changes(self):
        from product_ui import ToolWindow
        from unittest.mock import patch
        import tkinter as tk
        root=tk.Tk();root.withdraw();self.addCleanup(root.destroy)
        view=ToolWindow(root,None,self.catalog())
        self.assertEqual(str(view.open_authorization_button['state']),'disabled')
        files=[self.root/'first/result.txt',self.root/'latest/result.txt']
        for file in files:
            file.parent.mkdir();file.write_text('synthetic-result')
            root.after_cancel(view.after_id)
            view.events.put((view.state.generation,'execute',[dict(label='测试',ledgerStatus='已登记',
                file=str(file),code='synthetic-result')]))
            view.poll()
        view.version.set('1.3.1');view.select_version()
        self.assertEqual(str(view.open_authorization_button['state']),'normal')
        with patch('product_ui.os.startfile') as open_folder:
            view.open_authorization_button.invoke()
            open_folder.assert_called_once_with(str(self.root/'latest'))
            view.set_busy(True);view.open_authorization_button.invoke()
            open_folder.assert_called_once()
            view.set_busy(False);files[-1].unlink();view.open_authorization_button.invoke()
            open_folder.assert_called_once()
            self.assertIn('不存在',view.status.get())

    def test_pending_or_conflicting_lookup_disables_authorization_entry(self):
        from product_ui import ToolWindow
        import tkinter as tk
        from types import SimpleNamespace
        root=tk.Tk();root.withdraw();self.addCleanup(root.destroy)
        service=SimpleNamespace(pending_text=lambda:'历史资料',store=SimpleNamespace(records=self.root))
        view=ToolWindow(root,service,self.catalog());view.vin.set('TESTVIN0000000001')
        item=view.builds[view.build.get()]
        for state in ('directory-only','conflict'):
            result=dict(vehicle='VIN尾号 000001',records=[dict(label='音乐',enhancementId=item['enhancementId'],author=item['author'],
                state=state,activationStatus='未知',issueStatus='未登记',ledgerRows=[],fileCount=1)],
                warnings=[],pending={'unresolved':1,'matched':0})
            root.after_cancel(view.after_id)
            view.events.put((view.state.generation,'lookup',result));view.poll()
            self.assertEqual(str(view.auth_button['state']),'disabled')
            self.assertEqual(str(view.confirm_button['state']),'disabled')
        self.assertEqual(str(view.delivery_button['state']),'normal')


if __name__=='__main__': unittest.main()
