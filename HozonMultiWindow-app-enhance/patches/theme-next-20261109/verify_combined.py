"""Reuse the unchanged combined real SDK/OEM ABI check, storing this run separately."""
from pathlib import Path
import hashlib

HERE = Path(__file__).resolve().parent
source = HERE.parent / 'media-next-20261108/verify_combined.py'
data = source.read_bytes()
expected = '31cf21bf29e708bab9207813a77570ccabe6b8b53a32e406ddb15d6b41ee65aa'
if hashlib.sha256(data).hexdigest() != expected:
    raise ValueError('Previous combined checker changed')
# The previous checker is retained; only its receipt lookup is redirected.
code = data.decode('utf-8').replace("read_json(HERE/'NETEASE-INTEGRATION.json')",
    "read_json(HERE.parent/'media-next-20261108/NETEASE-INTEGRATION.json')")
exec(compile(code, str(__file__), 'exec'))
