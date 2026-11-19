# R1 source acceptance withdrawn

The initial `ACCEPT_SOURCE_STATIC` verdict is withdrawn after a concrete P2 was reported by the parent and independently confirmed at `NetaSessionLyrics.java:94–95,131–137`. `SOURCE-RESULT-INITIAL.json` preserves the original result bytes and SHA256; `SOURCE-RESULT.json` is the current rejection result. The original source report is retained as the first-pass review record.

`agrees` scans the full lyric text and, for each `ti` tag, calls `versions(value)` up to twice plus `versions(title)`. Each `versions` call compiles the fixed ASCII version expressions repeatedly. This code is reached from main-thread session callback processing; a bounded 65536-character document can still contain many title tags. The redundant compilation is a material responsiveness regression even though no runtime stall or ANR has been observed.

The required correction preserves the existing version semantics while precompiling fixed expressions or implementing the same ASCII-letter boundary without regex compilation; it also computes each title/value mask once. R1 generated-output and integration acceptance is paused. The final r2 source, actual generation receipts, and revised integration driver require separate reception.

This addendum changes no production files and executes no generation, tests, synthetic events, packaging, upstream program, network, or device activity.
