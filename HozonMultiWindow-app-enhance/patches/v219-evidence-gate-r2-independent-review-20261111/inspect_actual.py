"""Write independent findings only inside this unsealed review directory."""
from review_lib import HERE, inspect, write_new

if __name__ == '__main__':
    result, artifacts, proposed, contract, build = inspect()
    write_new(HERE / 'ACTUAL-MAPS.json', result)
    write_new(HERE / 'ARTIFACTS.json', artifacts)
    write_new(HERE / 'PROPOSED-INPUTS.json', dict(scope='proposed-input-map-not-an-approval-freeze',
              inputs=proposed, inputSetSha256=result['proposedInputSetSha256'], frozen=False))
    print(__import__('json').dumps({k: v for k, v in result.items() if k not in
          ('historicalCoverage', 'completeEvidenceProtectedIntersections')}, ensure_ascii=False, indent=2), flush=True)
