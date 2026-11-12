$ErrorActionPreference = 'Stop'
$taskRoot = 'E:\muwindown\HozonMultiWindow-app-enhance'
$taskWork = [IO.Path]::GetFullPath((Join-Path $taskRoot '.work'))
$taskArchive = 'C:\Users\W\.codex\build-cache\muwindown-old-builds-next-root-20261112'
$taskNames = @('aep-build-uwlpvcjw', 'aep-build-yv8_92nw')
$taskReceipt = $PSScriptRoot
if (Test-Path -LiteralPath $taskArchive) { throw 'Archive must be a new directory' }
$taskSources = foreach ($taskName in $taskNames) {
    $taskSource = Join-Path $taskWork $taskName
    $taskResolved = (Resolve-Path -LiteralPath $taskSource).Path
    if ([IO.Path]::GetFullPath($taskResolved) -ne [IO.Path]::GetFullPath($taskSource)) { throw 'Source resolved elsewhere' }
    if ([IO.Path]::GetDirectoryName($taskResolved) -ne $taskWork) { throw 'Source outside explicit workspace directory' }
    $taskItem = Get-Item -LiteralPath $taskResolved
    if (($taskItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Source is already a link' }
    if (Get-ChildItem -LiteralPath $taskResolved -Recurse -Force | Where-Object { ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0 } | Select-Object -First 1) { throw 'Nested link is unsupported' }
    $taskResolved
}
New-Item -ItemType Directory -Path $taskArchive | Out-Null
$taskRows = @()
foreach ($taskSource in $taskSources) {
    $taskName = Split-Path -Leaf $taskSource
    $taskDestination = Join-Path $taskArchive $taskName
    $taskFiles = @(Get-ChildItem -LiteralPath $taskSource -Recurse -File -Force | Sort-Object FullName)
    $taskManifest = @()
    foreach ($taskFile in $taskFiles) {
        $taskRelative = [IO.Path]::GetRelativePath($taskSource, $taskFile.FullName)
        $taskHash = (Get-FileHash -LiteralPath $taskFile.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
        $taskManifest += [pscustomobject]@{ path = $taskRelative; bytes = $taskFile.Length; sha256 = $taskHash }
    }
    $taskManifestPath = Join-Path $taskReceipt ($taskName + '.manifest.json')
    @{source=$taskSource; destination=$taskDestination; files=$taskManifest} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $taskManifestPath -Encoding utf8
    Write-Output ('Manifest recorded: ' + $taskName + ' files=' + $taskFiles.Count)
    New-Item -ItemType Directory -Path $taskDestination | Out-Null
    foreach ($taskDirectory in (Get-ChildItem -LiteralPath $taskSource -Directory -Recurse -Force)) {
        New-Item -ItemType Directory -Path (Join-Path $taskDestination ([IO.Path]::GetRelativePath($taskSource, $taskDirectory.FullName))) -Force | Out-Null
    }
    foreach ($taskFile in $taskManifest) {
        $taskOriginal = Join-Path $taskSource $taskFile.path
        $taskCopy = Join-Path $taskDestination $taskFile.path
        Copy-Item -LiteralPath $taskOriginal -Destination $taskCopy
        if ((Get-FileHash -LiteralPath $taskCopy -Algorithm SHA256).Hash.ToLowerInvariant() -ne $taskFile.sha256) { throw 'Copied SHA mismatch' }
        if ((Get-FileHash -LiteralPath $taskOriginal -Algorithm SHA256).Hash.ToLowerInvariant() -ne $taskFile.sha256) { throw 'Source changed during copy' }
    }
    if (@(Get-ChildItem -LiteralPath $taskDestination -Recurse -File -Force).Count -ne $taskFiles.Count) { throw 'Copied file count differs' }
    if (@(Get-ChildItem -LiteralPath $taskSource -Recurse -File -Force).Count -ne $taskFiles.Count) { throw 'Original file count changed' }
    @{ source=$taskSource; destination=$taskDestination; verified=$true; files=$taskFiles.Count; manifestSha256=(Get-FileHash -LiteralPath $taskManifestPath -Algorithm SHA256).Hash.ToLowerInvariant() } | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $taskReceipt ($taskName + '.verified.json')) -Encoding utf8
    # Recursive removal is restricted to these two literal, re-resolved old cache paths.
    $taskResolved = (Resolve-Path -LiteralPath $taskSource).Path
    if ($taskResolved -notin $taskSources -or [IO.Path]::GetDirectoryName($taskResolved) -ne $taskWork) { throw 'Final source path guard rejected removal' }
    if ((Get-Item -LiteralPath $taskResolved).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Source changed into a link' }
    if ((Resolve-Path -LiteralPath $taskDestination).Path -ne $taskDestination) { throw 'Archive path changed' }
    Remove-Item -LiteralPath $taskResolved -Recurse -Force
    New-Item -ItemType Junction -Path $taskSource -Target $taskDestination | Out-Null
    $taskLink = Get-Item -LiteralPath $taskSource
    if ($taskLink.LinkType -ne 'Junction' -or $taskLink.Target -ne $taskDestination) { throw 'Junction verification failed' }
    foreach ($taskFile in $taskManifest) {
        if ((Get-FileHash -LiteralPath (Join-Path $taskSource $taskFile.path) -Algorithm SHA256).Hash.ToLowerInvariant() -ne $taskFile.sha256) { throw 'Original path SHA differs after junction' }
    }
    $taskRows += [pscustomobject]@{ source=$taskSource; destination=$taskDestination; files=$taskFiles.Count; bytes=($taskManifest | Measure-Object -Property bytes -Sum).Sum; oldPathJunctionVerified=$true }
    $taskRows | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskReceipt 'COMPLETED-RELOCATIONS.json') -Encoding utf8
    Write-Output ('Relocated and verified: ' + $taskName)
}
@{status='completed-verified-relocation'; relocations=$taskRows; bytesRelocated=($taskRows | Measure-Object -Property bytes -Sum).Sum; freeBytesE=(Get-PSDrive -Name E).Free; productionOrOutModified=$false; currentV222BuildMoved=$false} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskReceipt 'RESULT.json') -Encoding utf8
Write-Output 'Completed both old cache relocations with original paths preserved.'
