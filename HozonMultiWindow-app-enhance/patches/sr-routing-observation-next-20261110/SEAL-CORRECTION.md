# Withdrawn first seal

The first reported manifest digest `e3a29a3b1e6ac680ea438fee0568ad0c0bdb950f16963fdc7719d009595a067b` is withdrawn.

The manifest correctly included old-manifest input snapshots, but verify_delivery.py incorrectly excluded every basename SHA256.json/SEAL.json instead of only those two root-relative seal files. The first verification actually failed file-set comparison. A premature mainline message incorrectly called it PASS; this was immediately corrected to mainline.

Only the verifier's root-relative exclusion, this correction and the reseal helper changed after that withdrawn seal. Candidate Java/smali, build-r4 evidence and339 static checks are unchanged. The replacement digest is the SHA-256 of the current root SHA256.json and must be independently supplied to verify_delivery.py. Acceptance is only the actual subsequent PASS-read-only-integrity output with that fixed value.
