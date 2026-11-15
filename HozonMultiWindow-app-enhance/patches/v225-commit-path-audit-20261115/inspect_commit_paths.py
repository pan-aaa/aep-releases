"""Read-only static selection audit; never import or execute prepare_commit.py."""
from pathlib import Path
from collections import Counter
import csv
import hashlib
import io
import json
import re
import subprocess

A = Path(__file__).resolve().parent
R = A.parents[1]
G = R.parent
P = R / 'patches/v225-mainline-integration-20261115'


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def relative(path):
    return path.resolve().relative_to(G.resolve()).as_posix()


def identity(path):
    return dict(path=relative(path), bytes=path.stat().st_size, sha256=sha(path))


helper = P / 'prepare_commit.py'
helper_before = identity(helper)
tracked = set(subprocess.check_output(
    ['git', '-c', 'core.longpaths=true', 'ls-files', '-z'], cwd=G).decode().split('\0'))
index = subprocess.check_output(
    ['git', '-c', 'core.longpaths=true', 'diff', '--cached', '--name-only', '-z'], cwd=G)
frozen = read(R / 'patches/v224-release-freeze-20261113/FREEZE.json')['inputs']
final = read(P / 'FINAL-RELEASE-INPUTS.json')
changed = {name for name, digest in final.items() if frozen.get(name) != digest}
paths = {R / name for name in changed}
paths.add(R / read(P / 'GENERATION.json')['report'])
paths.update(R / row['path'] for row in read(P / 'APPLICATION-CONTRACT.json')['files'])
paths.update(R / name for name in read(P / 'FINAL-REVIEW-PINS.json')['files'])
for folder in ('coldstart-combined-mainline-prep-20261115',
               'cross-app-authority-isolation-20261115', 'v225-album-tie-resolution-20261115-r2'):
    paths.update(R / 'patches' / folder / name for name in ('MANIFEST.json', 'RESULT.json', 'SEAL.json'))
paths.update(path for path in P.iterdir() if path.is_file()
             and path.name not in {'COMMIT-PATHS.txt', 'STAGED-PATHS.txt', 'COMMIT-RESULT.json'})
for folder in ('before', 'metadata-before', 'history'):
    paths.update(path for path in (P / folder).rglob('*') if path.is_file())
for name in ('REPORT.json', 'ACTUAL-HOST-INPUTS.json', 'SDK-ACTUAL-HOST-ABI.json', 'READBACK-MISMATCHES.json'):
    paths.add(P / 'validation-candidate' / name)
manifest_shapes = []
for folder in (read(P / 'ROOT-PARAMETERS.json')['reviewDirectory'],
               'patches/v225-production-standards-20261115',
               'patches/v225-production-spec-20261115',
               'patches/v225-release-preparation-20261115',
               'patches/v225-release-freeze-20261115',
               'patches/v225-release-preparation-20261115/materialized'):
    directory = R / folder
    if not (directory / 'MANIFEST.json').is_file():
        manifest_shapes.append(dict(directory=folder, pending=True))
        continue
    value = read(directory / 'MANIFEST.json')
    names = [row['path'] for row in value] if isinstance(value, list) else list(value['files'])
    assert all(isinstance(name, str) for name in names)
    manifest_shapes.append(dict(directory=folder, shape='list' if isinstance(value, list) else 'files-mapping',
                                payloads=len(names)))
    paths.update(directory / name for name in names)
    paths.update(directory / name for name in ('MANIFEST.json', 'SEAL.json')
                 if (directory / name).is_file())
for folder in ('v225-mainline-application-audit-20261115', 'v225-root-binding-audit-20261115',
               'v225-commit-path-audit-20261115',
               'v225-existing-behavior-evidence-20261115', 'v225-album-implementation-standards-20261115-r2',
               'v225-album-implementation-spec-20261115-r2'):
    paths.update(path for path in (R / 'patches' / folder).rglob('*') if path.is_file())
paths.add(R / 'patches/v225-release-freeze-20261115/REVIEW-RECEIPT.json')
paths.update([R / 'docs/media-v225-v224-comparison.md', R / 'docs/app-enhance-work-log.md',
              G / 'specs/enhancement-roadmap/map.md'])
selected = {relative(path) for path in paths}
parameters = read(P / 'ROOT-PARAMETERS.json')
required = {row['path'] for row in parameters['requiredEvidence']}
required.update(read(P / 'FINAL-REVIEW-PINS.json')['files'])
before_files = []


def collect_before(value):
    if isinstance(value, dict):
        if 'beforeFile' in value:
            before_files.append(value['beforeFile'])
        for child in value.values():
            collect_before(child)
    elif isinstance(value, list):
        for child in value:
            collect_before(child)


collect_before(read(R / 'metadata/release-plan.json'))


def coverage(names):
    return [dict(path=name, exists=(R / name).is_file(), tracked=relative(R / name) in tracked,
                 selected=relative(R / name) in selected,
                 sha256=sha(R / name) if (R / name).is_file() else None)
            for name in sorted(names)]


required_coverage = coverage(required)
before_coverage = coverage(before_files)
missing_required = [row for row in required_coverage if not row['tracked'] and not row['selected']]
missing_before = [row for row in before_coverage if not row['tracked'] and not row['selected']]
unrelated = []
for name, row in read(P / 'UNRELATED-DIRTY-INPUTS.json').items():
    path = R / name
    unrelated.append(dict(path=relative(path), hashUnchanged=sha(path) == row['sha256'],
                          sizeUnchanged=path.stat().st_size == row['bytes'], selected=relative(path) in selected))

