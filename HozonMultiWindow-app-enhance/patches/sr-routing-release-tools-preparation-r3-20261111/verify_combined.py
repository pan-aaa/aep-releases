"""Future exact cumulative ABI/assembly verification using the established verifier."""
import argparse
import sys
from common import (HERE, ROOT, RUN, PINS, environment, reception, check_generation,
                    sha, located, relative, require, check_descriptors)


def render_source():
    """Return the statically inspectable adapter text without executing it."""
    source = located('patches/media-next-20261108/verify_combined.py')
    require(sha(source) == '31cf21bf29e708bab9207813a77570ccabe6b8b53a32e406ddb15d6b41ee65aa',
            'Established combined verifier changed')
    code = source.read_text(encoding='utf-8')
    changes = {
        "SUPPORT=ROOT.parent/'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'":
            "SUPPORT=HERE/'support'",
        "read_json(HERE/'NETEASE-INTEGRATION.json')": "read_json(ROOT/'patches/media-next-20261108/NETEASE-INTEGRATION.json')",
        "(HERE/'verification.json')": "(RUN/'verification.json')",
    }
    for anchor, replacement in changes.items():
        require(code.count(anchor) == 1, 'Combined wrapper anchor changed: ' + anchor)
        code = code.replace(anchor, replacement)
    anchor = 'watched={p:sha(ROOT/p) for p in paths}'
    require(code.count(anchor) == 1, 'Combined scope anchor changed')
    extra = '''
for item in received['hostVerificationScope']:
    path = ROOT/item['path']
    owner = definition(path.read_bytes())['owner']
    require(owner == item['class'], 'Reviewed ABI scope owner changed')
    require(sha(path) == item['sha256'], 'Reviewed ABI scope hash changed')
    selected[owner] = None if item['methods'] is None else set(item['methods'])
    paths.add(item['path'])
'''
    watched = '''
watched.update({p:sha(ROOT/p) for p in extra_watched})
'''
    code = code.replace(anchor, extra + '\n' + anchor + '\n' + watched)
    anchor = "    report['staticChecks']=check(collection,selected)"
    require(code.count(anchor) == 1, 'Framework ABI anchor changed')
    extra = '''
    actual_surface = definition((ROOT/received['actualFrameworkSurface']['path']).read_bytes())
    require(actual_surface['owner'] == 'Landroid/view/SurfaceView;', 'Wrong actual framework owner')
    require('setCornerRadius(F)V' in actual_surface['methods'], 'Missing actual framework declaration')
    collection[actual_surface['owner']] = actual_surface
    report['frameworkScope'] = 'Pinned actual device SurfaceView declaration only; ART access unverified'
    report['reviewedScopeClasses'] = len(received['hostVerificationScope'])
'''
    code = code.replace(anchor, extra + '\n' + anchor)
    return code


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('generation')
    parser.add_argument('--candidate-sha256', required=True)
    args = parser.parse_args()
    environment()
    received = reception(args.candidate_sha256)
    require(not (RUN / 'verification.json').exists(), 'Preserve prior verification pointer')
    check_generation(located(args.generation), received)
    check_descriptors(after=True)
    source = located('patches/media-next-20261108/verify_combined.py')
    surface = received['actualFrameworkSurface']
    require(surface == __import__('common').load(located(PINS['v218Reception']))['actualFrameworkSurface']
            and sha(located(surface['path'])) == surface['sha256'], 'Actual framework surface evidence changed')
    code = render_source()
    extra_watched = [relative(HERE / name) for name in ('common.py', 'PINS.json', 'verify_combined.py', 'SHA256.json')]
    extra_watched += [relative(RUN / 'RECEPTION.json'), surface['path'], relative(source)]
    extra_watched += list(PINS['combinedSupportPins'])
    sys.argv = [str(HERE / 'verify_combined.py'), args.generation]
    namespace = dict(__file__=str(HERE / 'verify_combined.py'), __name__='__main__',
                     RUN=RUN, received=received, extra_watched=extra_watched)
    exec(compile(code, str(HERE / 'verify_combined.py'), 'exec'), namespace)


if __name__ == '__main__':
    main()
