# C03 r3 formal production reception — Spec

Verdict: **ACCEPT_FORMAL_PRODUCTION_STATIC**. Findings: none; P1/P2/P3 = 0/0/0.

The retained formal generation report is `.work/feature-generation-pyuo0b52/report.json`, SHA-256 `233fc12845ff9fa4611fbd8953fc7dd092a6f67c20ed06e5b64966835a800dd0`. It records one production generator invocation, installed=true, nine command exits of zero, unchanged inputs and no compile-only stub in DEX.

All 50 source files, their formal compile copies, all 221 generated classes and their installed bytes independently match the accepted r3 candidate and source seal. All three installed host classes match the accepted candidate. The installed configuration matches the sealed candidate exactly, and independently applying its four declared host-hash replacements to the retained prior bytes reproduces the current 31,143-byte configuration.

The full generated delta was recomputed against the prior report's retained generated files, rather than the overwritten installed targets. It matches GENERATED-DELTAS.json exactly: 20 raw changes, 13 strict semantic changes, 10 additions and no removals. Semantic changes remain within SourceRuntime and OemConnectionRecovery. SourceRuntime's 25 accessors retain the same names and canonical method bodies.

The formal validator was reconstructed from the accepted candidate validator using exactly the declared substitutions and root-path insertion. Its run function AST and assertion count remain unchanged. The retained validation report records five zero exits, 221 generated classes plus three modified host classes, API28 assembly, parameter-word checks and no production mutation. Independent application of the unchanged original strict canonical helpers confirms all 224 existing readback pairs. The three host comparisons use the retained locals readback. No comparator relaxation was introduced.

The actual SDK/host ABI report has no errors and no unresolved inherited members; the SDK independently contains 6,270 class entries. The 79 external-ancestor records in the generated-only report are distinct from this fully resolved actual SDK/host union. The union DEX is byte-identical to the accepted candidate, SHA-256 `91129bba9bacd03c5df451022ac07f94a54c311f7ecb9d1fd30c044f5392b24a`.

The current actual-host manifest's complete membership and every hash were independently checked: 11,326 classes, no duplicate owners. The complete current production inventory has 14,748 entries and exactly 26 changed paths relative to the retained 14,737-entry baseline: six applied files plus the 20 generated deltas. The three unrelated dirty files retain their hashes and sizes. All four accepted root tools retain their reviewed hashes.

At reception, release-plan.json remained byte-identical to its retained before copy, with 252 allowed changes and reviewed=false. This reception does not approve release, runtime behavior or device verification.

`PRODUCTION-RECEPTION.json` binds the independent 16,756-entry `PRODUCTION-INPUT-PINS.json` array. The pins include the formal report, GENERATED-DELTAS.json, root integration tool, exact formal validator and all four required validation JSON files. Earlier review receipts and seals are pinned as immutable evidence; their superseded pre-apply target pins were not reapplied to current production.

Reviewer execution was limited to static reads, hashing, inventory comparison and pure original canonical helpers applied to existing files. No generator, validator, test, synthetic event, benchmark, packaging, network or device operation was performed. Writes were confined to this reviewer directory.
