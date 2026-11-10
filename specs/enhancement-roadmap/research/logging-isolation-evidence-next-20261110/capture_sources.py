"""One-time, explicitly enumerated source capture; writes only beside this script."""
import hashlib
import json
from datetime import datetime, timezone, timedelta
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = Path('E:/muwindown')
SOURCES = {
    'contract': 'specs/enhancement-roadmap/research/13-logging-isolation-contract.md',
    'ticket04': 'specs/enhancement-roadmap/tickets/04-logging-reliability.md',
    'recommendation': 'specs/enhancement-roadmap/research/static-remaining-audit-20261110/REPORT.md',
    'static_receipt': 'specs/enhancement-roadmap/evidence/logging-contract-20261108/receipt.json',
    'f10_java': 'HozonMultiWindow-app-enhance/target/java/com/hozonauto/multiwindow/roadtest/RoadTestLog.java',
    'f1_java': 'HozonMultiWindow-app-enhance/target/java/com/hozonauto/multiwindow/roadtest/SrLogStore.java',
}

def main():
    destination = HERE / 'inputs'
    destination.mkdir(exist_ok=True)
    entries = []
    for source_id, relative in SOURCES.items():
        original = ROOT / relative
        data = original.read_bytes()
        name = source_id + original.suffix
        copy = destination / name
        with copy.open('xb') as stream:
            stream.write(data)
        entries.append({'id': source_id, 'original': str(original),
                        'path': 'inputs/' + name, 'size_bytes': len(data),
                        'sha256': hashlib.sha256(data).hexdigest(),
                        'line_count': len(data.decode('utf-8-sig').splitlines())})
    record = {'captured_at': datetime.now(timezone(timedelta(hours=8))).isoformat(),
              'scope': 'Six explicit files only; no generated closure, release or directory scan.',
              'inputs': entries}
    with (HERE / 'INPUTS.json').open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(record, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
    print(json.dumps(record, ensure_ascii=False, indent=2))

if __name__ == '__main__':
    main()
