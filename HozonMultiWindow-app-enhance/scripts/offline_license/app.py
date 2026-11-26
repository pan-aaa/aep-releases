"""Compatibility entry; all live behavior belongs to the single local license center."""
from pathlib import Path
import runpy
import sys
target=Path(__file__).resolve().parents[3]/'发码中心/程序/app.py'
if not target.is_file():
    raise SystemExit('请先完成发码中心安装；旧入口已停止直接使用旧台账。')
sys.path.insert(0,str(target.parent))
sys.argv[0]=str(target)
runpy.run_path(str(target),run_name='__main__')
