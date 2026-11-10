"""Capture explicitly listed local research sources; never execute product code."""
from __future__ import annotations

import argparse
import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path('E:/muwindown').resolve()
OUT = Path(__file__).resolve().parent
CONTROL_PLANE = {
    'specs/enhancement-roadmap/map.md',
    'specs/enhancement-roadmap/research/25-dispatch-ownership-20261110.md',
}


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument('mode', choices=['capture', 'audit'])
    args = parser.parse_args()
    manifest = OUT / 'SOURCE-MANIFEST.json'
    if args.mode == 'capture':
        previous = json.loads(manifest.read_text('utf-8')) if manifest.exists() else {'sources': []}
        known = {item['path']: item for item in previous['sources']}
        requested = [line.strip() for line in (OUT / 'SOURCES.txt').read_text('utf-8').splitlines()
                     if line.strip() and not line.startswith('#')]
        if len(requested) != len(set(requested)):
            raise SystemExit('Duplicate requested source')
        for rel in requested:
            source = (ROOT / rel).resolve()
            source.relative_to(ROOT)
            if source.is_relative_to(OUT):
                raise SystemExit('Audit output cannot be a source')
            data = source.read_bytes()
            if rel in known:
                if known[rel]['sha256'] == sha(data):
                    continue
                if rel not in CONTROL_PLANE:
                    raise SystemExit(f'Previously captured source drifted: {rel}')
                old = known[rel]
                history = old.get('previousSnapshots', []) + [{key: value for key, value in old.items()
                                                              if key != 'previousSnapshots'}]
                snapshot = OUT / 'source-updates' / sha(data)[:16] / rel
            else:
                history = []
                snapshot = OUT / 'sources' / rel
            snapshot.parent.mkdir(parents=True, exist_ok=True)
            snapshot.write_bytes(data)
            known[rel] = {'path': rel, 'snapshot': snapshot.relative_to(OUT).as_posix(),
                          'bytes': len(data), 'sha256': sha(data),
                          'lines': len(data.decode('utf-8-sig').splitlines()),
                          'capturedUtc': datetime.now(timezone.utc).isoformat()}
            if history:
                known[rel]['previousSnapshots'] = history
        result = {'scope': 'explicit selected local sources only; no recursive sealed payload audit',
                  'sources': [known[key] for key in sorted(known)]}
        manifest.write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', 'utf-8')
        print(json.dumps({'capturedSources': len(known)}, ensure_ascii=False))
    else:
        result = json.loads(manifest.read_text('utf-8'))
        failures = []
        for item in result['sources']:
            for historic in item.get('previousSnapshots', []):
                path = OUT / historic['snapshot']
                if not path.is_file() or sha(path.read_bytes()) != historic['sha256']:
                    failures.append({'kind': 'historic-snapshot', 'path': str(path)})
            for kind, path in [('snapshot', OUT / item['snapshot']), ('source', ROOT / item['path'])]:
                if not path.is_file() or sha(path.read_bytes()) != item['sha256']:
                    failures.append({'kind': kind, 'path': str(path)})
        output = {'checkedSources': len(result['sources']), 'failures': failures,
                  'readOnly': True, 'scope': result['scope']}
        print(json.dumps(output, ensure_ascii=False, indent=2))
        raise SystemExit(bool(failures))


if __name__ == '__main__':
    main()
