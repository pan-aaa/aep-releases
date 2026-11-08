"""Explain the retained broad comparison failure without changing comparison rules."""
from pathlib import Path
import json
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from release_contract import read_json, sha, load_normalizer, canonical_class
from aep_runtime import canonical_smali

work = ROOT / '.work/verify-switch-20261108'
survey_path = work / 'full-extraction-survey.json'
survey = read_json(survey_path)
assert survey['status'] == 'failed' and not survey['failures'] and len(survey['differentClasses']) == 29
new = load_normalizer(read_json(ROOT / 'metadata/build-baseline.json'), canonical_smali)
old = load_normalizer(read_json(HERE / 'build-baseline.before.json'), canonical_smali)
extracted = ROOT / '.work/release-20261108T154033959/final-extracted'
explained = []
for item in survey['differentClasses']:
    owner = item['class']
    path = next(extracted.glob('classes*/' + owner[1:-1] + '.smali'))
    folder = path.relative_to(extracted).parts[0]
    source = ROOT / 'target/decoded' / ('smali' if folder == 'classes' else 'smali_' + folder) / (owner[1:-1] + '.smali')
    if not source.is_file():
        assert owner == 'Lcom/netamade/aep/RuntimeInjector;'
        expected = ROOT / '.tools/app-enhance/assets/runtime/smali/com/netamade/aep/RuntimeInjector.smali'
        assert canonical_class(expected.read_bytes(), new, canonical_smali) == canonical_class(path.read_bytes(), new, canonical_smali)
        explained.append({'class': owner, 'type': 'runtime-injection', 'runtimeSourceSha256': sha(expected), 'match': True})
        continue
    left = canonical_class(source.read_bytes(), new, canonical_smali)
    right = canonical_class(path.read_bytes(), new, canonical_smali)
    assert left[2] == right[2]
    assert canonical_class(source.read_bytes(), old, canonical_smali) != canonical_class(path.read_bytes(), old, canonical_smali)
    a, b = left[1].splitlines(), right[1].splitlines()
    assert len(a) == len(b)
    fields = []
    for before, after in zip(a, b):
        if before == after:
            continue
        assert before.startswith('.field ') and (' static ' in before)
        assert re.fullmatch(re.escape(after) + r' = (?:false|null)', before)
        fields.append({'source': before, 'final': after})
    assert fields
    explained.append({'class': owner, 'type': 'explicit-default-field-versus-implicit', 'fields': fields,
                      'allMethodsIdentical': True, 'oldNormalizerAlsoDiffers': True})
report = {'status': 'explained', 'sourceSurvey': {'path': str(survey_path), 'sha256': sha(survey_path), 'status': 'failed'},
          'classesVisited': survey['classes'], 'methodsVisited': survey['methods'], 'normalizationErrors': 0,
          'explainedDifferences': explained, 'productOrVerifierFieldRulesChanged': False, 'unitTestsRun': False,
          'boundary': 'This only classifies the additional source-vs-final survey. Previous signed DEX vs final DEX remains a mandatory full verification step.'}
(work / 'survey-explanation.json').write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': report['status'], 'differentClasses': len(explained), 'methodDifferences': 0}, ensure_ascii=False))
