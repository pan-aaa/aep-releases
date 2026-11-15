"""Fix review output pins without executing any mainline or candidate action."""
from pathlib import Path
import ast
import hashlib
import json

O = Path(__file__).resolve().parent
R = O.parent.parent
index_path = O / 'INPUT-HASHES.json'
index = json.loads(index_path.read_bytes())
registry = {row['path']: row for row in index['files']}

def pin(path):
    path = Path(path).resolve()
    data = path.read_bytes()
    return dict(path=path.as_posix(), bytes=len(data), sha256=hashlib.sha256(data).hexdigest())

tools = []
for name in ['integrate.py', 'generate.py', 'validate_production.py', 'finalize_production.py']:
    path = R / 'patches/pause-boundary-mainline-20261115' / name
    current = pin(path)
    previous = registry[current['path']]
    assert all(current[key] == previous[key] for key in current), name
    ast.parse(path.read_bytes(), filename=str(path))
    tools.append(dict(**current, executed=False))
for path in [R / 'scripts/reverify_release.py', R / 'scripts/release_contract.py',
             R / 'patches/v225-release-freeze-20261115/FREEZE.json',
             Path('C:/Users/W/.codex/plugins/cache/openai-api-curated/superpowers/d420d130/skills/verification-before-completion/SKILL.md')]:
    current = pin(path)
    if current['path'] in registry:
        assert all(registry[current['path']][key] == current[key] for key in current)
        if 'tooling-gate-semantic-review' not in registry[current['path']]['roles']:
            registry[current['path']]['roles'].append('tooling-gate-semantic-review')
    else:
        registry[current['path']] = dict(**current, roles=['tooling-gate-semantic-review'])
index['files'] = sorted(registry.values(), key=lambda row: row['path'])
index_path.write_text(json.dumps(index, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
report = (O / 'REPORT.md').read_text('utf-8')
assert sum('\u4e00' <= char <= '\u9fff' for char in report) <= 400
checks = json.loads((O / 'STATIC-CHECKS.json').read_bytes())
assert checks['status'] == 'passed' and checks['oldOutputsByteEqual'] == 38
assert checks['shortenedArguments'] == 420 and checks['strictReadbackClasses'] == 209
result = dict(schema='pause-boundary-independent-review-v1', date='2026-11-15', axis='Standards',
    baselineHead='bd8b81a8cb022682099614eaf35b9a4fbb418585',
    candidate='E:/muwindown/HozonMultiWindow-app-enhance/patches/v225-pause-closure-chat-20261115',
    candidateSealSha256='91d91de35bf62dba0946b3ae8e31410744d0e3e661c8674159952a9dd0f557c7',
    candidateManifestSha256='1c3a2ee448c3743b22a40bb32e24295f9673476463d80c8db6917f356d782336',
    generationReportSha256='8bec57d239ccd94b1dafac6a61839e713e332f5bf7a6dc4a09e6d9260ab692fc',
    validationReportSha256='dc13d7b510ec76bf0714857c1d4ce2c95a70040918df203c90d21d2731ec92c6',
    status='passed', findings=dict(P1=[], P2=[], P3=[]), findingCounts=dict(P1=0, P2=0, P3=0),
    openP1P2=0, smellHeuristicsActionable=0, approvedForStaticIntegration=True,
    tooling=dict(status='passed_static_review_not_executed', approvedForStaticIntegration=True,
                 findings=dict(P1=[], P2=[], P3=[]), files=tools,
                 gateConclusion='Exact application and cumulative allowlist; unchanged generator and real ABI/API28 predicates; reviewed remains false.'),
    freezeVerification=dict(command='E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B E:/muwindown/HozonMultiWindow-app-enhance/patches/v225-pause-closure-chat-20261115/verify_frozen.py --production',
                            exitCode=0, files=1918, bytes=54178638, productionBaselineEntries=178),
    inspection=checks, inputHashManifest=pin(index_path), report=pin(O / 'REPORT.md'), evidence=pin(O / 'EVIDENCE.md'),
    standardsSources=pin(O / 'STANDARDS-SOURCES.md'),
    productionAppliedByReviewer=False, gitWritten=False, releaseApproved=False, runtimeVerified=False,
    businessRootCauseConfirmed=False, incidentStatus='open_awaiting_real_recurrence', newV10RealRows=0,
    boundary='Standards axis only. No compile, assembly, app/parser execution, tests, simulated rows, devices, network, APK/AEP or production writes. Tooling judged from fixed source only.')
(O / 'RESULT.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
outputs = {p.relative_to(O).as_posix(): pin(p) for p in sorted(O.rglob('*')) if p.is_file() and p.name != 'OUTPUT-HASHES.json'}
(O / 'OUTPUT-HASHES.json').write_text(json.dumps(outputs, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
for name in ['REPORT.md', 'INPUT-HASHES.json', 'RESULT.json', 'OUTPUT-HASHES.json']:
    print(json.dumps(pin(O / name)))
