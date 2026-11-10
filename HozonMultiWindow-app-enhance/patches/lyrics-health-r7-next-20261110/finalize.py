"""Use the reviewed finalizer against the new composite reception and actual generation."""
from pathlib import Path
import hashlib

ROOT = Path(__file__).resolve().parents[2]
source = ROOT / 'patches/lyrics-health-next-20261110/finalize.py'
raw = source.read_bytes()
if hashlib.sha256(raw).hexdigest() != 'a368ea8719116cd6a744e9be8b02669a8a6b27e2ef4cff30b1898abc1ee21d3c':
    raise ValueError('Reviewed integration finalizer changed')
exec(compile(raw, str(__file__), 'exec'))
