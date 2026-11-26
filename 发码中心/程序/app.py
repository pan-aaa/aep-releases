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
from storage import Store, DEFAULT_STORAGE, identity, legacy_files, code_bytes, code_key, publish, plain

PROFILES = {'full': ('完整增强＋采集','com.hozonauto.multiwindow'),
            'sr': ('SR增强','com.hozonauto.multiwindow.sr-sample'),
            'music': ('音乐增强','com.hozonauto.multiwindow.music-enhancement')}
from settings import defaults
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

    def inspect(self, path):
        with self.session() as crypto:
            h = self.protocol.parse_aep(path,crypto)['metadata']
            profile = load(self.root/'.local/aep/author-profile.json')
            der = self.protocol.b64(h['author']['publicKey'],'author.publicKey')
            if h['author'] != profile['author']:
                # Optional author display fields may change, key and ID may not.
                if any(h['author'].get(k) != profile['author'].get(k) for k in ('id','publicKey')):
                    raise ValueError('AEP 与原作者资料不一致，停止发码。')
            key = self.root/'.local/aep/author-private.pem'
            if not key.is_file(): raise ValueError('缺少原作者私钥，请从自己的受限备份恢复；不能新建作者替代。')
            # This is a key consistency challenge, never an activation/license frame.
            challenge = b'OFFLINE-TOOL-KEY-CHECK\0' + os.urandom(32)
            crypto.verify(der, challenge, crypto.sign(key,challenge))
            return h, digest(der)

    def decode(self, code): return self.api.decode_code(code)[1]

    def verify(self, aep, vin, codefile):
        with self.session() as crypto:
            args = SimpleNamespace(aep=aep,vin=vin,code_file=codefile)
            with contextlib.redirect_stdout(io.StringIO()): self.api.verify(args,crypto)
        return self.decode(codefile.read_text('ascii'))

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
        count=len(load(index).get('items',[])) if index.exists() else 0
        return str(count)+'项待关联，仍在原位置' if count else '无待关联旧码'

    def catalog(self, profiles=None):
        self.phase('读取台账中的已接收制品…')
        book=Ledger(self.ledger.read_bytes()); releases=book.rows('产物'); assets=book.rows('附件摘要')
        items={}
        for profile,(label,eid) in PROFILES.items():
            if profiles is not None and profile not in profiles: continue
            metadata=load(self.root/f'metadata/profiles/{profile}/aep.json')
            if metadata.get('enhancementId')!=eid or metadata.get('activationMode')!='vin':
                raise ValueError('维护元数据身份不符：'+label)
            options=[]
            for n,row in assets.items():
                if row.get('C')!='AEP' or row.get('I')!='本地在册': continue
                build=row.get('B')
                if not any(r.get('B')==build and r.get('D')==eid for r in releases.values()): continue
                try: path=book.asset_path(n,self.root,profile)
                except ValueError: continue
                options.append((build,row,path))
            if not options: raise ValueError('没有找到已接收的 '+label+' AEP，请完成归集并登记原生文件链接。')
            build,row,path=max(options,key=lambda x:x[0])
            # Never infer identity from filenames/version; compare bytes, signed header, metadata and ledger.
            self.phase('核对 '+label+' 制品摘要…')
            if path.stat().st_size!=int(row['E']) or self.backend.protocol.sha256(path)!=row['F']:
                raise ValueError(label+' AEP 与正式台账摘要不一致。')
            self.phase('核验 '+label+' AEP 身份及作者资料…')
            h,fingerprint=self.backend.inspect(path)
            if h.get('enhancementId')!=eid or h.get('activationMode')!='vin' or h.get('package')!=metadata['package'] or h.get('releaseId')!=build:
                raise ValueError(label+' AEP 身份/发行与维护资料或台账不一致。')
            items[profile]=dict(profile=profile,label=label,enhancementId=eid,buildId=build,aep=str(path),sha256=row['F'],author=fingerprint)
        return items

    def preview(self, vin, profiles, alias='', note=''):
        self.phase('检查输入及台账占用…')
        vin=self.backend.normalize(vin)
        if not profiles or any(p not in PROFILES for p in profiles): raise ValueError('请至少选择一个包型。')
        for text in (alias,note):
            if len(text)>1000 or any(ord(c)<32 and c not in '\t\r\n' for c in text): raise ValueError('使用人/备注过长或含控制字符。')
        with workbook_guard(self.ledger):
            catalog=self.catalog(profiles)
        items=[catalog[p] for p in dict.fromkeys(profiles)]
        return dict(vin=vin,alias=alias.strip(),note=note.strip(),items=items,
            outputs={i['profile']:str(self.store.code(i['profile'],vin,alias)) for i in items})

    def _find(self, book, item, vin):
        matches=[]
        for n,row in book.auth.items():
            if row.get('D')!=item['enhancementId'] or not row.get('N'): continue
            try: payload=self.backend.decode(row['N'])
            except ValueError:
                raise ValueError('同包已有台账码格式异常，请修复原记录后再发码。') from None
            if payload.get('vin')==vin and payload.get('authorKeyFingerprint')==item['author']:
                matches.append((n,row,payload))
        if len(matches)>1: raise ValueError('同作者/增强ID/VIN 已有多条授权，需先核对重复记录。')
        if matches: return matches[0]
        return None

    def execute(self, preview):
        """Only called after explicit GUI/terminal confirmation. One durable transaction per scope."""
        self.phase('获取发码锁并检查台账占用…')
        results=[]
        with file_guard(self.ledger.with_suffix('.offline-license.lock')), workbook_guard(self.ledger):
            # Re-read catalog after confirmation/locking; detect concurrent artifact changes.
            current=self.catalog([i['profile'] for i in preview['items']])
            if any(current[i['profile']]!=i for i in preview['items']):
                raise ValueError('制品在预览后发生变化，请重新预览确认。')
            for item in preview['items']:
                self.phase('处理 '+item['label']+' 授权…')
                results.append(self._one(item,preview))
        return results

    def _one(self,item,request):
        vin=request['vin']; before=self.ledger.read_bytes(); book=Ledger(before)
        scope=identity(item['author'],item['enhancementId'],vin)
        codefile=self.store.code(item['profile'],vin,request['alias'])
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
        if not receipt['requests'] or any(receipt['requests'][-1].get(k)!=request[k] for k in ('alias','note')):
            receipt['requests'].append(dict(at=now(),alias=request['alias'],note=request['note']))
        if previous and previous!=str(codefile): receipt['retireFile']=previous
        receipt.update(targetFile=str(codefile),state='issuing' if payload is None else 'verified-awaiting-ledger')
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
            code=codefile.read_text('ascii').strip(),file=str(codefile),receipt=str(journal),ledgerStatus='已登记（复用原授权）' if found else '已登记（已签发；激活待确认）')


