"""Check Git name coverage and explicit evidence pins; no production inventory."""
from pathlib import Path
import hashlib
import json
import subprocess

A = Path(__file__).resolve().parent
R = A.parents[1]
G = R.parent
P = R / 'patches/v225-mainline-integration-20261115'
read = lambda path: json.loads(path.read_bytes())
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
tracked = set(subprocess.check_output(['git', '-c', 'core.longpaths=true', 'ls-files', '-z'], cwd=G).decode().split('\0'))
selected = set((A / 'STATIC-SELECTED-PATHS.txt').read_text(encoding='utf-8').splitlines())
root_relative = lambda path: path.resolve().relative_to(G.resolve()).as_posix()
production = read(P / 'FINAL-RELEASE-INPUTS.json')
missing = sorted(name for name in production if root_relative(R / name) not in tracked | selected)
pins = read(P / 'FINAL-REVIEW-PINS.json')['files']
for row in read(P / 'ROOT-PARAMETERS.json')['requiredEvidence']:
    assert pins.get(row['path'], row['sha256']) == row['sha256']
    pins[row['path']] = row['sha256']
pin_results = [dict(path=name, matches=sha(R / name) == expected) for name, expected in sorted(pins.items())]
expected_seals = {
    'RESULT.json': '53302cb0c916ca691e1948cc439ee51c3a9c319d5790483db546e3ba68546264',
    'REVIEW.md': 'c26f5345f5d868607d615f4b349a0b52579ef555e5316da4e6bdd904cf374fcf',
    'SEAL.json': 'ac20a5f475e95d603e9c7dc72b2b743de8474a7f99c44dd1ab25c126f69af48a',
    'MANIFEST.json': '04f51fa0400482a10d27fb6db10ab3185524643d0587ca2eaba15ae19a4d2595',
}
seal_results = {name: sha(R / 'patches/v225-production-standards-20261115' / name) == expected
                for name, expected in expected_seals.items()}
result = dict(scope='commit-path-evidence-name-closure-only', productionInputNames=len(production),
              productionNamesUntrackedAndUnselected=missing, pins=pin_results,
              sealedFinalStandardsIdentitiesUnchanged=seal_results,
              v224FreezeAlreadyTracked=root_relative(R / 'patches/v224-release-freeze-20261113/FREEZE.json') in tracked,
              helperSha256=sha(P / 'prepare_commit.py'),
              originalHelperSha256=sha(P / 'history/prepare-commit-before-pin-closure-20261115/prepare_commit.py'))
with (A / 'CLOSURE.json').open('x', encoding='utf-8', newline='\n') as stream:
    stream.write(json.dumps(result, ensure_ascii=False, indent=2) + '\n')
print(json.dumps(dict(productionInputNames=len(production), missing=missing,
                      pinCount=len(pin_results), pinMismatches=[row for row in pin_results if not row['matches']],
                      finalSealUnchanged=all(seal_results.values()),
                      v224FreezeAlreadyTracked=result['v224FreezeAlreadyTracked']), indent=2))
