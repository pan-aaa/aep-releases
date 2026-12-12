"""Seal this completed research stage, or verify it read-only. Not an app/unit test."""
from pathlib import Path
import argparse,hashlib,json,re,zipfile,os
ROOT=Path(__file__).resolve().parents[1]
OMIT={'MANIFEST.json','SEAL.json','VERIFY-RESULT.json'}
REVIEWED_OEM={
 'MediaStatusManager.smali','MediaStatusManager$1.smali','MediaStatusManager$2.smali',
 'MediaStatusManager$3.smali','MediaStatusManager$4.smali','MediaStatusManager$5.smali',
 'MediaStatusManager$BindServerBroadcastReceiver.smali','MediaManager.smali',
 'CardMediaInfo.smali','DockCardMediaHolder.smali','voiceanim/SoundIconViewHelper.smali'}
REVIEWED_NETA={'classes2/gu5.smali','classes2/zv0.smali','classes2/c32.smali',
 'classes2/xh6.smali','classes/xf5.smali','classes/io/neta/music/playback/PlaybackService.smali',
 'classes/m44.smali','classes2/fp4.smali','classes2/xa6.smali','classes/ur5.smali'}

def in_stage(rel):
    if rel.startswith('evidence/oem-smali/'):
        prefix='evidence/oem-smali/classes3/com/hozonauto/netahome/dockcard/media/'
        return rel.startswith(prefix) and rel[len(prefix):] in REVIEWED_OEM
    if rel.startswith('evidence/zhayou-smali/'):
        return rel[len('evidence/zhayou-smali/'):] in REVIEWED_NETA
    return rel not in OMIT

def sha(path):
    h=hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda:stream.read(1024*1024),b''):h.update(block)
    return h.hexdigest()

def inventory():
    found=[]
    for base,dirs,files in os.walk(ROOT):
        dirs.sort()
        for name in sorted(files):
            path=Path(base)/name;rel=path.relative_to(ROOT).as_posix()
            if not in_stage(rel):continue
            found.append({'path':rel,'bytes':path.stat().st_size,'sha256':sha(path)})
    return sorted(found,key=lambda x:x['path'])

def verify_provenance():
    errors=[];count=0
    for item in json.loads((ROOT/'INPUTS.json').read_text(encoding='utf-8'))['items']:
        # Frozen snapshots remain valid when the production/spec source subsequently changes.
        target=ROOT/item['snapshot'] if item.get('snapshot') else Path(item['source'])
        count+=1
        if not target.is_file() or sha(target)!=item['sha256']:errors.append('input '+str(target))
    origins=json.loads((ROOT/'evidence/DEX-ORIGINS.json').read_text(encoding='utf-8'))
    for item in origins:
        path=ROOT/item['snapshot']
        if sha(path)!=item['sha256']:errors.append('dex '+str(path))
        with zipfile.ZipFile(item['apk']) as archive:
            if archive.read(item['entry'])!=path.read_bytes():errors.append('zip dex '+item['entry'])
    commands=json.loads((ROOT/'evidence/DEX-READ-COMMANDS.json').read_text(encoding='utf-8'))
    if len(commands)!=6 or any(x['returncode']!=0 for x in commands):errors.append('DEX reader commands')
    for item in commands:
        match=re.search(r'classes=(\d+)',item['stdout'])
        actual=sum(1 for base,ds,fs in os.walk(ROOT/item['output']) for name in fs if name.endswith('.smali'))
        if match is None or actual!=int(match.group(1)):errors.append('DEX class count '+item['output'])
    index=json.loads((ROOT/'evidence/NETA-DEX-INDEX.json').read_text(encoding='utf-8'))
    grouped={}
    for item in index:grouped.setdefault(item['source'],[]).append(item)
    compact_instructions=0
    for source,items in grouped.items():
        # dexdump can retain DEX string bytes that are not strict UTF-8. The earlier
        # selected-class extractor decoded with replacement; preserve that contract.
        lines=Path(source).read_text(encoding='utf-8-sig',errors='replace').splitlines()
        for item in items:
            snapshot=ROOT/item['snapshot'];part=snapshot.read_text(encoding='utf-8').splitlines()
            expected=lines[item['startLine']-1:item['startLine']-1+item['lines']]
            if part!=expected or sha(snapshot)!=item['sha256']:errors.append('dexdump class '+item['owner'])
            compact=ROOT/item['snapshot'].replace('/neta-dex/','/neta-compact/')
            for line in compact.read_text(encoding='utf-8').splitlines():
                m=re.match(r'(\d+): (.*)$',line)
                if not m:continue
                compact_instructions+=1;n=int(m.group(1))
                original=part[n-1].split('|',1)[-1].strip()
                if original!=m.group(2):errors.append('compact '+item['owner']+':'+str(n))
    log=json.loads((ROOT/'evidence/RETAINED-LOG-ANALYSIS.json').read_text(encoding='utf-8'))
    # Recompute from retained text; do not fabricate rows or run any application behavior.
    lines=(ROOT/'inputs/car1-0731/music-current.stdout.txt').read_text(encoding='utf-8-sig').splitlines()
    actual_diag=sum(' | music_diag | ' in x and 'process=10370-35497330791230 ' in x for x in lines)
    actual_follow=sum(' | music_follow | ' in x for x in lines)
    if actual_diag!=log['music_diag_target'] or actual_follow!=log['follow_total']:errors.append('retained log counts')
    return {'errors':errors,'pinned_inputs':count,'apk_dex_entries':len(origins),'reader_commands':len(commands),
            'dexdump_class_blocks':len(index),'compact_instruction_anchors':compact_instructions,
            'retained_music_diag_target':actual_diag,'retained_follow_all':actual_follow}

