$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\hook-common.ps1"

$payload = Get-HookPayload
if ($null -eq $payload) {
    exit 0
}

$repoRoot = Get-RepoRoot -ScriptRoot $PSScriptRoot
$relativePath = Convert-ToRepoRelativePath -RepoRoot $repoRoot -PathValue (Get-HookPath -Payload $payload)
if ([string]::IsNullOrWhiteSpace($relativePath)) {
    exit 0
}

$relevantPaths = @(
    '.github/',
    '.agents/',
    '.codex/',
    'dev-doc/main/',
    'dev-doc/plans/active/qa-audit/',
    'scripts/tools/generators/'
)

$shouldSync = $false
foreach ($prefix in $relevantPaths) {
    if ($relativePath.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) {
        $shouldSync = $true
        break
    }
}

if (-not $shouldSync -or $relativePath -eq 'dev-doc/main/TOC.md') {
    exit 0
}

$generator = Join-Path $repoRoot 'scripts/tools/generators/toc_generate.py'
$outputPath = Join-Path $repoRoot 'dev-doc/main/TOC.md'
if (-not (Test-Path -LiteralPath $generator -PathType Leaf)) {
    exit 0
}

& python $generator --output $outputPath 2>$null | Out-Null
exit 0
