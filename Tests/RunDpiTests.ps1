param(
  [string]$CompilerDirectory = 'C:\Program Files (x86)\Embarcadero\Studio\37.0\bin',
  [ValidateSet('Win32', 'Win64')]
  [string[]]$Platforms = @('Win32', 'Win64')
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
foreach ($platform in $Platforms) {
  $compiler = 'dcc32.exe'
  if ($platform -eq 'Win64') { $compiler = 'dcc64.exe' }
  $out = Join-Path $PSScriptRoot "Output\Dpi\$platform"
  New-Item -ItemType Directory -Force "$out\dcu" | Out-Null
  $arguments = @('-Q', '-B', "-E$out", "-NU$out\dcu",
    '-NSSystem;System.Win;Winapi;Data;Vcl;Vcl.Imaging',
    "-U$root\Source\Common;$root\Source\VCL",
    "$PSScriptRoot\DpiTest.dpr")
  $log = & (Join-Path $CompilerDirectory $compiler) @arguments 2>&1
  $log | Set-Content -LiteralPath "$out\build.log"
  if ($LASTEXITCODE -ne 0) {
    $log | Write-Output
    throw "Compilation failed: $platform"
  }
  & "$out\DpiTest.exe" $root
  if ($LASTEXITCODE -ne 0) { throw "Checks failed: $platform" }
  Write-Output "PASS $platform"
}
