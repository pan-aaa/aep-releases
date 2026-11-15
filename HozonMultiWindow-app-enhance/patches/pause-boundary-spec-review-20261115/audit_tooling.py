"""Read and pin four mainline tools without executing them or scanning production inventory."""
from pathlib import Path
import ast
import hashlib
import json

O=Path(__file__).resolve().parent
R=O.parent.parent
P=R/'patches/pause-boundary-mainline-20261115'
A=R/'patches/v225-pause-closure-chat-20261115'
inputs=json.loads((O/'REVIEW-INPUTS.json').read_bytes())

def pin(path,role='mainline-tooling-semantic-review'):
    path=path.resolve(); data=path.read_bytes()
    value=dict(bytes=len(data),sha256=hashlib.sha256(data).hexdigest(),role=role)
    inputs['files'][path.as_posix()]=value
    return value

def source(name):
    path=P/name; pin(path)
    value=path.read_text('utf-8')
    ast.parse(value)
    return value

integrate=source('integrate.py')
generate=source('generate.py')
validate=source('validate_production.py')
finalize=source('finalize_production.py')
template_path=R/'patches/strict-app-owner-mainline-20261112/validate_production.py'
template=template_path.read_text('utf-8'); pin(template_path,'original-static-driver')
tree=ast.parse(validate)
old=next(n.value.value for n in tree.body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='before' for t in n.targets))
assert template.count(old)==1
assert old=="    gp=R/'.work/feature-generation-7ou7p3ud/report.json'\n    assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'"
assert validate.count('source.replace(before, after)')==1
assert "assert sha(T) == 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60'" in validate
assert "'sources']} == {r['path']: r['sha256'] for r in candidate['sources']}" in validate
assert "'generated']} == {r['class']: r['sha256'] for r in candidate['generated']}" in validate
assert len([n for n in ast.walk(ast.parse(generate)) if isinstance(n,ast.Call) and isinstance(n.func,ast.Attribute) and isinstance(n.func.value,ast.Name) and n.func.value.id=='subprocess' and n.func.attr=='run'])==1
assert "'-X', 'utf8', '-B', str(R / 'scripts/regenerate_features.py'), '--install'" in generate
assert "assert not (P / 'PRODUCTION-GENERATION-EXECUTION.json').exists()" in generate
assert "['reviewed'] is False" in generate
assert 'bounded_run' not in generate
assert "before_plan.replace(b'\"reviewed\": true', b'\"reviewed\": false', 1)" in integrate
assert integrate.index('PLAN.write_bytes(unreviewed)') < integrate.index("shutil.copyfile(R / row['source'], target)")
assert "review_receipt['approvedForStaticIntegration'] and review_receipt['openP1P2'] == 0" in integrate
assert "assert contract['files'] == rows and contract['beforePlan'] == pin(PLAN)" in integrate
assert "assert inventory() == frozen" in integrate
assert "assert delta == permitted" in finalize
assert "assert not frozen.keys() - actual.keys()" in finalize
assert "assert {k for k in plan if plan[k] != old_plan[k]} == {'reviewed', 'allowedChanges', 'featureGeneration'}" in finalize
for expression in ['load_plan(ready=False)', 'check_changes(plan, previous, current)', 'check_feature_generation(plan)', 'check_historical_hosts(plan)']:
    assert expression in finalize
assert "assert plan['reviewed'] is False" in finalize
contract_path=P/'APPLICATION-CONTRACT.json'; pin(contract_path,'prepared-not-applied-contract')
contract=json.loads(contract_path.read_bytes())
changes=json.loads((A/'CHANGES.json').read_bytes())
expected=[dict(path=r['path'],source=(A/'candidate/project'/r['path']).relative_to(R).as_posix(),before=r['before'],after=r['after']) for r in changes]
expected.append(dict(path='docs/music-pause-boundary-schema.md',source=(A/'SCHEMA.md').relative_to(R).as_posix(),before=None,after=hashlib.sha256((A/'SCHEMA.md').read_bytes()).hexdigest()))
assert contract['files']==expected and len(expected)==7
for rec in expected:
    target=R/rec['path']; before=hashlib.sha256(target.read_bytes()).hexdigest() if target.exists() else None
    assert before==rec['before']
    assert hashlib.sha256((R/rec['source']).read_bytes()).hexdigest()==rec['after']
for name in ['scripts/reverify_release.py','scripts/release_contract.py','scripts/regenerate_features.py',
             'patches/v225-release-freeze-20261115/FREEZE.json',
             'patches/v225-static-closure-dispatch-20261115/PAUSE-CANDIDATE-RECEPTION.json',
             'metadata/release-plan.json']:
    pin(R/name,'tooling-direct-dependency')
assert contract['retainedFreeze']['sha256']==inputs['files'][(R/contract['retainedFreeze']['path']).resolve().as_posix()]['sha256']
assert contract['rootReception']['sha256']==inputs['files'][(R/contract['rootReception']['path']).resolve().as_posix()]['sha256']
assert contract['beforePlan']['sha256']==inputs['files'][(R/'metadata/release-plan.json').resolve().as_posix()]['sha256']
assert not (P/'APPLICATION.json').exists()
evidence=dict(status='passed_static_review_not_executed',findings=dict(P1=[],P2=[],P3=[]),
    fourTools={name:inputs['files'][(P/name).resolve().as_posix()] for name in ['integrate.py','generate.py','validate_production.py','finalize_production.py']},
    preparedContract=inputs['files'][contract_path.resolve().as_posix()],
    exactSourceScriptSchemaPaths=expected,
    originalDriver=inputs['files'][template_path.resolve().as_posix()],
    originalDriverAssertCount=sum(isinstance(n,ast.Assert) for n in ast.walk(ast.parse(template))),
    conclusions=[
        'integrate: pinned original inventory and seven exact before/after paths; review receipt required; reviewed false before copy; local backups.',
        'generate: exactly one unchanged production feature-generator subprocess; new receipt/report required; reviewed false; configured Python enforced by generator.',
        'validate: original driver pinned; only generation report path/hash replaced; candidate source/generated equality additionally required; original host/SDK/API28/strict readback gates retained.',
        'finalize: fresh generation/readback/ABI and installed hash checks; cumulative allowlist changes confined to generated paths; exact frozen inventory delta; check_changes/check_feature_generation/check_historical_hosts retained; reviewed false.'
    ],toolsExecuted=False,productionAppliedAtReview=False,fullBuild=False,unitTests=False,deviceOperations=0,
    approvedForStaticIntegration=True,releaseApproved=False,runtimeVerified=False)
(O/'TOOLING-EVIDENCE.json').write_text(json.dumps(evidence,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
inputs['files']=dict(sorted(inputs['files'].items()))
inputs['fileCount']=len(inputs['files']);inputs['totalBytes']=sum(v['bytes'] for v in inputs['files'].values())
(O/'REVIEW-INPUTS.json').write_text(json.dumps(inputs,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status=evidence['status'],fourToolPins=evidence['fourTools'],reviewInputFiles=inputs['fileCount']),ensure_ascii=False))
