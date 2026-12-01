param(
  [string]$Compiler = 'C:\Program Files (x86)\Embarcadero\Studio\37.0\bin\dcc32.exe',
  [ValidateSet('ImeTest', 'DrawerTest', 'AnimatedSVGTest', 'TableColumnTest', 'NavigationDemoTest')]
  [string]$Test = 'ImeTest'
)

$root = Split-Path -Parent $PSScriptRoot
$out = Join-Path $PSScriptRoot 'Output'
New-Item -ItemType Directory -Force "$out\dcu" | Out-Null

$units = "$root\Source\Common;$root\Source\VCL"
$args = @('-Q', '-B', "-E$out", "-NU$out\dcu",
  '-NSWinapi;System.Win;System;Vcl;Vcl.Imaging;Data',
  "-U$units", "-I$units", "$PSScriptRoot\$Test.dpr")

Push-Location $PSScriptRoot
try {
  & $Compiler @args
} finally {
  Pop-Location
}
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& "$out\$Test.exe"
exit $LASTEXITCODE
