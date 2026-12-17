import argparse
import hashlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PREFIX = Path('smali_classes3/com/hozonauto/sr')
OBSERVER = 'Lcom/hozonauto/multiwindow/fresh/DriveObservation;->'


def project(source, destination, relative, expected, method, additions):
    path = PREFIX / relative
    source = source.resolve(strict=True)
    destination = destination.resolve()
    if not destination.is_relative_to(ROOT / '.work') or destination == source or source.is_symlink():
        raise ValueError('unsafe projection path')
    raw = source.read_bytes()
    if hashlib.sha256(raw).hexdigest() != expected.lower():
        raise ValueError(path)
    newline = '\r\n' if b'\r\n' in raw else '\n'
    original = raw.decode().replace('\r\n', '\n')
    start = original.index('.method public ' + method + '(')
    end = original.index('.end method', start)
    body = original[start:end]
    for anchor, insertion in additions:
        if body.count(anchor) != 1:
            raise ValueError(anchor)
        body = body.replace(anchor, insertion.replace('@original', anchor).replace('@observer', OBSERVER))
    result = (original[:start] + body + original[end:]).replace('\n', newline).encode()
    target = destination / path
    target.parent.mkdir(parents=True, exist_ok=True)
    if not target.exists():
        with target.open('xb') as stream:
            stream.write(result)
    if target.read_bytes() != result:
        raise ValueError(target)
    print(relative, len(result), hashlib.sha256(result).hexdigest())


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--kind', choices=['callback', 'environment', 'helper'], required=True)
    parser.add_argument('--input', type=Path, required=True)
    parser.add_argument('--sha256', required=True)
    parser.add_argument('--output-root', type=Path, required=True)
    args = parser.parse_args()
    if args.kind == 'environment':
        project(args.input, args.output_root, 'unity/data/EnvironmentData.smali', args.sha256,
                'setEnvironmentData', [
            ('    :cond_4\n    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F',
             '    :cond_4\n    const/4 v0, 0x0\n    invoke-static {p0, v0}, @observersnapshot(Ljava/lang/Object;Z)V\n'
             '    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F')])
    elif args.kind == 'helper':
        project(args.input, args.output_root, 'util/SrUnityHelper.smali', args.sha256,
                'sendSRData', [
            ('    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->setEnvironmentData(',
             '    invoke-static {p1, v2, v3}, @observerbegin(Ljava/lang/Object;J)V\n@original'),
            ('    invoke-virtual {v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonSnapshot(I)V',
             '@original\n    const/4 v1, 0x1\n    invoke-static {v0, v1}, @observersnapshot(Ljava/lang/Object;Z)V'),
            ('    :ribbon_try_end\n', '    const/4 v1, 0x1\n    invoke-static {v2, v3, v1}, @observerfinish(JZ)V\n@original'),
            ('    :ribbon_failure\n    move-exception v0',
             '@original\n    const/4 v1, 0x0\n    invoke-static {v2, v3, v1}, @observerfinish(JZ)V')])
    else:
        project(args.input, args.output_root, 'util/SrUnityHelper$2.smali', args.sha256, 'getData', [
            ('    move-result v0\n\n    if-nez v0, :cond_0',
             '    move-result v0\n\n    invoke-static {p1, v0}, @observerobserve(Ljava/lang/Object;Z)V\n\n    if-nez v0, :cond_0'),
            ('    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V',
             '    invoke-static {v1, p1}, @observerwrap(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/lang/Runnable;\n'
             '    move-result-object v1\n    :drive_submit_start\n@original\n    :drive_submit_end\n'
             '    goto :drive_submit_done\n    .catchall {:drive_submit_start .. :drive_submit_end} :drive_submit_failure\n'
             '    :drive_submit_failure\n    move-exception v0\n    invoke-static {v1}, @observerrejected(Ljava/lang/Runnable;)V\n'
             '    throw v0\n    :drive_submit_done')])


if __name__ == '__main__':
    main()
