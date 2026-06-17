$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\hook-common.ps1"

$payload = Get-HookPayload
if ($null -eq $payload) { exit 0 }

$repoRoot = Get-RepoRoot -ScriptRoot $PSScriptRoot
$relativePath = Convert-ToRepoRelativePath -RepoRoot $repoRoot -PathValue (Get-HookPath -Payload $payload)
if ([string]::IsNullOrWhiteSpace($relativePath)) { exit 0 }

$relevant = @(
    '.github/',
    '.codex/',
    '.agents/',
    'dev-doc/plans/',
    'scripts/automation/git/',
    'src/cw/pm/',
    'src/cw/sync/',
    'dev-doc/main/TODO.md'
)

foreach ($prefix in $relevant) {
    if ($relativePath.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) {
        Add-DocSyncEvent -RepoRoot $repoRoot -Document 'TODO' -Reason 'task-state-or-active-lane-review' -TouchedPath $relativePath
        break
    }
}

exit 0
