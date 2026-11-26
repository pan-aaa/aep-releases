"""Exact OOXML path edits; untouched cells, relationships and ZIP members stay intact."""
import io
import re
import zipfile
from pathlib import Path
from xml.sax.saxutils import escape, quoteattr
from ledger_xml import Ledger


def relocate(data, pathmap=None, auth_cells=None):
    book = Ledger(data)
    pathmap, auth_cells = pathmap or {}, auth_cells or {}
    replacements = dict(pathmap)
    for old, new in pathmap.items():
        replacements[old.replace('\\', '/')]=new.replace('\\', '/')
        if Path(old).is_absolute() and Path(new).is_absolute():
            replacements[Path(old).as_uri()]=Path(new).as_uri()
    parts = dict(book.parts)
    permitted = {}
    for sheet, part in book.sheets.items():
        raw = parts[part].decode('utf-8-sig')
        changes = {}
        for n, row in book.rows(sheet).items():
            for col, value in row.items():
                replacement = replacements.get(value)
                if sheet == '授权与激活' and (n, col) in auth_cells:
                    if col not in ('B', 'K'): raise ValueError('仅允许调整授权使用人/回执定位字段。')
                    replacement = auth_cells[(n, col)]
                if replacement is not None and value != str(replacement):
                    if value.startswith('='): raise ValueError('路径迁移不能覆盖公式。')
                    changes[col+str(n)] = str(replacement)
                    permitted[(sheet, n, col)] = str(replacement)
        if changes:
            def cell(match):
                ref = re.search(r'\br="([A-Z]+\d+)"', match.group()).group(1)
                if ref not in changes: return match.group()
                prefix = match.group('p')
                attrs = re.match(r'<[^>]+', match.group()).group().rstrip('/')
                attrs = re.sub(r'\s+t="[^"]*"', '', attrs)
                return attrs+' t="inlineStr"><'+prefix+'is><'+prefix+'t xml:space="preserve">'+escape(changes[ref])+'</'+prefix+'t></'+prefix+'is></'+prefix+'c>'
            pattern = r'<(?P<p>(?:\w+:)?)c\b(?=[^>]*\br="[A-Z]+\d+")[^>]*?(?:/>|>.*?</(?:\w+:)?c>)'
            raw, count = re.subn(pattern, cell, raw, flags=re.S)
            if not count: raise ValueError('路径单元格无法精确更新。')
            parts[part] = (b'\xef\xbb\xbf' if parts[part].startswith(b'\xef\xbb\xbf') else b'')+raw.encode()
    # Native external relationships are changed only for an exact old target.
    changed_rels = set()
    from xml.sax.saxutils import unescape
    for name, value in list(parts.items()):
        if not name.endswith('.rels'): continue
        raw = value.decode('utf-8-sig')
        def target(m):
            old = unescape(m.group(2), {'&quot;':'"','&apos;':"'"})
            if old not in replacements: return m.group()
            return 'Target='+quoteattr(replacements[old])
        edited = re.sub(r'Target=("|\')(.*?)\1', target, raw)
        if edited != raw:
            parts[name] = (b'\xef\xbb\xbf' if value.startswith(b'\xef\xbb\xbf') else b'')+edited.encode()
            changed_rels.add(name)
    if parts == book.parts: return data
    out = io.BytesIO()
    with zipfile.ZipFile(io.BytesIO(data)) as source, zipfile.ZipFile(out, 'w') as dest:
        dest.comment = source.comment
        for info in source.infolist(): dest.writestr(info, parts[info.filename])
    result = out.getvalue()
    check = Ledger(result)
    for sheet in book.sheets:
        oldrows, newrows = book.rows(sheet), check.rows(sheet)
        if oldrows.keys() != newrows.keys(): raise ValueError('路径更新改变了原行集合。')
        for n, row in oldrows.items():
            if row.keys() != newrows[n].keys(): raise ValueError('路径更新改变了原单元格集合。')
            for col, oldvalue in row.items():
                if newrows[n][col] != permitted.get((sheet, n, col), oldvalue):
                    raise ValueError('路径更新影响了未授权的单元格：'+sheet+'!'+col+str(n)+' 原长度'+str(len(oldvalue))+' 新长度'+str(len(newrows[n][col])))
    for part, value in book.parts.items():
        if part not in set(book.sheets.values()) | changed_rels and check.parts[part] != value:
            raise ValueError('路径更新改变了无关原生内容。')
    return result
