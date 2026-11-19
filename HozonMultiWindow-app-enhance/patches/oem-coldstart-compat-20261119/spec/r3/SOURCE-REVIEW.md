# C03 r3 source Spec review

Verdict: ACCEPT_SOURCE_STATIC. Source seal `76e59a9059be1e77dfefb9ab23b28745cdaea41c453a72396b31125c6ab29d6d` has no P1/P2/P3 Spec findings. Existing generated outputs and formal production integration remain separate gates.

All 50 Java files, including the accepted main-thread Bluetooth failure-default fix, and two other modified host files are byte-identical to r2. Only MediaStatusManager changes. Independent byte transforms reproduce exactly the five normal goto target aliases and five adjacent terminal labels; reversing those transforms reproduces the entire r2 Manager byte-for-byte. Independent method extraction confirms exactly the five previously failing added methods changed, with equal class structure, fields and every other method. Both aliases stand beside the same terminal return instruction. No opcode, register, try boundary, conditional target or actual control-flow change is present. The full five-file production diff also equals the sealed CANDIDATE.diff.

The r3 configuration changes exactly the same four intended host hash values, now binding Manager's new representation. Independent raw replacement reproduces its exact 31143 bytes and 523 CRLF pairs, with all other bytes unchanged. The configuration binding identifies this r3 source seal. Reflection declarations match the actual fixed smali.

Nine author tools are fixed by TOOL-SEAL.json before this review. Their hashes and Python AST parsing were independently checked. The generator adapter has only the declared bindings; all 31 original guards and the run function remain AST-identical. The finalizer now explicitly imports the fixed support directory and requires the new assembled union DEX to hash equal to the retained r2 union DEX. That future condition has not yet been treated as satisfied here.

The earlier r2 finalizer drift is explicitly retained as three exact versions and a restoration record. The Spec-pinned version is restored at the r2 original path, and all 217 r2 source-review inputs independently hash equal again. The existing source acceptance and generated rejection records remain untouched. SOURCE-INPUT-PINS.json fixes 311 source, configuration, tool, history and review inputs for this r3 reception.

Only reviewer-owned static hashing/comparison code was run. No generator, validator, application, test, synthetic event, packaging, network or device operation was executed by this reviewer. Production and metadata were not written. Runtime and natural startup/race acceptance remain unverified.
