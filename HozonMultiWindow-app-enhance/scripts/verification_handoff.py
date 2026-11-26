"""Original-entry build/verify handoff. Builder writes proposals; independent review pins authority."""
import json
import os
from pathlib import Path
import re
import sys
import uuid

from phase_freeze import authority, plain, record, require, sha
from isolation_workspace import plan, seal, encoded

ORDER = ('generation', 'generated', 'release', 'verification')


def bound_record(binding, workspace):
    require(set(binding) == {'path', 'sha256'}, 'Invalid review fact binding')
    path = plain(binding['path'])
    require(not path.resolve().is_relative_to(workspace.resolve()), 'Review fact must be external')
    require(sha(path) == binding['sha256'], 'Review fact digest changed')
    return record(path)


def review_chain(binding, expected, terminal_stage, allowed_builder=None):
    """Validate real parent review records, not just the shape of a parent hash."""
    workspace = plain(expected['workspaceRoot'])
    seen, rows, current = set(), [], binding
    terminal = None
    while current is not None:
        identity = (current['path'], current['sha256'])
        require(identity not in seen and len(seen) < 8, 'Review chain cycle/length')
        seen.add(identity)
        value = bound_record(current, workspace)
        require(set(value) == {'schemaVersion','kind','decision','stage','scopeId','workspaceRoot','builderId',
                               'reviewerId','subject','tools','parent','request','handoffRoot','allowedReviewers'},
                'Invalid independent review fact schema')
        require(value['schemaVersion'] == 1 and value['kind'] == 'independent-stage-review'
                and value['decision'] == 'accepted', 'No independent accepted review fact')
        require(value['stage'] in ORDER and value['scopeId'] == expected['scopeId']
                and value['workspaceRoot'] == str(workspace), 'Review chain scope/root differs')
        require(set(value['subject'])=={'manifestSha256','policySha256','planSha256'}
                and all(isinstance(h,str) and re.fullmatch('[0-9a-f]{64}',h) for h in value['subject'].values()),
                'Invalid reviewed stage subject')
        require(value['stage']=='verification' or value['request'] is None, 'Pre-build review cannot approve future request')
        require(value['builderId'] and value['reviewerId'] and value['builderId'] != value['reviewerId'],
                'Builder cannot self-approve verification inputs')
        if terminal is None:
            terminal = value
            require(value['stage'] == terminal_stage, 'Wrong terminal independent review stage')
            require(value['subject'] == {'manifestSha256': expected['manifest']['sha256'],
                                        'policySha256': expected['policy']['sha256'],
                                        'planSha256': expected['planSha256']}, 'Reviewed subject binding differs')
            require(value['tools'] == expected['toolBindings'], 'Reviewed tool set differs')
            if allowed_builder is not None:
                require(value['builderId'] == allowed_builder, 'Wrong approved build owner')
        else:
            require(value['builderId'] == terminal['builderId']
                    and value['handoffRoot'] == terminal['handoffRoot']
                    and value['allowedReviewers'] == terminal['allowedReviewers'], 'Review chain ownership differs')
        require(isinstance(value['allowedReviewers'],list) and value['reviewerId'] in value['allowedReviewers'],
                'Reviewer is not in externally fixed review policy')
        for path,h in value['tools'].items():
            require(sha(plain(path)) == h, 'Reviewed stage tool changed')
        handoff_root = plain(value['handoffRoot'])
        require(handoff_root.is_dir() and not handoff_root.resolve().is_relative_to(workspace.resolve()),
                'Handoff root must be independently fixed outside inspected workspace')
        for protected_root in [workspace,plain(expected['referenceRoot']),
                               *[plain(p) for p in expected['inputRoots'].values()],Path(__file__).parent]:
            require(not handoff_root.resolve().is_relative_to(protected_root.resolve())
                    and not protected_root.resolve().is_relative_to(handoff_root.resolve()),
                    'Handoff write root overlaps protected input/reference/tool roots')
        rows.append(value)
        current = value['parent']
    require([r['stage'] for r in rows] == list(reversed(ORDER[:ORDER.index(terminal_stage)+1])),
            'Review facts skip/reorder a phase')
    require(rows[-1]['parent'] is None, 'Review chain has no generation root')
    return rows


def producer_module(root, approved):
    # Caller authority pins the exact existing tool-root/helper before any module execution.
    import importlib.util
    config=record(root/'metadata/local-tools.json')
    path=plain(root/config['toolRoot']/'scripts/producer_outputs.py')
    require(approved['toolBindings'].get(str(path))==sha(path),'Producer helper is not externally reviewed')
    spec=importlib.util.spec_from_file_location('approved_producer_outputs',path)
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    return module


def parent_release(workspace, authority_path, authority_sha):
    value = authority(authority_path,authority_sha,workspace,'release')
    require(str(Path(__file__)) in value['toolBindings'], 'Handoff module was not part of reviewed tool scope')
    facts = review_chain(value['reviewEvidence'],value,'release')
    return value, facts


