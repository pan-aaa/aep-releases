"""Reuse the immutable host/SDK verifier with this stage's actual generated closure."""
from pathlib import Path
import hashlib

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
source = ROOT / 'patches/intro-preview-next-20261109/verify_combined.py'
raw = source.read_bytes()
if hashlib.sha256(raw).hexdigest() != '0d73fa12f8c876398b70ee4d15fa75f31b0dbab1e2be31c73c92e5ec44a4973d':
    raise ValueError('Existing host/SDK verifier changed')
exec(compile(raw, str(__file__), 'exec'))
