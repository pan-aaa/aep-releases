# Read this candidate

1. `REPORT.md` distinguishes established facts, the diagnostic candidate, actual static evidence and missing root-cause/runtime proof.
2. `REQUIREMENTS.md`, `DESIGN.md`, `PLAN.md` were created before implementation.
3. `EDITS.json`, `EXIT-SITES.json`, `METHOD-PRESERVATION.json` bind four host classes/nine selected methods and their original bytes. Exit-site numbers identify real return sites; shared exits are not reinterpreted as a unique decision.
4. `SCHEMA.json` is the new independent wire/consumer contract. `candidate/target/java` is authoritative Java. `candidate/target/decoded` is precise isolated host source.
5. `build-r4/COMMANDS.json`, `TOOLS.json`, `BUILD-SOURCES.json`, `HOST-ABI.json`, `RESULT.json`, `STATIC.json` and logs contain actual final compilation/assembly evidence. Generated smali is under `build-r4/generated` and includes all21 generated classes. The combined DEX contains only the candidate25-class scope, not a complete APK.
6. `PLATFORM-ABI.json`, `EXTERNAL-CLOSURE.json`, `external/MEMBER-RESOLUTION.json`, and `VERIFICATION.json` state external-reference/visibility/wide-register scope and limits. They are not ART or full-mainline approval.
7. `SOURCE-PINS.json`, `SUPPLEMENTAL-SOURCE-PINS.json`, and `external/SOURCE-PINS.json` bind read-only inputs. `SHA256.json` binds this delivery; `SEAL.json` gives the externally reported manifest digest. Integrity hashes are not signatures.

All writes for this task are confined to this exclusive directory. No production integration, unit tests, real positive log sample, device/runtime execution, full release, network, Git, agent/chat creation, old audit rerun, image use or OEM decode occurred.

Consumer usage for a later authorized real local sample: run the bundled Python with `-X utf8 -B`, the new exporter, absolute `--input` path(s) and an unused absolute `--output` NDJSON path. The exporter never overwrites an existing output. Its runtime parsing behavior is not exercised in this task. Do not derive a vehicle physical identity or nearest-event association from process/request/hash/time.
