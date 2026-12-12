$ErrorActionPreference='Stop'
$taskRoot=[IO.Path]::GetFullPath($PSScriptRoot)
$generationRoot=[IO.Path]::GetFullPath((Join-Path $taskRoot 'generation'))
if ($taskRoot -ne 'E:\muwindown\HozonMultiWindow-app-enhance\patches\media-follow-diagnostics-20261121') { throw 'Unexpected task root' }
$oldGenerators=@('f-zkuccv7a','f-98f3kdli','f-fpbdswct','f-0ha5ijc9')
$oldValidators=@('validation-r2-elevated2','validation-r3-final','validation-r3a-final')
$targets=@()
foreach ($name in $oldGenerators) {
    foreach ($child in @('cache','classes','driver','empty-sourcepath','home','java-home','src','stub-classes','stub-src','tmp')) {
        $targets+=Join-Path (Join-Path $generationRoot $name) $child
    }
}
foreach ($name in $oldValidators) {
    foreach ($child in @('driver','smali','tmp','home')) { $targets+=Join-Path (Join-Path $generationRoot $name) $child }
}
$records=@()
foreach ($target in $targets) {
    $absolute=[IO.Path]::GetFullPath($target)
    if (-not $absolute.StartsWith($generationRoot+[IO.Path]::DirectorySeparatorChar,[StringComparison]::OrdinalIgnoreCase)) { throw 'Outside own generation root' }
    if (-not (Test-Path -LiteralPath $absolute)) { continue }
    $item=Get-Item -LiteralPath $absolute -Force
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Reparse target refused' }
    $all=@(Get-ChildItem -LiteralPath $absolute -Recurse -Force)
    if (@($all | Where-Object { $_.Attributes -band [IO.FileAttributes]::ReparsePoint }).Count) { throw 'Reparse descendant refused' }
    $files=@($all | Where-Object { -not $_.PSIsContainer })
    $records+=@{path=$absolute;files=@($files | ForEach-Object { @{path=$_.FullName;bytes=$_.Length;sha256=(Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant()} })}
}
@{scope='Superseded reproducible intermediates only. Reports/logs/generated-smali/DEX/readback retained; final r3a generation and validation untouched.';targets=$records} | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath (Join-Path $taskRoot 'CLEANUP-MANIFEST.json') -Encoding utf8
foreach ($record in $records) { Remove-Item -LiteralPath $record.path -Recurse -Force }
Write-Output ('Cleaned old intermediate directories: '+$records.Count)
