"""Read-only verification. No imports of authoring scripts and no filesystem writes."""
from pathlib import Path
import hashlib
import json
import sys

ROOT = Path(__file__).resolve().parent


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def read_json(name):
    return json.loads((ROOT / name).read_text(encoding='utf-8'))


def safe(name):
    p = ROOT / name
    assert p.resolve().is_relative_to(ROOT) and p.is_file(), name
    return p


def main():
    assert sys.dont_write_bytecode, 'Run using the fixed Python with -X utf8 -B.'
    args = sys.argv[1:]
    assert len(args) in (0, 2)
    if args:
        assert args[0] == '--manifest-sha256'
        assert sha(safe('SHA256.json').read_bytes()) == args[1]
        seal = read_json('SEAL.json')
        assert seal['manifestSha256'] == args[1]
        manifest = read_json('SHA256.json')
        expected = set(manifest['files'])
        actual = {p.relative_to(ROOT).as_posix() for p in ROOT.rglob('*') if p.is_file()} - {'SHA256.json', 'SEAL.json'}
        assert actual == expected, ('manifest inventory mismatch', actual ^ expected)
        for name, digest in manifest['files'].items():
            assert sha(safe(name).read_bytes()) == digest, name
    pins = read_json('SOURCE-PINS.json')['sources'] + read_json('SUPPLEMENTAL-SOURCE-PINS.json')['sources']
    assert len(pins) == 35 and len({p['snapshot'] for p in pins}) == 35
    source_hashes = {}
    for row in pins:
        raw = safe(row['snapshot']).read_bytes()
        assert len(raw) == row['bytes'] and sha(raw) == row['sha256'], row['snapshot']
        source_hashes[row['snapshot']] = row['sha256']
    v215 = read_json('inputs/V215-build-receipt.json')
    v218 = read_json('inputs/V218-production-receipt.json')
    assert v215['sha256'] == '7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65'
    binding = read_json('V215-CURRENT-BINDING.json')['files']
    assert len(binding) == 18 and sum(m['exactV215InputText'] for m in binding) == 16
    for m in binding:
        rel = 'target/decoded/' + m['path']
        digest = source_hashes['inputs/' + rel]
        prior = v215['inputFilesSha256'][m['path'].replace('/', '\\')]
        assert digest == m['currentSha256'] == v218['inputs'][rel]
        assert prior == m['v215SourceSha256'] and m['exactV215InputText'] == (digest == prior)
    methods = read_json('METHOD-INDEX.json')['methods']
    excerpts = 0
    for m in methods:
        lines = safe(m['snapshot']).read_text(encoding='utf-8').splitlines(keepends=True)
        text = ''.join(lines[m['startLine'] - 1:m['endLine']])
        assert source_hashes[m['snapshot']] == m['sourceSha256']
        assert text.startswith('.method ') and text.rstrip().endswith('.end method')
        assert text.splitlines()[0].split()[-1] == m['signature']
        assert sha(text.encode('utf-8')) == m['normalizedNewlineTextSha256']
        if 'excerpt' in m:
            header = f'SOURCE {m["snapshot"]}\nSHA256 {m["sourceSha256"]}\nLINES {m["startLine"]}-{m["endLine"]}\n'
            assert safe(m['excerpt']).read_text(encoding='utf-8') == header + text
            excerpts += 1
    comparison = read_json('DIAGNOSTIC-TEXT-COMPARISON.json')['files']
    for row in comparison:
        assert sha(safe(row['beforeSnapshot']).read_bytes()) == row['beforeSha256']
        assert sha(safe(row['currentSnapshot']).read_bytes()) == row['currentSha256']
        path = row['currentSnapshot'].removeprefix('inputs/target/decoded/')
        assert row['beforeSha256'] == v215['inputFilesSha256'][path.replace('/', '\\')]
        old = {}
        for key in ['beforeSnapshot', 'currentSnapshot']:
            lines = safe(row[key]).read_text(encoding='utf-8').splitlines(keepends=True)
            result, start = {}, None
            for i, line in enumerate(lines):
                if line.startswith('.method '): start = i
                if line.startswith('.end method'):
                    result[lines[start].split()[-1]] = lines[start:i + 1]
                    start = None
            old[key] = result
        before, current = old['beforeSnapshot'], old['currentSnapshot']
        assert len(before) == row['existingMethods']
        assert sorted(current.keys() - before.keys()) == row['addedMethods']
        for sig, text in before.items():
            result, block = [], None
            for line in current[sig]:
                s = line.strip()
                if s.startswith(('# sr_display_', '# sr_position_')) and s.endswith('_begin'):
                    assert block is None
                    block = s.removesuffix('_begin')
                elif block is not None:
                    if s == block + '_end': block = None
                else: result.append(line)
            assert block is None and result == text, sig
    resource = read_json('RESOURCE-ID.json')
    assert source_hashes[resource['snapshot']] == resource['sourceSha256']
    assert safe(resource['snapshot']).read_text(encoding='utf-8').splitlines()[resource['line'] - 1] == resource['text']
    assert 'name="split_float_layout"' in resource['text'] and '0x7f0902d5' in resource['text']
    for name in ['REPORT.md', 'RECOVERY-ACCEPTANCE.md']:
        assert len(safe(name).read_text(encoding='utf-8')) > 1000
    for p in ROOT.rglob('*.py'):
        compile(p.read_text(encoding='utf-8'), str(p), 'exec')
    print(json.dumps(dict(status='PASS', mode='sealed' if args else 'preseal', sourceSnapshots=len(pins),
                         v215ExactTexts=16, boundSmali=18, indexedMethods=len(methods), completeMethodExcerpts=excerpts,
                         diagnosticTextComparisons=len(comparison), manifestFiles=len(manifest['files']) if args else None,
                         verifierWrites=0, deviceCommands=0, builds=0, gitCommands=0), ensure_ascii=False))


if __name__ == '__main__':
    main()
