param([Parameter(Mandatory = $true)][ValidatePattern('^[0-9a-f]{64}$')][string]$CandidateSha256)
$ErrorActionPreference = 'Stop'
$taskRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$taskPython = 'E:/WorkBuddy/resources/vendor/python/python.exe'
$taskExecution = Join-Path $PSScriptRoot 'execution'
Set-Location -LiteralPath $taskRoot

# Future authorized mainline execution only. Stops before final review, approval, freeze or build.
& $taskPython -X utf8 -B (Join-Path $PSScriptRoot 'verify_delivery.py') --manifest-sha256 $CandidateSha256 --preflight
if ($LASTEXITCODE -ne 0) { throw 'Candidate/baseline check failed' }
& $taskPython -X utf8 -B (Join-Path $PSScriptRoot 'apply_reviewed.py') --apply --candidate-sha256 $CandidateSha256
if ($LASTEXITCODE -ne 0) { throw 'Application failed; preserve partial execution and stop' }

$taskGenerationOutput = @(& $taskPython -X utf8 -B (Join-Path $taskRoot 'scripts/regenerate_features.py') --install 2>&1)
$taskGenerationExit = $LASTEXITCODE
$taskGenerationOutput | Set-Content -LiteralPath (Join-Path $taskExecution 'generation-output.txt') -Encoding utf8NoBOM
if ($taskGenerationExit -ne 0) { throw 'Full central generation failed' }
$taskGeneration = ($taskGenerationOutput | Select-Object -Last 1).ToString() | ConvertFrom-Json
if ($taskGeneration.status -ne 'passed' -or $taskGeneration.installed -ne $true) { throw 'Full central generation not installed' }

$taskCombinedOutput = @(& $taskPython -X utf8 -B (Join-Path $PSScriptRoot 'verify_combined.py') $taskGeneration.report --candidate-sha256 $CandidateSha256 2>&1)
$taskCombinedExit = $LASTEXITCODE
$taskCombinedOutput | Set-Content -LiteralPath (Join-Path $taskExecution 'combined-output.txt') -Encoding utf8NoBOM
if ($taskCombinedExit -ne 0) { throw 'Cumulative ABI/assembly verification failed' }
$taskCombined = ($taskCombinedOutput | Select-Object -Last 1).ToString() | ConvertFrom-Json
if ($taskCombined.status -ne 'passed') { throw 'Cumulative verification did not pass' }

& $taskPython -X utf8 -B (Join-Path $PSScriptRoot 'finalize_production.py') --generation $taskGeneration.report --combined $taskCombined.report --candidate-sha256 $CandidateSha256
if ($LASTEXITCODE -ne 0) { throw 'Production finalization failed' }
Write-Output 'Finalized unapproved V219 candidate; a separate final production review is required.'
