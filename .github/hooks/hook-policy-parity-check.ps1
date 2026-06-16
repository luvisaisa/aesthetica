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

if ([string]::IsNullOrWhiteSpace($relativePath)) {
    exit 0
}

$requiredCommands = @(
    '.github/hooks/block-dangerous.ps1',
    '.github/hooks/block-uncleared-retirements.ps1',
    '.github/hooks/block-secrets.ps1',
    '.github/hooks/block-instruction-drift.ps1',
    '.github/hooks/block-owner-drift.ps1',
    '.github/hooks/flag-requires-inspection.ps1',
    '.github/hooks/block-branch-policy-drift.ps1',
    '.github/hooks/enforce-plan-location.ps1',
    '.github/hooks/instruction-link-check.ps1',
    '.github/hooks/active-lane-guard.ps1',
    '.github/hooks/integrator-gate-reminder.ps1',
    '.github/hooks/docs-authority-boundary-check.ps1',
    '.github/hooks/format-python.ps1',
    '.github/hooks/post-edit-lint.ps1',
    '.github/hooks/run-toc-sync.ps1',
    '.github/hooks/run-devlog-preview.ps1',
    '.github/hooks/sync-main-todo.ps1',
    '.github/hooks/sync-main-devlog.ps1',
    '.github/hooks/sync-main-changelog.ps1',
    '.github/hooks/sync-main-current-state.ps1',
    '.github/hooks/sync-main-roadmap.ps1',
    '.github/hooks/sync-main-architecture.ps1',
    '.github/hooks/sync-main-command-toc.ps1',
    '.github/hooks/sync-main-onboarding.ps1',
    '.github/hooks/log-session.ps1',
    '.github/hooks/session-setup.ps1'
)

if ($relativePath -eq '.codex/hooks.json' -or $relativePath -eq '.github/hooks/hooks.json') {
    foreach ($required in $requiredCommands) {
        if ($content.IndexOf($required, [StringComparison]::OrdinalIgnoreCase) -lt 0) {
            Deny-Hook "Blocked hook manifest drift. Missing required canonical hook entry: $required"
        }
    }
}

exit 0
