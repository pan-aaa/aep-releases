"""Compare like-format fixed V215 source against current source without relabeling."""
from __future__ import annotations

import difflib
import json
from pathlib import Path

from collect_current import BASE, OUT, PROJ, ROOT, digest, methods, normalize, save


def main() -> None:
    strict = PROJ / 'patches/strict-source-continuation-20261109'
    index_path = strict / 'V215-SNAPSHOT-MANIFEST.json'
    raw = index_path.read_bytes()
    index = json.loads(raw)
    selected_index = []
    prior = json.loads((OUT / 'OWNERSHIP-CURRENT-COMPARISON.json').read_text('utf-8'))
    rows = []
    diff = []
    added_sources = set()
    for row in prior['methods']:
        current = ROOT / row['current']
        tail = current.relative_to(PROJ / 'target/decoded').as_posix()
        baseline_rel = 'input/v215/hosts/' + tail
        matches = [item for item in index if item['snapshot'] == baseline_rel]
        if len(matches) != 1:
            raise ValueError('Source manifest match is not unique: ' + baseline_rel)
        entry = matches[0]
        baseline = strict / baseline_rel
        before_raw = baseline.read_bytes()
        if digest(before_raw) != entry['sha256']:
            raise ValueError('Fixed source digest mismatch: ' + baseline_rel)
        if entry not in selected_index:
            selected_index.append(entry)
        added_sources.add(baseline.relative_to(ROOT).as_posix())
        signature = row['method'].split('->')[1]
        old_line, before = methods(before_raw.decode('utf-8-sig'))[signature]
        line, after = methods(current.read_text('utf-8-sig'))[signature]
        equal = normalize(before) == normalize(after)
        rows.append({'method': row['method'], 'baseline': baseline.relative_to(ROOT).as_posix(),
                     'baselineLine': old_line, 'baselineFileSha256': digest(before_raw),
                     'current': row['current'], 'currentLine': line,
                     'currentFileSha256': digest(current.read_bytes()),
                     'equalIgnoringWhitespaceCommentsAndDebugDirectivesOnly': equal})
        if not equal:
            diff.extend(difflib.unified_diff(normalize(before), normalize(after),
                fromfile=row['method'] + ' fixed V215 source',
                tofile=row['method'] + ' current source', lineterm=''))
            diff.append('')
    save('OWNERSHIP-CURRENT-SOURCE-COMPARISON.json', {
        'baselineManifest': index_path.relative_to(ROOT).as_posix(), 'baselineManifestSha256': digest(raw),
        'selectedManifestEntries': selected_index, 'selectedClassCount': len(selected_index),
        'methodCount': len(rows), 'equalCount': sum(row['equalIgnoringWhitespaceCommentsAndDebugDirectivesOnly'] for row in rows),
        'changedCount': sum(not row['equalIgnoringWhitespaceCommentsAndDebugDirectivesOnly'] for row in rows),
        'normalization': prior['normalization'],
        'scope': 'Selected V215 source snapshots with independently received provenance, compared to current source; no final APK validation.',
        'methods': rows})
    (OUT / 'OWNERSHIP-CURRENT-SOURCE-DIFF.txt').write_text('\n'.join(diff) + '\n', 'utf-8')
    source_list = OUT / 'SOURCES.txt'
    existing = source_list.read_text('utf-8').splitlines()
    source_list.write_text('\n'.join(existing + sorted(added_sources - set(existing))) + '\n', 'utf-8')
    print(json.dumps({'methods': len(rows),
                     'equal': sum(row['equalIgnoringWhitespaceCommentsAndDebugDirectivesOnly'] for row in rows),
                     'changed': [row['method'] for row in rows if not row['equalIgnoringWhitespaceCommentsAndDebugDirectivesOnly']]}, ensure_ascii=False))


if __name__ == '__main__':
    main()
