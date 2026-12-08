param(
  [string]$CompilerDirectory = 'C:\Program Files (x86)\Embarcadero\Studio\37.0\bin',
  [ValidateSet('Win32', 'Win64')]
  [string[]]$Platforms = @('Win32', 'Win64'),
  [switch]$BackdropOnly
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$tests = @('Core', 'Actions', 'Display', 'Feedback', 'Input', 'Layout', 'Navigation')
if ($BackdropOnly) { $tests = @('Layout') }
foreach ($platform in $Platforms) {
  $compiler = 'dcc32.exe'
  if ($platform -eq 'Win64') { $compiler = 'dcc64.exe' }
  foreach ($framework in @('VCL', 'FMX')) {
    foreach ($test in $tests) {
      $out = Join-Path $PSScriptRoot "Output\Containers\$framework-$platform-$test"
      New-Item -ItemType Directory -Force "$out\dcu" | Out-Null
      $source = 'ContainerTest'
      if ($test -ne 'Core') { $source = 'ContainerDemoTest' }
      $defines = @()
      if ($BackdropOnly) { $defines += 'CONTAINERS_BACKDROP' }
      if ($framework -eq 'FMX') { $defines += 'CONTAINERS_FMX' }
      if ($test -eq 'Display') { $defines += 'CONTAINERS_DISPLAY' }
      if ($test -eq 'Feedback') { $defines += 'CONTAINERS_FEEDBACK' }
      if ($test -notin @('Core', 'Layout', 'Display')) { $defines += 'CONTAINERS_PAGES' }
      $arguments = @('-Q', '-B', "-E$out", "-NU$out\dcu",
        '-NSSystem;System.Win;Winapi;Data;Vcl;Vcl.Imaging;FMX',
        "-U$root\Source\Common;$root\Source\$framework;$root\Demos\Demo-$test",
        "$PSScriptRoot\$source.dpr")
      if ($defines.Count -gt 0) { $arguments += '-D' + ($defines -join ';') }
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
        throw "Compilation failed: $framework $platform $test"
      }
      & "$out\$source.exe"
      if ($LASTEXITCODE -ne 0) { throw "Checks failed: $framework $platform $test" }
      Write-Output "PASS $framework $platform $test"
    }
  }
}
