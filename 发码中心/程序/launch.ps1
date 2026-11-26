[CmdletBinding()]
param([switch]$Check, [switch]$GuiSmoke, [switch]$NoPause, [switch]$Windowless)
$ErrorActionPreference = 'Stop'
$toolDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$centerDir = Split-Path -Parent $toolDir
$root = $null
$logDir = $toolDir
$logFile = Join-Path $logDir 'launcher.log'
function Write-Diagnostic([string]$Event, [string]$Detail = '') {
    try {
        [IO.Directory]::CreateDirectory($logDir) | Out-Null
        if ((Test-Path -LiteralPath $logFile) -and (Get-Item -LiteralPath $logFile).Length -gt 262144) {
            [IO.File]::Copy($logFile, "$logFile.previous", $true)
            [IO.File]::WriteAllText($logFile, '')
        }
        $line = [ordered]@{ at = (Get-Date).ToString('o'); event = $Event; detail = $Detail }
        [IO.File]::AppendAllText($logFile, (($line | ConvertTo-Json -Compress) + [Environment]::NewLine), [Text.UTF8Encoding]::new($false))
    } catch { Write-Host '诊断日志无法写入，请检查脚本目录的权限或磁盘空间。' }
}
function Invoke-Probe([string]$Executable, [string]$Code, [string]$Prefix = '') {
    $process = [Diagnostics.Process]::new()
    $process.StartInfo.FileName = $Executable
    $process.StartInfo.Arguments = $Prefix + '-c "' + $Code + '"'
    $process.StartInfo.UseShellExecute = $false
    $process.StartInfo.CreateNoWindow = $true
    $process.StartInfo.RedirectStandardOutput = $true
    $process.StartInfo.RedirectStandardError = $true
    try {
        $process.Start() | Out-Null
        $stdoutTask = $process.StandardOutput.ReadToEndAsync()
        $stderrTask = $process.StandardError.ReadToEndAsync()
        if (-not $process.WaitForExit(10000)) {
            $process.Kill(); $process.WaitForExit()
            return [pscustomobject]@{ Code = -1; Output = '' }
        }
        $stdout = $stdoutTask.GetAwaiter().GetResult()
        $stderrTask.GetAwaiter().GetResult() | Out-Null
        return [pscustomobject]@{ Code = $process.ExitCode; Output = $stdout.Trim() }
    } catch { return [pscustomobject]@{ Code = -2; Output = '' } }
    finally { $process.Dispose() }
}
Write-Diagnostic 'launcher-start'
try {
    $settings = Get-Content -Raw -LiteralPath (Join-Path $centerDir '设置.json') | ConvertFrom-Json
    if ($settings.schemaVersion -ne 1) { throw [InvalidOperationException]::new('Unsupported center settings') }
    $root = [IO.Path]::GetFullPath((Join-Path $centerDir $settings.maintenanceRoot))
    $paths = @()
    try { $paths += (Get-Content -Raw -LiteralPath "$root/metadata/local-tools.json" | ConvertFrom-Json).python }
    catch { Write-Diagnostic 'configured-python-unavailable' }
    $py = Get-Command py.exe -ErrorAction SilentlyContinue
    if ($py) {
        $found = Invoke-Probe $py.Source 'import sys; print(sys.executable)' '-3 '
        if ($found.Code -eq 0) { $paths += $found.Output }
    }
    $python = Get-Command python.exe -ErrorAction SilentlyContinue
    if ($python) { $paths += $python.Source }
    $valid = @(); $chosen = $null; $terminal = $false
    foreach ($candidate in ($paths | Select-Object -Unique)) {
        if (-not $candidate -or -not (Test-Path -LiteralPath $candidate -PathType Leaf)) { continue }
        $version = Invoke-Probe $candidate 'import sys; sys.exit(0 if sys.version_info >= (3,11) else 1)'
        if ($version.Code -ne 0) { Write-Diagnostic 'python-version-rejected' ([string]$version.Code); continue }
        $valid += $candidate
        $tk = Invoke-Probe $candidate 'import tkinter'
        if ($tk.Code -eq 0) { $chosen = $candidate; break }
        Write-Diagnostic 'tk-unavailable-trying-next-python' ([string]$tk.Code)
    }
    if (-not $chosen -and $valid.Count -gt 0) { $chosen = $valid[0]; $terminal = $true }
    if (-not $chosen) { throw [InvalidOperationException]::new('No usable Python') }
    if ($Windowless -and ($terminal -or $Check)) { throw [InvalidOperationException]::new('Windowless GUI requires Tk; use CMD diagnostics') }
    Write-Diagnostic 'python-selected' $chosen
    Write-Host "Python: $chosen"
    Write-Host "日志目录：$logDir"
    $mode = ''
    if ($Check) { $mode = ' --check' }
    elseif ($GuiSmoke) { $mode = ' --gui-smoke' }
    elseif ($terminal) { $mode = ' --terminal'; Write-Host '使用终端交互。' }
    if ($Windowless) {
        $mode += ' --windowless'
        $pythonw = Join-Path (Split-Path -Parent $chosen) 'pythonw.exe'
        if (Test-Path -LiteralPath $pythonw -PathType Leaf) { $chosen = $pythonw }
    }
    $process = [Diagnostics.Process]::new()
    try {
        $process.StartInfo.FileName = $chosen
        $process.StartInfo.Arguments = '-B "' + (Join-Path $toolDir 'app.py') + '"' + $mode
        $process.StartInfo.UseShellExecute = $false
        $process.StartInfo.CreateNoWindow = [bool]$Windowless
        $process.StartInfo.EnvironmentVariables['PYTHONIOENCODING'] = 'utf-8'
        # Keep terminal output on screen; never copy VIN/code output into a log.
        $process.Start() | Out-Null; $process.WaitForExit(); $code = $process.ExitCode
    } finally { $process.Dispose() }
    Write-Diagnostic 'application-exit' ([string]$code)
    if ($code -ne 0) {
        Write-Host '工具未成功完成。请查看上面的提示和日志目录；关闭台账或修复依赖后重试。'
        if (-not $NoPause -and -not $Windowless) { Read-Host '按回车关闭' | Out-Null }
    }
    exit $code
} catch {
    Write-Diagnostic 'launcher-failed' ($_.Exception.GetType().Name + ':' + $_.Exception.HResult)
    Write-Host '启动失败。请检查本机 Python 3.11+ 与工程路径；工具不会联网安装。'
    Write-Host "诊断日志：$logFile"
    if (-not $NoPause -and -not $Windowless) { Read-Host '按回车关闭' | Out-Null }
    exit 1
}
