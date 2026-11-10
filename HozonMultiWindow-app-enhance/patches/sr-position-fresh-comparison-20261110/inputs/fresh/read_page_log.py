from pathlib import Path
from datetime import datetime, timezone
import hashlib
import json
import subprocess

HERE = Path(__file__).resolve().parent
assert not (HERE / 'PAGE-LOG-RECEIPT.json').exists()
argv = ['C:/Users/W/AppData/Local/Android/Sdk/platform-tools/adb.exe', '-s', '10.66.40.10:35555',
    'logcat', '-d', '--pid=27122', '-v', 'threadtime', '-t', '5000',
    'MultiMainActivity:I', 'CardScrollLayout:I', '*:S']
start = datetime.now(timezone.utc).isoformat()
result = subprocess.run(argv, capture_output=True, timeout=25)
(HERE / 'page-log.stdout.bin').write_bytes(result.stdout)
(HERE / 'page-log.stderr.bin').write_bytes(result.stderr)
terms = ['updateFaultState', 'onSrCardSwitch', 'setOverridePage', 'currentPage', 'trackMotionScroll']
selected = [line for line in result.stdout.decode('utf-8', errors='replace').splitlines()
            if any(term in line for term in terms)]
receipt = {'argv': argv, 'startUtc': start, 'endUtc': datetime.now(timezone.utc).isoformat(),
    'exitCode': result.returncode, 'bytes': len(result.stdout),
    'sha256': hashlib.sha256(result.stdout).hexdigest(), 'selectedLines': selected,
    'deviceWrites': False, 'historicalCompletenessProven': False}
(HERE / 'PAGE-LOG-RECEIPT.json').write_text(json.dumps(receipt, indent=2) + '\n', encoding='utf-8')
print(json.dumps(receipt))
