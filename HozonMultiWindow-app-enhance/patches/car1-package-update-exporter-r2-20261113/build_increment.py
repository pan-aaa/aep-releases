from pathlib import Path
import difflib,hashlib,json,shutil
ROOT=Path('E:/muwindown/HozonMultiWindow-app-enhance')
OUT=Path(__file__).resolve().parent
OLD=ROOT/'patches/car1-neta-update-coldstart-followup-20261112'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    assert sha(OLD/'SEAL.json')=='0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a'
    dst=OUT/'export_music_identity.py';assert not dst.exists()
    records=[]
    for source,label in [(OLD/'export_music_identity.py','before/export_music_identity.py'),
        (ROOT/'target/java/com/hozonauto/multiwindow/roadtest/RoadTestLog.java','inputs/RoadTestLog.java'),
        (ROOT/'scripts/export_lyric_health.py','inputs/export_lyric_health.py'),
        (ROOT/'scripts/offline_music_export.py','inputs/offline_music_export.py'),
        (ROOT/'scripts/strict_owner_export.py','inputs/strict_owner_export.py')]:
        target=OUT/label;target.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(source,target)
        records.append({'source':str(source),'snapshot':label,'sha256':sha(target)})
    original=(OLD/'export_music_identity.py').read_text('utf-8')
    t=original.replace('import argparse, hashlib, json, re, sys','import argparse, re, sys\nfrom f10_contract import envelope, export_bounded, serialize')
    start=t.index('    marker=MARKER.search(line)')
    end=t.index('    pairs=PAIR.findall(payload)',start)
    t=t[:start]+'''    parsed=envelope(line,'music_identity')
    if parsed is None: return None
    payload,timestamp,recovery=parsed
'''+t[end:]
    t=t.replace("    row={k:int(v) for k,v in pairs}","    row={k:int(v) for k,v in pairs}\n    if any(value!=str(row[key]) for key,value in pairs):raise ValueError('noncanonical_integer')")
    t=t.replace("    row['kind_name']=KINDS[row['kind']]", "    row['kind_name']=KINDS[row['kind']]\n    row['f10_timestamp']=timestamp;row['f10_recovery']=recovery")
    start=t.index('def export(paths):');end=t.index('\ndef main():',start)
    t=t[:start]+'''def export(paths):
    return export_bounded(paths,'music_identity',parse_line,'music-identity-export-v2',KINDS)
'''+t[end:]
    t=t.replace("parser.add_argument('inputs',nargs='+',type=Path)","parser.add_argument('inputs',nargs='+')")
    t=t.replace("    print(json.dumps(result,ensure_ascii=False,indent=2))\n    return 2 if result['rejected'] else 0", "    sys.stdout.buffer.write(serialize(result))\n    return 2 if result['stats']['rejected_rows'] or result['input_partial'] else 0")
    t=t.replace('from pathlib import Path\n','').replace("MARKER=re.compile(r'(?<![a-zA-Z0-9_])music_identity(?![a-zA-Z0-9_])')\n",'')
    dst.write_text(t,'utf-8')
    patch=''.join(difflib.unified_diff(original.splitlines(True),t.splitlines(True),fromfile='a/export_music_identity.py',tofile='b/export_music_identity.py'))
    helper=(OUT/'f10_contract.py').read_text('utf-8')
    patch+=''.join(difflib.unified_diff([],helper.splitlines(True),fromfile='/dev/null',tofile='b/f10_contract.py'))
    (OUT/'EXPORTER-R2.patch').write_text(patch,'utf-8')
    (OUT/'INPUTS.json').write_text(json.dumps(records,ensure_ascii=False,indent=2)+'\n','utf-8')
    (OUT/'DEPENDENCY.json').write_text(json.dumps({'originalSealSha256':sha(OLD/'SEAL.json'),
        'originalExporterSha256':sha(OLD/'export_music_identity.py'),'candidateExporterSha256':sha(dst),
        'candidateHelperSha256':sha(OUT/'f10_contract.py'),'javaUnchanged':True,'requiresIndependentIncrementReview':True,
        'originalCandidateApproved':False},ensure_ascii=False,indent=2)+'\n','utf-8')
    print('Exporter-only increment created; original sealed payload untouched.')
if __name__=='__main__':main()
