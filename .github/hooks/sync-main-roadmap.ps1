$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\hook-common.ps1"

$payload = Get-HookPayload
if ($null -eq $payload) { exit 0 }

$repoRoot = Get-RepoRoot -ScriptRoot $PSScriptRoot
$relativePath = Convert-ToRepoRelativePath -RepoRoot $repoRoot -PathValue (Get-HookPath -Payload $payload)
if ([string]::IsNullOrWhiteSpace($relativePath)) { exit 0 }

if ($relativePath -match '^(\.github/skills/|\.github/agents/|\.github/hooks/|dev-doc/plans/)') {
    Add-DocSyncEvent -RepoRoot $repoRoot -Document 'ROADMAP' -Reason 'workflow-capability-or-sequencing-review' -TouchedPath $relativePath
}

exit 0
