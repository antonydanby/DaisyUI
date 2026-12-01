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
  foreach ($framework in @('VCL', 'FMX')) {
    $out = Join-Path $PSScriptRoot "Output\CaptionLayout\$framework-$platform"
    New-Item -ItemType Directory -Force "$out\dcu" | Out-Null
    $arguments = @('-Q', '-B', "-E$out", "-NU$out\dcu",
      '-NSSystem;System.Win;Winapi;Vcl;Vcl.Imaging;FMX',
      "-U$root\Source\Common;$root\Source\$framework",
      "$PSScriptRoot\CaptionLayoutTest.dpr")
    if ($framework -eq 'FMX') { $arguments += '-DCAPTION_FMX' }
    $log = & (Join-Path $CompilerDirectory $compiler) @arguments 2>&1
    $log | Set-Content -LiteralPath "$out\build.log"
    if ($LASTEXITCODE -ne 0) {
      $log | Write-Output
      throw "Compilation failed: $framework $platform"
    }
    & "$out\CaptionLayoutTest.exe"
    if ($LASTEXITCODE -ne 0) { throw "Checks failed: $framework $platform" }
    Write-Output "PASS $framework $platform"
  }
}
