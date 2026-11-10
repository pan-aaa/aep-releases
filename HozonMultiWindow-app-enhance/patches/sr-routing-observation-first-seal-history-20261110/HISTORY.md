# First seal failure — historical evidence supplement

This directory is a history supplement only. The accepted candidate directory `../sr-routing-observation-next-20261110/` and its fixed manifest `3fa96c5be0fa45423bdff7493536f9fd97003a9f173e25cad676eeaed5730849` are unchanged. No product code, candidate or build-r4 evidence changed for this supplement.

The withdrawn r1 manifest is `e3a29a3b1e6ac680ea438fee0568ad0c0bdb950f16963fdc7719d009595a067b`. Both the author (chunk813832) and mainline (chunk4bca73) actually received exit1 with `AssertionError: payload file set mismatch`. The author prematurely reported PASS in the same batch before checking the result and then explicitly withdrew that report. The failure was the verifier's basename-based exclusion of nested input manifests/seals. It was not a passing r1 seal and is never relabeled as one.

`recovered-r1/SHA256.json` is reconstructed byte-for-byte: it hashes to the independently retained original r1 fixed digest, including Windows CRLF serialization. Its786 entries total13,916,628 bytes. The original erroneous verifier and first seal script are reverse-recovered and their hashes/sizes match that recovered original manifest. This is exact hash-verified recovery, not a claim that untouched originals survived on disk.

The old **SEAL.json original bytes are unavailable**: the file was overwritten before being snapshotted. `ORIGINAL-SEAL-DISPLAY.json` records only fields actually displayed by mainline's original Get-Content tool (chunk0ed0fb), with `originalBytesUnavailable=true`. The tool-output evidence is separately retained. No replacement original SEAL.json is fabricated, and its original byte hash is not claimed.

`mainline-first-verification-tool-output.json` is copied from the actual command item in the mainline chat through read_thread; `author-first-verification-tool-output.json` is a labeled transcription of the actual original local tool result. They record historical failures without rerunning an invented r1 state. `mainline-old-seal-display-tool-output.json` preserves the tool-displayed old fields; surrounding truncated output is marked as such by the tool.

`current-accepted-r2/` holds verbatim snapshots of the already accepted second manifest/seal/verifier/correction. `current-accepted-r2-verification-*` holds a fresh actual read-only verification of that unchanged directory. The accepted r2 manifest was already verified by mainline at chunk1c66b6 with exit0; these new outputs do not retroactively turn r1 into a pass.

The reconstruction script's first attempt used LF JSON bytes and correctly failed its fixed-digest assertion (chunk1ae565); the deterministic correction to the original Windows CRLF serialization subsequently recovered the exact original digest. No candidate file was touched. The unavailable original SEAL bytes remain an explicit limitation.

SR root cause/recovery/runtime proof remain absent. This supplemental history completes the preservation work to the extent evidence permits; independent review of the unchanged candidate proceeds separately.
