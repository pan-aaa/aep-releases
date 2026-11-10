# V219 SR routing release tool candidate

Goal: prepare reviewable tools for the accepted SR routing/parent-chain observation delta, without applying, compiling, building or operating a device.

Architecture: pin the current V218 verification baseline and the independently reviewed eight-file preparation; preserve the historical November 6 comparison record. Separate immutable candidates from future execution receipts in execution/.

Spec: E:/muwindown/specs/enhancement-roadmap/{spec.md,map.md}; mainline delegation in chat 01a1b16b-8c6a-7ee3-92f2-d395f939e163 on 2026-11-11; INTEGRATION.json and preparation review 07dd189a4e662149021ee590cddcdd8e5a66365ef6e70d3fd108191a6a6d0ee5.

Constraints: this task writes only this directory, performs no Git/device/compilation/generation/build commands, adds or runs no unit tests and starts no agents. Existing production and historical seals remain immutable. Tools remain candidates pending mainline review.

- [x] Pin exact production inventory, metadata, tools, reviewed preparation, source seals and historical preimages.
- [x] Implement common read-only guards and apply_reviewed.py; reconstruct the reviewed host merge and preserve 114 unselected methods.
- [x] Prepare central full-generation command, verify_combined.py, finalize_production.py and future review/freeze entry. Keep reviewed=false until a separate final production review is accepted.
- [x] Check Python AST, execute only the read-only preflight, and record exact descriptor/closure/preimage and metadata projection results.
- [x] Prepare one-shot sealing and read-only verification entries, exact future commands and runtime limitations. Actual sealing/verification evidence follows in SEAL.json and the mainline handoff; those do not imply independent code review.

Files: common.py owns pins, source/preimage/descriptor and projection checks; apply_reviewed.py owns the eight-file application; verify_combined.py wraps the pinned existing verifier; finalize_production.py owns historical allowlist extension; freeze_inputs.py owns the later explicit independent-review gate; inspect_candidate.py performs read-only static preparation checks; baseline/ and PINS.json bind immutable inputs; README.md documents commands. validation/ contains this task's static evidence. execution/ is created only by a future authorized application and excluded from this candidate seal.
