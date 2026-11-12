"""Adapt the accepted SDK/ABI/API28 roundtrip to the fixed diagnostic-only generated closure."""
from pathlib import Path
P=Path(__file__).resolve().parent
R=P.parent.parent
original=R/'patches/media-candidate-fusion-preflight-20261112-r2/validate_combined.py'
source=original.read_text(encoding='utf-8')
start=source.index('    candidates=[]\n')
end=source.index('    definitions={};hostInputs={}\n',start)
replacement='''    gp=R/'.work/feature-generation-l0hand4q/report.json'
    assert sha(gp)=='121c633473a359c507f0af3fda32655fb29f78c4443f628888dae3b1f26088bb'
    generation=json.loads(gp.read_bytes())
    assert generation['status']=='passed' and not generation['installed']
    assert generation['inputsUnchanged'] and not generation['stubInDex']
    assert all(sha(R/row['path'])==row['sha256'] for row in generation['sources'])
    assert sha(R/generation['configuration']['path'])==generation['configuration']['sha256']
    selected={row['class']:R/row['generatedPath'] for row in generation['generated']}
    hostOwners=set() # No host edits in this diagnostic-only candidate.
'''
source=source[:start]+replacement+source[end:]
source=source.replace("Selected generated closure plus changed host classes only, not full APK/AEP.",
    "Diagnostic generated closure against actual production hosts only; no changed host classes, no full APK/AEP.")
compile(source,str(P/'validate_abi.py'),'exec')
with (P/'validate_abi.py').open('x',encoding='utf-8',newline='\n') as stream:stream.write(source)
print('Prepared exact generated closure validation; no check removed from SDK/ABI/assembly/readback.')
