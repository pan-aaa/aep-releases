"""Local readable delivery names; stable identities stay in restricted records."""
from pathlib import Path
import hashlib
import os
import re
import unicodedata
from itertools import islice

from settings import defaults
DEFAULT_STORAGE = defaults()['storage']
IGNORE_BYTES = b'/.\xe8\xae\xb0\xe5\xbd\x95/\n/.\xe4\xba\x8b\xe5\x8a\xa1/\n*.lock\n~$*\n*.next\n*.staged*\n*.before*\n'
from product_catalog import definitions
FOLDERS = {key:p.get('storageFolder',p['deliveryLabel']) for key,p in definitions().get('products',{}).items()}
MAX_FILES = 10000
REMOVED_FOLDER = '台账已移除'
REMOVED_PREFIX = '台账已移除_'


def identity(author, enhancement_id, vin):
    return hashlib.sha256((author+'\0'+enhancement_id+'\0'+vin).encode()).hexdigest()


def version_label(version):
    if not isinstance(version, str) or not re.fullmatch(r"[0-9]{1,4}(?:\.[0-9]{1,4}){2}", version):
        raise ValueError("请明确选择或填写车机系统版本号（例如 1.2.1）。")
    return version


def filename(alias, vin, version, package_label, allowed_labels=None):
    allowed_labels=(set(FOLDERS.values())|{p['deliveryLabel'] for p in definitions()['products'].values()}) if allowed_labels is None else allowed_labels
    if package_label not in allowed_labels: raise ValueError("未知交付包型，不能构造文件名。")
    if re.search(r'[<>:"/\\|?*\x00-\x1f]',package_label) or package_label in ('.','..') or package_label!=package_label.rstrip(' .'):
        raise ValueError('交付包型含非法路径字符。')
    version = version_label(version)
    if not re.fullmatch(r'[A-Z0-9]{17}', vin):
        raise ValueError('文件名 VIN 必须先通过原 VIN 规范化。')
    name = unicodedata.normalize('NFC', alias.strip())
    name = re.sub(r'[<>:"/\\|?*\x00-\x1f]', '_', name).rstrip(' .')
    if re.fullmatch(r'(CON|PRN|AUX|NUL|COM[1-9¹²³]|LPT[1-9¹²³])(?:\..*)?', name, re.I):
        name = '_'+name
    # UTF-16 units match Windows limits. Preserve a deterministic suffix when shortened.
    if len(name.encode('utf-16-le'))//2 > 64:
        suffix = '~'+hashlib.sha256(name.encode()).hexdigest()[:8]
        prefix = ''
        for c in name:
            if len((prefix+c).encode('utf-16-le'))//2 > 55: break
            prefix += c
        name = prefix.rstrip(' .')+suffix
    return (name+'_' if name else '')+vin+'_'+version+'_'+package_label+'.txt'


def plain(path):
    path = Path(path)
    if path.is_symlink() or (path.exists() and getattr(path.stat(), 'st_file_attributes', 0) & 0x400):
        raise ValueError('授权存储路径包含链接/重解析点，停止处理。')
    return path


def code_bytes(path):
    path = plain(path)
    if not path.is_file() or path.stat().st_size > 32768:
        raise ValueError('码文件缺失或超过原协议大小上限。')
    return path.read_bytes()


def code_key(data):
    text = data.decode('ascii')
    if text.startswith('AEA2-'):
        return re.sub(r'[ \t\r\n\f\v-]', '', text)
    return text.strip()  # Injected non-signing backend used only by isolated exercises.


def publish(source, target):
    """Same-volume exclusive publication. Existing different bytes are never replaced."""
    source, target = plain(source), plain(target)
    data = code_bytes(source)
    if target.exists():
        if code_bytes(target) != data:
            raise ValueError('目标文件已存在且字节不同；保留两者，请先核对冲突。')
        return
    # Windows rename refuses an existing destination; no replace/overwrite API here.
    if os.name == 'nt': os.rename(source, target)
    else:
        os.link(source, target)
        source.unlink()


def bounded(directory):
    items=list(islice(Path(directory).iterdir(),MAX_FILES+1))
    if len(items)>MAX_FILES: raise ValueError('授权资料超过有界盘点上限。')
    return items


