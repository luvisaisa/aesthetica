$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$targetScript = Join-Path $repoRoot '.codex/hooks/log-session.ps1'

if (-not (Test-Path -LiteralPath $targetScript -PathType Leaf)) {
    Write-Error 'Runtime log-session hook is missing from .codex/hooks.'
    exit 2
}

& $targetScript @args
exit $LASTEXITCODE
