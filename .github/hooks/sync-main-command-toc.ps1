$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\hook-common.ps1"

$payload = Get-HookPayload
if ($null -eq $payload) { exit 0 }

$repoRoot = Get-RepoRoot -ScriptRoot $PSScriptRoot
$relativePath = Convert-ToRepoRelativePath -RepoRoot $repoRoot -PathValue (Get-HookPath -Payload $payload)
if ([string]::IsNullOrWhiteSpace($relativePath)) { exit 0 }

if ($relativePath -match '^(\.github/skills/|\.github/agents/|\.github/instructions/commands\.instructions\.md|\.github/hooks/|dev-doc/main/COMMAND-TOC\.md)') {
    Add-DocSyncEvent -RepoRoot $repoRoot -Document 'COMMAND-TOC' -Reason 'command-skill-agent-or-hook-surface-review' -TouchedPath $relativePath
}

exit 0
