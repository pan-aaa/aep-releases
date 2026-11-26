"""Exact profile changes in an explicitly approved isolated workspace, with journaled rollback."""
import hashlib
import json
import os
from pathlib import Path
import stat
import uuid

from baseline_patch import apply as apply_patch, sha as byte_sha
from feature_profiles import canonical_profile, strict_json, OVERLAY_PATH, OVERLAY_SHA256
from release_contract import (validate_removal_rows, check_music_outside_edit,
                              MUSIC_EDIT_BINDINGS, TIMING_ADDITIONS)


def require(ok,message):
    if not ok:raise ValueError(message)


def digest(path):
    with Path(path).open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()


def encoded(value):return (json.dumps(value,ensure_ascii=False,sort_keys=True,indent=2)+'\n').encode('utf-8')
def map_sha(mapping):return byte_sha(encoded(mapping))


def plain(path):
    path=Path(path)
    require(path.is_absolute(),'Absolute isolated path required')
    for part in (path,*path.parents):
        if part.exists() or part.is_symlink():
            require(not part.is_symlink() and not getattr(part,'is_junction',lambda:False)()
                    and not (getattr(part.lstat(),'st_file_attributes',0)&stat.FILE_ATTRIBUTE_REPARSE_POINT),'Reparse path refused')
    return path


def inventory_relative(value):
    require(isinstance(value,str) and value and '\\' not in value and ':' not in value
            and not any(c in value for c in '*?[]\0') and not value.startswith('/'),'Exact relative path required')
    require(all(p not in ('','.','..') and p.rstrip(' .')==p for p in value.split('/')),'Unsafe relative path')
    require(value.split('/')[0] in ('target','src','scripts','metadata','compile-only','patches','.tools')
            or value in ('.isolation-receipt.json','.isolation-entry.json'),'Path outside isolated maintenance inventory')
    return value


def relative(value):
    inventory_relative(value)
    require(value.startswith(('target/decoded/','src/')),'Profile may only change reviewed decoded/source paths')
    return value


def located(root,name):
    path=plain(root/relative(name))
    require(path.resolve().is_relative_to(root.resolve()),'Workspace escape')
    return path


def inventory(root):
    """Walk only this explicit isolated project, never production/history roots."""
    found={};folded=set()
    for directory,dirs,files in os.walk(plain(root),followlinks=False):
        plain(directory)
        for n in dirs:plain(Path(directory)/n)
        for n in files:
            path=plain(Path(directory)/n);rel=inventory_relative(path.relative_to(root).as_posix())
            require(rel.casefold() not in folded,'Case-folded duplicate file')
            folded.add(rel.casefold());found[rel]=digest(path)
    return dict(sorted(found.items()))


def transaction_profile(spec):
    # One finite legacy alias is retained for the pinned received SR source;
    # this is not a fallback for arbitrary transaction names.
    value = spec["profileId"]
    return "sr-sample" if value == "received-sr-transaction-candidate" else canonical_profile(value)


def validate_profile_operations(root, spec):
    key = transaction_profile(spec)
    removals = [row for row in spec["changes"] if row["action"] == "remove"]
    validate_removal_rows(key, removals, spec["before"], root, transaction=True)
    changes = spec["changes"]
    require(len(changes) == len({r["path"] for r in changes}), "Repeated profile change")
    additions = {r["path"]: r for r in changes if r["action"] == "add"}
    if key in ("sr-sample", "music-enhancement"):
        require(set(additions) == set(TIMING_ADDITIONS), "Profile requires the exact three Timing additions")
        for path, expected in TIMING_ADDITIONS.items():
            row = additions[path]
            require(row["afterSha256"] == row["source"]["sha256"] == expected,
                    "Unapproved Timing source/generated addition")
    else:
        require(not set(additions) & set(TIMING_ADDITIONS), "Full cannot add Timing overlay")
    if key == "music-enhancement":
        edits = {r["path"]: r for r in changes if r["action"] == "edit"}
        require(len(changes) == 41 and set(edits) == set(MUSIC_EDIT_BINDINGS),
                "Music requires the reviewed exact 41-operation change source")
        for path, binding in MUSIC_EDIT_BINDINGS.items():
            require(edits[path]["beforeSha256"] == binding["beforeSha256"]
                    and edits[path]["afterSha256"] == binding["afterSha256"],
                    "Music edit is not the exact reviewed host change")
    for row in changes:
        require(row["action"] in ("edit", "remove", "add"), "Unknown profile action")
        if row["path"].startswith("src/"):
            require(key in ("sr-sample", "music-enhancement") and row["action"] == "add"
                    and row["path"] == OVERLAY_PATH and row["afterSha256"] == OVERLAY_SHA256
                    and row["source"]["sha256"] == OVERLAY_SHA256,
                    "Only the exact existing timing source overlay may change maintained sources")
    return key


