"""Seal this isolated candidate once, or audit it read-only. No production writes."""
import argparse
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import sys

BASE = Path(__file__).resolve().parent
EXCLUDE = {'SHA256.json', 'SEAL-RECEIPT.json'}


def sha(path):
    digest = hashlib.sha256()
    with path.open('rb') as source:
        for chunk in iter(lambda: source.read(1048576), b''):
            digest.update(chunk)
    return digest.hexdigest()


def payloads():
    rows = {}
    for path in sorted(BASE.rglob('*')):
        if path.is_symlink() or not path.resolve().is_relative_to(BASE):
            raise ValueError('linked_or_outside_payload')
        if path.is_file():
            relative = path.relative_to(BASE).as_posix()
            if relative not in EXCLUDE:
                rows[relative] = {'bytes': path.stat().st_size, 'sha256': sha(path)}
    return rows


def verify_sources():
    manifest = json.loads((BASE / 'SOURCES.json').read_bytes())
    root = Path('E:/muwindown').resolve()
    for row in manifest['files']:
        original = Path(row['originalPath']).resolve()
        snapshot = (BASE / row['snapshotPath']).resolve()
        if not original.is_relative_to(root) or not snapshot.is_relative_to(BASE / 'inputs'):
            raise ValueError('source_path_outside_declared_roots')
        for path in [original, snapshot]:
            if path.stat().st_size != row['bytes'] or sha(path) != row['sha256']:
                raise ValueError(f'source_drift:{row["snapshotPath"]}')
    return len(manifest['files'])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=['seal', 'audit'])
    parser.add_argument('--sources', action='store_true')
    args = parser.parse_args()
    try:
        source_count = verify_sources() if args.sources or args.mode == 'seal' else 0
        rows = payloads()
        if args.mode == 'seal':
            if any((BASE / name).exists() for name in EXCLUDE):
                raise ValueError('existing_seal_never_overwritten')
            manifest = {'schemaVersion': 1, 'scope': 'isolated nav quality CLI author candidate', 'files': rows}
            with (BASE / 'SHA256.json').open('x', encoding='utf-8', newline='\n') as stream:
                stream.write(json.dumps(manifest, ensure_ascii=False, indent=2) + '\n')
            receipt = {
                'status': 'sealed-author-candidate-awaiting-independent-review',
                'at': datetime.now(timezone.utc).isoformat(),
                'manifestSha256': sha(BASE / 'SHA256.json'),
                'payloadFiles': len(rows), 'payloadBytes': sum(row['bytes'] for row in rows.values()),
                'candidateToolSha256': sha(BASE / 'nav_quality_report.py'),
                'actualFinalCliCommands': 17, 'sourceFilesVerifiedUnchanged': source_count,
                'realTailSamples': 43, 'realTailHealthContentAnchors': 47,
                'unitTests': 0, 'syntheticLogRecords': 0,
                'productionChanged': False, 'independentReview': 'pending-mainline-assignment',
                'runtimeOrPixelsVerified': False, 'wholeTripRateClaimed': False,
            }
            with (BASE / 'SEAL-RECEIPT.json').open('x', encoding='utf-8', newline='\n') as stream:
                stream.write(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n')
        else:
            manifest = json.loads((BASE / 'SHA256.json').read_bytes())
            receipt = json.loads((BASE / 'SEAL-RECEIPT.json').read_bytes())
            if manifest['files'] != rows:
                raise ValueError('payload_file_set_or_hash_changed')
            if receipt['manifestSha256'] != sha(BASE / 'SHA256.json'):
                raise ValueError('seal_receipt_manifest_mismatch')
        print(json.dumps({'status': 'passed-integrity-audit' if args.mode == 'audit' else receipt['status'],
                          'manifestSha256': sha(BASE / 'SHA256.json'), 'payloadFiles': len(rows),
                          'payloadBytes': sum(row['bytes'] for row in rows.values()),
                          'sourceFilesRehashed': source_count, 'readOnly': args.mode == 'audit',
                          'independentReviewPassed': False, 'productionComplete': False}, ensure_ascii=False, indent=2))
        return 0
    except (OSError, ValueError, KeyError) as error:
        print(json.dumps({'status': 'failed', 'error': str(error)}, ensure_ascii=False), file=sys.stderr)
        return 1


if __name__ == '__main__':
    sys.exit(main())
