"""Capture the existing read-only OEM snapshot seam without invoking it."""
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from snapshot_log_methods import parse_methods

def sha(data):
    return hashlib.sha256(data).hexdigest()

assert not (HERE / 'CONTRACT.json').exists(), 'Preserve prior capture'
relative = 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali'
data = (ROOT / relative).read_bytes()
owner, methods = parse_methods(data)
signature = 'lambda$onMediaServiceConnected$2$MediaStatusManager()V'
text = methods[signature]['text']
assert '->getMediaInfo(II)Lof/mediaserver/hz/HzMediaInfo;' in text
assert '->onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V' in text
assert 'iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface' in text
assert 'invoke-interface {v2, v1, v3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaInfo(II)' in text
(HERE / 'existing-reconnect-method.smali').write_text(text, encoding='utf-8')
result = dict(status='read-only-seam-confirmed-static-only', path=relative, owner=owner,
    fileSha256=sha(data), method=signature, capturedMethodSha256=sha((HERE / 'existing-reconnect-method.smali').read_bytes()),
    interface='Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaInfo(II)Lof/mediaserver/hz/HzMediaInfo;',
    existingArguments=['literal zero', 'mCurrentPlaySource'],
    existingResultConsumer='mIAudioSourceCallback.onMediaInfoChanged(HzMediaInfo)',
    avoidCallingWholeMethod=True,
    reason='The enclosing reconnect method also invokes setMediaSource and repeat-mode synchronization. Only the getter and validated result-ingress seam are candidates for passive reuse.',
    proposedValidation=['Capture source/selection/connection and live holder before asynchronous read', 'Recheck current source, actual iconList, same lifecycle and fresh request after read', 'Reject a result whose actual source does not match requested source', 'Bound worker/queue/timeouts and reject late results', 'Do not route anonymous lyrics or infer playback-instance/seek identity from this metadata'],
    sourceFollowCandidateProblem='Clearing a target cache after the only source metadata event can leave no subsequent event to restore OEM card content.',
    deviceOrGetterInvoked=False, productionChanged=False, strictLyricProof=False)
(HERE / 'CONTRACT.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status=result['status'],fileSha256=result['fileSha256'],productionChanged=False)))