def prepare(root,spec_path,expected_spec_sha,transaction_parent):
    root,spec_path,transaction_parent=plain(root),plain(spec_path),plain(transaction_parent)
    require(root.is_dir() and transaction_parent.is_dir(),'Workspace/journal parent must exist')
    require(os.name=='nt' and root.anchor.casefold()==transaction_parent.anchor.casefold(),
            'Current atomic installation contract requires Windows and same-volume staging')
    require(not transaction_parent.resolve().is_relative_to(root.resolve())
            and not root.resolve().is_relative_to(transaction_parent.resolve()),'Journal/workspace overlap')
    require(not spec_path.resolve().is_relative_to(root.resolve()) and digest(spec_path)==expected_spec_sha,
            'External caller-pinned profile required')
    spec=strict_json(spec_path.read_bytes())
    require(set(spec)=={'schemaVersion','profileId','workspaceRoot','before','after','changes','tools','boundary'},'Profile schema differs')
    require(spec['schemaVersion']==1 and spec['workspaceRoot']==str(root),'Profile root differs')
    for name in ('profile_transaction.py','baseline_patch.py','release_contract.py','feature_profiles.py','source_layout.py','snapshot_log_methods.py'):
        path=Path(__file__).with_name(name)
        require(spec['tools'].get(name)==digest(path),'Profile tool binding changed')
    for mapping in (spec['before'],spec['after']):
        require(len({p.casefold() for p in mapping})==len(mapping),'Case collision in complete inventory')
        parents=set();keys={p.casefold() for p in mapping}
        for path,h in mapping.items():
            inventory_relative(path);require(isinstance(h,str) and len(h)==64 and all(c in '0123456789abcdef' for c in h),'Invalid inventory hash')
            parts=path.casefold().split('/')
            require(not any('/'.join(parts[:n]) in keys for n in range(1,len(parts))),'Inventory file/directory collision')
    profile_key=validate_profile_operations(root,spec)
    calculated=dict(spec['before']);seen=set();prepared=[]
    for row in spec['changes']:
        require(row['path'] not in seen,'Repeated profile change');seen.add(row['path'])
        target=located(root,row['path']);kind=row['action']
        require(kind in ('edit','remove','add'),'Unknown profile action')
        if kind in ('edit','remove'):
            require(calculated.get(row['path'])==row['beforeSha256'],'Operation before differs from whole set')
        if kind=='edit':
            require(row['patch']['beforeSha256']==row['beforeSha256'],'Patch before differs')
            after=apply_patch(target.read_bytes(),row['patch']);calculated[row['path']]=byte_sha(after)
            require(byte_sha(after)==row['afterSha256'],'Patch result differs')
            if row['path'].endswith('.smali'):
                check_music_outside_edit(profile_key,row['path'],target.read_bytes(),after)
        elif kind=='remove':
            # Exact path/owner/module/preimage and complete omission set were
            # checked by validate_profile_operations; no broad classes2/SR gate.
            raw=target.read_bytes();owners=[s.split()[-1].decode() for s in raw.splitlines() if s.startswith(b'.class ')]
            require(owners==[row['owner']] and byte_sha(raw)==row['beforeSha256'],'Removed generated owner/baseline differs')
            calculated.pop(row['path']);after=None
        else:
            require(row['path'] not in calculated and not target.exists(),'Addition already exists')
            source=plain(row['source']['path'])
            require(not source.resolve().is_relative_to(root.resolve()) and digest(source)==row['source']['sha256'],
                    'Addition source changed/not external')
            after=source.read_bytes();require(byte_sha(after)==row['afterSha256'],'Addition after differs')
            calculated[row['path']]=byte_sha(after)
        prepared.append((row,after))
    require(calculated==spec['after'],'Whole after set contains undeclared changes')
    require(inventory(root)==spec['before'],'Whole before set differs, including non-target files')
    return spec,prepared


