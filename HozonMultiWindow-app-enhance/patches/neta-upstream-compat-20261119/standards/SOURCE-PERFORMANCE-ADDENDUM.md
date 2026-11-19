# Source performance addendum

**Changes requested: one P2.** This addendum withdraws source acceptance for candidate `NetaSessionLyrics.java` SHA-256 `3e8d818447f2bd4afbc397022d5e32e3c32c5ed4a8f66b93524481b68680028c`, sealed by `SOURCE-SEAL.json` SHA-256 `c4de9d5dd07b396e5c07387b091ba045d1f3ff55bfc5c3a58b72841e6034440e`. Earlier `SOURCE-*` receipts remain unchanged as historical evidence; they are no longer sufficient for accepting these bytes. Generated reception is on hold until a bounded repair is independently reviewed.

[P2] Precompile the fixed version token patterns and avoid recomputing masks per title header.

Candidate file: `author/candidate/target/java/com/hozonauto/netahome/dockcard/media/NetaSessionLyrics.java:95`, related `80-106,131-138`.

The selected-session refresh runs on the main thread. `agrees()` scans every header in the already character-bounded body before `LyricDocument.parse()` checks its line limit. Each explicit `ti` invokes `versions(value)`; when a version is present, the expression invokes it a second time and invokes `versions(title)`. Every call immediately compiles seven English version-token regexes. Repeated nonconflicting title headers can consequently multiply this into tens of thousands of compilations, even if the timed parser subsequently rejects the body for exceeding 1024 lines. This is new avoidable main-thread work at the source-document boundary; it is established by static loop and call analysis without executing a synthetic input or benchmark.

Use static precompiled patterns or equivalent direct boundary scanning. Compute the expected-title mask once per document and each header's actual mask once. Keep the exact recognized versions, letter-boundary behavior, document/artist separation, resource limits and empirical matching rules. New source bytes, source seal and generation/ABI/readback results must then be received before final acceptance.
