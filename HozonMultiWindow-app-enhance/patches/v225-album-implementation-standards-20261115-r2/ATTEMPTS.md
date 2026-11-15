# Review attempts

Initial local hash-audit assertion counted every .java and target .smali in the reduced project, including tools, compile-only stubs and preserved host classes. It observed 58/293 and stopped before writing an audit result. The corrected audit uses the sealed generation report's explicit 47 sources and 207 installed generated paths, verifies every hash in both candidates, and separately compares all 385 project files (excluding the inherited .work report tree). No candidate input or digest assertion was changed.
