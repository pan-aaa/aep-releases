param([Parameter(Mandatory=$true)][ValidatePattern('^[a-z0-9-]+$')][string]$BuildId,
      [string]$ResumeSigned,
      [switch]$PrepareOnly,
      [switch]$MusicLayoutOnly,
      [string]$FrozenRecipe,
      [switch]$ProbeOnly)
$ErrorActionPreference='Stop'
$releaseBuildTime=if($ProbeOnly){'__ACTUAL_ENTRY_START_ASIA_SHANGHAI__'}else{[DateTimeOffset]::UtcNow.ToOffset([TimeSpan]::FromHours(8)).ToString('yyyy-MM-dd HH:mm:ss')}
$productRoot=$PSScriptRoot
if($MusicLayoutOnly -and (-not $PrepareOnly -or $ResumeSigned)){throw 'MusicLayoutOnly requires PrepareOnly without ResumeSigned'}
if($ProbeOnly -and !$FrozenRecipe){throw 'ProbeOnly requires FrozenRecipe'}
if($FrozenRecipe -and ($PrepareOnly -or $ResumeSigned)){throw 'Release recipe requires full mode'}
$scratchRoot='E:\muwindown\.work\systemui-build'
if([IO.Path]::GetFullPath($scratchRoot) -match '[^\x00-\x7F]'){throw 'Native tool scratch must have an ASCII absolute path'}
$env:PYTHONUTF8='1'
$env:PYTHONIOENCODING='utf-8'
$env:PYTHONDONTWRITEBYTECODE='1'
$env:JAVA_TOOL_OPTIONS='-Dfile.encoding=UTF-8 -Dsun.stdout.encoding=UTF-8 -Dsun.stderr.encoding=UTF-8'
$env:ANDROID_SDK_ROOT='C:\Users\W\AppData\Local\Android\Sdk'
$tempRoot=Join-Path $scratchRoot 'work\tmp'
if($FrozenRecipe){
    $recipe=Get-Content -LiteralPath $FrozenRecipe -Raw -Encoding utf8 | ConvertFrom-Json
    if($recipe.buildId -cne $BuildId -or $recipe.scratch -cne $scratchRoot){throw 'Frozen identity mismatch'}
    $tempRoot=$recipe.environment.overrides.TEMP
    if(!$ProbeOnly -and !(Test-Path -LiteralPath $recipe.invocation -PathType Leaf)){throw 'Missing launch receipt'}
}else{
    New-Item -ItemType Directory -Force -Path $tempRoot | Out-Null
}
$env:TMP=$tempRoot
$env:TEMP=$tempRoot
$env:TMPDIR=$tempRoot

function Invoke-ReleaseStep([string]$Step,[string]$Program,[string[]]$Arguments){
    $exe=[IO.Path]::GetFullPath((Get-Command -Name $Program -CommandType Application | Select-Object -First 1).Source)
    if($FrozenRecipe){
        $expected=@($recipe.commands.$Step | ForEach-Object {if($_ -ceq '__ACTUAL_ENTRY_START_ASIA_SHANGHAI__'){$releaseBuildTime}else{$_}})
        $nativeArgs=@($exe)+$Arguments
        $echoArgs=@('-I','-B','-c','import json,sys;print(json.dumps(sys.argv[1:]))')+$nativeArgs
        $echo=& $recipe.python @echoArgs
        $probeExit=$LASTEXITCODE
        $actual=$echo | ConvertFrom-Json
        if($probeExit -ne 0 -or $actual.Count -ne $expected.Count){throw "Argument count mismatch $Step"}
        for($index=0;$index -lt $actual.Count;$index++){
            if($actual[$index] -cne $expected[$index]){throw "Argument mismatch $Step at $index"}
        }
        $receipt=[ordered]@{step=$Step;argv=$actual;probeExit=$probeExit;nativeExit=$null}
        if($ProbeOnly){$receipt | ConvertTo-Json -Depth 4 -Compress; return}
    }
    & $exe @Arguments
    $code=$LASTEXITCODE
    if($FrozenRecipe){
        $receipt.nativeExit=$code
        $path=Join-Path $recipe.evidence ($Step+'.json')
        $stream=[IO.File]::Open($path,[IO.FileMode]::CreateNew)
        try { $stream.Write([Text.Encoding]::UTF8.GetBytes(($receipt | ConvertTo-Json -Depth 4))) } finally { $stream.Dispose() }
    }
    if($code -ne 0){throw "$Step exit $code. Retain evidence and stop."}
}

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
    $prepare=Join-Path $productRoot '工具\prepare.py'
    $classes=Join-Path $scratchRoot 'work\classes'
    $toolsRoot=Join-Path (Split-Path -Parent $productRoot) 'HozonMultiWindow-app-enhance'
    $jar=Join-Path $toolsRoot '.tools\apktool\apktool-2.12.1.jar'
    $signed=Join-Path $scratchRoot ('out\'+$BuildId+'.apk')
    $builderArgs=@(
        [IO.Path]::GetFullPath('C:\Users\W\.agents\skills\app-enhance\scripts\build_aep.py')
        '--decoded', (Join-Path $scratchRoot 'decoded'), '--original-apk', (Join-Path $scratchRoot 'original.apk')
        '--metadata', (Join-Path $scratchRoot 'metadata.json'), '--build-id', $BuildId, '--build-time', $releaseBuildTime
        '--target', 'systemui-ep32-v121', '--activation-mode', 'none'
        '--runtime-entry', 'Lc/f/a/c/a;->attachBaseContext(Landroid/content/Context;)V'
        '--apktool-jar', $jar, '--aapt', (Join-Path $env:ANDROID_SDK_ROOT 'build-tools\36.1.0\aapt2.exe')
        '--abi', 'arm64-v8a', '--smali-dir', 'smali_classes3', '--work-dir', (Join-Path $scratchRoot 'work')
        '--output-dir', (Join-Path $scratchRoot 'out'), '--author-key', (Join-Path $toolsRoot '.local\aep\author-private.pem')
        '--author-profile', (Join-Path $toolsRoot '.local\aep\author-profile.json')
    )
    if($FrozenRecipe -and !$ProbeOnly){
        $leaf=$recipe.prefix+[DateTime]::ParseExact($releaseBuildTime,'yyyy-MM-dd HH:mm:ss',$null).ToString('yyyy-MMdd-HHmm')+'.aep'
        foreach($directory in @($recipe.output,$recipe.destination)){
            if(Test-Path -LiteralPath (Join-Path $directory $leaf)){throw 'Release minute collision'}
        }
        if(!(Test-Path -LiteralPath (Join-Path $scratchRoot '.local\app-enhance-signing.keystore') -PathType Leaf)){throw 'Existing signing identity required'}
    }
    Invoke-ReleaseStep 'prepare' 'python.exe' @($prepare,'--build-id',$BuildId)
    Invoke-ReleaseStep 'builder' 'python.exe' $builderArgs
    Invoke-ReleaseStep 'layout' 'java.exe' @('-cp',($classes+';'+$jar),'VerifyLayout',(Join-Path $scratchRoot 'work\layout-check.dex'),$signed,'--compare-final')
    Invoke-ReleaseStep 'resources' 'python.exe' @($prepare,'--build-id',$BuildId,'--verify-final-resources',$signed)
    Invoke-ReleaseStep 'collect' 'python.exe' @((Join-Path $productRoot '工具\finish_signed.py'),'--collect-complete',(Join-Path $scratchRoot ('out\'+$BuildId+'.json')))
} finally { Pop-Location }