def legacy_files(root):
    """Only licenses/*.txt, one batch level, and known offline-tool/profile/scope files."""
    root = plain(Path(root))
    if not root.exists(): return [], []
    files, receipts = [], []
    entries = bounded(root)
    if len(entries) > MAX_FILES: raise ValueError('旧授权根超过有界盘点上限，请先人工核对。')
    for p in sorted(entries):
        plain(p)
        if p.is_file() and p.suffix.lower() == '.txt': files.append(p)
        elif p.is_dir() and p.name != 'offline-tool':
            children = bounded(p)
            if len(children) > MAX_FILES: raise ValueError('旧授权批次超过盘点上限。')
            for child in sorted(children):
                plain(child)
                if child.is_file() and child.suffix.lower() == '.txt': files.append(child)
                if len(files)>MAX_FILES: raise ValueError('旧授权文件超过有界盘点上限。')
    old = root/'offline-tool'
    if old.exists():
        plain(old)
        if (old/'transaction/active.json').exists():
            raise ValueError('旧工具仍有活动恢复事务，请先使用原工具完成恢复。')
        for profile in FOLDERS:
            folder = plain(old/profile)
            if not folder.exists(): continue
            scopes = bounded(folder)
            if len(scopes) > MAX_FILES: raise ValueError('旧工具身份数量超过盘点上限。')
            for scope in sorted(scopes):
                plain(scope)
                if not scope.is_dir(): continue
                for name in ('code.txt', 'receipt.json'):
                    path = plain(scope/name)
                    if path.exists(): (files if name == 'code.txt' else receipts).append(path)
                    if len(files)+len(receipts)>MAX_FILES: raise ValueError('旧授权资料超过有界盘点上限。')
    if len(files)+len(receipts) > MAX_FILES: raise ValueError('旧授权资料超过有界盘点上限。')
    return files, receipts


class Store:
    def __init__(self, root, folders=None, labels=None):
        self.root = plain(Path(root))
        self.folders = dict(FOLDERS if folders is None else folders)
        self.labels = dict(({key:p['deliveryLabel'] for key,p in definitions()['products'].items()} if folders is None else folders) if labels is None else labels)
        self.records = plain(self.root/'.记录')
        self.transaction = plain(self.root/'.事务')
        self.archive = plain(self.root/REMOVED_FOLDER)
        self.vehicle_journal = self.transaction/'vehicle.json'

    def archived_code(self, original):
        original=plain(Path(original))
        if (original.parent.parent!=self.root or original.parent.name not in self.folders.values()
                or original.suffix.lower()!='.txt' or original.parent==self.archive):
            raise ValueError('原码路径与交付目录不匹配。')
        plain(original.parent)
        return plain(plain(self.archive)/(REMOVED_PREFIX+original.name))

    def initialize(self, restrict):
        # Check the existing ancestors before ACL or directory creation.
        for p in (self.root, *self.root.parents): plain(p)
        restrict(self.root)
        restrict(self.records)
        restrict(self.transaction)
        ignore = self.root/'.gitignore'
        if not ignore.exists():
            with ignore.open('xb') as f: f.write(IGNORE_BYTES); f.flush(); os.fsync(f.fileno())
        elif ignore.read_bytes() != IGNORE_BYTES:
            raise ValueError('激活码根的 Git 排除规则发生变化，请维护者核对。')

    def code(self, profile, vin, alias, version):
        folder = plain(self.root/self.folders[profile])
        path = plain(folder/filename(alias, vin, version, self.labels[profile], self.labels.values()))
        if path.parent != folder: raise ValueError('交付路径越界。')
        return path

    def record(self, scope):
        if not re.fullmatch('[0-9a-f]{64}', scope): raise ValueError('内部身份键无效。')
        return plain(self.records/(scope+'.json'))

    def check_owner(self, target, scope, load):
        records = [p for p in bounded(self.records) if p.suffix=='.json']
        if len(records) > MAX_FILES: raise ValueError('受限回执数量超过有界检查上限。')
        for p in records:
            plain(p)
            if p.stem == scope: continue
            old = load(p).get('codeFile')
            if old and os.path.normcase(str(Path(old))) == os.path.normcase(str(target)):
                raise ValueError('该文件名已关联另一稳定身份，不能覆盖。')
