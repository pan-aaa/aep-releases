"""离线 VIN 授权：原协议签发/核验 + 可恢复的正式台账提交。"""
import argparse
import base64
import contextlib
import ctypes
import hashlib
import io
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import queue
import threading
from types import SimpleNamespace
from datetime import datetime, timezone, timedelta
from ledger_xml import Ledger
from ledger_paths import relocate
from storage import Store, DEFAULT_STORAGE, identity, legacy_files, code_bytes, code_key, publish, plain, version_label

from product_catalog import Catalog, definitions, vehicle_check


def configured_products():
    data=definitions()
    return {key:dict(p,key=key,software=data['software'][p['softwareId']]['label'],
        signable=p['stableIdentity'] and p['activationMode']=='vin',
        releaseState='在册制品' if p['stableIdentity'] else '未发行实验',
        reason='' if p['stableIdentity'] else '未发行：实验免激活，身份未稳定，禁止签发。')
        for key,p in data['products'].items()}


# Compatibility exports for original recovery/migration consumers; no second list.
PRODUCTS=configured_products()
PROFILES={key:(p['label'],p['enhancementId']) for key,p in PRODUCTS.items() if p['stableIdentity']}

from settings import defaults, alias_required
_DEFAULTS = defaults()
DEFAULT_ROOT = _DEFAULTS['root']
DEFAULT_LEDGER = _DEFAULTS['ledger']

GUI_MODE = False

def gui_diagnostic(stage, error):
    # Fixed local diagnostics only: never serialize exception text or business data.
    if stage not in ('preview', 'issue', 'callback'): stage = 'unknown'
    path = Path(__file__).resolve().parent/'launcher.log'
    try:
        if path.exists() and path.stat().st_size > 262144:
            shutil.copyfile(path, path.with_name(path.name+'.previous')); path.write_bytes(b'')
        entry = dict(at=now(), event='gui-error', stage=stage, errorType=type(error).__name__)
        with path.open('a', encoding='utf8') as stream: stream.write(json.dumps(entry)+'\n')
        return True
    except OSError: return False

class HiddenChildren:
    """Process transport only; original protocol/crypto implementation is unchanged."""
    def __init__(self, original): self.original = original
    def __getattr__(self, name): return getattr(self.original, name)
    def run(self, *args, **kwargs):
        kwargs['creationflags'] = kwargs.get('creationflags', 0) | subprocess.CREATE_NO_WINDOW
        return self.original.run(*args, **kwargs)

def local_run(*args, **kwargs):
    if os.name == 'nt' and GUI_MODE:
        kwargs['creationflags'] = kwargs.get('creationflags', 0) | subprocess.CREATE_NO_WINDOW
    return subprocess.run(*args, **kwargs)

def digest(data): return hashlib.sha256(data).hexdigest()
def now(): return datetime.now(timezone(timedelta(hours=8))).strftime('%Y-%m-%d %H:%M:%S')
def load(path): return json.loads(Path(path).read_text('utf-8-sig'))

def atomic(path, data):
    path = Path(path); temp = path.with_name(path.name + '.next')
    with temp.open('wb') as f:
        f.write(data); f.flush(); os.fsync(f.fileno())
    os.replace(temp, path)

def save(path, value): atomic(path, (json.dumps(value, ensure_ascii=False, indent=2)+'\n').encode('utf-8'))

def commit_workbook(staged, target):
    if os.name == 'nt':
        from ctypes import wintypes
        kernel=ctypes.WinDLL('kernel32',use_last_error=True)
        kernel.ReplaceFileW.argtypes=[wintypes.LPCWSTR,wintypes.LPCWSTR,wintypes.LPCWSTR,wintypes.DWORD,ctypes.c_void_p,ctypes.c_void_p]
        if not kernel.ReplaceFileW(str(target),str(staged),None,0,None,None):
            raise ctypes.WinError(ctypes.get_last_error())
    else: os.replace(staged,target)

def restrict(path):
    path.mkdir(parents=True, exist_ok=True)
    if os.name == 'nt':
        result = local_run(['whoami','/user','/fo','csv','/nh'], capture_output=True, check=True)
        sid = re.search(rb'S-1-5-[0-9-]+', result.stdout)
        if not sid: raise ValueError('无法读取当前 Windows 用户 SID。')
        result = local_run(['icacls',str(path),'/inheritance:r','/grant:r','*'+sid.group().decode()+':(OI)(CI)F','*S-1-5-18:(OI)(CI)F'], capture_output=True)
        if result.returncode: raise ValueError('受限目录 ACL 设置失败，请修复访问权限后重试。')
    else: path.chmod(0o700)

