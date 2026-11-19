"""Inspect real preparation bytes/AST only; never execute release candidates."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import argparse
import ast
import hashlib
import json

P = Path(__file__).resolve().parent


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def read(name):
    return json.loads((P / name).read_bytes())


def save(name, value):
    require(not any((P / key).exists() for key in ('SEAL.json', 'REVIEW-RECEIPT.json', 'FREEZE.json')),
            'Do not alter a formally sealed candidate')
    (P / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8', newline='\n')


class Normalize(ast.NodeTransformer):
    def visit_Constant(self, node):
        return ast.copy_location(ast.Constant(value='<string>'), node) if isinstance(node.value, str) else node

    def visit_ImportFrom(self, node):
        node.module = node.module.replace('v225', 'v226') if node.module else None
        return self.generic_visit(node)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.parse_args()
    inputs = read('INPUTS.json')
    syntax = {}
    for path in sorted(P.glob('*.py')):
        raw = path.read_bytes()
        ast.parse(raw, filename=path.name)
        syntax[path.name] = sha(raw)
    audits = []
    for row in read('ADAPTATION.json')['files']:
        source = (P / 'sources' / row['source']).read_bytes()
        candidate = (P / row['output']).read_bytes()
        require(sha(source) == row['sourceSha256'] and sha(candidate) == row['candidateSha256'], 'Code pin differs')
        transformed = source.decode('utf-8')
        for replacement in row['replacements']:
            require(transformed.count(replacement['before']) == replacement['count'], 'Adaptation count differs')
            transformed = transformed.replace(replacement['before'], replacement['after'])
        require(transformed.encode() == candidate, 'Literal adaptation output differs')
        old, new = ast.parse(source), ast.parse(candidate)
        calls = lambda tree: sum(isinstance(node, ast.Call) and isinstance(node.func, ast.Name)
                                 and node.func.id == 'require' for node in ast.walk(tree))
        asserts = lambda tree: sum(isinstance(node, ast.Assert) for node in ast.walk(tree))
        require(asserts(new) >= asserts(old) and calls(new) >= calls(old), 'Assertion count decreased')
        old_functions = {node.name: ast.dump(node, include_attributes=False) for node in old.body
                         if isinstance(node, ast.FunctionDef)}
        new_functions = {node.name: ast.dump(node, include_attributes=False) for node in new.body
                         if isinstance(node, ast.FunctionDef)}
        require(old_functions.keys() == new_functions.keys(), 'Original function set differs')
        audits.append(dict(file=row['output'], sourceSha256=sha(source), candidateSha256=sha(candidate),
            assertStatementsBefore=asserts(old), assertStatementsAfter=asserts(new),
            requireCallsBefore=calls(old), requireCallsAfter=calls(new),
            unchangedFunctionBodies=[name for name in old_functions if old_functions[name] == new_functions[name]],
            changedFunctionBodies=[name for name in old_functions if old_functions[name] != new_functions[name]]))
    old = ast.parse((P / 'sources/patches/v225-release-freeze-20261115/freeze_inputs.py').read_bytes())
    new = ast.parse((P / 'freeze_inputs.py').read_bytes())
    require(ast.dump(Normalize().visit(old), include_attributes=False)
            == ast.dump(Normalize().visit(new), include_attributes=False), 'Driver control-flow structure differs')
    for name, row in inputs['metadataPreviewPreimages'].items():
        require(sha((P / 'before' / name).read_bytes()) == row['sha256'], 'Preview preimage differs')
    before_plan = read('before/metadata/release-plan.json')
    candidate_plan = read('candidate/metadata/release-plan.json')
    before_meta = read('before/metadata/aep.json')
    candidate_meta = read('candidate/metadata/aep.json')
    require(candidate_plan == dict(before_plan, enhancementRevision='V2.0.26'), 'Plan preview changed extra fields')
    require(candidate_plan['reviewed'] is False and candidate_plan['previousRecord'] == before_plan['previousRecord'],
            'Review flag or cumulative baseline changed')
    prefix = (P / 'DESCRIPTION-PREFIX.txt').read_bytes()
    require(sha(prefix) == inputs['descriptionPrefix']['sha256'], 'Prefix pin differs')
    require(candidate_meta == dict(before_meta, description=prefix.decode() + before_meta['description'].split('\n', 2)[2]),
            'AEP preview changed extra fields or lost historical tail')
    # Concurrent root changes are observations, never promoted to final pins.
    drift = []
    for row in inputs['inputs']:
        path = Path(row['path'])
        actual = sha(path.read_bytes()) if path.is_file() else None
        if actual != row['sha256']:
            drift.append(dict(path=row['path'], capturedSha256=row['sha256'], currentSha256=actual))
    save('ADAPTATION-AUDIT.json', dict(scope='actual-static-text-and-ast-inspection-only', files=audits,
        freezeDriverControlFlowEqualAfterStringIdentityNormalization=True, noAssertionRemoved=True,
        candidateScriptsExecuted=False, approvalExecuted=False, freezeExecuted=False, fullBuildStarted=False,
        unitTestsRun=False))
    for name in ('RESULT.json', 'MANIFEST.json', 'SEAL.json', 'REVIEW-RECEIPT.json', 'FREEZE.json'):
        require(not (P / name).exists(), 'Unexpected formal output: ' + name)
    report = dict(status='passed-local-static-preparation-inspection-only',
        at=datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='seconds'),
        syntaxParsedSources=syntax, literalAdaptationFiles=len(audits),
        declaredObservedFilesRehashed=len(inputs['inputs']), observedDrift=drift,
        planChangedKeys=['enhancementRevision'], aepChangedKeys=['description'],
        reviewed=False, previousRecordPreserved=True, historicalDescriptionTailPreserved=True,
        freezeDriverControlFlowEqualAfterStringIdentityNormalization=True, noAssertionRemoved=True,
        finalGenerationBound=False, finalInventoryBound=False, finalFivePinsProvided=False,
        wholeReleaseReviewPassed=False, productionWritten=False, gitUsed=False, networkUsed=False,
        candidateScriptsExecuted=False, approvalExecuted=False, freezeExecuted=False, fullBuildStarted=False,
        unitTestsRun=False, syntheticEventsUsed=False, runtimeVerified=False, deviceOperations=0)
    save('STATIC-CHECK.json', report)
    print(json.dumps(dict(status=report['status'], syntaxFiles=len(syntax), adaptedFiles=len(audits),
                          declaredInputs=len(inputs['inputs']), observedDrift=len(drift),
                          productionWritten=False, finalGenerationBound=False)))


if __name__ == '__main__':
    main()
