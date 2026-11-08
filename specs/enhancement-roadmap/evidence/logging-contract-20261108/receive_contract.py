"""Bind the static F1/F10 contract to unchanged, already verified logging inputs."""
from datetime import datetime
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[3]
PROJECT = REPO / 'HozonMultiWindow-app-enhance'


def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))


def sha(path):
    with path.open('rb') as source:
        return hashlib.file_digest(source, 'sha256').hexdigest()


dependencies = PROJECT / 'metadata/logging-generation-dependencies.json'
deps = read(dependencies)
v210_path = PROJECT / 'patches/mainline-media-next-20261108/FREEZE.json'
v211_path = PROJECT / 'patches/diagnostics-next-20261108/FREEZE.json'
assert sha(v210_path) == '5cc401348415b4ffab523f158480625d3c7bc3d2b94370e70d2d94e644d23274'
assert sha(v211_path) == '92c6c8a7efc1449314f677a507cd80ca0b097a59364b218987583642ec4545a1'
v210, v211 = read(v210_path), read(v211_path)
items = deps['sources'] + deps['generated_smali']
assert len(deps['sources']) == 2 and len(deps['generated_smali']) == 5
for item in items:
    assert sha(PROJECT / item['path']) == item['sha256'] == v210['inputs'][item['path']] == v211['inputs'][item['path']]
generation_path = PROJECT / '.work/logging-generation-r85lmcjf/report.json'
assert sha(generation_path) == '419acfa76b1f9c4d3919621d83d77f7fb8975a274484ca91a1c4a92aefb23dcf'
final_path = PROJECT / '.work/release-20261108T184124351/final-verification.json'
assert sha(final_path) == '70ef341b2fbf4c90ff5be5340ad49095425d84daad8a0a590af48a287c208239'
final = read(final_path)
assert final['exitCode'] == 0 and len(final['fiveLoggerClasses']) == 5
assert final['loggingConstantsAndNamingVerified'] and not final['runtimeVerified']
logger_classes = {name for item in deps['sources'] for name in item['generated_classes']}
comparisons = [item for item in final['comparisons'] if item['class'] in logger_classes]
assert len(comparisons) == 5
assert all(item['instructionsBranchesRegistersExceptionsAndFieldsMatch'] for item in comparisons)
assert sha(Path(final['finalApk'])) == final['sha256'] == '3df95623075f4a962a91ebd3ac15f841cfacaa6ed09ef1dfcc561efb8685f8e4'
contract_path = REPO / 'specs/enhancement-roadmap/research/13-logging-isolation-contract.md'
report = {
    'status': 'passed', 'at': datetime.now().astimezone().isoformat(),
    'scope': 'Static contract receipt and preservation evidence; no fault injection or product execution.',
    'contract': {'path': contract_path.relative_to(REPO).as_posix(), 'sha256': sha(contract_path)},
    'currentInputs': items,
    'sameAsV210AndV211FrozenInputs': True,
    'generation': {'path': generation_path.relative_to(PROJECT).as_posix(), 'sha256': sha(generation_path)},
    'verifiedV210': {'report': final_path.relative_to(PROJECT).as_posix(), 'sha256': sha(final_path),
                    'apkSha256': final['sha256'], 'loggerComparisons': comparisons},
    'checkedStaticTopics': ['volume_count_size', 'managed_and_legacy_names', 'mtime_age_and_order',
                           '32_create_attempts', 'utf8_record_budget', 'synchronization_and_lock',
                           'failure_recovery', 'path_check_limits', 'no_fsync_in_F1_F10'],
    'runtimeScenariosExecuted': [], 'unitTestsRun': False, 'productionWrites': False,
    'openItems': ['fault_scenarios', 'performance_budget', 'runtime_path_races', 'power_loss', 'natural_long_term_behavior'],
}
(HERE / 'receipt.json').write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': 'passed', 'unchangedSources': 2, 'unchangedGeneratedClasses': 5, 'runtimeScenariosExecuted': 0}))
