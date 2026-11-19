# Post-generation tools: preliminary Spec review

No open finding in the captured inspect_generated.py or finalize_production.py. This is a tool-source review; it is not the production-generated acceptance. The frozen source RESULT.json remains unchanged.

inspect_generated.py requires the fixed successful production, r2 candidate and previous generation reports. It compares all 49 source hashes and all 211 generated class hashes with the isolated candidate and installed target, permits exactly the two named helper additions, and permits no class deletion. Every raw changed class has individual method, field and outside-method difference information. The family-name assertion is an extra scope fence, not a substitute for reviewing those individual rows. Actual GENERATED-DELTAS.json will be read and pinned before acceptance.

finalize_production.py requires the successful one-shot generation, unchanged source/result/manifest pins, actual 11316-host and 6270-SDK ABI resolution with no errors or unresolved inherited members, five successful validation commands, 211 strict API28 readbacks, no mismatch, and the assembled DEX hash. It also requires both independent GENERATED-RECEPTION files to pin the actual generation/delta/validation inputs and the finalizer, inspector and validator scripts themselves.

Before updating metadata, it requires all three unrelated preservation files, the unchanged original release-plan bytes with reviewed=false, exactly the generated changes over the cumulative release baseline, two new class entries and 252 total allowed changes, and the exact 14737 input inventory delta. The only changed plan keys may be allowedChanges and featureGeneration; version checks and all 14 historical protection checks remain active. It writes the actual reviewed generation reference and retains reviewed=false and releaseApproved=false in its receipt.

TOOL-INPUTS.json records the exact captured script hashes. No script was executed, no production file was modified, and no generated output is accepted by this preliminary note. Actual production outputs and their later independently pinned GENERATED-RECEPTION are still required.
