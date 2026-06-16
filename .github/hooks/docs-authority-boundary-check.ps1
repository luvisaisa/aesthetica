$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\hook-common.ps1"

$payload = Get-HookPayload
if ($null -eq $payload) {
    exit 0
}

$repoRoot = Get-RepoRoot -ScriptRoot $PSScriptRoot
$filePath = Get-HookPath -Payload $payload
$relativePath = Convert-ToRepoRelativePath -RepoRoot $repoRoot -PathValue $filePath
$content = Get-HookContent -Payload $payload

if ([string]::IsNullOrWhiteSpace($relativePath) -or [string]::IsNullOrWhiteSpace($content)) {
    exit 0
}

if ($relativePath -eq 'dev-doc/main/ARCHITECTURE.md' -and $content -match '(?im)^\*\*Current Lane:\*\*|^##\s+Current Lane') {
    Deny-Hook 'Blocked task-lane content in ARCHITECTURE.md. Active lane tracking belongs in dev-doc/main/TODO.md.'
}

if ($relativePath -eq 'dev-doc/main/TODO.md' -and $content -match '(?i)Revenue Model|Pricing Tiers|Executive Summary') {
    Deny-Hook 'Blocked non-task planning drift in TODO.md. Keep roadmap/commercial content out of the active TODO surface.'
}

exit 0
