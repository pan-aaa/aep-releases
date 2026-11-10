"""Build compact line-addressable references to captured sources."""
from __future__ import annotations

import json
from pathlib import Path

OUT = Path(__file__).resolve().parent

REFS = {
    'MAP': 'specs/enhancement-roadmap/map.md',
    'SPEC': 'specs/enhancement-roadmap/spec.md',
    'DISPATCH': 'specs/enhancement-roadmap/research/25-dispatch-ownership-20261110.md',
    'A': 'specs/enhancement-roadmap/evidence/nav-quality-cli-mainline-20261110.json',
    'B': 'specs/enhancement-roadmap/evidence/logging-isolation-r2-mainline-20261110.json',
    'V217': 'HozonMultiWindow-app-enhance/patches/post-v217-release-reception-20261110/FINAL-RELEASE-RECEPTION.json',
    'FRESH': 'HozonMultiWindow-app-enhance/patches/post-v217-sr-position-preflight-20261110/FRESH-COMPARISON-RECEPTION.json',
    'QQREVIEW': 'HozonMultiWindow-app-enhance/patches/qq-guard-r2-independent-review-recovery-20261110/REVIEW.json',
    'QQCONTRACT': 'HozonMultiWindow-app-enhance/patches/qq-guard-fail-closed-20261110-r2/CONTRACT.md',
    'QQOWNER': 'HozonMultiWindow-app-enhance/patches/qq-guard-fail-closed-20261110-r2/java/com/hozonauto/netahome/dockcard/media/QqSelectionGuard.java',
    'STRICT': 'HozonMultiWindow-app-enhance/patches/strict-source-next-20261109/RESULT.md',
    'PROPAGATION': 'HozonMultiWindow-app-enhance/patches/strict-source-next-20261109/PROPAGATION.md',
    'NCM': 'specs/enhancement-roadmap/parallel-20261107/lyrics/netease-instance-clock-20261109/MISSING-CONTRACT.md',
    'NCMRECEIPT': 'specs/enhancement-roadmap/evidence/netease-clock-20261109-receipt.json',
    'LYRICPROTO': 'HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/LyricProtocol.java',
    'ENGINE': 'HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/McLyricEngine.java',
    'SELECTION': 'HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SelectionGuard.java',
    'CATALOG': 'HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceCatalog.java',
    'RUNTIME': 'HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java',
    'BROWSER': 'HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/BrowserSession.java',
    'AVAILABILITY': 'HozonMultiWindow-app-enhance/target/java/com/hozonauto/netahome/dockcard/media/sources/SourceAvailability.java',
    'OWNERREPORT': 'specs/enhancement-roadmap/parallel-20261107/geometry-lcc/output-ownership-20261109/RESULT.md',
    'NAVSNAP': 'HozonMultiWindow-app-enhance/target/java/com/hozonauto/multiwindow/collection/NavSnapshot.java',
    'NAVCOLLECT': 'HozonMultiWindow-app-enhance/target/java/com/hozonauto/multiwindow/collection/NavCollector.java',
    'QUALITY': 'specs/enhancement-roadmap/evidence/collection-quality-v213-20261109/RESULT.json',
    'RECEIVER': 'HozonMultiWindow-app-enhance/target/decoded/smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestReceiver.smali',
    'ACTIVITY': 'HozonMultiWindow-app-enhance/target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali',
    'BROADCAST': 'specs/enhancement-roadmap/research/08-broadcast-ui-integration.md',
    'LOGCONTRACT': 'specs/enhancement-roadmap/research/13-logging-isolation-contract.md',
    'ENVRECEIPT': 'specs/enhancement-roadmap/research/19-unity-environment-consumer-receipt.md',
    'EMPTY': 'specs/enhancement-roadmap/research/20-unity-empty-boundary-receipt.md',
    'NNPROUTE': 'specs/enhancement-roadmap/evidence/unity-nnp-route-20261109-receipt.json',
    'LAMPS': 'specs/enhancement-roadmap/parallel-20261107/broadcast-ui/model-adas-light-feasibility-20261108/RESULT.md',
    'LAMPOVERLAP': 'specs/enhancement-roadmap/research/15-model-light-diagnostic-overlap.md',
    'TURN': 'HozonMultiWindow-app-enhance/docs/turn-diagnostics-reading.md',
    'MUSICCONTROL': 'specs/enhancement-roadmap/research/24-music-control-capabilities-20261110.md',
    'RELEASETOOLS': 'HozonMultiWindow-app-enhance/docs/release-tools-implementation.md',
    'SOURCEDECISION': 'specs/enhancement-roadmap/research/01-source-reconciliation.md',
}


def main() -> None:
    manifest = json.loads((OUT / 'SOURCE-MANIFEST.json').read_text('utf-8'))
    by_path = {item['path']: item for item in manifest['sources']}
    for item in manifest['sources']:
        if '/tickets/' in item['path']:
            REFS['T' + Path(item['path']).name[:2]] = item['path']
    index = {}
    lines = ['# 本轮引用索引', '', '正文的 `ID:L行号` 指向以下固定快照。行号从 1 开始；SHA256 绑定原字节。',
             '', '| ID | 固定快照 | 行数 | SHA256 |', '| --- | --- | ---: | --- |']
    for key, path in sorted(REFS.items()):
        record = by_path[path]
        index[key] = record
        snap = (OUT / record['snapshot']).as_posix()
        lines.append(f"| {key} | [{Path(path).name}](<{snap}:1>) | {record['lines']} | `{record['sha256']}` |")
    (OUT / 'REFERENCES.json').write_text(json.dumps(index, ensure_ascii=False, indent=2) + '\n', 'utf-8')
    lines += ['', 'V218 大型输入清单只作有界字段提取，见 `V218-RECEIPT-EXTRACT.json` 的原文件摘要、选定键和值；本轮不重新审计它列出的全部输入。',
              '其余实际选用来源及方法前像在 `SOURCE-MANIFEST.json`，没有宣称前序大封存全量重新核验。',
              'map / 分工表在研究期间更新过：`previousSnapshots` 保留早期字节，正文采用本索引列出的更新快照。']
    (OUT / 'REFERENCES.md').write_text('\n'.join(lines) + '\n', 'utf-8')
    print(json.dumps({'referenceIds': len(index), 'capturedSources': len(by_path)}))


if __name__ == '__main__':
    main()
