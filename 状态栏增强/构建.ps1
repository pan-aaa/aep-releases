param([Parameter(Mandatory=$true)][ValidatePattern('^[a-z0-9-]+$')][string]$BuildId,
      [string]$ResumeSigned,
      [switch]$PrepareOnly,
      [switch]$MusicLayoutOnly)
$ErrorActionPreference='Stop'
$releaseBuildTime=[DateTimeOffset]::UtcNow.ToOffset([TimeSpan]::FromHours(8)).ToString('yyyy-MM-dd HH:mm:ss')
$productRoot=$PSScriptRoot
if($MusicLayoutOnly -and (-not $PrepareOnly -or $ResumeSigned)){throw 'MusicLayoutOnly requires PrepareOnly without ResumeSigned'}
$scratchRoot='E:\muwindown\.work\systemui-build'
if([IO.Path]::GetFullPath($scratchRoot) -match '[^\x00-\x7F]'){throw 'Native tool scratch must have an ASCII absolute path'}
$env:PYTHONUTF8='1'
$env:PYTHONIOENCODING='utf-8'
$env:PYTHONDONTWRITEBYTECODE='1'
$env:JAVA_TOOL_OPTIONS='-Dfile.encoding=UTF-8 -Dsun.stdout.encoding=UTF-8 -Dsun.stderr.encoding=UTF-8'
$env:ANDROID_SDK_ROOT='C:\Users\W\AppData\Local\Android\Sdk'
New-Item -ItemType Directory -Force -Path $scratchRoot | Out-Null
$tempRoot=Join-Path $scratchRoot 'work\tmp'
New-Item -ItemType Directory -Force -Path $tempRoot | Out-Null
$env:TMP=$tempRoot
$env:TEMP=$tempRoot
Push-Location $scratchRoot
try {
    if($PrepareOnly){
        if($ResumeSigned){throw 'PrepareOnly cannot resume or publish a signed APK'}
        $prepareArgs=@('--reuse-decoded','--build-id',$BuildId)
        if($MusicLayoutOnly){$prepareArgs+='--music-layout-only'}
        & python (Join-Path $productRoot '工具\prepare.py') @prepareArgs
        if($LASTEXITCODE -ne 0){throw 'Source generation/static assembly failed; inspect scratch'}
        return
    }
    if($ResumeSigned){
        if([IO.Path]::GetFullPath($ResumeSigned) -match '[^\x00-\x7F]'){throw 'ResumeSigned must point to the signed APK in ASCII scratch'}
        if([IO.Path]::GetFileNameWithoutExtension($ResumeSigned) -ne $BuildId){throw 'Resume identity mismatch'}
        & python (Join-Path $productRoot '工具\finish_signed.py') $ResumeSigned
        if($LASTEXITCODE -ne 0){throw 'Official split workflow failed; inspect retained logs'}
        return
    }
    & python (Join-Path $productRoot '工具\prepare.py') --build-id $BuildId
    if($LASTEXITCODE -ne 0){throw 'Prepare failed; retain scratch for diagnosis'}
    # The official packager consumes the existing author signing reference internally.
    # This entry never displays private material, issues licences or updates a ledger.
    & python 'C:\Users\W\.agents\skills\app-enhance\scripts\build_aep.py' `
        --decoded (Join-Path $scratchRoot 'decoded') `
        --original-apk (Join-Path $scratchRoot 'original.apk') `
        --metadata (Join-Path $scratchRoot 'metadata.json') `
        --build-id $BuildId --build-time $releaseBuildTime --target systemui-ep32-v121 --activation-mode none `
        --runtime-entry 'Lc/f/a/c/a;->attachBaseContext(Landroid/content/Context;)V' `
        --apktool-jar 'E:\muwindown\HozonMultiWindow-app-enhance\.tools\apktool\apktool-2.12.1.jar' `
        --aapt 'C:\Users\W\AppData\Local\Android\Sdk\build-tools\36.1.0\aapt2.exe' `
        --abi arm64-v8a --smali-dir smali_classes3 --work-dir (Join-Path $scratchRoot 'work') `
        --output-dir (Join-Path $scratchRoot 'out') `
        --author-key 'E:\muwindown\HozonMultiWindow-app-enhance\.local\aep\author-private.pem' `
        --author-profile 'E:\muwindown\HozonMultiWindow-app-enhance\.local\aep\author-profile.json'
    if($LASTEXITCODE -ne 0){throw 'Build/check failed; no vehicle operation was attempted'}
    $classes=Join-Path $scratchRoot 'work\classes'
    $jar='E:\muwindown\HozonMultiWindow-app-enhance\.tools\apktool\apktool-2.12.1.jar'
    $signed=Join-Path $scratchRoot ('out\'+$BuildId+'.apk')
    & java -cp ($classes+';'+$jar) VerifyLayout (Join-Path $scratchRoot 'work\layout-check.dex') $signed --compare-final
    if($LASTEXITCODE -ne 0){throw 'Same signed APK layout comparison failed; retain checked candidate'}
    & python (Join-Path $productRoot '工具\prepare.py') --build-id $BuildId --verify-final-resources $signed
    if($LASTEXITCODE -ne 0){throw 'Same signed APK owned resource comparison failed; retain checked candidate'}
    & python (Join-Path $productRoot '工具\finish_signed.py') --collect-complete (Join-Path $scratchRoot ('out\'+$BuildId+'.json'))
    if($LASTEXITCODE -ne 0){throw 'Checked candidate collection failed; do not rebuild'}
} finally { Pop-Location }
