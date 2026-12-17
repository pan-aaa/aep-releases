"""Synthetic authorization fixtures; never use real VINs/codes or crypto."""
import importlib.util
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
from app import Service, Ledger, digest, save
from test_delivery_version import Backend, VIN


class LookupTests(unittest.TestCase):
    def setUp(self):
        self.assertTrue(hasattr(Service,'lookup_vin'),'尚无按VIN查询全部包型的入口')
        self.temp=tempfile.TemporaryDirectory();self.addCleanup(self.temp.cleanup)
        self.root=Path(self.temp.name);self.ledger=self.root/'book.xlsx'
        self.ledger.write_bytes((Path(__file__).parent.parent/'台账空白模板.xlsx').read_bytes())
        self.backend=Backend()
        with patch('app.restrict',lambda p:p.mkdir(parents=True,exist_ok=True)):
            self.s=Service(self.root,self.ledger,self.backend,self.root/'codes')
        self.s.catalog=lambda profiles=None,**kw:{k:self.item(k) for k in profiles or ['full']}

    def item(self,key='full'):
        ids={'full':'com.hozonauto.multiwindow','music':'com.hozonauto.multiwindow.music-enhancement'}
        return dict(profile=key,label=key,enhancementId=ids[key],author='author',aep='unused',buildId='fixed',sha256='fixed',signable=True)

    def payload(self,key='full',vin=VIN,license='first'):
        return dict(vin=vin,licenseId=license,issuedAt='2026-11-29 10:00:00',enhancementId=self.item(key)['enhancementId'],authorKeyFingerprint='author')

    def row(self,p,activated='待确认'):
        book=Ledger(self.ledger.read_bytes());n=book.free_row()
        self.ledger.write_bytes(book.append(n,[p['licenseId'],'测试','旧完整包',p['enhancementId'],'old','已签发',46000,activated,'','','','','',json.dumps(p)]))
        return n

    def pending(self,p):
        source=self.root/(p['licenseId']+'.txt');raw=json.dumps(p).encode('ascii');source.write_bytes(raw)
        index=self.s.store.records/'待关联.json'
        data=json.loads(index.read_text('utf8')) if index.exists() else dict(items=[])
        data['items'].append(dict(source=str(source),sha256=digest(raw),verified=True,reason='历史未关联'))
        save(index,data);return index,source

    def test_vin_lists_all_package_types_and_keeps_activation_separate(self):
        self.row(self.payload());self.row(self.payload('music',license='second'),'已确认')
        self.row(self.payload(vin='TESTVIN0000000002',license='other'))
        with patch.object(self.backend,'issue',side_effect=AssertionError('不应签发')),patch.object(self.backend,'verify',side_effect=AssertionError('不应验码')):
            result=self.s.lookup_vin(VIN)
        self.assertEqual({r['product'] for r in result['records']},{'full','music'})
        self.assertEqual({r['activationStatus'] for r in result['records']},{'待确认','已确认'})
        self.assertNotIn(VIN,json.dumps(result))
        self.assertNotIn('激活码原文',json.dumps(result))

    def test_pending_exact_match_syncs_original_index_only_and_is_idempotent(self):
        payload=self.payload();n=self.row(payload);index,source=self.pending(payload)
        self.pending(self.payload(vin='TESTVIN0000000002',license='unmatched'))
        before=self.ledger.read_bytes();raw=source.read_bytes()
        result=self.s.sync_pending()
        self.assertEqual((result['matched'],result['unresolved']),(1,1))
        data=json.loads(index.read_text('utf8'))
        self.assertEqual(data['items'][0]['association']['ledgerRow'],n)
        self.assertEqual(data['items'][0]['source'],str(source))
        self.assertEqual(data['items'][0]['reason'],'历史未关联')
        self.assertEqual(self.ledger.read_bytes(),before);self.assertEqual(source.read_bytes(),raw)
        stable=index.read_bytes();self.s.sync_pending();self.assertEqual(index.read_bytes(),stable)
        self.assertIn('1项待关联',self.s.pending_text());self.assertIn('1项已对应',self.s.pending_text())

    def test_same_identity_different_code_and_tampered_pending_do_not_link(self):
        self.row(self.payload());index,source=self.pending(self.payload(license='different'))
        result=self.s.sync_pending();self.assertEqual(result['matched'],0)
        source.write_bytes(source.read_bytes()+b' ')
        result=self.s.sync_pending();self.assertEqual(result['matched'],0)
        self.assertEqual(json.loads(index.read_text('utf8'))['items'][0]['association']['state'],'conflict')

    def test_link_only_selected_row_and_reject_stale_or_unresolved(self):
        payload=self.payload();number=self.row(payload);index,source=self.pending(payload)
        self.pending(self.payload('music',license='other'))
        old=index.read_bytes();ledger=self.ledger.read_bytes();raw=source.read_bytes()
        preview=self.s.pending_view();self.assertEqual(index.read_bytes(),old)
        self.assertNotIn(VIN,json.dumps(preview));self.assertNotIn('source',json.dumps(preview))
        self.assertEqual([row['state'] for row in preview['items']],['ready','unresolved'])
        self.assertEqual(preview['items'][0]['row'],number)
        with self.assertRaisesRegex(ValueError,'没有对应授权行'):self.s.link_pending(1,preview['snapshot'])
        self.assertEqual(index.read_bytes(),old)
        linked=self.s.link_pending(0,preview['snapshot'])
        self.assertEqual(linked['items'][0]['state'],'linked')
        self.assertEqual(json.loads(index.read_bytes())['items'][1],json.loads(old)['items'][1])
        with self.assertRaisesRegex(ValueError,'变化'):self.s.link_pending(0,preview['snapshot'])
        self.assertEqual(self.ledger.read_bytes(),ledger);self.assertEqual(source.read_bytes(),raw)

    def test_preview_shows_reuse_and_cannot_sign_when_directory_only(self):
        self.row(self.payload())
        preview=self.s.preview(VIN,['full'],version='1.2.1')
        self.assertEqual(preview['authorization']['full']['action'],'reuse')
        # No matching ledger: a known historical file must block a new issue.
        self.pending(self.payload('music',license='directory-only'))
        preview=self.s.preview(VIN,['music'],version='1.2.1')
        self.assertEqual(preview['authorization']['music']['action'],'blocked')
        before=self.ledger.read_bytes()
        with self.assertRaisesRegex(ValueError,'关联'):
            self.s.execute(preview)
        self.assertEqual(self.ledger.read_bytes(),before)

    def test_preview_detects_an_authorization_added_after_preview(self):
        preview=self.s.preview(VIN,['full'],version='1.2.1');self.row(self.payload())
        with self.assertRaisesRegex(ValueError,'预览'):
            self.s.execute(preview)

    def test_unregistered_vin_can_preview_explicit_test_build_without_issuing(self):
        item=dict(self.item('full'),accepted=False,testOnly=True,signable=True,signingMode='test')
        self.s.catalog=lambda profiles=None,**kw:{'full':item}
        before=self.ledger.read_bytes()
        preview=self.s.preview(VIN,['full'],version='1.2.1')
        self.assertEqual(preview['authorization']['full']['action'],'new')
        self.assertFalse(preview['items'][0]['accepted'])
        self.assertTrue(preview['items'][0]['testOnly'])
        self.assertEqual(self.ledger.read_bytes(),before)

    def test_duplicate_rows_are_conflict_not_reuse(self):
        p=self.payload();self.row(p);self.row(p)
        preview=self.s.preview(VIN,['full'],version='1.2.1')
        self.assertEqual(preview['authorization']['full']['action'],'blocked')

    def test_renamed_label_does_not_change_identity_or_match_other_author(self):
        from authorization_lookup import decision
        self.row(self.payload())
        result=self.s.lookup_vin(VIN)
        item=self.item();item['label']='全新显示名'
        self.assertEqual(decision(result,item)['action'],'reuse')
        item['author']='different-author'
        self.assertEqual(decision(result,item)['action'],'blocked')
        with self.assertRaisesRegex(ValueError,'只能签一次'):
            self.s._find(Ledger(self.ledger.read_bytes()),item,VIN)
        self.assertEqual(decision(result,self.item('music'))['action'],'new')

    def test_different_display_package_names_with_same_enhancement_id_reuse_one_authorization(self):
        from authorization_lookup import decision
        self.row(self.payload('full'))
        result=self.s.lookup_vin(VIN)
        another=dict(self.item('full'),label='另一包名',profile='full-alias')
        self.assertEqual(another['enhancementId'],self.item('full')['enhancementId'])
        self.assertEqual(decision(result,another)['action'],'reuse')
        found=self.s._find(Ledger(self.ledger.read_bytes()),another,VIN)
        self.assertIsNotNone(found)
        self.assertEqual(found[2]['licenseId'],self.payload('full')['licenseId'])

    def test_ledger_id_disagreement_stops_delivery(self):
        number=self.row(self.payload('music'))
        book=Ledger(self.ledger.read_bytes())
        book.auth[number]['D']=self.item('full')['enhancementId']
        with self.assertRaisesRegex(ValueError,'增强 ID 不一致'):
            self.s._find(book,self.item('full'),VIN)

    def test_association_is_rechecked_if_the_ledger_later_changes(self):
        payload=self.payload();self.row(payload);index,_=self.pending(payload)
        self.assertEqual(self.s.sync_pending()['matched'],1)
        self.ledger.write_bytes((Path(__file__).parent.parent/'台账空白模板.xlsx').read_bytes())
        fresh=self.s.lookup_vin(VIN)
        self.assertEqual(fresh['pending']['matched'],0)
        self.assertEqual(fresh['records'][0]['state'],'directory-only')
        self.s.sync_pending()
        self.assertEqual(json.loads(index.read_text('utf8'))['items'][0]['association']['state'],'unresolved')

    def test_query_does_not_modify_ledger_index_or_code_files(self):
        self.row(self.payload());index,source=self.pending(self.payload())
        before=[p.read_bytes() for p in (self.ledger,index,source)]
        self.s.lookup_vin(VIN)
        self.assertEqual(before,[p.read_bytes() for p in (self.ledger,index,source)])

    def test_package_one_rename_keeps_old_directory_in_duplicate_lookup(self):
        from app import configured_products
        name='套餐一（色带+三方音源及歌词）'
        before=self.ledger.read_bytes()
        folder=self.s.store.root/'完整增强';folder.mkdir()
        old=folder/'synthetic-history.txt';raw=json.dumps(self.payload()).encode('ascii');old.write_bytes(raw)
        result=self.s.lookup_vin(VIN)
        self.assertEqual(result['records'][0]['label'],name)
        self.assertEqual(result['records'][0]['state'],'directory-only')
        preview=self.s.preview(VIN,['full'],version='1.2.1')
        self.assertEqual(preview['authorization']['full']['action'],'blocked')
        self.assertEqual(Path(preview['outputs']['full']).parent,folder)
        self.assertTrue(Path(preview['outputs']['full']).name.endswith('_1.2.1_'+name+'.txt'))
        self.assertEqual(configured_products()['full']['enhancementId'],'com.hozonauto.multiwindow')
        self.assertEqual(old.read_bytes(),raw);self.assertEqual(self.ledger.read_bytes(),before)

    def test_same_suffix_does_not_match_other_vin_in_ledger_or_files(self):
        from authorization_lookup import query_text
        other='A'+VIN[1:]
        self.row(self.payload(vin=other))
        self.pending(self.payload('music',vin=other,license='other-file'))
        result=self.s.lookup_vin(VIN)
        self.assertEqual(result['records'],[])
        self.assertEqual(result['pending']['unresolved'],1)
        text=query_text(result)
        self.assertIn('未查到授权记录',text.splitlines()[0])
        self.assertIn('完整 17 位 VIN',text)
        self.assertNotIn('已有包型',text)
        self.assertNotIn(VIN,text)
        matches=self.s.lookup_vin(other)
        self.assertEqual({row['state'] for row in matches['records']},{'registered','directory-only'})
        self.assertIn('查到 2 条记录',query_text(matches).splitlines()[0])
        self.assertNotIn(other,query_text(matches,technical=True))

    def test_lookup_distinguishes_removed_records_and_unreadable_data(self):
        from authorization_lookup import query_text
        result=self.s.lookup_vin(VIN)
        result['warnings']=['原文件无法读取']
        self.assertIn('资料不完整',query_text(result).splitlines()[0])
        self.assertNotIn('未查到授权记录',query_text(result))
        self.row(self.payload())
        result=self.s.lookup_vin(VIN)
        result['records'][0]['corrected']='ep41'
        self.assertIn('仅有已移出的误发记录',query_text(result).splitlines()[0])
        self.assertNotIn('沿用原码',query_text(result))

    def test_query_summary_is_one_line_per_package_with_optional_details(self):
        from authorization_lookup import query_text
        self.row(self.payload());self.row(self.payload('music',license='music'))
        result=self.s.lookup_vin(VIN);text=query_text(result)
        for field in ('增强ID','作者指纹','台账行','码文件','所有车辆','不重新验码'):
            self.assertNotIn(field,text)
        self.assertLessEqual(len(text.splitlines()),5)
        self.assertIn('套餐一（色带+三方音源及歌词）',text);self.assertIn('音乐增强',text)
        self.assertIn('待确认',text);self.assertIn('沿用原码',text)
        details=query_text(result,technical=True)
        self.assertIn('增强ID',details);self.assertIn('台账行',details)

    def test_query_displays_committed_delivery_version_without_changing_reuse_identity(self):
        from authorization_lookup import decision, query_text
        from storage import identity
        p=self.payload();self.row(p)
        scope=identity('author',p['enhancementId'],VIN)
        record=self.s.store.record(scope)
        receipt=dict(vin=VIN,author='author',enhancementId=p['enhancementId'],
            licenseId='first',state='committed',deliveryVersion='1.3.1')
        save(record,receipt)
        before=self.ledger.read_bytes(),record.read_bytes()
        result=self.s.lookup_vin(VIN)
        self.assertEqual(result['records'][0].get('deliveryVersion'),'1.3.1')
        text=query_text(result,selection='桌面 / 车机系统 1.2.1 / 套餐一')
        self.assertIn('当前选择：桌面 / 车机系统 1.2.1 / 套餐一',text)
        self.assertIn('最近交付版本：1.3.1',text)
        self.assertEqual(decision(result,self.item())['action'],'reuse')
        self.assertEqual(before,(self.ledger.read_bytes(),record.read_bytes()))

    def test_uncommitted_or_mismatched_receipt_cannot_supply_a_version(self):
        from authorization_lookup import query_text
        from storage import identity
        p=self.payload();self.row(p)
        record=self.s.store.record(identity('author',p['enhancementId'],VIN))
        for change in ({'state':'issuing'},{'vin':'TESTVIN0000000002'},
                       {'licenseId':'another'},{'deliveryVersion':'unknown'}):
            receipt=dict(vin=VIN,author='author',enhancementId=p['enhancementId'],
                licenseId='first',state='committed',deliveryVersion='1.3.1')
            receipt.update(change);save(record,receipt)
            result=self.s.lookup_vin(VIN)
            self.assertFalse(result['records'][0].get('deliveryVersion'))
            self.assertIn('最近交付版本：未记录',query_text(result))

    def test_short_summary_keeps_conflicts_and_warnings_visible(self):
        from authorization_lookup import query_text
        self.row(self.payload());self.row(self.payload())
        result=self.s.lookup_vin(VIN);result['warnings']=['资料缺失，先核对']
        text=query_text(result)
        self.assertIn('禁止签发',text);self.assertIn('资料缺失，先核对',text)

    def test_authorization_preview_hides_technical_fields_by_default(self):
        from app import preview_text
        self.row(self.payload());preview=self.s.preview(VIN,['full'],version='1.2.1')
        text=preview_text(preview)
        self.assertNotIn('作者指纹',text);self.assertNotIn('增强 ID',text)
        self.assertIn('沿用原授权',text);self.assertIn('码文件',text)
        self.assertIn('作者指纹',preview_text(preview,technical=True))


if __name__=='__main__':unittest.main()
