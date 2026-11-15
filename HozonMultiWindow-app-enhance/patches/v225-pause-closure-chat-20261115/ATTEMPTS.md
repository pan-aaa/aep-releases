# Preparation attempts

1. Original prepare_candidate.py exited 1 at aggregate marker assertion. It expected a standalone album condition, while production combines dedicated exporters in one condition. No generation, production writes or APK build ran. The original script, three emitted diffs and exact partial candidate hashes are retained in attempts/prepare-1/. Resume revalidates that state before reconstructing each delta from pinned production originals.

2. Corrected preparation with `--resume` exited 0: 178 pinned copied inputs, 27,882,783 bytes, six deltas, production hashes unchanged.

3. Original isolated generation exited 1. `candidate/project/.work/feature-generation-6prn6aw0/report.json` records successful tool versions, compile-stubs and compile-features; the next javap launch failed with WinError 206. Its 209 class paths produced about 44,419 command characters, beyond Windows CreateProcess argv capacity. No generated install occurred.

4. `generate.py` exited 0 using the unchanged generator, with long argv paths under subprocess cwd changed to equivalent relative paths. Original/effective argv and tool exit codes are in GENERATION-ARGUMENTS.json. All nine tool commands exited 0; report `candidate/project/.work/feature-generation-beot8xrt/report.json` passed, installed only inside candidate. No generator predicate, tool hash, environment, source or input order was changed.

5. validate.py exited 0: five tool commands all 0, 11,312 actual host definitions and 6,270 SDK definitions, 209 selected classes, zero ABI/unresolved errors and strict API28 readback equality. No production target drift.

6. validate_exports.py exited 0: four exporter runs all 0 on two retained real windows, 38 old output files byte equal, v10 rows/rejections 0/0 in both. This verifies old-parser compatibility only.

7. check_source_contract.py, audit_static.py and freeze_review.py exited 0. Frozen generated deltas include 19 raw differences, of which 13 are equal under the unchanged production strict canonicalizer; six classes have canonical changes, including two new classes.
