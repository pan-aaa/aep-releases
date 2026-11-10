"""Adapt a read-only historical isolated builder to this candidate's paths."""
from pathlib import Path
import sys
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent
s=(B/'inputs/patches/sr-position-observer-candidate-20261110-r2/build.py').read_text('utf-8')
s=s.replace("B/'inputs/metadata/local-tools.json'","B/'inputs/patches/sr-position-observer-candidate-20261110-r2/inputs/metadata/local-tools.json'")
s=s.replace("B/'position-writer.java.txt'","B/'observation-writer.java.txt'")
s=s.replace("('TurnDiagnostics','SrSurfacePositionDiagnostics')","('TurnDiagnostics','SrSurfacePositionDiagnostics','SrRoutingDiagnostics')")
(B/'build.py').write_text(s,encoding='utf-8')
print('configured isolated builder')