def unchanged_inputs(root, approved):
    manifest, policy = Path(approved['manifest']['path']), Path(approved['policy']['path'])
    resolved = plan(manifest,policy,approved['phases'],root.parent/(approved['scopeId']+'-handoff-check-'+uuid.uuid4().hex))
    resolved['destination']=str(root);resolved.pop('planSha256');resolved['planSha256']=seal(resolved)
    require(resolved['planSha256']==approved['planSha256'], 'Build changed frozen input/plan/tool selection')
    for item in resolved['copyFiles']:
        require(sha(plain(root/item['destination']))==item['sha256'], 'Built workspace input drifted: '+item['destination'])
    return resolved


def snapshot_file(root,path):
    path=plain(path)
    require(path.resolve().is_relative_to(root.resolve()) and path.is_file(), 'Controlled output outside workspace')
    rel=path.relative_to(root).as_posix()
    require(rel.split('/')[0] in ('.work','out'), 'Output role cannot include source/configuration')
    return rel,sha(path)


def collect_phase_outputs(root, audit, artifacts, inherited):
    """Carry previously frozen generation outputs into this same-build handoff."""
    from input_scope import relative
    outputs, seen = {}, set()
    def include(path, expected=None):
        rel, h = snapshot_file(root, path)
        require(rel.casefold() not in seen, 'Phase output collision: ' + rel)
        require(expected is None or h == expected, 'Carried phase output changed: ' + rel)
        seen.add(rel.casefold())
        outputs[rel] = h
    for rel, h in inherited.items():
        include(root / relative(rel), h)
    for item in artifacts:
        include(plain(item['path']), item['sha256'])
    # This run's bounded audit only; the external request cannot include itself.
    for directory, dirs, names in os.walk(audit, followlinks=False):
        plain(directory)
        for name in dirs:
            plain(Path(directory) / name)
        for name in names:
            include(Path(directory) / name)
    return outputs


def propose_handoff(workspace,audit,release_path,release_sha):
    root,audit=plain(workspace),plain(audit)
    require(audit.parent==root/'.work' and audit.is_dir(), 'Audit must be exact direct work child')
    approved,facts=parent_release(root,release_path,release_sha)
    frozen=unchanged_inputs(root,approved)
    invocation=record(audit/'invocation.json');result=record(audit/'build-result.json')
    command=invocation['command']
    require(isinstance(command,list) and len(command)>4 and command[1:4]==['-X','utf8','-B']
            and Path(command[4]).name=='build_aep.py' and command[4] in approved['toolBindings'],
            'Build invocation did not name the reviewed original build tool')
    require(result['exitCode']==0 and result['historicalOutUnchanged'] is True
            and result['protectedHostsUnchanged'] is True, 'Build has not passed its original protection checks')
    require(invocation['cwd']==str(root) and invocation['buildId']==result['buildId'], 'Build identity/audit differs')
    require(re.fullmatch(r'[A-Za-z0-9._-]+',result['buildId']), 'Invalid build ID')
    require(sha(plain(root/invocation['releasePlan']))==invocation['releasePlanSha256'], 'Release plan drifted')
    require(invocation['inputIsolation']['authority']=={'path':str(Path(release_path)),'sha256':release_sha}
            and invocation['inputIsolation']['planSha256']==approved['planSha256'], 'Invocation approval differs')
    # The original input map is additive and never silently rewritten for a new stage.
    for text,h in invocation['protectedHashes'].items():
        path=plain(text)
        if '.local' in {p.casefold() for p in path.parts}:
            require(path.name in ('app-enhance-signing.keystore','author-profile.json'),
                    'Unexpected credential in protection map')
            # Original pinned entry/verifier owns these two checks. Never read an author private key here.
            continue
        require(sha(path)==h,'Original protected input drifted')
    require(len(result['artifacts'])==4, 'Expected original four-artifact delivery set')
    artifacts=[]
    for item in result['artifacts']:
        path=plain(item['path'])
        require(path.parent==root/'out' and path.stat().st_size==item['size'] and sha(path)==item['sha256'],
                'Original build artifact changed')
        artifacts.append(dict(item))
    producer=producer_module(root,approved).verify_receipt(root,audit,invocation,approved,facts)
    outputs = collect_phase_outputs(root, audit, artifacts, approved['phaseOutputs'])
    request={'schemaVersion':1,'kind':'verification-handoff-request','decision':'proposal-only','reviewed':False,
             'scopeId':approved['scopeId'],'workspaceRoot':str(root),'audit':str(audit),'buildId':result['buildId'],
             'builderId':facts[0]['builderId'],'releaseAuthority':{'path':str(Path(release_path)),'sha256':release_sha},
             'releaseReview':approved['reviewEvidence'],'planSha256':approved['planSha256'],
             'originalProtectedHashes':invocation['protectedHashes'],'phaseOutputs':outputs,'artifacts':artifacts,
             'handoffRoot':facts[0]['handoffRoot'],'tools':approved['toolBindings'],
             'allowedReviewers':facts[0]['allowedReviewers'],'producer':producer}
    return request


