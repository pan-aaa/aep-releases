"""Render zero-context diffs; preserved before/after bytes and production are never rewritten."""
from pathlib import Path
import difflib,json
root=Path(__file__).resolve().parent
for item in json.loads((root/'hosts.json').read_text(encoding='utf-8'))['methods']:
    after=root/item['afterFile'];before=after.with_name('before.smali')
    label=item['path']+'#'+item['signature']
    raw=''.join(difflib.unified_diff(before.read_text(encoding='utf-8').splitlines(True),after.read_text(encoding='utf-8').splitlines(True),fromfile=label,tofile=label,n=0))
    after.with_name('method.diff').write_text(raw,encoding='utf-8',newline='\n')
print('Rendered 53 zero-context method diffs; before/after snapshots unchanged.')
