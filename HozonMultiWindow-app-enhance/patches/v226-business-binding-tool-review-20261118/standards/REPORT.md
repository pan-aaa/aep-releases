# Standards review: V226 business-binding candidate tools

Not accepted for business-binding use. P1: 0; P2: 1; P3: 0.

## P2 — consume the actual final integration receipt shape

At finalize_business.py lines 275–278, the candidate requires integration.generatedReviewPins. The already reviewed, fixed C02 finalize_production.py emits generatedReviewReception at line 95, containing the complete result of common.generated_reviews. It does not emit generatedReviewPins. A genuine final INTEGRATION therefore reaches a KeyError before any of the four binding outputs can be written.

The surrounding summary handling at lines 260–263 also checks only status and an optional legacy generation object. The fixed mainline summary instead carries generationSha256, contractSha256 and the two actual reception pins in Standards/Spec order. The narrow repair is to construct that exact expected summary from the actual bound inputs, require the root summary to equal it, and require integration.generatedReviewReception to equal the same summary. Keep the accepted mainline contract unchanged.

This finding was reported to root immediately. It is established from the actual fixed producer and candidate source, without candidate execution, fake requests, synthetic receipts or tests.

## Other inspected boundaries

Paths and SHA inputs are explicit, duplicate JSON keys and linked/escaping paths are refused, the request roles resolve to fixed project locations, and required immutable review payloads are rehashed. Historical live preimages are intentionally documentary rather than forced to match changed production. The original preparation manifest closes its 45-file tree, and all 52 catalogued historical files retain their actual byte pins and declared status predicates.

Source and tool receipts require acceptance, exact candidate coverage and zero open findings. Generated receptions independently bind the actual generation and required generation/delta/validation/host/ABI/readback inputs. The original release-contract functions are reused as read-only checks; their shipping bytes and original loader are pinned. The complete production-inventory comparison and final recheck are intended future behavior and were not executed in this review.

The snapshot and ROOT-PARAMETERS construction align with the original loader's exact field set, strict two-key role bindings, delegate inputs and metadata preimages. The two mutable production metadata files are kept in the snapshot/preimage binding rather than immutable evidence. Four outputs use exclusive creation and byte readback. Partial files after an I/O failure are explicitly documented; the candidate does not claim a four-file atomic transaction or delete a failure scene. Runtime, final production review, release approval, source commit, freeze and build remain separate future steps.

## Verification and scope

The candidate parsed as Python AST. The ten DRAFT-MANIFEST payloads match their fixed SHA/size and closed directory set. The 52 historical pins and stated predicates match. The original preparation's 45-file set and all its fixed SHA/size match. The accepted fixed C02 finalizer and common module were read to verify the incompatible receipt shape. All files actually read for this review are covered in RESULT.inputPins.

No candidate or helper was imported/executed. No full production inventory, generation, validator, build, tests, Git, metadata write, device or network operation was performed. Writes were limited to this assigned standards review directory. This review is not whole-release or runtime approval. A narrowed candidate revision and static re-review are required before acceptance.
