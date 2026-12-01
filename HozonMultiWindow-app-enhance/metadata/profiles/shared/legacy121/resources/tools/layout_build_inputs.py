"""Exact one-layout input/readback adapter for the original builder; no build or admission."""
import hashlib
import importlib.util
from pathlib import Path
import stat
import zipfile

MEMBER='res/layout/dock_card_item_media.xml'
STOCK_TEXT=Path('E:/muwindown/.work/version-portability/decoded')/MEMBER
STOCK_TEXT_SHA='655a0d4d2dfb08791b088cdb37d105d15c0df071dd33f852b737499330ca2b83'
CANDIDATE=Path('E:/muwindown/.work/music-revision/input/target/decoded')/MEMBER
CANDIDATE_SHA='c3fccc783d1f014c29789fc57059cacf55963268ff38957e1e0b354da8697c44'
CANDIDATE_BYTES=5537
PROVIDER=Path('E:/muwindown/.work/music-revision/provider')
VALIDATOR=PROVIDER/'layout_binary.py'
VALIDATOR_SHA='1f9b45ba2bc139850d5ce53ffe3fdaf13418be28fe75f2ba60a57a1afa422141'
IDS=PROVIDER/'original-ids.json'
IDS_SHA='207f89834f4a76e7eb9da450613c0d758cfd41ade333b68166d55970d3eee421'


def need(ok,why):
    if not ok:raise ValueError(why)


def digest(path):
    with Path(path).open('rb') as stream:return hashlib.file_digest(stream,'sha256').hexdigest()


def plain(path):
    path=Path(path)
    need(path.is_absolute() and '..' not in path.parts,'Absolute non-traversing path required')
    for parent in (path,*path.parents):
        if parent.exists() or parent.is_symlink():
            need(not parent.is_symlink() and not getattr(parent,'is_junction',lambda:False)()
                 and not getattr(parent.lstat(),'st_file_attributes',0)&stat.FILE_ATTRIBUTE_REPARSE_POINT,
                 'Linked layout path refused')
    return path


def stage_layout(source_decoded,fresh_decoded,work):
    source,fresh,work=plain(source_decoded),plain(fresh_decoded),plain(work)
    need(fresh==work/'decoded' and fresh.resolve()!=source.resolve()
         and not source.resolve().is_relative_to(work.resolve())
         and not work.resolve().is_relative_to(source.resolve()),'Layout staging escaped original fresh child')
    before,target=plain(source/MEMBER),plain(fresh/MEMBER)
    need(before.is_file() and target.is_file() and digest(before)==digest(target)==STOCK_TEXT_SHA,
         'Frozen and copied decoded layout must both be exact original stock text')
    need(plain(CANDIDATE).is_file() and CANDIDATE.stat().st_size==CANDIDATE_BYTES
         and digest(CANDIDATE)==CANDIDATE_SHA,'Reviewed 5537-byte candidate changed')
    data=CANDIDATE.read_bytes()
    need(hashlib.sha256(data).hexdigest()==CANDIDATE_SHA,'Candidate changed while reading')
    with target.open('wb') as stream:stream.write(data)
    fact={'member':MEMBER,'source':str(before),'target':str(target),'work':str(work),
          'sourceBeforeSha256':STOCK_TEXT_SHA,'candidateSha256':CANDIDATE_SHA,'candidateBytes':CANDIDATE_BYTES}
    assert_staged(fact)
    return fact


def assert_staged(fact):
    need(type(fact) is dict and fact['member']==MEMBER,'Missing exact staged layout fact')
    source,target,work=plain(fact['source']),plain(fact['target']),plain(fact['work'])
    need(target==work/'decoded'/MEMBER and source.resolve()!=target.resolve(), 'Staged layout scope changed')
    need(digest(source)==fact['sourceBeforeSha256']==STOCK_TEXT_SHA
         and digest(target)==fact['candidateSha256']==CANDIDATE_SHA
         and target.stat().st_size==fact['candidateBytes']==CANDIDATE_BYTES
         and digest(CANDIDATE)==CANDIDATE_SHA,'Staged/frozen/candidate layout drifted before compile or retry')


def compiled_fact(raw,stage,reviewed_pin):
    """Probe may discover a pin; formal producer must supply an independently admitted pin."""
    import json
    if stage is not None:assert_staged(stage)
    raw=plain(raw);before=digest(raw)
    with zipfile.ZipFile(raw) as archive:
        members=[row for row in archive.infolist() if row.filename==MEMBER]
        need(len(members)==1 and not members[0].is_dir()
             and members[0].file_size<=1024*1024,'Missing/duplicate/oversize actual compiled layout')
        payload=archive.read(members[0])
    compiled=hashlib.sha256(payload).hexdigest()
    need(digest(VALIDATOR)==VALIDATOR_SHA and digest(IDS)==IDS_SHA,'Layout binary proof inputs changed')
    spec=importlib.util.spec_from_file_location('_actual_music_layout_binary',VALIDATOR)
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    module.validate_layout(payload,json.loads(IDS.read_text('utf-8')))
    if reviewed_pin is not None:
        need(type(reviewed_pin) is str and compiled==reviewed_pin,'Own unsigned layout differs from independent compiled pin')
    need(digest(raw)==before,'Raw unsigned changed during layout readback')
    return {'kind':'actual-original-apktool-layout-readback-not-admission','member':MEMBER,
            'raw':str(raw),'rawSha256':before,'compiledLayoutSha256':compiled,'compiledBytes':len(payload),
            'binaryValidated':True,'independentPinCompared':reviewed_pin is not None,
            'authorityIssued':False,'stage':stage}