@contextlib.contextmanager
def file_guard(path):
    """OS releases the lock after crashes; sidecar content is never the lock."""
    path = Path(path)
    with path.open('a+b') as f:
        if f.tell() == 0: f.write(b'0'); f.flush()
        f.seek(0)
        try:
            if os.name == 'nt':
                import msvcrt
                msvcrt.locking(f.fileno(), msvcrt.LK_NBLCK, 1)
            else:
                import fcntl
                fcntl.flock(f, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except OSError:
            raise ValueError('另一个发码窗口正在处理，请等它完成后再试。') from None
        try: yield
        finally:
            f.seek(0)
            if os.name == 'nt': msvcrt.locking(f.fileno(), msvcrt.LK_UNLCK, 1)
            else: fcntl.flock(f, fcntl.LOCK_UN)

@contextlib.contextmanager
def workbook_guard(path, allow_migrated=False):
    if not allow_migrated and path.with_name(path.name+'.已迁移.json').exists():
        raise ValueError('此台账入口已迁移，请从发码中心启动，不能继续写旧路径。')
    if path.with_name('~$'+path.name).exists():
        raise ValueError('台账正在 Excel 中打开，请关闭 Excel 后重试；未覆盖文件。')
    handle = None
    if os.name == 'nt':
        from ctypes import wintypes
        kernel = ctypes.WinDLL('kernel32', use_last_error=True)
        kernel.CreateFileW.argtypes = [wintypes.LPCWSTR,wintypes.DWORD,wintypes.DWORD,ctypes.c_void_p,wintypes.DWORD,wintypes.DWORD,wintypes.HANDLE]
        kernel.CreateFileW.restype = wintypes.HANDLE
        kernel.CloseHandle.argtypes = [wintypes.HANDLE]
        # Allows our atomic rename and readback, denies other write handles.
        handle = kernel.CreateFileW(str(path),0xC0000000,1|4,None,3,0,None)
        if handle == ctypes.c_void_p(-1).value:
            raise ValueError('台账被占用或不可写，请关闭 Excel/其他登记程序并检查权限后重试。')
    try: yield
    finally:
        if handle is not None: kernel.CloseHandle(handle)

class Backend:
    def __init__(self, root, private):
        self.root = root; self.private = private
        config = load(root/'metadata/local-tools.json')
        jdk = Path(config['jdk'])
        for name in ('java','javac'):
            p = jdk/'bin'/(name+'.exe' if os.name=='nt' else name)
            if not p.is_file(): raise ValueError('缺少现有 JDK 的 '+name+'，请修复 metadata/local-tools.json；工具不会联网安装。')
            os.environ['AEP_'+name.upper()] = str(p)
        scripts = root/'.tools/app-enhance/scripts'
        if not all((scripts/p).is_file() for p in ('aep_license.py','aep_protocol.py','AepCrypto.java')):
            raise ValueError('缺少原 AEP 发码工具，请恢复工程 .tools。')
        sys.path.insert(0,str(scripts))
        import aep_license, aep_protocol
        self.api = aep_license; self.protocol = aep_protocol

    def normalize(self, text):
        # Presentation whitespace only; all identity validation stays in original protocol.
        text = re.sub(r'[ \t\r\n\f\v]', '', text)
        return self.protocol.normalize_vin(text)

    @contextlib.contextmanager
    def session(self):
        original = self.protocol.subprocess
        if os.name == 'nt' and GUI_MODE: self.protocol.subprocess = HiddenChildren(original)
        try:
            with tempfile.TemporaryDirectory(prefix='crypto-',dir=self.private) as d:
                with contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
                    yield self.protocol.Crypto(d)
        finally: self.protocol.subprocess = original

    def inspect(self, path, *, verify_private_key=True):
        with self.session() as crypto:
            h = self.protocol.parse_aep(path,crypto)['metadata']
            profile = load(self.root/'.local/aep/author-profile.json')
            der = self.protocol.b64(h['author']['publicKey'],'author.publicKey')
            if h['author'] != profile['author']:
                # Optional author display fields may change, key and ID may not.
                if any(h['author'].get(k) != profile['author'].get(k) for k in ('id','publicKey')):
                    raise ValueError('AEP 与原作者资料不一致，停止发码。')
            if verify_private_key:
                key = self.root/'.local/aep/author-private.pem'
                if not key.is_file(): raise ValueError('缺少原作者私钥，请从自己的受限备份恢复；不能新建作者替代。')
                challenge = b'OFFLINE-TOOL-KEY-CHECK\0' + os.urandom(32)
                crypto.verify(der, challenge, crypto.sign(key,challenge))
            return h, digest(der)

    def decode(self, code): return self.api.decode_code(code)[1]

    def verify(self, aep, vin, codefile):
        with self.session() as crypto:
            args = SimpleNamespace(aep=aep,vin=vin,code_file=codefile)
            with contextlib.redirect_stdout(io.StringIO()): self.api.verify(args,crypto)
        return self.decode(codefile.read_text('ascii'))

    def verify_saved(self, vin, enhancement_id, codefile):
        # Original public-key verification only; no AEP selection or signing operation.
        with self.session() as crypto:
            args=SimpleNamespace(aep=None,author_profile=self.root/'.local/aep/author-profile.json',
                enhancement_id=enhancement_id,vin=vin,code_file=codefile)
            with contextlib.redirect_stdout(io.StringIO()): self.api.verify(args,crypto)
        return self.decode(code_bytes(codefile).decode('ascii'))

    def issue(self, item, vin, path, license_id, issued_at):
        args = SimpleNamespace(aep=Path(item['aep']),vin=vin,author_key=self.root/'.local/aep/author-private.pem',
            output=path,license_id=license_id,issued_at=issued_at,group_size=0)
        with self.session() as crypto:
            with contextlib.redirect_stdout(io.StringIO()): self.api.issue(args,crypto)

class Service:
    def __init__(self, root=DEFAULT_ROOT, ledger=DEFAULT_LEDGER, backend=None, private=None):
        self.root=Path(root); self.ledger=Path(ledger)
        self.private=Path(private) if private else DEFAULT_STORAGE
        self.store=Store(self.private)
        self.store.initialize(restrict)
        self.backend=backend or Backend(self.root,self.store.transaction)

    def phase(self, text):
        callback = getattr(self, 'progress', None)
        if callback: callback(text)

    def pending_text(self):
        index=self.store.records/'待关联.json'
        items=load(index).get('items',[]) if index.exists() else []
        matched=sum(i.get('association',{}).get('state')=='matched' for i in items)
        count=len(items)-matched
        return ('历史资料（上次核对）：'+str(count)+'项待关联，'+str(matched)+'项已对应（点查询刷新实际状态）') if items else '无待关联旧码'

    def lookup_vin(self, vin):
        from authorization_lookup import Inventory
        vin=self.backend.normalize(vin)
        return Inventory(self).query(vin)

    def existing_authorization(self, vin, product, version):
        """Retrieve a verified original file, independently of admission to issue a new code."""
        from authorization_lookup import Inventory
        vin=self.backend.normalize(vin);version=version_label(version)
        definition=configured_products().get(product)
        if not definition or not definition['stableIdentity'] or definition['activationMode']!='vin':
            raise ValueError('所选产品不是稳定VIN授权产品，不能取回原码。')
        author_profile=load(self.root/'.local/aep/author-profile.json')
        author=digest(self.backend.protocol.b64(author_profile['author']['publicKey'],'author.publicKey'))
        inventory=Inventory(self);result=inventory.query(vin)
        vehicle=inventory.config['software'][definition['softwareId']]['vehicle']
        status,reason=vehicle_check(inventory.config,vehicle,result)
        if status=='blocked':raise ValueError(reason)
        matches=[r for r in result['records'] if r['enhancementId']==definition['enhancementId']]
        if len(matches)!=1 or matches[0]['author']!=author:
            raise ValueError('未找到此VIN、包型及原作者的唯一已有授权文件；本操作不会补发或新签。')
        record=matches[0]
        if record.get('corrected'):raise ValueError('此包已标记为车型误发，请先核对历史记录。')
        if record['state']=='conflict':raise ValueError('原授权资料存在冲突，请先核对；未复制、补发或新签。')
        files=[f for f in inventory.files if f['source'].parent!=self.store.archive and
            (f['payload']['vin'],f['payload']['enhancementId'],f['payload']['authorKeyFingerprint'])==
            (vin,definition['enhancementId'],author)]
        if not files:raise ValueError('已有授权登记，但本机未找到可读取的原码文件；请恢复原文件，本操作不会补发。')
        files.sort(key=lambda f:(inventory.file_version(f['source'])!=version,not f['source'].is_relative_to(self.store.root),str(f['source'])))
        original=files[0];path=original['source'];raw=code_bytes(path)
        if digest(raw)!=original['sha']:raise ValueError('原码文件在查询后变化，请重新查询。')
        payload=self.backend.verify_saved(vin,definition['enhancementId'],path)
        if payload!=original['payload'] or code_bytes(path)!=raw:
            raise ValueError('原码文件在核验期间变化，请重新查询。')
        if Inventory(self).query(vin)['snapshot']!=result['snapshot']:
            raise ValueError('授权资料在核验期间变化，请重新查询。')
        return dict(product=product,vin=vin,version=version,label=definition['label'],
            enhancementId=definition['enhancementId'],author=author,file=str(path),fileSha256=digest(raw),
            fileVersion=inventory.file_version(path),code=raw.decode('ascii').strip(),
            snapshot=result['snapshot'],signatureVerified=True,readOnly=True,
            ledgerStatus='只读取回原码文件；未签发、未改台账'+('（历史文件尚未关联正式台账）' if record['state']=='directory-only' else ''))

    def validate_existing_authorization(self, preview):
        current=self.existing_authorization(preview['vin'],preview['product'],preview['version'])
        if current!=preview:raise ValueError('原授权资料在预览后变化，请重新查询并预览；未复制或打开目录。')
        return current

    def pending_view(self):
        from authorization_lookup import Inventory
        return Inventory(self).pending_view()

    def link_pending(self,index,snapshot):
        from authorization_lookup import Inventory
        with file_guard(self.ledger.with_suffix('.offline-license.lock')),workbook_guard(self.ledger):
            inventory=Inventory(self)
            if inventory.snapshot!=snapshot or not 0<=index<len(inventory.pending):
                raise ValueError('关联资料已变化，请刷新后重新选择。')
            match=inventory.pending[index]
            if match['state']!='matched':raise ValueError(match['reason'])
            data=inventory.index_data;data['items'][index]['association']=match
            if Inventory(self).snapshot!=snapshot:raise ValueError('原文件或台账已变化，请刷新。')
            if load(inventory.index)!=data:save(inventory.index,data)
            result=Inventory(self).pending_view()
            if result['items'][index]['state']!='linked':raise ValueError('关联结果未能确认，请刷新核对。')
            return result

    def correct_vehicle(self,vin,vehicle,scope,snapshot,*,restore=False,archive_only=False):
        from authorization_lookup import Inventory
        from vehicle_archive import VehicleArchive
        from version_migration import VersionMigration
        vin=self.backend.normalize(vin)
        with VersionMigration(self).guards():
            if any(self.store.transaction.iterdir()):raise ValueError('请先完成进行中的事务，再处理错发包。')
            inventory=Inventory(self);lookup=inventory.query(vin)
            if vehicle not in inventory.config['vehicles'] or snapshot!=lookup['snapshot']:
                raise ValueError('车型或授权记录已变化，请重新查询。')
            row=next((record for record in lookup['records'] if record['scope']==scope),None)
            if not row or not row['editable']:raise ValueError('未找到对应的唯一授权行和已完成回执，请核对原资料。')
            if archive_only:
                if restore or row['corrected']!=vehicle or row['archived']:
                    raise ValueError('仅可补归档已标记且尚未归档的错发包。')
            elif restore:
                if not row['corrected']:raise ValueError('这笔授权没有误发标记。')
            elif row['vehicle']==vehicle or row['corrected']:
                raise ValueError('只能清除其他车型的有效授权记录。')
            elif any(entry['corrected'] and entry['corrected']!=vehicle for entry in lookup['records']):
                raise ValueError('此 VIN 已有不同的车型更正，请先恢复原标记再核对。')
            action='archive' if archive_only else ('restore' if restore else 'exclude')
            return VehicleArchive(self).apply(inventory,vin,row,vehicle,action,snapshot)

    def resume_vehicle(self,vin):
        from vehicle_archive import VehicleArchive
        from version_migration import VersionMigration
        with VersionMigration(self).guards():
            return VehicleArchive(self).resume(self.backend.normalize(vin))

    def sync_pending(self):
        """Only updates correspondence in the original index; never edits a code or ledger."""
        from authorization_lookup import Inventory
        with file_guard(self.ledger.with_suffix('.offline-license.lock')),workbook_guard(self.ledger):
            inventory=Inventory(self)
            if inventory.index_bytes is None:return inventory.pending_summary()
            data=inventory.index_data
            for row,association in zip(data['items'],inventory.pending):row['association']=association
            data['status']='关联状态已按当前正式台账核对；原码和历史原因保留'
            # Detect index, source and workbook changes before the single atomic index write.
            if Inventory(self).snapshot!=inventory.snapshot:
                raise ValueError('关联资料在核对期间变化，请重新查询。')
            if load(inventory.index)!=data:save(inventory.index,data)
            return inventory.pending_summary()

    def product_options(self):
        return list(configured_products().values())

    def require_signable(self, profiles):
        products=configured_products()
        if not profiles or any(p not in products for p in profiles): raise ValueError('请选择软件及增强身份。')
        self.store.folders={k:p.get('storageFolder',p['deliveryLabel']) for k,p in products.items()}
        self.store.labels={k:p['deliveryLabel'] for k,p in products.items()}
        for key in profiles:
            product=products[key]
            if not product['signable']:
                raise ValueError(product['label']+'：'+product['reason'])

    def catalog(self, profiles=None, version='', builds=None, *, signing=True):
        version=version_label(version)
        products=configured_products()
        profiles=[k for k,p in products.items() if p['signable']] if profiles is None else profiles
        self.require_signable(profiles)
        public=Catalog(root=self.root)
        # Exact base selection precedes reading the authorization workbook.
        selected={key:public.resolve(key,version,(builds or {}).get(key),signing=signing) for key in profiles}
        self.phase('核对所选系统底包与在册制品…')
        book=Ledger(self.ledger.read_bytes()); releases=book.rows('产物'); assets=book.rows('附件摘要')
        for key,item in selected.items():
            product_root=(self.root/public.software[item['softwareId']]['root']).resolve()
            candidates=[]
            for n,row in assets.items():
                if row.get('C')!='AEP' or row.get('I')!='本地在册' or row.get('B')!=item['buildId']: continue
                if not any(r.get('B')==item['buildId'] and r.get('D')==item['enhancementId'] for r in releases.values()): continue
                path=book.asset_path(n,product_root,key,canonical=item['aep'])
                if path.resolve()!=Path(item['aep']).resolve() or row.get('F')!=item['sha256'] or int(row['E'])!=path.stat().st_size:
                    raise ValueError('台账与所选制品不一致，停止授权。')
                candidates.append(path)
            if len(candidates)!=1: raise ValueError('所选制品没有唯一在册AEP，先完成原归集接收。')
            path=candidates[0]
            if self.backend.protocol.sha256(path)!=item['sha256']: raise ValueError('所选AEP摘要变化。')
            self.phase('核对所选AEP签名及作者身份…')
            h,author=self.backend.inspect(path) if signing else self.backend.inspect(path,verify_private_key=False)
            if (h['enhancementId']!=item['enhancementId'] or h['activationMode']!='vin' or
                h['package']!=item['package'] or h['releaseId']!=item['buildId'] or author!=item['author'] or
                h['compatibility']!=item['compatibility']): raise ValueError('所选制品签名身份或底包不符。')
        return selected

    def preview(self, vin, profiles, alias='', note='', version='', builds=None, *, vehicle=None):
        version=version_label(version.strip())
        self.phase('检查输入及台账占用…')
        self.require_signable(profiles)
        vin=self.backend.normalize(vin)
        for text in (alias,note):
            if len(text)>1000 or any(ord(c)<32 and c not in '\t\r\n' for c in text): raise ValueError('使用人/备注过长或含控制字符。')
        with workbook_guard(self.ledger):
            catalog=self.catalog(profiles,version=version,builds=builds,signing=False)
            inventory=self.lookup_vin(vin)
        items=[catalog[p] for p in dict.fromkeys(profiles)]
        from authorization_lookup import decision
        data=definitions()
        models={data['software'][data['products'][key]['softwareId']]['vehicle'] for key in profiles}
        if len(models)!=1 or (vehicle is not None and vehicle not in models):raise ValueError('所选车型与软件不一致，请重新选择。')
        vehicle=models.pop()
        if len({item['enhancementId'] for item in items})!=len(items):
            raise ValueError('所选包型共用同一增强 ID，只需办理一份授权。')
        check,reason=vehicle_check(data,vehicle,inventory)
        plans={};recovering=self.recovering(vin,items)
        for item in items:
            plan=decision(inventory,item)
            if not item.get('signable'):plan=dict(action='blocked',reason=item.get('admissionReason','所选制品尚未获得VIN签发准入；本次仅只读预览，禁止签发。'))
            elif check=='blocked':plan=dict(action='blocked',reason=reason)
            elif recovering and self.can_resume(vin,item,inventory):plan=dict(action='reuse',reason='继续原未完成事务，保留原始资料。')
            plans[item['profile']]=plan
        required=alias_required()
        needs_alias=required and not recovering and any(plan['action']=='new' for plan in plans.values())
        return dict(vin=vin,alias=alias.strip(),note=note.strip(),version=version,items=items,
            authorization=plans,vehicle=vehicle,vehicleLabel=data['vehicles'][vehicle]['label'],vehicleStatus=check,
            vehicleReason=reason,needsAlias=needs_alias,required=required,recovering=recovering,
            authorizationSnapshot=inventory['snapshot'],vinLookup=inventory,
            outputs={i['profile']:str(self.store.code(i['profile'],vin,alias,version)) for i in items})

    def _find(self, book, item, vin):
        matches=[]
        for n,row in book.auth.items():
            if row.get('D')!=item['enhancementId'] or not row.get('N'): continue
            try: payload=self.backend.decode(row['N'])
            except ValueError:
                raise ValueError('同包已有台账码格式异常，请修复原记录后再发码。') from None
            if payload.get('vin')==vin:
                if payload.get('enhancementId')!=item['enhancementId']:
                    raise ValueError('台账包型与原码的增强 ID 不一致，请先核对原记录。')
                if payload.get('authorKeyFingerprint')!=item['author']:
                    raise ValueError('这个 VIN 和增强 ID 已有另一作者的授权；同 VIN + 同 ID 只能签一次。')
                matches.append((n,row,payload))
        if len(matches)>1: raise ValueError('同VIN + 增强ID 已有多条授权；先核对重复或误选记录。')
        if matches: return matches[0]
        return None

    def recovering(self,vin,items):
        path=self.store.transaction/'active.json'
        if not path.exists() or len(items)!=1:return False
        active=load(path);item=items[0]
        return active.get('kind')=='issue' and active.get('scope')==identity(item['author'],item['enhancementId'],vin)

    def execute(self, preview, *, vehicle_confirmed=False):
        """Only called after explicit GUI/terminal confirmation. One durable transaction per scope."""
        self.require_signable([i['profile'] for i in preview['items']])
        if any(not item.get('signable') for item in preview['items']):
            raise ValueError('所选制品尚未获得VIN签发准入；只读预览不能用于发码。')
        self.phase('获取发码锁并检查台账占用…')
        results=[]
        with file_guard(self.ledger.with_suffix('.offline-license.lock')), workbook_guard(self.ledger):
            # Re-read catalog after confirmation/locking; detect concurrent artifact changes.
            current=self.catalog([i['profile'] for i in preview['items']],version=preview['version'],
                builds={i['profile']:i['buildId'] for i in preview['items']})
            if any(current[i['profile']]!=i for i in preview['items']):
                raise ValueError('制品在预览后发生变化，请重新预览确认。')
            from authorization_lookup import decision
            inventory=self.lookup_vin(preview['vin'])
            if inventory['snapshot']!=preview.get('authorizationSnapshot'):
                raise ValueError('授权台账或目录在预览后发生变化，请重新预览。')
            data=definitions();required=alias_required()
            recovering=self.recovering(preview['vin'],preview['items'])
            if required!=preview.get('required') or recovering!=preview.get('recovering'):
                raise ValueError('使用人设置或恢复状态已变化，请重新预览。')
            if len({item['enhancementId'] for item in preview['items']})!=len(preview['items']):
                raise ValueError('同一 VIN 不能重复办理同一增强 ID。')
            check,reason=vehicle_check(data,preview['vehicle'],inventory)
            if check=='blocked':raise ValueError(reason)
            for item in preview['items']:
                vehicle=data['software'][data['products'][item['profile']]['softwareId']]['vehicle']
                if vehicle!=preview.get('vehicle'):raise ValueError('车型与预览不一致，请重新选择。')
                plan=decision(inventory,item)
                if plan['action']=='blocked' and not (recovering and self.can_resume(preview['vin'],item,inventory)):
                    raise ValueError(plan['reason'])
                if plan['action']=='new' and not recovering:
                    if required and not preview['alias'].strip():raise ValueError('首次签发请填写使用人。')
                    if check=='unknown' and not vehicle_confirmed:raise ValueError('请先人工核对车型和车机版本。')
            for item in preview['items']:
                self.phase('处理 '+item['label']+' 授权…')
                results.append(self._one(item,preview))
        return results

    def can_resume(self,vin,item,inventory):
        scope=identity(item['author'],item['enhancementId'],vin)
        matching=[record for record in inventory['records'] if record['enhancementId']==item['enhancementId']]
        if (inventory['warnings'] or len(matching)!=1 or matching[0]['scope']!=scope or matching[0]['state']!='directory-only'
                or matching[0]['pendingCount'] or matching[0]['fileCount']!=1 or not self.store.record(scope).is_file()):return False
        receipt=load(self.store.record(scope));active=load(self.store.transaction/'active.json')
        return (receipt.get('state')=='ledger-prepared' and active['licenseId']==receipt['licenseId']
                and active['target']==receipt['targetFile'] and Path(active['target']).is_file())

    def _one(self,item,request):
        vin=request['vin']; before=self.ledger.read_bytes(); book=Ledger(before)
        scope=identity(item['author'],item['enhancementId'],vin)
        codefile=self.store.code(item['profile'],vin,request['alias'],request['version'])
        if request.get('outputs',{}).get(item['profile'],str(codefile))!=str(codefile):
            raise ValueError('交付路径在预览后发生变化，请重新预览。')
        codefile.parent.mkdir(exist_ok=True)
        self.store.check_owner(codefile,scope,load)
        journal=self.store.record(scope); recovery=self.store.transaction
        active=recovery/'active.json'; pending=recovery/'code.pending.txt'
        if not active.exists() and any(recovery.iterdir()):
            raise ValueError('事务目录有无活动意图的恢复资料，请先人工核对；未覆盖。')
        if active.exists() and load(active).get('scope')!=scope:
            raise ValueError('有上一笔事务尚待恢复，请先处理 .事务/active.json 关联的原身份。')
        if active.exists() and load(active).get('kind')!='issue':
            raise ValueError('存储迁移尚待恢复，请先继续原迁移。')
        self.phase('查找已有授权及恢复记录…')
        found=self._find(book,item,vin)
        if found and found[1].get('B') and not request['alias'] and not active.exists():
            raise ValueError('已有使用人，请只读取回原码。修改使用人请用历史维护。')
        if active.exists() and not journal.exists():
            raise ValueError('活动事务的回执缺失，请恢复原回执，不能新建授权。')
        if journal.exists():
            receipt=load(journal)
            if (receipt['vin'],receipt['author'],receipt['enhancementId'])!=(vin,item['author'],item['enhancementId']):
                raise ValueError('受限回执身份冲突，停止处理。')
        else:
            receipt=dict(vin=vin,alias=request['alias'],note=request['note'],author=item['author'],
                enhancementId=item['enhancementId'],buildId=item['buildId'],aep=item['aep'],
                licenseId=os.urandom(16).hex(),issuedAt=now(),state='prepared',codeFile=str(codefile),ledger=str(self.ledger))
            if found: receipt.update(licenseId=found[2]['licenseId'],issuedAt=found[2]['issuedAt'],state='reuse-existing')
            else: receipt.update(testOnly=bool(item.get('testOnly')),
                issuanceMode='test' if item.get('testOnly') else 'formal')
        if active.exists() and load(active).get('licenseId')!=receipt['licenseId']:
            raise ValueError('活动事务与回执授权编号不一致，请先核对。')
        previous=receipt.get('retireFile') or receipt.get('codeFile')
        if active.exists() and load(active).get('target')!=str(codefile):
            raise ValueError('恢复期间使用人/路径发生变化，请先按原预览完成事务，再修改使用人。')
        sources=[]
        if pending.exists():
            if not active.exists(): raise ValueError('存在无活动记录的暂存码，请先人工核对，不能覆盖。')
            sources.append(pending)
        if previous and Path(previous).is_file(): sources.append(Path(previous))
        if codefile.exists(): sources.append(codefile)
        legacy,_=legacy_files(self.root/'.local/aep/licenses')
        for path in legacy:
            try: p=self.backend.decode(code_bytes(path).decode('ascii'))
            except (ValueError,UnicodeError): continue
            if (p.get('vin'),p.get('enhancementId'),p.get('authorKeyFingerprint'))==(vin,item['enhancementId'],item['author']): sources.append(path)
        unique={str(p):p for p in sources}; sources=list(unique.values())
        payload=None; original=None
        for source in sources:
            self.phase('核验已有激活码，准备复用…')
            p=self.backend.verify(Path(item['aep']),vin,source); raw=code_bytes(source)
            if (p.get('enhancementId'),p.get('authorKeyFingerprint'))!=(item['enhancementId'],item['author']):
                raise ValueError('已有激活码身份冲突。')
            if payload and (p!=payload or code_key(raw)!=code_key(original)):
                raise ValueError('同稳定身份发现不同激活码；保留原文件，请先核对。')
            if original is None: original,payload=raw,p
        if found:
            ledger_raw=(found[1]['N']+'\n').encode('ascii')
            if original is not None and (found[2]!=payload or code_key(ledger_raw)!=code_key(original)):
                raise ValueError('台账与已有激活码不同，停止处理。')
            if original is None: original,payload=ledger_raw,found[2]
        if codefile.exists() and original is not None and code_bytes(codefile)!=original:
            raise ValueError('目标文件与原始码字节不同，请先核对冲突。')
        if payload:
            receipt.update(licenseId=payload['licenseId'],issuedAt=payload['issuedAt'])
        elif journal.exists() and receipt.get('state') not in ('prepared','issuing'):
            raise ValueError('已有完成回执但原码缺失，请恢复原文件，不能重新签发。')
        receipt.setdefault('requests',[])
        if not receipt['requests'] or any(receipt['requests'][-1].get(k)!=request[k] for k in ('alias','note','version')):
            receipt['requests'].append(dict(at=now(),alias=request['alias'],note=request['note'],version=request['version']))
        if previous and previous!=str(codefile): receipt['retireFile']=previous
        receipt.update(deliveryVersion=request['version'],targetFile=str(codefile),state='issuing' if payload is None else 'verified-awaiting-ledger')
        save(journal,receipt)
        if not active.exists():
            save(active,dict(kind='issue',scope=scope,receipt=str(journal),target=str(codefile),licenseId=receipt['licenseId']))
        if not pending.exists() and not codefile.exists():
            if original is not None: atomic(pending,original)
            else:
                book.free_row()
                if shutil.disk_usage(self.ledger.parent).free < len(before)*4+2*1024*1024:
                    raise ValueError('台账所在磁盘空间不足，请释放空间后重试。')
                self.phase('调用原协议签发激活码…')
                self.backend.issue(item,vin,pending,receipt['licenseId'],receipt['issuedAt'])
        verification=codefile if codefile.exists() else pending
        self.phase('调用原 verify 核验交付码…')
        payload=self.backend.verify(Path(item['aep']),vin,verification)
        if payload['licenseId']!=receipt['licenseId']: raise ValueError('码与持久事务授权编号不同。')
        if not codefile.exists(): publish(pending,codefile)
        pathmap={str(Path(previous)):str(codefile)} if previous and previous!=str(codefile) else {}
        if found:
            if found[1]['A']!=payload['licenseId'] or code_key(found[1]['N'].encode('ascii'))!=code_key(code_bytes(codefile)):
                raise ValueError('台账与核验后的原码不一致。')
            oldrecord=found[1].get('K','')
            if oldrecord and Path(oldrecord).is_absolute() and oldrecord!=str(journal): pathmap[oldrecord]=str(journal)
            candidate=relocate(before,pathmap,{(found[0],'B'):request['alias'],(found[0],'K'):str(journal)})
            n=found[0]
        else:
            n=book.free_row(); issued=datetime.strptime(payload['issuedAt'],'%Y-%m-%d %H:%M:%S')
            serial=(issued.date()-datetime(1899,12,30).date()).days
            values=[payload['licenseId'],request['alias'],item['label'],item['enhancementId'],item['buildId'],'已签发',serial,'待确认','','',str(journal),'',request['note'],codefile.read_text('ascii').strip()]
            candidate=book.append(n,values)
        if candidate!=before:
            self.phase('准备台账提交及恢复前像…')
            if not (recovery/'ledger-before.xlsx').exists(): atomic(recovery/'ledger-before.xlsx',before)
            staged=recovery/'ledger-next.xlsx'; atomic(staged,candidate)
            receipt.update(state='ledger-prepared',beforeSha256=digest(before),afterSha256=digest(candidate),ledgerRow=n)
            save(journal,receipt)
            if self.ledger.read_bytes()!=before: raise ValueError('台账被其他程序修改；已保留码和恢复资料，请重试。')
            self.phase('提交正式台账，请勿强制退出…')
            commit_workbook(staged,self.ledger)
            if self.ledger.read_bytes()!=candidate: raise ValueError('台账提交后校验失败，保留恢复资料。')
        self.phase('保存受限回执并确认登记结果…')
        receipt.update(state='committed',alias=request['alias'],note=request['note'],lastVerifiedAt=now(),codeFile=str(codefile),ledger=str(self.ledger),ledgerRow=n)
        save(journal,receipt)
        # Only a known prior delivery in this new store may be retired after durable commit.
        if previous and previous!=str(codefile):
            old=Path(previous)
            if old.parent==codefile.parent and old.is_file():
                if code_bytes(old)!=code_bytes(codefile): raise ValueError('旧显示名文件已改变，保留两者请核对。')
                if old.samefile(codefile): os.rename(old,codefile)
                else: old.unlink()
        if receipt.pop('retireFile',None): save(journal,receipt)
        for name in ('ledger-before.xlsx','ledger-next.xlsx','code.pending.txt'):
            (recovery/name).unlink(missing_ok=True)
        active.unlink()
        return dict(label=item['label'],enhancementId=item['enhancementId'],licenseId=payload['licenseId'],
            code=codefile.read_text('ascii').strip(),file=str(codefile),receipt=str(journal),
            ledgerStatus=('已登记（复用原授权）' if found else
                ('已登记（测试包已签发；该构建仍未正式验收）' if item.get('testOnly') else '已登记（已签发；激活待确认）')))


def preview_text(p, technical=False):
    lines=[p.get('vehicleLabel','车型待核对')+'  /  车机系统 '+p['version'],p.get('vehicleReason',''),'VIN：'+p['vin']]
    lines.append('使用人：'+(p['alias'] or '未填写'))
    if p.get('needsAlias') and not p['alias']:lines.append('签发前请补填使用人。')
    if p['note']:lines.append('备注：'+p['note'])
    for i in p['items']:
        lines+=['',i['label'],p.get('authorization',{}).get(i['profile'],{}).get('reason','尚未查询授权记录'),
            '码文件：'+p['outputs'][i['profile']]]
        if i.get('testOnly'):
            lines.append('测试包签发：本构建仍未正式验收；激活码按增强包身份登记。')
        if technical:lines+=['增强 ID：'+i['enhancementId'],'作者指纹：'+i['author'],'制品：'+i['aep'],'构建：'+i['buildId']]
    return '\n'.join(lines)


def terminal(service):
    from product_catalog import describe
    from authorization_lookup import query_text
    def choose(prompt, options):
        keys=list(options)
        for n,key in enumerate(keys,1): print(str(n)+' '+options[key])
        value=input(prompt+'（空输入退出）：').strip()
        if not value: raise EOFError
        if not value.isdigit() or not 1<=int(value)<=len(keys): raise ValueError('请选择列表中的编号。')
        return keys[int(value)-1]
    print('发码中心：普通更新只取包；首次授权/明确恢复才填写VIN。')
    while True:
        try:
            c=Catalog(root=service.root)
            software=choose('选择车型、软件或查询入口',dict({k:c.data['vehicles'][s['vehicle']]['label']+' / '+s['label'] for k,s in c.selectable_software.items()},
                __vin__='查询VIN已有包型（只读、不发码）',__pending__='同步历史资料关联（只更新原清单）'))
            if software=='__vin__':
                print(query_text(service.lookup_vin(input('查询VIN：'))));continue
            if software=='__pending__':
                summary=service.sync_pending()
                print(str(summary['matched'])+'项已对应，'+str(summary['unresolved'])+'项仍待关联；正式台账和原码未修改。');continue
            version=choose('选择车机系统版本',{v['version']:v['version']+(' '+v['reason'] if not v.get('target') else '') for v in c.software[software]['systems']})
            product=choose('选择固定组合',{k:p['label'] for k,p in c.products.items() if p['softwareId']==software})
            rows=c.records(product,version,True)
            if not rows:
                print('没有匹配制品，需要构建/适配；未回落其他版本。');continue
            build=choose('选择软件包',{r['buildId']:r['window']+' '+r['status']+' / '+r['buildId'] for r in rows})
            item=c.delivery_preview(product,version,build);print(describe(item,c))
            action=input('o 打开包目录；a 首次授权/明确恢复；其他键返回：').strip().lower()
            if action=='o':
                c.validate_preview(item);os.startfile(str(Path(item['aep']).parent))
            elif action=='a':
                if not item['signable']: raise ValueError('未正式VIN发行，禁止签发。')
                vin=input('VIN：');alias=input('使用人（首次签发必填）：' if alias_required() else '使用人（可空）：');note=input('备注（可空）：')
                preview=service.preview(vin,[product],alias,note,version,{product:build},vehicle=c.software[software]['vehicle']);print(preview_text(preview))
                if preview['authorization'][product]['action']=='reuse' and not preview['recovering']:
                    print('此包已有授权，使用人维护请从图形界面进入。');continue
                if preview['needsAlias'] and not preview['alias']:continue
                if input('已核对车型和车机版本，输入“确认发码”才处理原授权事务：')!='确认发码': continue
                for result in service.execute(preview,vehicle_confirmed=True):
                    print(result['label'],result['ledgerStatus'],'文件：'+result['file'])
        except EOFError: return
        except Exception as error: print(safe_error(error))


def safe_error(error):
    if isinstance(error,PermissionError): return '文件被占用或无写入权限。请关闭 Excel、检查目录权限后重试；已生成的码保留并将在重试时核验复用。'
    if isinstance(error,OSError): return '本地文件/磁盘操作失败（错误号 '+str(error.errno)+'）。检查空间、路径及权限后重试；不要删除受限回执和已生成码。'
    # Protocol messages never include input VIN/code. Avoid Java errors with filesystem secrets.
    if str(error).startswith('AEP：'): return '原 AEP 校验未通过。请核对 VIN 格式、作者密钥、AEP 身份和码文件；没有登记成功。'
    if isinstance(error,ValueError): return str(error)
    return '处理失败（'+type(error).__name__+'）。保留受限回执，修复依赖/台账后重试；未宣布全流程成功。'

def gui(service, smoke=False):
    from product_ui import gui as product_gui
    return product_gui(service,smoke)


def main():
    global GUI_MODE
    parser=argparse.ArgumentParser(description=__doc__); parser.add_argument('--terminal',action='store_true')
    parser.add_argument('--check',action='store_true'); parser.add_argument('--gui-smoke',action='store_true')
    parser.add_argument('--root',type=Path,default=DEFAULT_ROOT); parser.add_argument('--ledger',type=Path,default=DEFAULT_LEDGER)
    parser.add_argument('--windowless',action='store_true',help='GUI only; never fall back to a hidden terminal')
    args=parser.parse_args()
    GUI_MODE=not args.terminal and not args.check
    try:
        if args.gui_smoke:
            gui(None,True); return 0
        if args.check:
            public=Catalog(root=args.root)
            rows=[]
            for key,p in public.products.items():
                for system in public.software[p['softwareId']]['systems']:
                    rows.extend(public.records(key,system['version'],True))
            print(json.dumps({'status':'ready','packages':[{k:r.get(k) for k in ('product','version','buildId','kind','available','signable','reason')} for r in rows],
                'issued':False,'codesVerified':False,'ledgerWritten':False,'python':sys.executable},ensure_ascii=False,indent=2)); return 0
        service=Service(args.root,args.ledger)
        if args.terminal: terminal(service)
        else:
            try: gui(service,args.gui_smoke)
            except ImportError:
                if args.windowless: raise
                GUI_MODE=False; terminal(service)
            except Exception as error:
                if type(error).__name__=='TclError' and not args.windowless:
                    GUI_MODE=False; terminal(service)
                else: raise
    except Exception as e:
        message=safe_error(e)
        if not args.terminal and not args.check:
            try:
                import tkinter as tk
                from tkinter import messagebox
                window=tk.Tk(); window.withdraw()
                messagebox.showerror('请先关闭台账后重试',message); window.destroy()
            except Exception: pass
        if sys.stdout is not None: print(message)
        return 1
    return 0

if __name__=='__main__': sys.exit(main())
