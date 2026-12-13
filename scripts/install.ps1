param(
  [ValidateSet('All','OpenCode','Agents','Hermes')][string]$Harness = 'All',
  [switch]$DryRun
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$user = $env:USERPROFILE
$targets = @(
  @{ name='OpenCode'; src="$repo\adapters\opencode\SKILL.md"; dst="$user\.config\opencode\skills\orchestration-roles\SKILL.md" },
  @{ name='Agents';   src="$repo\adapters\agents\SKILL.md";   dst="$user\.agents\skills\orchestration-roles\SKILL.md" },
  @{ name='Hermes';   src="$repo\adapters\hermes\SKILL.md";   dst="$user\.hermes\skills\orchestration-roles\SKILL.md" }
)
foreach ($t in $targets) {
  if ($Harness -ne 'All' -and $t.name -ne $Harness) { continue }
  if (-not (Test-Path -LiteralPath $t.src)) { Write-Host "MISSING SOURCE $($t.src)"; continue }
  $srcHash = (Get-FileHash -LiteralPath $t.src -Algorithm SHA256).Hash
  if (Test-Path -LiteralPath $t.dst) {
    $dstHash = (Get-FileHash -LiteralPath $t.dst -Algorithm SHA256).Hash
    if ($srcHash -eq $dstHash) { Write-Host "$($t.name): already installed"; continue }
    if (-not $DryRun) {
      $bak = "$($t.dst).bak-$(Get-Date -Format yyyyMMdd-HHmmss)"
      Copy-Item -LiteralPath $t.dst -Destination $bak -Force
      Write-Host "$($t.name): backed up to $bak"
    }
  }
  if ($DryRun) { Write-Host "$($t.name): WOULD INSTALL $($t.dst)"; continue }
  New-Item -ItemType Directory -Force -Path (Split-Path -Parent $t.dst) | Out-Null
  Copy-Item -LiteralPath $t.src -Destination $t.dst -Force
  Write-Host "$($t.name): installed $($t.dst)"
}
