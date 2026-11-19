"""Create separate root tool variants without rewriting any prior reviewed input."""
from pathlib import Path
import ast
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parent.parent
changes = {}


def create(name, replacements):
    original = P / (name + '.py')
    source = original.read_text('utf-8')
    for before, after in replacements:
        assert source.count(before) >= 1, (name, before)
        source = source.replace(before, after)
    target = P / (name + '_r2.py')
    ast.parse(source)
    with target.open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(source)
    changes[name] = dict(originalSha256=hashlib.sha256(original.read_bytes()).hexdigest(),
                         revisedSha256=hashlib.sha256(target.read_bytes()).hexdigest(),
                         replacements=[dict(before=before, after=after) for before, after in replacements])


receipt = ('PRODUCTION-GENERATION-EXECUTION.json', 'PRODUCTION-GENERATION-R2-EXECUTION.json')
create('generate', [receipt,
    ('"""Run the original feature generator once after source-delta application."""',
     '"""Run reviewed argv spelling adapter after retained original failure; one install."""'),
    ("assert sha(generator) == old['generatorScripts']['scripts/regenerate_features.py']",
     "assert sha(generator) == old['generatorScripts']['scripts/regenerate_features.py']\n"
     "failed = read(P / 'PRODUCTION-GENERATION-EXECUTION.json')\n"
     "assert failed['exitCode'] == 2 and failed['productionGeneratorExecutions'] == 1\n"
     "failed_report = R / '.work/feature-generation-j12mij_7/report.json'\n"
     "assert sha(failed_report) == '75ad325ab7ae5da1a30ad29c5ec015fcf2b6dc03371d1c6151814c37c9a172cb'\n"
     "assert read(failed_report)['installed'] is False and read(failed_report)['status'] == 'failed'\n"
     "adapter = P / 'regenerate_features_relative_r2.py'\n"
     "assert sha(adapter) == " + repr(hashlib.sha256((P / 'regenerate_features_relative_r2.py').read_bytes()).hexdigest())),
    ('production-generation.stdout.txt', 'production-generation-r2.stdout.txt'),
    ('production-generation.stderr.txt', 'production-generation-r2.stderr.txt'),
    ('str(generator), \'--install\'', 'str(adapter), \'--install\''),
    ("generatorSha256=sha(generator), applicationSha256=sha(P / 'APPLICATION.json'),",
     "generatorSha256=sha(generator), adapterSha256=sha(adapter), totalProductionGeneratorAttempts=2,\n"
     "               previousAttempt=dict(path='patches/neta-session-lyrics-mainline-20261119/PRODUCTION-GENERATION-EXECUTION.json',\n"
     "                                    sha256=sha(P / 'PRODUCTION-GENERATION-EXECUTION.json')),\n"
     "               failedAttemptInstalled=False, successfulInstallCount=1 if result.returncode == 0 else 0,\n"
     "               applicationSha256=sha(P / 'APPLICATION.json'),"),
])
create('validate_production', [receipt])
create('inspect_generated', [receipt])
create('finalize_production', [receipt,
    ("P / 'validate_production.py'", "P / 'validate_production_r2.py'"),
    ("P / 'inspect_generated.py'", "P / 'inspect_generated_r2.py'"),
])
create('prepare_commit', [receipt,
    ("files.add(R / '.work/neta-source-static-20261119/candidate-generation-r1-m55ahi90/report.json')",
     "files.add(R / '.work/neta-source-static-20261119/candidate-generation-r1-m55ahi90/report.json')\n"
     "files.add(R / '.work/feature-generation-j12mij_7/report.json')\n"
     "files.update((R / '.work/feature-generation-j12mij_7/logs').glob('*.txt'))"),
])
with (P / 'TOOL-REVISION-R2.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(dict(reason='Retained first production attempt failed at D8 CreateProcess WinError206; no smali installed',
                   originalInputsUnchanged=True, changes=changes), stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps({name: row['revisedSha256'] for name, row in changes.items()}))
