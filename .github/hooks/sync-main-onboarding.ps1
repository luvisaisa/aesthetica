$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\hook-common.ps1"

$payload = Get-HookPayload
if ($null -eq $payload) { exit 0 }

$repoRoot = Get-RepoRoot -ScriptRoot $PSScriptRoot
$relativePath = Convert-ToRepoRelativePath -RepoRoot $repoRoot -PathValue (Get-HookPath -Payload $payload)
if ([string]::IsNullOrWhiteSpace($relativePath)) { exit 0 }

if ($relativePath -match '^(AGENTS\.md|\.github/|\.codex/|\.agents/|dev-doc/main/ONBOARDING\.md)') {
    Add-DocSyncEvent -RepoRoot $repoRoot -Document 'ONBOARDING' -Reason 'entry-surface-or-hook-workflow-review' -TouchedPath $relativePath
}

exit 0
