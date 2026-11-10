"""Keep the already reviewed host verifier while relocating only its output directory."""
from pathlib import Path
import hashlib

ROOT = Path(__file__).resolve().parents[2]
source = ROOT / 'patches/lyrics-health-next-20261110/verify_combined.py'
raw = source.read_bytes()
if hashlib.sha256(raw).hexdigest() != 'e8288cc90783047a778d95700500c8ee67a629e3399b01efbc0ade844c89c864':
    raise ValueError('Reviewed combined verifier changed')
exec(compile(raw, str(__file__), 'exec'))
