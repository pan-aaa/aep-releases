"""Read-only candidate seal/source verification; optional unapplied-baseline preflight."""
import argparse
import ast
import json
from common import HERE, sha, digest, check_candidate, check_sources, environment, preflight, load


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest-sha256', required=True)
    parser.add_argument('--preflight', action='store_true')
    args = parser.parse_args()
    environment()
    check_candidate(args.manifest_sha256)
    check_sources()
    scripts = sorted(HERE.rglob('*.py'))
    scripts = [p for p in scripts if p.relative_to(HERE).parts[0] != 'execution']
    for script in scripts:
        ast.parse(script.read_text(encoding='utf-8'), filename=str(script))
    from verify_combined import render_source
    rendered = render_source()
    ast.parse(rendered, filename='combined-verifier-adapter-projection')
    result = {'status': 'passed', 'manifestSha256': args.manifest_sha256,
              'payloadFiles': len(load(HERE / 'SHA256.json')['files']),
              'pythonAstParsed': len(scripts), 'sourceSealsVerified': True,
              'combinedAdapterAstParsed': True, 'combinedAdapterSha256': digest(rendered.encode('utf-8')),
              'generationPerformed': False, 'compilationPerformed': False, 'productionApplied': False}
    if args.preflight:
        result['preflight'] = preflight()
    print(json.dumps(result, ensure_ascii=False))


if __name__ == '__main__':
    main()
