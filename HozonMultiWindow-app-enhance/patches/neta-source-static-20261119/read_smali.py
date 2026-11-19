"""Print real decoded smali with original physical lines, omitting debug-only lines."""
from pathlib import Path
import argparse

P = Path(__file__).resolve().parent
R = P.parents[1]
D = R / '.work/neta-source-static-20261119/decoded'
parser = argparse.ArgumentParser()
parser.add_argument('classes', nargs='+')
parser.add_argument('--method', action='append')
parser.add_argument('--outline', action='store_true')
parser.add_argument('--start', type=int, default=0)
parser.add_argument('--end', type=int, default=1000000)
args = parser.parse_args()
for name in args.classes:
    paths = [x / (name + '.smali') for x in D.iterdir() if x.name.startswith('smali')]
    paths = [x for x in paths if x.is_file()]
    if len(paths) != 1:
        raise ValueError(str(paths))
    path = paths[0]
    print(path.relative_to(R).as_posix())
    selected = not args.method
    for number, line in enumerate(path.read_text(encoding='utf-8').splitlines(), 1):
        if number < args.start or number > args.end:
            continue
        value = line.strip()
        if value.startswith('.method '):
            selected = not args.method or any(method in value for method in args.method)
        if not selected:
            continue
        if args.outline:
            show = value.startswith(('.class ', '.super ', '.field ', '.method ')) or 'const-string ' in value
        else:
            show = bool(value) and not value.startswith(('.line ', '.local ', '.end local ', '.restart local ', '.param ', '.prologue'))
        if show:
            print(f'{number}: {line}')