def install(root,spec_path,expected_spec_sha,transaction_parent):
    root,transaction_parent=plain(root),plain(transaction_parent)
    token=uuid.uuid4().hex;lock=transaction_parent/('.profile-'+byte_sha(str(root).encode())+'.lock')
    lock_data=encoded({'token':token,'root':str(root),'profileSha256':expected_spec_sha})
    acquired=False;journal_dir=None;applied=[]
    try:
        with lock.open('xb') as f:f.write(lock_data)
        acquired=True
        spec,prepared=prepare(root,spec_path,expected_spec_sha,transaction_parent)
        journal_dir=transaction_parent/('profile-'+token);journal_dir.mkdir()
        state={'schemaVersion':1,'status':'preparing','workspaceRoot':str(root),'profileSha256':expected_spec_sha,
               'beforeSetSha256':map_sha(spec['before']),'afterSetSha256':map_sha(spec['after']),
               'applied':[],'releaseApproved':False}
        def save(status):
            state['status']=status
            # Immutable checkpoints avoid replacing an open Windows observer file.
            index=len(list(journal_dir.glob('checkpoint-*.json')))
            checkpoint=journal_dir/('checkpoint-'+str(index).zfill(6)+'-'+status+'.json')
            with checkpoint.open('xb') as f:f.write(encoded(state))
            if status in ('installed-not-release-approved','rolled-back-exact-before','rollback-blocked-preserved-for-owner'):
                with (journal_dir/'journal.json').open('xb') as f:f.write(encoded(state))
        save('preparing')
        for row,after in prepared:
            if row['action']!='add':
                backup=journal_dir/'before'/row['path'];backup.parent.mkdir(parents=True,exist_ok=True)
                original=located(root,row['path']).read_bytes()
                require(byte_sha(original)==row['beforeSha256'],'Before bytes changed during preparation')
                backup.write_bytes(original)
            if after is not None:
                staged=journal_dir/'after'/row['path'];staged.parent.mkdir(parents=True,exist_ok=True);staged.write_bytes(after)
        require(digest(spec_path)==expected_spec_sha and inventory(root)==spec['before'],'Profile/input changed before commit')
        save('applying')
        try:
            for row,after in prepared:
                target=located(root,row['path'])
                if row['action']!='add':require(digest(target)==row['beforeSha256'],'Concurrent input change')
                else:require(not target.exists(),'Concurrent addition')
                if row['action']=='remove':target.unlink()
                else:
                    target.parent.mkdir(parents=True,exist_ok=True)
                    if row['action']=='edit':os.replace(journal_dir/'after'/row['path'],target)
                    else:os.rename(journal_dir/'after'/row['path'],target)
                applied.append(row);state['applied'].append({'path':row['path'],'action':row['action']})
                save('applying')
            require(inventory(root)==spec['after'],'Whole after set differs after transaction')
            require(digest(spec_path)==expected_spec_sha,'Profile changed during transaction')
            save('installed-not-release-approved')
        except BaseException as error:
            state['error']=repr(error);save('rolling-back')
            try:
                for row in reversed(applied):
                    target=located(root,row['path'])
                    if row['action']=='add':
                        require(digest(target)==row['afterSha256'],'Concurrent modification of added file; do not overwrite')
                        target.unlink()
                    elif row['action']=='remove':
                        require(not target.exists(),'Concurrent recreation; do not overwrite')
                        target.parent.mkdir(parents=True,exist_ok=True)
                        with target.open('xb') as f:f.write((journal_dir/'before'/row['path']).read_bytes())
                    else:
                        require(digest(target)==row['afterSha256'],'Concurrent modification of edited file; do not overwrite')
                        temp=journal_dir/'restore.tmp';temp.write_bytes((journal_dir/'before'/row['path']).read_bytes());os.replace(temp,target)
                require(inventory(root)==spec['before'],'Rollback whole before set differs')
                save('rolled-back-exact-before')
            except BaseException as rollback_error:
                state['rollbackError']=repr(rollback_error);save('rollback-blocked-preserved-for-owner')
                raise
            raise
        return {'status':state['status'],'journal':str(journal_dir/'journal.json'),'beforeFiles':len(spec['before']),
                'afterFiles':len(spec['after']),'changes':len(spec['changes']),'releaseApproved':False}
    finally:
        if acquired:
            require(plain(lock).read_bytes()==lock_data,'Transaction lock changed; retained')
            lock.unlink()
