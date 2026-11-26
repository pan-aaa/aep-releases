[CmdletBinding()]
param([switch]$Check,[switch]$GuiSmoke,[switch]$NoPause)
$ErrorActionPreference='Stop'
$workspace=Split-Path -Parent (Split-Path -Parent (Split-Path -Parent $PSScriptRoot))
$target=Join-Path $workspace '发码中心/程序/launch.ps1'
if(-not (Test-Path -LiteralPath $target)){ Write-Host '请先完成发码中心安装。旧入口已停止直接写旧台账。'; if(-not $NoPause){Read-Host '按回车关闭'|Out-Null}; exit 1 }
& $target -Check:$Check -GuiSmoke:$GuiSmoke -NoPause:$NoPause
exit $LASTEXITCODE
