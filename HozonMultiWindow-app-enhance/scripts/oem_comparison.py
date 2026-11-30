"""Typed first-OEM comparison policy. No inventory scan, generation or release authority."""
import hashlib,json,re
from pathlib import Path
from logging_base_inputs import plain,unique,need,OLD,OLD_SHA
IDS={'full':'com.hozonauto.multiwindow','sr-sample':'com.hozonauto.multiwindow.sr-sample','music-enhancement':'com.hozonauto.multiwindow.music-enhancement'}
FILES=15649
BYTES=345557205

def validate_oem_record(record,known_preimages):
    need(isinstance(record,dict) and set(record)=={'schema','kind','targetBase','stockApkSha256','stockBytes','decoded','inputFilesSha256','acceptedEnhancedRelease','aep','acceptedAepBuildId'},'OEM comparison fields differ')
    need(record['schema']=='oem-decoded-comparison-v1' and record['kind']=='first-enhancement-from-oem','Comparison is not an initial OEM record')
    need(record['targetBase']==OLD and record['stockApkSha256']==OLD_SHA and record['stockBytes']==187988471,'OEM comparison source differs')
    need(record['acceptedEnhancedRelease'] is False and record['aep'] is None and record['acceptedAepBuildId'] is None,'OEM input cannot masquerade as accepted enhanced release')
    decoded=record['decoded']
    need(isinstance(decoded,dict) and set(decoded)=={'fileCount','bytes','inventoryComplete','producer','decodeStart','decodeResult'},'OEM inventory provenance fields differ')
    need(decoded['fileCount']==FILES and decoded['bytes']==BYTES and decoded['inventoryComplete'] is True,'Complete initial decoded inventory required')
    need(decoded['producer']=='original-reviewed-baseline-entry','OEM inventory must come from original reviewed entry')
    for key in ('decodeStart','decodeResult'):
        row=decoded[key]
        need(isinstance(row,dict) and set(row)=={'path','sha256'} and isinstance(row['sha256'],str) and re.fullmatch('[0-9a-f]{64}',row['sha256']),'Missing exact decode receipt binding')
    files=record['inputFilesSha256']
    need(isinstance(files,dict) and len(files)==FILES,'Scoped inventory is not the full OEM comparison')
    for key,digest in files.items():
        need(isinstance(key,str) and '\\' not in key and ':' not in key and all(p not in ('','.','..') for p in key.split('/')) and not key.startswith('/'),'Noncanonical OEM comparison path')
        need(isinstance(digest,str) and re.fullmatch('[0-9a-f]{64}',digest),'Invalid OEM file digest')
    need({'AndroidManifest.xml','apktool.yml'}<=files.keys(),'Required OEM root inputs missing')
    need(set(known_preimages)<=files.keys() and all(files[k]==v for k,v in known_preimages.items()),'Known actual OEM preimage differs from comparison record')
    return dict(files)

def load_oem_comparison(root,plan,read,known_contract):
    """Caller branches on explicit old target only; current/legacy continues original path."""
    if plan.get('targetBase')!=OLD:
        need('oemComparisonRecord' not in plan,'Non-old target cannot attach this OEM bootstrap record')
        return None
    need(plan.get('stockApkSha256')==OLD_SHA,'Plan/old OEM digest differs')
    profile=plan.get('featureProfile');need(profile in IDS,'Unknown initial OEM profile')
    need(plan.get('enhancementId')==IDS[profile],'Initial OEM enhancement identity must keep stable profile ID')
    need(plan.get('runtimeVerified') is False,'Initial OEM runtime has not been verified')
    need(plan.get('previousRecord') is None,'Initial OEM input must not cite a previous enhanced release')
    ref=plan.get('oemComparisonRecord')
    need(isinstance(ref,dict) and set(ref)=={'path','sha256'},'Pinned first OEM comparison record required')
    need(ref['path']=='metadata/baselines/stock-30814-2bed85df-oem.json','Unexpected initial OEM comparison path')
    root=Path(root);raw=read(plain(root,ref['path']),ref['sha256'])
    need(hashlib.sha256(raw).hexdigest()==ref['sha256'],'OEM comparison record bytes changed')
    record=json.loads(raw,object_pairs_hook=unique)
    need(known_contract['targetBase']==OLD and known_contract['stockApkSha256']==OLD_SHA,'Known OEM subset stock differs')
    files=validate_oem_record(record,known_contract['files'])
    for key in ('decodeStart','decodeResult'):
        expected=known_contract[key]
        need(record['decoded'][key]==expected,'Decode receipt replaced by unbound claim')
        data=read(plain(root,expected['path']),expected['sha256'])
        need(hashlib.sha256(data).hexdigest()==expected['sha256'],'Decode receipt input changed')
    return {'binding':dict(ref),'record':record,'files':files,'mode':'first-enhancement-from-oem','previousEnhancedRelease':None,'enhancementId':IDS[profile]}

def validate_preserved_against_oem(item,old,allowed):
    """Called after the existing owner/path/hash/config checks; permits exact reviewed additions."""
    relative=item['path'].removeprefix('target/decoded/')
    need(relative!=item['path'],'Preserved host must be under target/decoded')
    before=old.get(relative);after=item['sha256']
    if before==after:return
    overlay=allowed.get(relative)
    need(isinstance(overlay,dict) and overlay.get('beforeSha256')==before and overlay.get('afterSha256')==after,'OEM host edit/addition lacks exact allowed-change binding')
    need(before is not None or overlay.get('action')=='add','Absent OEM host needs explicit authored addition')
