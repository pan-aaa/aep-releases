"""Run the existing production ABI/assembly verifier in this integration directory."""
from pathlib import Path
import hashlib

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
original = ROOT / 'patches/intro-preview-next-20261109/verify_combined.py'
expected = '0d73fa12f8c876398b70ee4d15fa75f31b0dbab1e2be31c73c92e5ec44a4973d'
raw = original.read_bytes()
assert hashlib.sha256(raw).hexdigest() == expected, 'Existing verifier changed'
exec(compile(raw, str(__file__), 'exec'))
