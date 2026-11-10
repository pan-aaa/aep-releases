"""Read-only preparation check; never imports the apply/finalize/freeze entry points."""
import argparse
import ast
import json
from common import HERE, RUN, require, preflight, save_new, path_at, metadata_projection, digest, sha


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report')
    args = parser.parse_args()
    require(not RUN.exists(), 'Read-only preparation is for the unapplied baseline')
    scripts = sorted(HERE.glob('*.py'))
    for script in scripts:
        ast.parse(script.read_text(encoding='utf-8'), filename=str(script))
    from verify_combined import render_source
    rendered = render_source()
    ast.parse(rendered, filename='combined-verifier-adapter-projection')
    report = preflight()
    report['pythonAstParsed'] = [p.name for p in scripts]
    report['scriptSha256'] = {p.name: sha(p) for p in scripts}
    report['combinedAdapter'] = {'astParsed': True, 'sha256': digest(rendered.encode('utf-8')), 'executed': False}
    report['unitTestsRun'] = False
    plan, meta = metadata_projection()
    report['projectedMetadata'] = {'revision': plan['enhancementRevision'], 'reviewed': plan['reviewed'],
                                 'previousRecord': plan['previousRecord'],
                                 'descriptionTitle': meta['description'].splitlines()[1]}
    if args.report:
        save_new(path_at(HERE, args.report), report)
    print(json.dumps(report, ensure_ascii=False))


if __name__ == '__main__':
    main()
