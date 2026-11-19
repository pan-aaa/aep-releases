# Spec production-generated reception

Accepted for static integration. P1=0, P2=0, P3=0; findings=[] for the fixed production generation and actual validation below. This receipt is separate from the frozen r2 source RESULT and does not accept a full APK/AEP, installation on a device, runtime behavior or release approval.

## Exact accepted production evidence

- Generation `.work/feature-generation-e2si7wfg/report.json`: `929781d323a7e20da764a4d6a6747a3d7a8b367eaa1d89bd33faf1aa94e296de`.
- GENERATED-DELTAS.json, 15898 bytes: `2e2cbf0ff46160d9b465b9e7af8af3dc190d63834a935d6741bd0eaf069051f1`.
- Actual validation REPORT.json, 4881 bytes: `91cba4e89194f0091fad0a3d80c23a20a71c3e0e45da91570c25e0984044a75d`.
- ACTUAL-HOST-INPUTS.json, 1847606 bytes: `af331741b53d35b30ac159c525560242fe1caa197435c2b16e1e3da13fe5c7af`.
- SDK-ACTUAL-HOST-ABI.json: `422f712bea59276f4500806ffdbe0af24a11367dbb79c91b778a905a1ea9e2ca`, with no errors or unresolved inherited members.
- READBACK-MISMATCHES.json: `a5338d955b09046ec0b16f3a9625b7955c763aae07dc722e474e6078745f932f`, an empty array.
- Strict API28 assembled DEX: `ae9d55a6c6ff6ce514577ac70f5fb8c0130019810da4de653869b235b04dafc5`.

The independent verify_production_r2.py completed with exit code zero. It rehashed all 11316 actual target definitions, all 49 source inputs, all 211 class files, all 211 generated and installed raw-smali files, the production DEX, fixed script inputs, receipts and command logs. Production source and every generated class exactly equal the previously reviewed isolated r2 candidate. Nine generation commands and five actual-host/SDK/API28 commands exited zero; inputsUnchanged=true, installed=true, stubInDex=false, no unresolved classes and no static errors. The real SDK contains 6270 definitions. All 211 selected classes pass strict readback and actualTargetUnchangedDuringValidation=true.

## Every changed class reviewed

There are 14 raw changes including two exact helper additions, 11 canonical changes, 197 byte-identical classes and no deletion. All changed owners are individually explained here; the family scope is not a blanket acceptance.

| Owner | Spec correspondence |
|---|---|
| ExternalLyrics$Binding | Current qualified Identity/projection, payload/parser memo, passive refresh flag, same-base marker, retirement and replay boundaries. |
| ExternalLyrics$Request$1$1 | Debug line changes only; asynchronous delivery behavior and live fences retained. |
| ExternalLyrics$Request$1 | Debug line changes only; search worker behavior retained. |
| ExternalLyrics$Request | Explicit native-document input/accept branch and retirement; search constructor preserved. |
| ExternalLyrics$Song | Artist-restored constructor plus sameBase(id/title/album/duration). |
| ExternalLyrics | Passive extras seam, guarded raw-fallback publication and explicit source displayed-status origin. |
| NetaSessionLyrics$Input | Exact header/payload snapshots and existing parser gate; new class. |
| NetaSessionLyrics | Exact V1 package/type/state/id/bounds/fence and Builder(raw) ARTIST helper; new class. |
| BrowserSession$1 | Debug line changes only. |
| BrowserSession$2 | Passive onExtrasChanged plus onSessionDestroyed synthetic accessor renumbering. |
| BrowserSession$3 | onActiveSessionsChanged references rebind to equivalent renamed outer synthetic accessors. |
| BrowserSession$4 | onConnected references rebind to equivalent renamed outer synthetic accessors. |
| BrowserSession | publish(boolean) plus corresponding exact synthetic accessor additions/removals; raw metadata/delegate/control authority retained. |
| SourceCapabilities | Explicit sessionLyrics origin shares original facts/generation/refresh implementation. |

The listed added/removed/changed fields and methods in GENERATED-DELTAS match the source review. The Request workers and BrowserSession$1 account for the three raw-only changes. BrowserSession callback/connection methods' synthetic accessor rebindings are included in canonical changes but add no control or selection behavior.

## Failed first attempt and reviewed retry

The original production attempt remains failed with exit code 2, installed=false and report hash `75ad325ab7ae5da1a30ad29c5ec015fcf2b6dc03371d1c6151814c37c9a172cb`. Its six completed commands, including javap, exited zero; D8 process creation hit WinError206 before generated output or installation. The measured absolute D8 argv length is 32814, over 32767; the same class list relative to the unchanged work cwd is 16778.

The separately reviewed production adapter changes only javap/D8 class argv spelling and adds executionAdapter provenance to the report. Original source/output/assertions are intact. The successful R2 receipt and generation executionAdapter pin the original and adapter hashes and explicitly record two total attempts and one successful installation. No first-attempt evidence or frozen source RESULT was rewritten. TOOLS-R2-CHECK independently reproduces each new generation/validator/inspector/finalizer/commit entry from its prior frozen script using the declared exact transformations.

## Post-generation tool and metadata boundary

GENERATED-RECEPTION pins the actual finalizer_r2, inspector_r2, validator_r2, relative argv adapter and R2 generation receipt. The finalizer requires both independent generated receptions and their exact input pins before metadata updates. It requires the full 14737 inventory delta, exact 14 class changes and four source changes, three unrelated preserved files, exactly two new classes, 252 cumulative allowed entries and 14 historical protections. It can change only release-plan.allowedChanges and featureGeneration, keeping reviewed=false and recording releaseApproved=false.

The reviewer did not execute production generation or the finalizer and did not modify production. Metadata finalization and the later user-status document update are root actions following this acceptance. Runtime, natural cold start, UI/lyric display/control behavior, and complete APK/AEP packaging remain unverified.
