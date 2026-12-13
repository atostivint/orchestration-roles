param(
  [string]$Project = (Get-Location).Path,
  [switch]$Off
)
$ErrorActionPreference = 'Stop'
$proj = (Resolve-Path -LiteralPath $Project).Path
$dir = Join-Path $proj '.orchestrator'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$repo = Split-Path -Parent $PSScriptRoot
$state = [ordered]@{
  enabled = (-not $Off)
  bureauEnabled = (-not $Off)
  roleSource = $repo
  board = 'kanzo'
  decisionChannel = 'sidetone'
  project = (Split-Path -Leaf $proj)
  updatedAt = (Get-Date).ToString('o')
}
$json = $state | ConvertTo-Json -Depth 4
Set-Content -LiteralPath (Join-Path $dir 'local.json') -Value $json -Encoding utf8
$ignore = Join-Path $proj '.gitignore'
if (Test-Path -LiteralPath $ignore) {
  $lines = Get-Content -LiteralPath $ignore
  if ($lines -notcontains '.orchestrator/') { Add-Content -LiteralPath $ignore -Value '.orchestrator/' }
} else {
  Set-Content -LiteralPath $ignore -Value '.orchestrator/' -Encoding utf8
}
Write-Host "$(if ($Off) {'DEACTIVATED'} else {'ACTIVATED'}) $proj"
Get-Content -LiteralPath (Join-Path $dir 'local.json')
