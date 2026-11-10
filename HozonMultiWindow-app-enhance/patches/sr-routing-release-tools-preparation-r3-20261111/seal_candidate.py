"""Seal preparation evidence once; does not execute any production entry point."""
from datetime import datetime, timezone
from common import HERE, RUN, require, sha, save_new


def main():
    require(not RUN.exists(), 'Do not seal a production execution as a tool candidate')
    require(not (HERE / 'SHA256.json').exists() and not (HERE / 'SEAL.json').exists(), 'Preserve the old seal')
    rows = {p.relative_to(HERE).as_posix(): {'bytes': p.stat().st_size, 'sha256': sha(p)}
            for p in sorted(HERE.rglob('*')) if p.is_file()}
    save_new(HERE / 'SHA256.json', {'schema': 'sr-routing-v219-tools-sha256-v1', 'algorithm': 'SHA-256',
                                  'exclusions': ['SHA256.json', 'SEAL.json', 'execution/'], 'files': rows})
    value = {'manifestSha256': sha(HERE / 'SHA256.json'), 'payloadFiles': len(rows),
             'payloadBytes': sum(x['bytes'] for x in rows.values()), 'sealedAtUtc': datetime.now(timezone.utc).isoformat(),
             'status': 'candidate-tools-await-mainline-review', 'productionApplied': False,
             'generationPerformed': False, 'compilationPerformed': False, 'releaseApproved': False,
             'runtimeVerified': False, 'srRecoveryProven': False}
    save_new(HERE / 'SEAL.json', value)
    print(value)


if __name__ == '__main__':
    main()
