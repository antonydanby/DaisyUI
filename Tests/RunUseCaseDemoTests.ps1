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
  foreach ($category in @('Dashboard', 'Login', 'Application', 'Schedule')) {
    foreach ($framework in @('VCL', 'FMX')) {
      $out = Join-Path $PSScriptRoot "Output\UseCaseDemos\$category-$framework-$platform"
      New-Item -ItemType Directory -Force "$out\dcu" | Out-Null
      $defines = "DEMO_$($category.ToUpperInvariant())"
      if ($framework -eq 'FMX') { $defines += ';DEMO_FMX' }
      $units = "$root\Source\Common;$root\Source\$framework;$root\Demos\FeatureDemo-$category"
      $arguments = @('-Q', '-B', "-D$defines", "-E$out", "-NU$out\dcu",
        '-NSSystem;System.Win;Winapi;Data;Vcl;Vcl.Imaging;FMX',
        "-U$units", "$PSScriptRoot\UseCaseDemoTest.dpr")
      $log = & (Join-Path $CompilerDirectory $compiler) @arguments 2>&1
      $log | Set-Content -LiteralPath "$out\build.log"
      if ($LASTEXITCODE -ne 0) {
        $log | Write-Output
        throw "Compilation failed: $category $framework $platform"
      }
      & "$out\UseCaseDemoTest.exe"
      if ($LASTEXITCODE -ne 0) { throw "Checks failed: $category $framework $platform" }
      Write-Output "PASS $category $framework $platform"
    }
  }
}