def preview_text(p):
    return '\n'.join(['VIN：'+p['vin'],'使用人/代号：'+p['alias'],'备注：'+p['note'],'']+
        [i['label']+'\n增强 ID：'+i['enhancementId']+'\n作者指纹：'+i['author']+'\n制品：'+i['aep']+'\n构建：'+i['buildId']+'\n码文件：'+p['outputs'][i['profile']] for i in p['items']])

def terminal(service):
    print('离线发码。完整 VIN/码仅显示在本机；请勿复制终端内容到公开日志。')
    print(service.pending_text()+'；受限清单：'+str(service.store.records/'待关联.json'))
    while True:
        try:
            vin=input('VIN（空输入退出）：')
            if not vin: return
            alias=input('使用人/车辆代号（可空）：'); note=input('备注（可空）：')
            selected=input('包型 1完整增强＋采集 2 SR增强 3音乐增强，可输入 1,2,3：')
            mapping={'1':'full','2':'sr','3':'music'}
            profiles=[mapping[x.strip()] for x in selected.split(',')]
            p=service.preview(vin,profiles,alias,note); print(preview_text(p))
            if input('确认后将签发/复用并登记正式台账。输入“确认发码”继续：')!='确认发码': continue
            for r in service.execute(p):
                print(r['label'],r['ledgerStatus'],'\n激活码：'+r['code']+'\n文件：'+r['file']+'\n回执：'+r['receipt'])
                action=input('输入 o 打开码文件，d 打开目录，其他键继续：').lower()
                if action=='o': os.startfile(r['file'])
                elif action=='d': os.startfile(str(Path(r['file']).parent))
        except Exception as e: print(safe_error(e))

