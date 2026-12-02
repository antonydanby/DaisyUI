param(
  [string]$CompilerDirectory = 'C:\Program Files (x86)\Embarcadero\Studio\37.0\bin',
  [ValidateSet('Win32', 'Win64')]
  [string[]]$Platforms = @('Win32', 'Win64')
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$tests = @('NavigationDemoTest', 'NavigationDemoTestFMX')
foreach ($platform in $Platforms) {
  $compiler = 'dcc32.exe'
  if ($platform -eq 'Win64') { $compiler = 'dcc64.exe' }
  foreach ($test in $tests) {
    $out = Join-Path $PSScriptRoot "Output\Appearance\$test-$platform"
    New-Item -ItemType Directory -Force "$out\dcu" | Out-Null
    $framework = 'VCL'
    $source = $test
    $defines = @()
    if ($test -eq 'NavigationDemoTestFMX') {
      $framework = 'FMX'
      $source = 'NavigationDemoTest'
      $defines = @('-DNAVIGATION_FMX')
    }
    $arguments = @('-Q', '-B', "-E$out", "-NU$out\dcu",
      '-NSSystem;System.Win;Winapi;Data;Vcl;Vcl.Imaging;FMX',
      "-U$root\Source\Common;$root\Source\$framework",
      "$PSScriptRoot\$source.dpr") + $defines
    Push-Location $PSScriptRoot
    try {
      $log = & (Join-Path $CompilerDirectory $compiler) @arguments 2>&1
      $compileExit = $LASTEXITCODE
    } finally {
      Pop-Location
    }
    $log | Set-Content -LiteralPath "$out\build.log"
    if ($compileExit -ne 0) {
      $log | Write-Output
      throw "Compilation failed: $test $platform"
    }
    & "$out\$source.exe"
    if ($LASTEXITCODE -ne 0) { throw "Checks failed: $test $platform" }
    Write-Output "PASS $test $platform"
  }
}
