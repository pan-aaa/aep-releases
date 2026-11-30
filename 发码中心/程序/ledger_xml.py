"""Narrow native OOXML adapter. No workbook round trip or extra dependencies."""
import io
import posixpath
import re
import zipfile
import xml.etree.ElementTree as ET
from xml.sax.saxutils import escape
from pathlib import Path
from urllib.parse import unquote, urlparse

NS = {'m': 'http://schemas.openxmlformats.org/spreadsheetml/2006/main'}
RID = '{http://schemas.openxmlformats.org/officeDocument/2006/relationships}id'
HEADERS = ['授权编号','车辆代号','包型','增强 ID','对应构建 ID','发码状态','发码日期','激活状态','激活日期','激活证据编号','受限记录编号','原授权编号','备注','激活码原文']

class Ledger:
    def __init__(self, data):
        self.data = data
        with zipfile.ZipFile(io.BytesIO(data)) as z:
            self.parts = {x: z.read(x) for x in z.namelist()}
        rels = ET.fromstring(self.parts['xl/_rels/workbook.xml.rels'])
        targets = {r.get('Id'): r.get('Target') for r in rels}
        self.sheets = {}
        for s in ET.fromstring(self.parts['xl/workbook.xml']).findall('m:sheets/m:sheet', NS):
            t = targets[s.get(RID)]
            self.sheets[s.get('name')] = t.lstrip('/') if t.startswith('/') else posixpath.normpath('xl/' + t)
        if set(self.sheets) != {'包型与流程','产物','附件摘要','授权与激活'}:
            raise ValueError('正式台账必须保留原四个工作表，请核对文件。')
        self.strings = []
        if 'xl/sharedStrings.xml' in self.parts:
            self.strings = [''.join(t.text or '' for t in s.findall('.//m:t', NS)) for s in ET.fromstring(self.parts['xl/sharedStrings.xml'])]
        self.auth = self.rows('授权与激活')
        if [self.auth.get(6, {}).get(c, '') for c in 'ABCDEFGHIJKLMN'] != HEADERS:
            raise ValueError('授权表列结构已变化，停止写入；请更新列适配。')
        tables = [ET.fromstring(v) for k,v in self.parts.items() if k.startswith('xl/tables/') and k.endswith('.xml')]
        table = next((t for t in tables if t.get('name') == 'LicenseActivationRegister'), None)
        if table is None or not re.fullmatch(r'A6:N\d+', table.get('ref','')):
            raise ValueError('原授权表范围无法识别。')
        self.end = int(table.get('ref').split('N')[1])

    def rows(self, sheet):
        result = {}
        for row in ET.fromstring(self.parts[self.sheets[sheet]]).findall('m:sheetData/m:row', NS):
            values = {}
            for c in row.findall('m:c', NS):
                v = c.findtext('m:v', '', NS)
                if c.get('t') == 's': v = self.strings[int(v)]
                if c.get('t') == 'inlineStr': v = ''.join(t.text or '' for t in c.findall('.//m:t', NS))
                if c.find('m:f', NS) is not None: v = '=' + c.findtext('m:f', '', NS)
                values[re.sub(r'\d','',c.get('r'))] = v
            result[int(row.get('r'))] = values
        return result

    def asset_path(self, row, root, folder, canonical=None):
        if canonical is not None:
            # The caller already matched base/build/enhancement/hash in the catalog.
            # Resolve this one registered filename only; never search another version.
            name=self.rows('附件摘要')[row]['D']
            p=Path(canonical).resolve();root=Path(root).resolve()
            if Path(name).name!=name or p.name!=name or not p.is_relative_to(root) or not p.is_file():
                raise ValueError('所选制品与台账附件文件名或精确路径不一致，请先完成原归集。')
            return p
        part = self.sheets['附件摘要']
        relpart = posixpath.dirname(part) + '/_rels/' + posixpath.basename(part) + '.rels'
        rels = {r.get('Id'): r.get('Target') for r in ET.fromstring(self.parts[relpart])} if relpart in self.parts else {}
        for h in ET.fromstring(self.parts[part]).findall('m:hyperlinks/m:hyperlink', NS):
            if h.get('ref') == 'D' + str(row):
                target = rels.get(h.get(RID), '')
                if target.startswith('file:'):
                    p = unquote(urlparse(target).path).lstrip('/')
                    if Path(p).is_file(): return Path(p)
        name = self.rows('附件摘要')[row]['D']
        if Path(name).name != name: raise ValueError('附件文件名不安全。')
        p = root / 'out' / folder / name
        if p.is_file(): return p
        raise ValueError('已登记 AEP 未在中央目录找到，请先完成制品归集/修复台账链接。')

    def free_row(self):
        for n in range(7, self.end + 1):
            if n in self.auth and not any(self.auth[n].values()): return n
        raise ValueError('授权表预留行已满，请维护者扩展现有表范围后重试。')

    def append(self, n, values):
        if len(values) != 14 or any(self.auth.get(n, {}).values()):
            raise ValueError('目标授权行并非空白，停止写入。')
        part = self.sheets['授权与激活']
        raw = self.parts[part].decode('utf-8-sig')
        pat = re.compile(r'<(?P<p>(?:\w+:)?)row\b(?=[^>]*\br="' + str(n) + r'")[^>]*(?:/>|>.*?</(?:\w+:)?row>)', re.S)
        matches = list(pat.finditer(raw))
        if len(matches) != 1: raise ValueError('授权行 XML 结构无法安全更新。')
        m = matches[0]; prefix = m.group('p'); old = m.group()
        attrs = re.match(r'<[^>]+', old).group().rstrip('/')
        cells = []
        for col, value in zip('ABCDEFGHIJKLMN', values):
            cell = re.search(r'<(?:\w+:)?c\b[^>]*\br="' + col + str(n) + r'"[^>]*', old)
            style = re.search(r'\bs="(\d+)"', cell.group()) if cell else None
            a = f' r="{col}{n}"' + (f' s="{style[1]}"' if style else '')
            if col == 'G': cells.append(f'<{prefix}c{a}><{prefix}v>{int(value)}</{prefix}v></{prefix}c>')
            else:
                text = str(value)
                if any(ord(c)<32 and c not in '\t\r\n' for c in text): raise ValueError('输入含 Excel 不支持的控制字符。')
                cells.append(f'<{prefix}c{a} t="inlineStr"><{prefix}is><{prefix}t xml:space="preserve">{escape(text)}</{prefix}t></{prefix}is></{prefix}c>')
        replacement = attrs + '>' + ''.join(cells) + f'</{prefix}row>'
        changed = (raw[:m.start()] + replacement + raw[m.end():]).encode('utf-8')
        if self.parts[part].startswith(b'\xef\xbb\xbf'): changed = b'\xef\xbb\xbf' + changed
        out = io.BytesIO()
        with zipfile.ZipFile(io.BytesIO(self.data)) as source, zipfile.ZipFile(out, 'w') as dest:
            dest.comment = source.comment
            for entry in source.infolist(): dest.writestr(entry, changed if entry.filename == part else self.parts[entry.filename])
        result = out.getvalue(); check = Ledger(result)
        if [check.auth[n].get(c, '') for c in 'ABCDEFGHIJKLMN'] != [str(v) for v in values]:
            raise ValueError('保存后授权行核对失败。')
        if any(check.parts[k] != v for k,v in self.parts.items() if k != part):
            raise ValueError('保存影响了授权表外的原生内容。')
        if any(v != check.auth.get(i) for i,v in self.auth.items() if i != n):
            raise ValueError('其他授权行意外改变。')
        return result