def write_request(workspace,audit,release_path,release_sha):
    request=propose_handoff(workspace,audit,release_path,release_sha)
    path=plain(Path(request['handoffRoot'])/(request['buildId']+'.verification-request.json'))
    with path.open('xb') as stream:stream.write(encoded(request))
    return {'status':'awaiting-independent-verification-review','request':{'path':str(path),'sha256':sha(path)},
            'buildId':request['buildId'],'builtAgain':False,'releaseApproved':False}


def verify_handoff(workspace,audit,request_path,request_sha,verification_path,verification_sha):
    root,audit=plain(workspace),plain(audit)
    request_path=plain(request_path)
    require(not request_path.resolve().is_relative_to(root.resolve()) and sha(request_path)==request_sha,
            'Caller-pinned external handoff request required')
    request=record(request_path)
    require(request['kind']=='verification-handoff-request' and request['decision']=='proposal-only'
            and request['reviewed'] is False, 'Build must not approve its own handoff request')
    actual=propose_handoff(root,audit,request['releaseAuthority']['path'],request['releaseAuthority']['sha256'])
    require(actual==request, 'Build outputs/inputs/review chain drifted after handoff request')
    approved=authority(verification_path,verification_sha,root,'verification')
    require(approved['parentAuthoritySha256']==request['releaseAuthority']['sha256'],
            'Verification freeze must bind actual release authority')
    require(approved['scopeId']==request['scopeId'] and approved['planSha256']==request['planSha256']
            and approved['toolBindings']==request['tools'], 'Verifier authority changed input/tool scope')
    require(approved['phaseOutputs']==request['phaseOutputs'], 'Verifier output freeze differs from build request')
    facts=review_chain(approved['reviewEvidence'],approved,'verification',request['builderId'])
    require(facts[0]['parent']==request['releaseReview']
            and facts[0]['request']=={'path':str(request_path),'sha256':request_sha}, 'Verification review parent/request differs')
    require(facts[0]['allowedReviewers']==request['allowedReviewers'], 'Verifier review policy differs')
    require(Path(request['handoffRoot'])==request_path.parent, 'Request is not in approved handoff root')
    from isolation_entry import entry_preflight
    gate=entry_preflight(root,'verification',verification_path,verification_sha)
    return {'status':'passed-trusted-same-build-verification-handoff','request':{'path':str(request_path),'sha256':request_sha},
            'verificationAuthority':{'path':str(Path(verification_path)),'sha256':verification_sha},
            'audit':str(audit),'buildId':request['buildId'],'inputIsolation':gate,'builtAgain':False}


def resume_verification(workspace,audit,request_path,request_sha,verification_path,verification_sha):
    """Called only by original build entry, delegates to original verifier; no build/JVM launch here."""
    checked=verify_handoff(workspace,audit,request_path,request_sha,verification_path,verification_sha)
    root=plain(workspace)
    config=record(root/'metadata/local-tools.json')
    require(Path(sys.executable).resolve()==Path(config['python']).resolve(),'Use fixed Python')
    # Independent reviewer supplies a verification authority; release approval is never forwarded.
    command=[config['python'],'-X','utf8','-B',str(root/'scripts/verify_release.py'),str(audit),
             '--isolation-mode','required','--isolation-authority',str(verification_path),
             '--isolation-authority-sha256',verification_sha,
             '--handoff-request',str(request_path),'--handoff-request-sha256',request_sha]
    import subprocess
    # Verifier console is captured by parent as bytes, not pre-created inside the frozen audit tree.
    result=subprocess.run(command,cwd=root,capture_output=True)
    evidence=Path(record(request_path)['handoffRoot'])/(checked['buildId']+'.verification-console.log')
    with evidence.open('xb') as stream:stream.write(result.stdout+result.stderr)
    for item in record(request_path)['artifacts']:
        require(sha(plain(item['path']))==item['sha256'],'Artifact changed during original final verification')
    for text,h in record(request_path)['originalProtectedHashes'].items():
        if '.local' in {p.casefold() for p in Path(text).parts}:
            continue
        require(sha(plain(text))==h,'Protected input changed during final verification')
    for text,h in checked['inputIsolation']['protected'].items():
        require(sha(plain(text))==h,'Verification authority/input/tool changed during final verification')
    for relative,h in record(request_path)['phaseOutputs'].items():
        require(sha(plain(root/relative))==h,'Reviewed pre-verification build evidence changed')
    require(sha(plain(request_path))==request_sha,'Handoff request changed during verification')
    approved=authority(verification_path,verification_sha,root,'verification')
    review_chain(approved['reviewEvidence'],approved,'verification',record(request_path)['builderId'])
    receipt={'status':'verified' if result.returncode==0 else 'verification-failed','exitCode':result.returncode,
             'buildId':checked['buildId'],'handoff':checked['request'],'verificationAuthority':checked['verificationAuthority'],
             'builtAgain':False,'runtimeVerified':False}
    with (evidence.parent/(checked['buildId']+'.verification-resume.json')).open('xb') as stream:stream.write(encoded(receipt))
    return result.returncode
