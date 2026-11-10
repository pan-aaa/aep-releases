"""Read-only integrity/schema verification for the independent review receipt."""
from pathlib import Path
import hashlib
import json
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
TARGET=ROOT/'patches/v218-final-method-mismatch-independent-20261110'
TARGET_SEAL='229a153ca176c6416b69bbaab92d52c93f67d9ea84a98774af543465d02e9756'


def sha(raw):return hashlib.sha256(raw).hexdigest()


def load(p):return json.loads(p.read_bytes())


def main():
    assert sys.dont_write_bytecode and not sys.flags.optimize
    assert Path(sys.executable).resolve()==Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
    if len(sys.argv)>1:
        assert len(sys.argv)==3 and sys.argv[1]=='--manifest-sha256'
        expected=sys.argv[2]
        assert sha((HERE/'SHA256.json').read_bytes())==expected
        assert load(HERE/'SEAL.json')['manifestSha256']==expected
        files=load(HERE/'SHA256.json')['files']
        actual={p.relative_to(HERE).as_posix() for p in HERE.rglob('*') if p.is_file()}-{'SEAL.json','SHA256.json'}
        assert actual==set(files)
        for relative,digest in files.items():
            p=HERE/relative
            assert p.resolve().is_relative_to(HERE) and sha(p.read_bytes())==digest,relative
    assert sha((TARGET/'SHA256.json').read_bytes())==TARGET_SEAL
    target_files=load(TARGET/'SHA256.json')['files']
    actual_target={p.relative_to(TARGET).as_posix() for p in TARGET.rglob('*') if p.is_file()}-{'SEAL.json','SHA256.json'}
    assert actual_target=={r['path'] for r in target_files} and len(target_files)==441
    for row in target_files:
        data=(TARGET/row['path']).read_bytes()
        assert len(data)==row['bytes'] and sha(data)==row['sha256'],row['path']
    review=load(HERE/'REVIEW-RECEIPT.json')
    contract=load(TARGET/'REVIEW-CONTRACT.json')
    for key,value in contract['expectedExactFields'].items():assert review[key]==value,key
    assert review['inputs']==load(TARGET/'PROJECTED-INPUTS.json') and len(review['inputs'])==14634
    assert sha(json.dumps(review['inputs'],sort_keys=True,separators=(',',':')).encode())==review['inputSetSha256']
    assert review['status']=='passed' and review['verificationOnlyReview'] is True
    for axis in ('standards','spec','tools'):
        assert review[axis]==dict(status='passed',findingCount=0,findings=[])
    assert review['artifacts'] and not (set(review['artifacts']) & review['inputs'].keys())
    for relative,digest in review['artifacts'].items():
        assert '\\' not in relative and ':' not in relative and all(s not in ('','..','.') for s in relative.split('/'))
        p=ROOT/relative
        assert p.resolve().is_relative_to(ROOT) and sha(p.read_bytes())==digest,relative
    assert review['candidateSealSha256']==TARGET_SEAL
    assert review['candidateReceiptSha256']=='17c465ebec413bf49e38dad718387f01b125dd8c45dfcb454b942a8a3d53aacb'
    methods=load(HERE/'REAL-METHOD-REVIEW.json')['counts']
    assert (methods['classes'],methods['methodPairs'],methods['const4Rows'],methods['normalizedRows'],methods['unchangedNonConst4Rows'])==(175,1579,3816,102496,98680)
    assert load(HERE/'REAL-CLASS-AND-CONST4-SHAPES.json')['unrecognizedRealConst4Spellings']==[]
    assert load(HERE/'INDEPENDENT-DEX-REVIEW.json')['status']=='passed'
    assert len(load(HERE/'INDEPENDENT-DEX-REVIEW.json')['selectedMethods'])==3
    tree=load(HERE/'INDEPENDENT-AUDIT-TREE.json')
    assert tree['originalAuditTree']==dict(sha256='a287a12d751d62580451b19c026b6689e487208e06dfb92e3cada8448bd5c903',files=22505)
    assert tree['bytes']==245096516
    assert load(HERE/'INDEPENDENT-INVENTORY.json')['inventoryItems']==14634
    assert len(load(HERE/'INDEPENDENT-ORIGINAL-ARTIFACTS.json')['artifacts'])==4
    old=load(HERE/'OLD-BRANCH-PRESERVATION.json')
    assert old['fullModuleAstEqualAfterOnlyV218AdditionRemoved'] and old['v212ContractUnchanged'] and old['v213ContractUnchanged']
    for stem in ['candidate-seal-audit-sources','candidate-real-material-check']:
        record=load(HERE/'commands'/(stem+'.json'))
        assert record['exitCode']==0
        assert sha((HERE/'commands'/(stem+'.stdout.txt')).read_bytes())==record['stdoutSha256']
        assert sha((HERE/'commands'/(stem+'.stderr.txt')).read_bytes())==record['stderrSha256']
    print(json.dumps(dict(status='PASS',sealed=len(sys.argv)>1,reviewReceiptSchemaMatched=True,
        candidatePayloadFiles=441,fullReviewInputs=14634,reviewArtifacts=len(review['artifacts']),
        axes=['standards','spec','tools'],openFindings=0,realMethodPairs=1579,rawDexMethods=3,
        originalAuditFiles=22505,fullVerifierResumed=False,verifierWrites=False),ensure_ascii=False))


if __name__=='__main__':main()
