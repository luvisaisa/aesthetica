$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\hook-common.ps1"

$payload = Get-HookPayload
if ($null -eq $payload) { exit 0 }

$repoRoot = Get-RepoRoot -ScriptRoot $PSScriptRoot
$relativePath = Convert-ToRepoRelativePath -RepoRoot $repoRoot -PathValue (Get-HookPath -Payload $payload)
if ([string]::IsNullOrWhiteSpace($relativePath)) { exit 0 }

if ($relativePath -match '^(src/|scripts/|\.github/|\.codex/|\.agents/)') {
    Add-DocSyncEvent -RepoRoot $repoRoot -Document 'CHANGELOG' -Reason 'release-facing-summary-review' -TouchedPath $relativePath
}

exit 0