def safe_error(error):
    if isinstance(error,PermissionError): return '文件被占用或无写入权限。请关闭 Excel、检查目录权限后重试；已生成的码保留并将在重试时核验复用。'
    if isinstance(error,OSError): return '本地文件/磁盘操作失败（错误号 '+str(error.errno)+'）。检查空间、路径及权限后重试；不要删除受限回执和已生成码。'
    # Protocol messages never include input VIN/code. Avoid Java errors with filesystem secrets.
    if str(error).startswith('AEP：'): return '原 AEP 校验未通过。请核对 VIN 格式、作者密钥、AEP 身份和码文件；没有登记成功。'
    if isinstance(error,ValueError): return str(error)
    return '处理失败（'+type(error).__name__+'）。保留受限回执，修复依赖/台账后重试；未宣布全流程成功。'

def gui(service, smoke=False):
    import tkinter as tk
    from tkinter import ttk,messagebox
    window=tk.Tk(); window.title('离线激活码工具'); window.geometry('850x760')
    frame=ttk.Frame(window,padding=14); frame.pack(fill='both',expand=True)
    inputs=[]; form=[]
    for label in ('VIN（必填）','使用人/车辆代号（可选）','备注（可选）'):
        ttk.Label(frame,text=label).pack(anchor='w'); field=ttk.Entry(frame); field.pack(fill='x',pady=3); inputs.append(field); form.append(field)
    choices={}
    for key,(label,_) in PROFILES.items():
        var=tk.BooleanVar(); choices[key]=var
        check=ttk.Checkbutton(frame,text=label,variable=var); check.pack(anchor='w'); form.append(check)
    ttk.Label(frame,text='先预览，再确认。普通更新自动核验并复用已有有效授权。').pack(anchor='w',pady=7)
    status=tk.StringVar(value='就绪：填写信息并选择包型。')
    ttk.Label(frame,textvariable=status).pack(anchor='w')
    progress=ttk.Progressbar(frame,mode='indeterminate'); progress.pack(fill='x',pady=4)
    output=tk.Text(frame,wrap='word',height=24); output.pack(fill='both',expand=True)
    state={'preview':None,'results':[],'busy':False,'closing':False}
    events=queue.Queue()
    def callback_error(kind,error,traceback):
        gui_diagnostic('callback',error)
        messagebox.showerror('界面操作失败',safe_error(error),parent=window)
    window.report_callback_exception=callback_error
    if service:
        pending=ttk.Frame(frame); pending.pack(fill='x')
        ttk.Label(pending,text=service.pending_text()).pack(side='left')
        def open_pending():
            index=service.store.records/'待关联.json'
            if index.exists(): os.startfile(str(index))
        pending_button=ttk.Button(pending,text='打开待关联清单',command=open_pending)
        pending_button.pack(side='left',padx=6); form.append(pending_button)
    def show(text): output.delete('1.0','end'); output.insert('1.0',text)
    def set_busy(busy):
        state['busy']=busy
        for control in form: control.configure(state='disabled' if busy else 'normal')
        confirm.configure(state='normal' if not busy and state['preview'] else 'disabled')
        if busy: progress.start(12)
        else: progress.stop(); progress.configure(value=0)
    def start(kind, work):
        if state['busy']: return
        state['preview']=None; set_busy(True)
        status.set('准备预览…' if kind=='preview' else '准备签发／复用与登记…')
        def worker():
            # This thread sends data only. All Tk calls stay in poll() on the main thread.
            service.progress=lambda text:events.put(('phase',text))
            try: result=work(); completion=('done',(kind,result))
            except Exception as error: completion=('error',(kind,error))
            finally: service.progress=None
            events.put(completion)
        # Non-daemon: a normal window close must not abandon a commit halfway through.
        try: threading.Thread(target=worker,name='offline-license-operation',daemon=False).start()
        except Exception as error: events.put(('error',(kind,error)))
    def preview():
        if state['busy']: return
        snapshot=(inputs[0].get(),[k for k,v in choices.items() if v.get()],inputs[1].get(),inputs[2].get())
        state['results']=[]
        start('preview',lambda:service.preview(*snapshot))
    def issue():
        if state['busy']: return
        p=state['preview']
        if not p: return
        try:
            same=(service.backend.normalize(inputs[0].get())==p['vin'] and inputs[1].get().strip()==p['alias']
                and inputs[2].get().strip()==p['note'] and [k for k,v in choices.items() if v.get()]==[i['profile'] for i in p['items']])
        except Exception as error:
            changed(); messagebox.showerror('请重新预览',safe_error(error),parent=window); return
        if not same:
            changed(); messagebox.showinfo('请重新预览','输入在预览后发生变化，请先重新预览。',parent=window); return
        if not messagebox.askyesno('明确确认发码',preview_text(p)+'\n\n确认签发/复用这些包并登记正式台账？',parent=window): return
        start('issue',lambda:service.execute(p))
    def poll():
        try:
            while True:
                event,value=events.get_nowait()
                if event=='phase':
                    status.set(('完成后关闭；' if state['closing'] else '')+value); continue
                kind,value=value
                if event=='done' and kind=='preview':
                    state['preview']=value; show(preview_text(value));status.set('预览完成；核对后确认。')
                elif event=='done':
                    state['results']=value
                    show('\n\n'.join(r['label']+'\n'+r['ledgerStatus']+'\n激活码：\n'+r['code']+'\n文件：'+r['file']+'\n受限回执：'+r['receipt'] for r in value))
                    status.set('核验、台账与回执均已完成。')
                else:
                    state['preview']=None;status.set('本次未全部完成；请按提示处理后重试。')
                set_busy(False)
                if event=='error':
                    logged=gui_diagnostic(kind,value)
                    detail=safe_error(value)
                    if not logged: detail+='\n诊断日志无法写入，请检查程序目录的权限或空间。'
                    if kind=='issue': detail+='\n多包可能已有部分完成；重试会核验复用。请保留码文件和恢复资料。'
                    messagebox.showerror('尚未发码' if kind=='preview' else '未全部完成',detail,parent=window)
                elif kind=='issue':
                    messagebox.showinfo('完成','原 verify 与正式台账提交均已成功。车端激活状态仍待确认。',parent=window)
                if state['closing']: window.destroy(); return
        except queue.Empty: pass
        window.after(40,poll)
    actions=ttk.Frame(frame); actions.pack(fill='x',pady=9)
    preview_button=ttk.Button(actions,text='预览',command=preview); preview_button.pack(side='left'); form.append(preview_button)
    confirm=ttk.Button(actions,text='确认生成/复用并登记',command=issue,state='disabled'); confirm.pack(side='left',padx=6)
    def copy():
        if state['results']: window.clipboard_clear(); window.clipboard_append('\n\n'.join(r['label']+'\n'+r['code'] for r in state['results']))
    copy_button=ttk.Button(actions,text='复制全部结果',command=copy);copy_button.pack(side='left');form.append(copy_button)
    def open_result(folder=False):
        if state['results']:
            for r in state['results']: os.startfile(str(Path(r['file']).parent) if folder else r['file'])
    for label,command in (('打开码文件',open_result),('打开所在目录',lambda:open_result(True))):
        button=ttk.Button(actions,text=label,command=command);button.pack(side='left',padx=6);form.append(button)
    def changed(*_):
        if not state['busy']: state['preview']=None;confirm.configure(state='disabled')
    def close():
        if not state['busy']: window.destroy(); return
        if not state['closing'] and messagebox.askyesno('正在处理',
                '当前操作不能中途取消。是否等待本次完成或报错后自动关闭？\n请勿通过任务管理器强制结束；异常中断后须按原身份重试恢复。',parent=window):
            state['closing']=True;status.set('已请求完成后关闭；当前操作继续，恢复资料保留原规则。')
    for field in inputs: field.bind('<KeyRelease>',changed)
    for v in choices.values(): v.trace_add('write',changed)
    window.protocol('WM_DELETE_WINDOW',close)
    window.after(40,poll)
    if smoke: window.after(300,window.destroy)
    window.mainloop()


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
        # User requirement: fail before initializing business state or opening the form.
        with workbook_guard(args.ledger): pass
        service=Service(args.root,args.ledger)
        if args.check:
            items=service.catalog()
            print(json.dumps({'status':'ready','profiles':[{k:v for k,v in i.items() if k!='author'} for i in items.values()],
                'issued':False,'ledgerWritten':False,'python':sys.executable},ensure_ascii=False,indent=2)); return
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
