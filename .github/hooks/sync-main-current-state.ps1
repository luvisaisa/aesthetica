$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\hook-common.ps1"

$payload = Get-HookPayload
if ($null -eq $payload) { exit 0 }

$repoRoot = Get-RepoRoot -ScriptRoot $PSScriptRoot
$relativePath = Convert-ToRepoRelativePath -RepoRoot $repoRoot -PathValue (Get-HookPath -Payload $payload)
if ([string]::IsNullOrWhiteSpace($relativePath)) { exit 0 }

if ($relativePath -match '^(src/|scripts/|\.github/|\.codex/|dev-doc/plans/active/qa-audit/)') {
    Add-DocSyncEvent -RepoRoot $repoRoot -Document 'CURRENT-STATE' -Reason 'runtime-or-policy-state-review' -TouchedPath $relativePath
}

exit 0
