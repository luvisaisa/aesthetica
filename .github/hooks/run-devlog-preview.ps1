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

$previewEligible = @(
    '.github/',
    '.agents/',
    '.codex/',
    'dev-doc/main/',
    'src/',
    'scripts/'
)

$shouldPreview = $false
foreach ($prefix in $previewEligible) {
    if ($relativePath.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) {
        $shouldPreview = $true
        break
    }
}

if (-not $shouldPreview) {
    exit 0
}

$generator = Join-Path $repoRoot 'scripts/tools/generators/devlog_generate.py'
if (-not (Test-Path -LiteralPath $generator -PathType Leaf)) {
    exit 0
}

$previewDir = Join-Path $repoRoot '.codex/hooks'
New-Item -ItemType Directory -Path $previewDir -Force | Out-Null
$previewPath = Join-Path $previewDir 'devlog-preview.txt'

$output = & python $generator --since HEAD~1 --dry-run 2>&1
$output | Set-Content -LiteralPath $previewPath
exit 0
