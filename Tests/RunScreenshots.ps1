param(
  [string]$CompilerDirectory = 'C:\Program Files (x86)\Embarcadero\Studio\37.0\bin',
  [string]$OutputDirectory = (Join-Path (Split-Path -Parent $PSScriptRoot) 'Screenshots'),
  [string[]]$Demos = @('Demo-Actions', 'Demo-Display', 'Demo-Feedback', 'Demo-Input', 'Demo-Layout',
    'Demo-Navigation', 'FeatureDemo-Dashboard', 'FeatureDemo-Login', 'FeatureDemo-Application',
    'FeatureDemo-Schedule'),
  [string]$BackgroundDemo = 'Demo-Display',
  [switch]$SkipBackground
)

# Retakes the VCL gallery in Screenshots.md by running each demo form and
# capturing its window. Run on a desktop session at 100% scaling.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
New-Item -ItemType Directory -Force $OutputDirectory | Out-Null

function Invoke-Capture([string]$Demo, [string[]]$CaptureArgs) {
  $out = Join-Path $PSScriptRoot "Output\Screenshots\$Demo"
  New-Item -ItemType Directory -Force "$out\dcu" | Out-Null
  $arguments = @('-Q', '-B', "-E$out", "-NU$out\dcu",
    '-NSSystem;System.Win;Winapi;Data;Vcl;Vcl.Imaging',
    "-U$root\Source\Common;$root\Source\VCL;$root\Demos\$Demo",
    "$PSScriptRoot\CaptureScreenshots.dpr")
  if ($Demo -like 'FeatureDemo-*') { $arguments += '-DUSECASE' }
  Push-Location $PSScriptRoot
  try {
    $log = & (Join-Path $CompilerDirectory 'dcc64.exe') @arguments 2>&1
    if ($LASTEXITCODE -ne 0) { $log | Write-Output; throw "Compilation failed: $Demo" }
  } finally { Pop-Location }
  & "$out\CaptureScreenshots.exe" @CaptureArgs
  if ($LASTEXITCODE -ne 0) { throw "Capture failed: $Demo" }
}

function New-CaptureMap([string]$Demo) {
  # Screenshots.md alt text is "Category: Component, Page, VCL, Variant"; page
  # levels such as "Plain / Overview" nest.
  $map = Join-Path $PSScriptRoot "Output\Screenshots\$Demo\map.txt"
  $lines = foreach ($m in [regex]::Matches((Get-Content (Join-Path $root 'Screenshots.md') -Raw),
      '!\[[^:\]]+: ([^\]]+), VCL, (Light|Dark|RTL)\]\(Screenshots/(' + [regex]::Escape($Demo) + '-VCL-[^)]+)\.png\)')) {
    $path = ($m.Groups[1].Value -split ', ' | ForEach-Object { $_ -split ' / ' } | ForEach-Object { $_.Trim() }) -join '>'
    '{0}|{1}|{2}' -f $m.Groups[3].Value, $path, $m.Groups[2].Value
  }
  Set-Content -LiteralPath $map -Value $lines
  return $map
}

foreach ($demo in $Demos) {
  New-Item -ItemType Directory -Force (Join-Path $PSScriptRoot "Output\Screenshots\$demo") | Out-Null
  Invoke-Capture $demo @($OutputDirectory, '-map', (New-CaptureMap $demo))
}
if (-not $SkipBackground) {
  Invoke-Capture $BackgroundDemo @($OutputDirectory, '-background', $BackgroundDemo)
}