binary_candidates = []
raw_log_candidates = []
credential_candidates = []
text_failures = []
csv_summaries = []
outputs = []
selected_identities = []
credential_names = re.compile(r'^(access_token|refresh_token|client_secret|private_key|password|passwd|api_key)$', re.I)
raw_log_line = re.compile(r'^\d{2}-\d{2}\s+\d{2}:\d{2}:\d{2}\.\d{3}\s+\d+\s+\d+\s+[VDIWEF]\s', re.M)
magic_values = (b'PK\x03\x04', b'\x7fELF', b'dex\n', b'\xca\xfe\xba\xbe', b'MZ')


def inspect_json_credentials(value, filename):
    if isinstance(value, dict):
        for key, child in value.items():
            if credential_names.fullmatch(key) and isinstance(child, str) and child:
                credential_candidates.append(dict(path=filename, field=key))
            inspect_json_credentials(child, filename)
    elif isinstance(value, list):
        for child in value:
            inspect_json_credentials(child, filename)


for name in sorted(selected):
    path = G / name
    if not path.is_file():
        continue
    content = path.read_bytes()
    selected_identities.append(dict(path=name, bytes=len(content), sha256=hashlib.sha256(content).hexdigest()))
    if b'\0' in content or content.startswith(magic_values):
        binary_candidates.append(name)
    try:
        text = content.decode('utf-8-sig')
    except UnicodeError:
        text_failures.append(name)
        continue
    if raw_log_line.search(text):
        raw_log_candidates.append(name)
    if re.search(rb'^-----BEGIN (?:RSA )?PRIVATE KEY-----\r?$', content, re.M):
        credential_candidates.append(dict(path=name, field='private-key-marker'))
    if path.suffix.lower() == '.json':
        try:
            inspect_json_credentials(json.loads(text), name)
        except ValueError:
            pass
    if path.suffix.lower() in {'.stdout', '.stderr'}:
        outputs.append(dict(path=name, bytes=len(content), jsonSummary=json.loads(text) if text.strip() else None))
    if path.suffix.lower() == '.csv':
        rows = list(csv.reader(io.StringIO(text)))
        csv_summaries.append(dict(path=name, header=rows[0] if rows else [], rows=max(0, len(rows)-1),
                                  maxCellChars=max((len(cell) for row in rows[1:] for cell in row), default=0)))

dependency_supplements = []
for folder in ('coldstart-combined-mainline-prep-20261115', 'cross-app-authority-isolation-20261115',
               'v225-album-tie-resolution-20261115-r2'):
    directory = R / 'patches' / folder
    seal = read(directory / 'SEAL.json')
    for filename, key in (('MANIFEST.json', 'manifestSha256'), ('RESULT.json', 'resultSha256')):
        path = directory / filename
        dependency_supplements.append(dict(**identity(path), sealHashMatches=sha(path) == seal[key],
                                            tracked=relative(path) in tracked, selected=relative(path) in selected))
result = dict(
    scope='v225-prepare-commit-static-short-review', helper=helper_before,
    qualification='Independent derivation from actual frozen/final maps; pending aggregate and root approval were not fabricated. Helper not imported or executed.',
    helperUnchangedDuringRead=identity(helper) == helper_before,
    productionSnapshotChanges=len(changed), selectedExistingOrPending=len(selected),
    selectedExisting=len(selected_identities), selectedBytes=sum(row['bytes'] for row in selected_identities),
    selectedExtensions=dict(sorted(Counter(Path(name).suffix.lower() for name in selected).items())),
    manifestShapes=manifest_shapes, missingSelected=sorted(name for name in selected if not (G / name).is_file()),
    selectedWorkPaths=sorted(name for name in selected if (G / name).resolve().is_relative_to((R / '.work').resolve())),
    deniedSuffixPaths=sorted(name for name in selected if Path(name).suffix.lower() in {
        '.class', '.dex', '.apk', '.aep', '.bin', '.log', '.pyc', '.pem', '.key', '.jks',
        '.jar', '.zip', '.so', '.p12', '.pfx', '.keystore'}),
    indexEmpty=not index, unrelated=unrelated, requiredEvidence=required_coverage,
    missingRequiredEvidence=missing_required, beforeFiles=before_coverage, missingBeforeFiles=missing_before,
    candidateSealIdentitySupplements=dependency_supplements, binaryCandidates=binary_candidates,
    nonUtf8Candidates=text_failures, threadtimeRawLogCandidates=raw_log_candidates,
    credentialCandidates=credential_candidates, commandOutputs=outputs, csvSummaries=csv_summaries,
    readBoundary='Read only helper and selected/referenced commit evidence; no production inventory, final audit, build, unit test, device action, or Git mutation.')
assert identity(helper) == helper_before, 'Helper changed during static inspection'
for filename, value in (('AUDIT.json', result), ('STATIC-SELECTED-INPUTS.json', selected_identities)):
    with (A / filename).open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(json.dumps(value, ensure_ascii=False, indent=2) + '\n')
with (A / 'STATIC-SELECTED-PATHS.txt').open('x', encoding='utf-8', newline='\n') as stream:
    stream.write('\n'.join(sorted(selected)) + '\n')
print(json.dumps({key: result[key] for key in ('helper', 'helperUnchangedDuringRead', 'productionSnapshotChanges',
    'selectedExistingOrPending', 'selectedExisting', 'selectedBytes', 'indexEmpty', 'missingRequiredEvidence',
    'missingBeforeFiles', 'binaryCandidates', 'nonUtf8Candidates', 'threadtimeRawLogCandidates', 'credentialCandidates')},
    ensure_ascii=False, indent=2))
