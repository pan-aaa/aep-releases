"""Read-only independent integrity/preservation projections; output only beside this file."""
from pathlib import Path
import ast
import difflib
import hashlib
import json
import re
import shutil
import sys

HERE = Path(__file__).resolve().parent
CANDIDATE = HERE.parent / 'sr-routing-observation-next-20261110'
APP = HERE.parents[1]
EXPECTED = '3fa96c5be0fa45423bdff7493536f9fd97003a9f173e25cad676eeaed5730849'
def digest(raw): return hashlib.sha256(raw).hexdigest()
def load(path): return json.loads(path.read_text(encoding='utf-8'))
def dump(name, value):
    (HERE / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
def meta(raw): return dict(bytes=len(raw), sha256=digest(raw))

manifest_raw = (CANDIDATE / 'SHA256.json').read_bytes()
assert digest(manifest_raw) == EXPECTED
manifest = json.loads(manifest_raw)
assert manifest['exclusions'] == ['SHA256.json', 'SEAL.json']
actual = {p.relative_to(CANDIDATE).as_posix():p for p in CANDIDATE.rglob('*') if p.is_file()
          and p.relative_to(CANDIDATE).as_posix() not in {'SHA256.json', 'SEAL.json'}}
assert set(actual) == set(manifest['files'])
for rel, path in actual.items(): assert meta(path.read_bytes()) == manifest['files'][rel], rel
snapshot = HERE / 'inputs' / 'candidate'
snapshot.mkdir(parents=True, exist_ok=False)
pins = []
for rel in sorted([*actual, 'SHA256.json', 'SEAL.json']):
    src = CANDIDATE / rel
    raw = src.read_bytes()
    dst = snapshot / rel
    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_bytes(raw)
    pins.append(dict(source=str(src), snapshot=dst.relative_to(HERE).as_posix(), **meta(raw)))
source_pins = []
for name in ['SOURCE-PINS.json', 'SUPPLEMENTAL-SOURCE-PINS.json', 'external/SOURCE-PINS.json']:
    for row in load(snapshot/name):
        src, original = Path(row['source']), snapshot/row['snapshot']
        assert meta(src.read_bytes()) == meta(original.read_bytes()) == {k:row[k] for k in ['bytes','sha256']}, str(src)
        source_pins.append(dict(**row, checkedCurrent=True, pinSet=name))
dump('UPSTREAM-SOURCE-CHECK.json', source_pins)
freeze = APP / 'patches/v218-mainline-integration-20261110/FREEZE.json'
raw = freeze.read_bytes()
assert digest(raw) == 'd0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018'
dst = HERE/'inputs/V218-FREEZE.json';dst.write_bytes(raw)
pins.append(dict(source=str(freeze),snapshot=dst.relative_to(HERE).as_posix(),**meta(raw)))
frozen = json.loads(raw)['inputs']
bindings = []
for row in source_pins:
    src = Path(row['source'])
    try: rel = src.relative_to(APP).as_posix()
    except ValueError: continue
    if rel.startswith(('target/','scripts/')):
        assert frozen[rel] == row['sha256'], rel
        bindings.append(dict(path=rel,sha256=row['sha256']))
dump('V218-SOURCE-BINDINGS.json', bindings)

def methods(raw):
    text=raw.decode('utf-8')
    found=list(re.finditer(r'^\.method [^\r\n]+\r?\n.*?^\.end method(?:\r?\n|$)',text,re.M|re.S))
    result={}
    for m in found:
        sig=m[0].splitlines()[0].split()[-1]
        assert sig not in result
        result[sig]=m[0]
    return text,result
edits=load(snapshot/'EDITS.json')
selected={(e['file'],e['method']):e for e in edits}
rows=[];diff=[]
for after in sorted((snapshot/'candidate/target/decoded').rglob('*.smali')):
    rel=after.relative_to(snapshot/'candidate/target').as_posix()
    before=snapshot/'inputs/target'/rel
    ot, om=methods(before.read_bytes());nt,nm=methods(after.read_bytes())
    old_nonmethods=ot;new_nonmethods=nt
    for sig,body in om.items():
        old_nonmethods=old_nonmethods.replace(body,'',1)
        new_nonmethods=new_nonmethods.replace(nm[sig],'',1)
        key=(rel,sig)
        if key in selected:
            erased=re.sub(r'    # sr_route_candidate_begin\r?\n.*?    # sr_route_candidate_end\r?\n','',nm[sig],flags=re.S)
            oldlocals=re.search(r'^    \.locals \d+',body,re.M)[0]
            erased=re.sub(r'^    \.locals \d+',oldlocals,erased,count=1,flags=re.M)
            assert erased==body, key
            assert digest(body.encode())==selected[key]['beforeSha256']
            assert digest(nm[sig].encode())==selected[key]['afterSha256']
            # Expanding .locals shifts p registers; no explicit original v alias may overlap incoming p.
            old_count=int(oldlocals.split()[-1])
            vregs=[int(x) for x in re.findall(r'\bv(\d+)\b',re.sub(r'"[^"\r\n]*"','',body))]
            assert not vregs or max(vregs)<old_count,(key,'original v aliases p register')
            diff.extend(difflib.unified_diff(body.splitlines(True),nm[sig].splitlines(True),fromfile=rel+'::'+sig,tofile='candidate'))
        else: assert body==nm[sig], key
        rows.append(dict(file=rel,method=sig,selected=key in selected,originalSha256=digest(body.encode()),candidateSha256=digest(nm[sig].encode())))
    for sig in set(nm)-set(om): new_nonmethods=new_nonmethods.replace(nm[sig],'',1)
    assert old_nonmethods.strip()==new_nonmethods.strip(),(rel,'outside-method change')
    rows.extend(dict(file=rel,method=sig,added=True,candidateSha256=digest(nm[sig].encode())) for sig in sorted(set(nm)-set(om)))
dump('INDEPENDENT-METHOD-PRESERVATION.json',rows)
(HERE/'HOST-ADDITIONS.diff').write_text(''.join(diff),encoding='utf-8',newline='')

turn=Path('java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java')
old=(snapshot/'inputs/target'/turn).read_bytes().decode('utf-8')
new=(snapshot/'candidate/target'/turn).read_bytes().decode('utf-8')
nl='\r\n' if '\r\n' in old else '\n'
writer=(snapshot/'observation-writer.java.txt').read_text('utf-8').replace('\n',nl)
field='        int observationAttempts, observationOutstanding; // sr_observation candidate'+nl
assert new.count(field)==1 and new.count(writer+nl)==1
assert new.replace(field,'',1).replace(writer+nl,'',1)==old
assert (snapshot/'candidate/target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java').read_bytes()==(snapshot/'inputs/target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java').read_bytes()
assert (snapshot/'candidate/scripts/_sr_observation_io.py').read_bytes()==(snapshot/'inputs/scripts/_sr_position_io.py').read_bytes()
for name in ['candidate/scripts/_sr_observation_io.py','candidate/scripts/offline_sr_observation_export.py']:
    ast.parse((snapshot/name).read_text('utf-8'),filename=name)
tools=load(snapshot/'build-r4/TOOLS.json')
for name,row in tools.items(): assert meta(Path(row['path']).read_bytes())=={k:row[k] for k in ['bytes','sha256']},name
dump('TOOL-PINS-CHECK.json',tools)
commands=load(snapshot/'build-r4/COMMANDS.json')
for row in commands:
    assert row['exit']==0,row['label']
    assert (snapshot/row['stdout']).is_file() and (snapshot/row['stderr']).is_file()
dump('COMMAND-EVIDENCE.json',commands)
for group in ['generated','roundtrip','roundtrip2']:
    assert (snapshot/'build-r4'/group).is_dir(),group
sets={g:{p.relative_to(snapshot/'build-r4'/g).as_posix():digest(p.read_bytes()) for p in (snapshot/'build-r4'/g).rglob('*.smali')} for g in ['roundtrip','roundtrip2']}
assert sets['roundtrip']==sets['roundtrip2'] and len(sets['roundtrip'])==25
dump('ROUNDTRIP-PINS.json',sets['roundtrip'])
dump('SOURCE-PINS.json',pins)
result=dict(status='PASS-static-only',candidateManifestSha256=EXPECTED,payloadFiles=len(actual),payloadBytes=sum(r['bytes'] for r in manifest['files'].values()),
    upstreamSourcePins=len(source_pins),v218Bindings=len(bindings),hostClasses=4,selectedMethods=sum(r.get('selected',False) for r in rows),
    unselectedMethods=sum('selected' in r and not r['selected'] for r in rows),addedMethods=sum(r.get('added',False) for r in rows),
    originalInstructionsRecoverable=True,originalVParameterAliasesAbsent=True,outsideMethodBytesPreserved=True,oldWritersAndPositionAndIOPreserved=True,
    toolsPinned=len(tools),actualBuildCommands=len(commands),roundtripClasses=25,roundtripEqual=True,runtimeVerified=False,srRecoveryVerified=False,realPositiveSamples=0)
dump('INDEPENDENT-CHECKS.json',result)
print(json.dumps(result))
