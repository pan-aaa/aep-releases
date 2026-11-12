"""Prepare an isolated V221 final-artifact comparison from the accepted V220 verifier."""
from pathlib import Path

P = Path(__file__).resolve().parent
R = P.parent.parent
src = (R / 'patches/v220-v214-user-comparison-20261112/compare_artifacts.py').read_text(encoding='utf-8')
edits = [
    ('V214 to V220', 'V214 to V221'),
    ('import zipfile', "import zipfile\nimport sys\nimport re\nassert len(sys.argv) == 2 and re.fullmatch('[0-9a-f]{64}', sys.argv[1]), 'Provide independently verified final receipt SHA256'"),
    ('multiwindow-05.33.33-20261112-110056314', 'multiwindow-05.33.33-20261112-162212652'),
    ('patches/release-execution-v220-20261112T105908540902/RELEASE-RECEIPT.json', 'patches/release-execution-v221-20261112/RELEASE-RECEIPT.json'),
    ("assert sha(receipt_path) == '04ff81dc553e43da9e5833446b33f32670cfdff31c1fdb5a161c531727d278b1'", 'assert sha(receipt_path) == sys.argv[1]'),
    ("assert new['apkSha256'] == 'b954ef60d9fa7d3feaf71974838488a8906bef30f9a3f28c606d4fc807a95a8e'", "assert any(Path(row['path']).name == NEW + '.apk' and row['sha256'] == new['apkSha256'] for row in receipt['artifacts'])"),
    ("'newRevision': 'V2.0.20'", "'newRevision': 'V2.0.21'"),
]
for before, after in edits:
    assert src.count(before) == 1, before
    src = src.replace(before, after, 1)
compile(src, str(P / 'compare_artifacts.py'), 'exec')
with (P / 'compare_artifacts.py').open('x', encoding='utf-8', newline='\n') as stream:
    stream.write(src)
print('Prepared comparison; final artifact execution still requires verified receipt SHA256.')
