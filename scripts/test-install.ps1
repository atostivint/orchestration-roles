param()
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$need = @('README.md','CONTRACT.md','roles\bureau.md','roles\orchestrateur.md','adapters\opencode\SKILL.md','adapters\agents\SKILL.md','adapters\hermes\SKILL.md','scripts\install.ps1','scripts\activate-project.ps1')
$bad = @()
foreach ($n in $need) { if (-not (Test-Path -LiteralPath (Join-Path $repo $n))) { $bad += $n } }
foreach ($h in @('OpenCode','Agents','Hermes')) {
  $src = Join-Path $repo "adapters\$($h.ToLowerInvariant())\SKILL.md"
  if ($h -eq 'Agents') { $src = Join-Path $repo 'adapters\agents\SKILL.md' }
  if (-not (Test-Path -LiteralPath $src)) { $bad += "adapter:$h" }
}
if ($bad.Count) { Write-Host "FAIL missing: $($bad -join ', ')"; exit 1 }
Write-Host "OK: all contract files and adapters present"