parser=argparse.ArgumentParser();parser.add_argument('mode',choices=['seal','verify']);args=parser.parse_args()
if args.mode=='seal':
    result=verify_provenance()
    if result['errors']:
        print(json.dumps(result,ensure_ascii=False));raise SystemExit(1)
    items=inventory()
    manifest={'schema':'research-manifest-v1','scope':'completed-stage-only','files':items,
              'excluded_derived_outputs':'Unlisted oem-smali/zhayou-smali classes are retained supplementary outputs, not sealed research conclusions. Original APK/DEX identities are pinned.'}
    (ROOT/'MANIFEST.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    seal={'schema':'research-stage-seal-v1','report':'REPORT.md','report_sha256':sha(ROOT/'REPORT.md'),
          'manifest_sha256':sha(ROOT/'MANIFEST.json'),'files':len(items),'bytes':sum(x['bytes'] for x in items),
          'implementation_complete':False,'full_lyric_contract_research_complete':False,
          'production_changed':False,'device_operations':False,'apk_aep_build_started':False,
          'provenance':result}
    (ROOT/'SEAL.json').write_text(json.dumps(seal,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({'mode':'seal','seal_sha256':sha(ROOT/'SEAL.json'),**seal},ensure_ascii=False))
else:
    seal=json.loads((ROOT/'SEAL.json').read_text(encoding='utf-8'))
    result=verify_provenance()
    expected=json.loads((ROOT/'MANIFEST.json').read_text(encoding='utf-8'))['files']
    actual=inventory()
    if expected!=actual:result['errors'].append('manifest inventory differs')
    if sha(ROOT/'MANIFEST.json')!=seal['manifest_sha256']:result['errors'].append('manifest seal differs')
    if sha(ROOT/'REPORT.md')!=seal['report_sha256']:result['errors'].append('report seal differs')
    print(json.dumps({'mode':'read-only-verify','ok':not result['errors'],'seal_sha256':sha(ROOT/'SEAL.json'),
                      'files':len(actual),'bytes':sum(x['bytes'] for x in actual),**result},ensure_ascii=False))
    raise SystemExit(1 if result['errors'] else 0)
