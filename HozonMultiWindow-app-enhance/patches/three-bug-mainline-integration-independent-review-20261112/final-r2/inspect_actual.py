"""Independent read-only inspection of fixed V220-r1 production and retained evidence.

No production module is imported or executed. Only this review directory is written.
This is artifact inspection, not an application/unit test or a new build.
"""
from pathlib import Path
import concurrent.futures, hashlib, json, re, sys

BASE = Path(__file__).resolve().parent
ROOT = BASE.parents[2]
OUT = BASE / 'run-01'
OUT.mkdir()
MAIN = ROOT / 'patches/three-bug-mainline-integration-r2-20261112'
FIXED = sys.argv[1]
assert re.fullmatch(r'[0-9a-f]{64}', FIXED)
checks = {}
pins = {}

def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for block in iter(lambda: stream.read(2**20), b''):
            h.update(block)
    return h.hexdigest()

def read(path):
    path = Path(path)
    pins[str(path.relative_to(ROOT)).replace('\\', '/')] = sha(path)
    return json.loads(path.read_bytes())

def require(value, label):
    assert value, label
    checks[label] = True

def save(name, value):
    with (OUT / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

def methods(data):
    text = data.decode('utf-8')
    parts = re.findall(r'(?ms)^\.method\s.*?^\.end method[^\n]*(?:\n|$)', text)
    result = {part.splitlines()[0].split()[-1]: part for part in parts}
    assert len(result) == len(parts)
    return result

def canonical(text):
    labels = {}
    rows = []
    for line in text.splitlines():
        # All strings are retained exactly; only whitespace/comments outside strings change.
        parts = re.split(r'("(?:\\.|[^"\\])*")', line)
        for i in range(0, len(parts), 2):
            if '#' in parts[i]:
                parts[i:] = [parts[i].split('#', 1)[0]]
                break
        line = ''.join(parts).strip()
        if not line or re.match(r'^\.(?:source|line|prologue|epilogue|local|end local|restart local|param|end param)(?:\s|$)', line):
            continue
        parts = re.split(r'("(?:\\.|[^"\\])*")', line)
        for i in range(0, len(parts), 2):
            parts[i] = re.sub(r'(?<![\w;]):[A-Za-z_][A-Za-z_0-9]*',
                lambda m: labels.setdefault(m[0], ':label_' + str(len(labels))), parts[i])
            parts[i] = re.sub(r'\s+', ' ', parts[i])
        rows.append(''.join(parts))
    return '\n'.join(rows)

try:
    require(sha(MAIN/'production-verification.json') == FIXED, 'fixed production receipt')
    receipt = read(MAIN/'production-verification.json')
    reception = read(MAIN/'RECEPTION.json')
    before = read(MAIN/'INPUTS-BEFORE.json')
    v219 = read(ROOT/'patches/verify-const16-v219-r2-20261111/FREEZE.json')
    require(before == v219['inputs'], 'V219 exact pre-inventory')
    require(sha(MAIN/'RECEPTION.json') == receipt['receptionSha256'], 'reception receipt binding')
    paths = [p for p in (ROOT/'target/decoded').rglob('*') if p.is_file()
             and not {'build','dist','__pycache__'}.intersection(p.relative_to(ROOT/'target/decoded').parts)]
    for base, pattern in [('target/java','*.java'), ('scripts','*.py'), ('metadata','*.json')]:
        paths.extend((ROOT/base).rglob(pattern))
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        current = dict(zip((p.relative_to(ROOT).as_posix() for p in paths), pool.map(sha, paths)))
    current = dict(sorted(current.items()))
    require(current == receipt['inputs'] and len(current) == 14647, 'actual 14647 inventory equals fixed receipt')
    delta = {p:dict(beforeSha256=before.get(p), afterSha256=current.get(p))
             for p in sorted(before.keys()|current.keys()) if before.get(p) != current.get(p)}
    require(delta == receipt['changedProductionFiles'] and len(delta) >= 44, 'exact declared production deltas')
    require(not before.keys()-current.keys(), 'no removed production input')
    for row in reception['targets']:
        relative = row['path']
        require(before[relative] == row['beforeSha256'] == sha((MAIN/'before-production'/relative) if (MAIN/'before-production'/relative).is_file() else (MAIN/'before-supplement'/relative)), 'target preimage '+relative)
        require(current[relative] == row['afterSha256'] == sha(Path(row['source'])), 'target after/candidate '+relative)
    require(len(reception['targets']) == 11, 'eleven cumulative direct targets')
    gpath = ROOT/receipt['featureGeneration']['report']
    require(sha(gpath) == receipt['featureGeneration']['sha256'], 'generation digest binding')
    generation = read(gpath)
    diag = ROOT/'patches/three-repair-diagnostic-supplement-20261112'
    require(sha(diag/'SEAL.json') == reception['diagnosticSupplementSealSha256'] == '351a1f9d21fd3eb425f712f7eb7586401612132fb236ea1e25f350a6e96c016a', 'supplement exact candidate seal')
    seal = read(diag/'SEAL.json')
    require(sha(diag/'MANIFEST.json') == seal['manifestSha256'] == '96ada25a1fcaf62321b43756dd4bfefbdbe093d8e174722e7ec5dc66780affe6', 'supplement exact candidate manifest')
    manifest = read(diag/'MANIFEST.json')
    for relative, row in manifest['files'].items():
        require(sha(diag/relative) == row['sha256'] and (diag/relative).stat().st_size == row['bytes'], 'supplement sealed '+relative)
    reviewed = reception['diagnosticSupplementReview']
    require(sha(ROOT/reviewed['path']) == reviewed['sha256'] == '3ca7bb9d4b9593abb68e1cdab0ee71f58420c944f7e2ed7782fe855ff688ef11', 'fixed candidate independent review received')
    candidate_review = read(ROOT/reviewed['path'])
    require(candidate_review['candidateAccepted'] and candidate_review['candidateSealSha256'] == sha(diag/'SEAL.json') and candidate_review['candidateManifestSha256'] == sha(diag/'MANIFEST.json'), 'candidate review seal manifest binding')
    accepted = read(diag/'candidate/project/.work/feature-generation-ufoptemf/report.json')
    require(sha(diag/'candidate/project/.work/feature-generation-ufoptemf/report.json') == '6635cdd789ce229eff3c1def5271a8314b3b411b8d3c8495d83cc4870a2f3150', 'final refined candidate generation')
    expected = {}
    for key in ['sources','generated']:
        values = {row['path']:row['sha256'] for row in accepted[key]}
        require(values == {row['path']:row['sha256'] for row in generation[key]}, 'production exact accepted supplement '+key+' union')
        require(all(current[p] == digest for p,digest in values.items()), 'actual installed '+key+' union')
        expected[key] = values
    old_reception = read(ROOT/'patches/three-bug-mainline-integration-20261112/RECEPTION.json')
    target_pins = {r['path']:r['afterSha256'] for r in old_reception['targets']}
    target_pins.update({r['path']:r['afterSha256'] for r in read(diag/'CANDIDATE.json')['changes']})
    require({r['path']:r['afterSha256'] for r in reception['targets']} == target_pins, 'exact old three-repair plus six supplement target union')
    preparation = ROOT/'patches/three-bug-mainline-integration-independent-review-20261112/r2-tool-preparation-r1/SOURCE-PINS.json'
    for relative,digest in read(preparation).items():
        require(sha(MAIN/relative) == digest, 'fixed reviewed r2 integration source '+relative)
    require(reception['expectedGeneration'] == {'sources':expected['sources'], 'classes':expected['generated']}, 'reception exact expected union')
    require(len(expected['sources']) == 36 and len(expected['generated']) == 146, '36 source 146 generated closure')
    require(generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged'] and not generation['stubInDex'], 'generation success and stub boundary')
    require(not generation['closure']['unresolvedClasses'] and not generation['staticChecks']['errors'], 'generation closure and local checks')
    for section in ['tools']:
        for name,row in generation[section].items():
            require(sha(Path(row['path'])) == row['sha256'], 'generation tool '+name)
    for section in ['generatorScripts']:
        require(all(sha(ROOT/path) == digest for path,digest in generation[section].items()), 'generator script pins')
    for section in ['compileOnlyStubs','hostContracts','preservedHostClasses']:
        require(all(sha(ROOT/row['path']) == row['sha256'] for row in generation[section]), 'generation '+section+' pins')
    require(all(sha(ROOT/row['path']) == row['sha256'] for row in generation['dex']), 'generated dex pins')
    gatepath = ROOT/receipt['combinedVerification']['path']
    require(sha(gatepath) == receipt['combinedVerification']['sha256'], '147 gate fixed digest')
    gate = read(gatepath)
    require(gate['status'] == 'passed' and gate['selectedClasses'] == 147 and gate['generatedClasses'] == 146 and gate['hostClasses'] == 1, '147 class gate retained success')
    require(gate['sourceGenerationSha256'] == sha(gpath), 'gate production generation binding')
    w = gatepath.parent
    require(sha(w/'candidate-host.dex') == gate['assembledDexSha256'], '147 dex binding')
    abi = read(w/'SDK-ACTUAL-HOST-ABI.json')
    require(not abi['errors'] and not abi['unresolvedInheritedMembers'], 'actual host SDK ABI retained errors empty')
    host_inputs = read(w/'ACTUAL-HOST-INPUTS.json')
    actual_smali = {str(p):current[p.relative_to(ROOT).as_posix()] for p in (ROOT/'target/decoded').glob('smali*/**/*.smali')}
    require(host_inputs == actual_smali and len(host_inputs) == 11251, 'actual full host inventory equals gate inputs')
    require(all(row['exitCode'] == 0 for row in gate['commands']) and len(gate['commands']) == 5, 'five gate commands actual retained exit0')
    for row in gate['commands']:
        for ext in ['stdout','stderr']:
            require((w/'logs'/(row['label']+'.'+ext+'.txt')).is_file(), 'retained gate command log '+row['label']+' '+ext)
    owners = {row['class'] for row in generation['generated']}
    owner = lambda p: re.search(r'^\.class\s+.*?(L[^\s;]+;)\s*$', p.read_text(encoding='utf-8'), re.M)[1]
    host = read(MAIN/'HOST-EDIT.json')
    hp = ROOT/host['path']; old = (MAIN/'before-production'/host['path']).read_bytes(); new = hp.read_bytes()
    call = b'invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V'
    require(old.count(call) == 1 and old.replace(call,call.replace(b'->beforeSelect(',b'->restoreSelection(')) == new, 'single host exact invoke replacement only')
    require(host['invokeWordsBefore'] == host['invokeWordsAfter'] == 1 and host['localsBefore'] == host['localsAfter'] == 2, 'host word/local unchanged')
    owners.add(owner(hp))
    require({owner(p) for p in (w/'smali').rglob('*.smali')} == owners == {owner(p) for p in (w/'readback').rglob('*.smali')}, 'exact 147 input/readback owners')
    for row in generation['generated']:
        source = ROOT/row['generatedPath']; destination = w/'readback'/(row['class'][1:-1]+'.smali')
        require(sha(source) == row['sha256'] == sha(destination), 'byte identical generated readback '+row['class'])
        require(sha(w/'smali'/(row['class'][1:-1]+'.smali')) == row['sha256'], 'gate exact generated input '+row['class'])
    rb = (w/'readback-locals'/(owner(hp)[1:-1]+'.smali')).read_bytes()
    a,b = methods(new), methods(rb)
    require(a.keys() == b.keys() and all(canonical(a[key]) == canonical(b[key]) for key in a), 'host method readback debug-label only')
    outside = lambda data: re.sub(r'(?ms)^\.method\s.*?^\.end method[^\n]*(?:\n|$)', '', data.decode('utf-8'))
    require(canonical(outside(new)) == canonical(outside(rb)), 'host outside-method readback equal')
    plan = read(ROOT/'metadata/release-plan.json'); oldplan = read(MAIN/'before-production/metadata/release-plan.json')
    require(plan['previousRecord'] == oldplan['previousRecord'] and plan['previousRecord']['buildId'] == 'multiwindow-05.33.33-20261106-185723972', 'cumulative 1857 baseline preserved')
    history_path = ROOT/plan['previousRecord']['path']; require(sha(history_path) == plan['previousRecord']['sha256'], '1857 history digest')
    history = read(history_path); baseline = {p.replace('\\','/'):h for p,h in history['inputFilesSha256'].items()}
    actual = {p.removeprefix('target/decoded/'):h for p,h in current.items() if p.startswith('target/decoded/')}
    listed = {row['path']:row for row in plan['allowedChanges']}
    require(len(listed) == len(plan['allowedChanges']) == 182, '182 exact cumulative allowlist entries')
    require(set(listed) == {p for p in baseline.keys()|actual.keys() if baseline.get(p) != actual.get(p)}, 'cumulative allowlist exact actual delta')
    for p,row in listed.items():
        require(row['beforeSha256'] == baseline.get(p) and row['afterSha256'] == actual.get(p), 'cumulative before after '+p)
        if 'beforeFile' in row:
            require(sha(ROOT/row['beforeFile']) == row['beforeSha256'], 'cumulative retained preimage '+p)
    require(plan['allowedArchiveChanges'] == oldplan['allowedArchiveChanges'], 'archive resource allowlist preserved')
    require(not plan['reviewed'] and plan['enhancementRevision'] == receipt['revision'] == 'V2.0.20', 'no premature approval')
    require(all(not receipt[k] for k in ['runtimeVerified','reviewedReleaseApproved','fullBuildStarted','allLyricBlanksFixed','reason9Resolved','srRootCauseProven']), 'honest runtime and scope flags')
    require(sha(MAIN/'production-verification.json') == FIXED, 'fixed receipt still unchanged at end')
    save('ACTUAL-INPUTS.json', current)
    save('CHECKS.json', dict(status='passed-artifact-inspection',productionVerificationSha256=FIXED,checks=checks,
        counts=dict(inputs=len(current),changedInputs=len(delta),sources=36,generatedClasses=146,hostClasses=1,gateClasses=147),
        productionWrites=False,productionModulesExecuted=False,newBuildCommands=0,deviceOperations=0,unitTestsRun=False,applicationSimulated=False,runtimeVerified=False))
    save('SOURCE-PINS.json', pins)
    print(json.dumps(dict(status='passed-artifact-inspection',checks=len(checks),inputs=len(current),changedInputs=len(delta),releaseApproved=False)))
except BaseException as error:
    save('FAILURE.json', dict(status='inspection-incomplete',error=repr(error),passedCheckCount=len(checks),productionVerificationSha256=FIXED))
    raise
