"""Snapshot only; writes beneath this exclusive candidate directory."""
from pathlib import Path
import sys, json, hashlib, shutil
sys.dont_write_bytecode = True
B = Path(__file__).resolve().parent
A = B.parents[1]
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def dump(p, v): p.write_text(json.dumps(v, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
files = [
 'target/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java',
 'target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java',
 'target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali',
 'target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity$10.smali',
 'target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity$12.smali',
 'target/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali',
 'target/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable.smali',
 'target/decoded/smali_classes2/com/hozonauto/commonbase/utils/ThreadUtils.smali',
 'target/decoded/smali/android/car/hardware/CarPropertyValue.smali',
 'target/decoded/smali_classes2/com/hozonauto/bridge/bean/CarMapData.smali',
 'target/decoded/smali_classes2/com/hozonauto/bridge/bean/CarSettingData.smali',
 'target/decoded/smali_classes3/com/hozonauto/sr/unity/data/CarAdasValue.smali',
 'target/decoded/smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestLog.smali',
 'target/decoded/smali_classes3/com/hozonauto/sr/util/SrCardSwitcher.smali',
 'target/decoded/smali_classes3/com/hozonauto/sr/view/LeftCardWarnViewHelper.smali',
 'target/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil.smali',
 'target/decoded/smali_classes2/com/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1.smali',
 'scripts/smali_static_checks.py', 'scripts/snapshot_log_methods.py',
 'scripts/regenerate_logging.py', 'scripts/_sr_position_io.py',
 'scripts/offline_sr_position_export.py',
 '.tools/app-enhance/scripts/RuntimeDex.java',
 'patches/sr-page-routing-recovery-plan-20261110/REPORT.md',
 'patches/sr-page-routing-recovery-plan-20261110/SOURCE-PINS.json',
 'patches/sr-page-routing-recovery-plan-20261110/SHA256.json',
 'patches/sr-page-routing-recovery-plan-20261110/SEAL.json',
 'patches/turn-diagnostics-20261108/SCHEMA.md',
 'patches/sr-position-observer-candidate-20261110-r2/SCHEMA.json',
 'patches/sr-position-observer-candidate-20261110-r2/PLATFORM-ABI.json',
 'patches/sr-position-observer-candidate-20261110-r2/build.py',
 'patches/sr-position-observer-candidate-20261110-r2/inputs/metadata/local-tools.json']
if __name__ == '__main__':
    assert not (B/'SOURCE-PINS.json').exists(), 'snapshots already exist'
    old=A/'patches/sr-page-routing-recovery-plan-20261110'
    assert sha(old/'SHA256.json') == '4cb1963bfca6706ff71188aaf7432d409cea5f853a905b280ddeff6a6b68bf86'
    assert sha(old/'REPORT.md') == json.loads((old/'SHA256.json').read_text('utf-8'))['files']['REPORT.md']
    pins=[]
    for rel in files:
        src=A/rel; dst=B/'inputs'/rel
        dst.parent.mkdir(parents=True, exist_ok=True); shutil.copyfile(src,dst)
        pins.append(dict(source=str(src),snapshot=dst.relative_to(B).as_posix(),bytes=src.stat().st_size,sha256=sha(src)))
    dump(B/'SOURCE-PINS.json',pins)
    print(json.dumps(dict(snapshots=len(pins),bytes=sum(x['bytes'] for x in pins))))
