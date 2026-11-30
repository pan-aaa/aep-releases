"""Candidate input adapter for the ORIGINAL common logger generator, never a builder."""
import hashlib,json,re
from pathlib import Path,PurePosixPath

OLD='stock-30814-2bed85df'
OLD_SHA='2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'
CURRENT='stock-31025-28f51757'
CURRENT_SHA='28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811'
PREFIX='Lcom/hozonauto/multiwindow/roadtest/'
LOGGER_NAMES=('RoadTestLog','RoadTestLog$1','RoadTestLog$StateObservation','SrLogStore','SrLogStore$1')
HOSTS={
    'Lcom/hozonauto/sr/unity/data/EnvironmentData;':'smali_classes3',
    'Lcom/hozonauto/adas/DrivingStatusHelper;':'smali',
    'Lcom/hozonauto/adas/view/AdasNnpView;':'smali',
    PREFIX+'RoadTestReceiver;':'smali_classes2',
    'Lcom/hozonauto/sr/util/SrUnityHelper;':'smali_classes3',
    'Lcom/hozonauto/sr/util/SrUnityHelper$2;':'smali_classes3',
    'Lcom/hozonauto/multiwindow/MainActivity;':'smali_classes2',
    'Lcom/hozonauto/libs/carmanager/CarServiceHelper;':'smali_classes2',
}
def need(ok,why):
    if not ok:raise ValueError(why)
def rel(value):
    need(isinstance(value,str) and '\\' not in value and ':' not in value,'Nonportable logging path')
    p=PurePosixPath(value)
    need(not p.is_absolute() and all(s not in ('','.','..') for s in value.split('/')),'Logging path escapes root')
    return value
def plain(root,value):
    root=Path(root);p=root/rel(value)
    need(p.resolve().is_relative_to(root.resolve()),'Logging input escapes root')
    for x in (p,*p.parents):
        need(not x.is_symlink() and not getattr(x,'is_junction',lambda:False)(),'Linked logging input refused')
        if x==root:break
    return p
def unique(items):
    d={}
    for k,v in items:need(k not in d,'Duplicate logging contract JSON key');d[k]=v
    return d
def load_logging_base(root,cfg,read,parse,check_prior_outputs=True):
    """read is the original generator's watched-byte loader; parse is its smali parser."""
    base=cfg.get('targetBase');ref=cfg.get('baseLoggingContract')
    if base is None:
        need(ref is None and 'stockApkSha256' not in cfg,'Implicit base cannot select old logging inputs')
        return None
    if base==CURRENT:
        need(cfg.get('stockApkSha256')==CURRENT_SHA and ref is None,'Current base logging policy differs')
        return None
    need(base==OLD and cfg.get('stockApkSha256')==OLD_SHA,'Unknown/mismatched logging target base')
    need(isinstance(ref,dict) and set(ref)=={'path','sha256'},'Old first generation needs pinned logging contract')
    path=plain(root,ref['path']);raw=read(path,ref['sha256'])
    c=json.loads(raw,object_pairs_hook=unique)
    need(set(c)=={'schemaVersion','targetBase','stockApkSha256','profile','mode','ready','generatedPartition','expectedGeneratedClasses','hosts'},'Logging base contract fields differ')
    need(c['schemaVersion']==1 and c['targetBase']==base and c['stockApkSha256']==OLD_SHA,'Logging contract/OEM binding conflict')
    need(c['profile']==cfg.get('featureProfile')=='music-enhancement','Only reviewed old music first-generation contract supported')
    need(c['mode']=='first-generation-from-oem' and c['ready'] is True,'Old common generation inputs are incomplete')
    need(c['generatedPartition']=='smali_classes2','Common logger partition must remain classes2')
    expected={PREFIX+n+';' for n in LOGGER_NAMES}
    need(len(c['expectedGeneratedClasses'])==5 and set(c['expectedGeneratedClasses'])==expected,'Exact five common generated classes required')
    need(isinstance(c['hosts'],list) and len(c['hosts'])==len(HOSTS),'Old common host count differs')
    collection={};receiver_path=None
    for row in c['hosts']:
        need(set(row)=={'class','path','sha256','bytes'},'Old common host fields differ')
        owner=row['class'];need(owner in HOSTS and owner not in collection,'Unknown/duplicate old common host')
        expected_path='target/decoded/'+HOSTS[owner]+'/'+owner[1:-1]+'.smali'
        need(row['path']==expected_path,'Old common host owner/partition mismatch')
        need(isinstance(row['sha256'],str) and re.fullmatch(r'[0-9a-f]{64}',row['sha256']),'Invalid old host hash')
        need(type(row['bytes']) is int and row['bytes']>0,'Invalid old host size')
        host=read(plain(root,row['path']),row['sha256'],row['bytes'])
        parsed=parse(host);need(parsed['owner']==owner,'Old common host definition mismatch')
        collection[owner]=parsed
        if owner==PREFIX+'RoadTestReceiver;':receiver_path=row['path']
    need(set(collection)==set(HOSTS),'Missing old common host')
    # This first-generation route may never masquerade as a regeneration over existing output.
    if check_prior_outputs:
        for owner in expected:
            for partition in ('smali','smali_classes2','smali_classes3'):
                need(not plain(root,'target/decoded/'+partition+'/'+owner[1:-1]+'.smali').exists(),'Prior logger output exists; first-generation route refused')
    return {'binding':{'targetBase':base,'stockApkSha256':OLD_SHA,'profile':c['profile'],'mode':c['mode'],'contract':ref},
            'hosts':collection,'receiverPath':receiver_path,'expectedGeneratedClasses':expected}
