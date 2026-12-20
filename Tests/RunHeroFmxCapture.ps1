param(
  [string]$CompilerDirectory = 'C:\Program Files (x86)\Embarcadero\Studio\37.0\bin',
  [string]$OutputFile = (Join-Path $PSScriptRoot 'Output\Screenshots\Demo-Layout\Hero-FMX-Light.png')
)

# Saves a screenshot of the FMX Demo-Layout Hero tab, for checking the FMX hero by eye.
# Run on a desktop session at 100% scaling.

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$out = Join-Path $PSScriptRoot 'Output\HeroFMX'
New-Item -ItemType Directory -Force "$out\dcu", (Split-Path -Parent $OutputFile) | Out-Null
$arguments = @('-Q', '-B', "-E$out", "-NU$out\dcu",
  '-NSSystem;System.Win;Winapi;Data;Vcl;FMX',
  "-U$root\Source\Common;$root\Source\FMX;$root\Demos\Demo-Layout",
  "$PSScriptRoot\CaptureHeroFMX.dpr")
$log = & (Join-Path $CompilerDirectory 'dcc64.exe') @arguments 2>&1
$log | Set-Content -LiteralPath "$out\build.log"
if ($LASTEXITCODE -ne 0) {
  $log | Write-Output
  throw 'Compilation failed'
}
Remove-Item -LiteralPath $OutputFile, "$OutputFile.err" -ErrorAction SilentlyContinue
$process = Start-Process "$out\CaptureHeroFMX.exe" -ArgumentList "`"$OutputFile`"" -PassThru
if (-not $process.WaitForExit(60000)) {
  Stop-Process -Id $process.Id
  throw 'The capture did not finish'
}
if ((Test-Path "$OutputFile.err") -or -not (Test-Path $OutputFile)) {
  throw ('Capture failed: ' + (Get-Content "$OutputFile.err" -ErrorAction SilentlyContinue))
}
Write-Host "Saved $OutputFile"
