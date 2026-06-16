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

$looksLikePlan = (
    $relativePath -match '(?i)(^|/)(plan|plans)/|plan[^/]*\.md$' -or
    $content -match '(?im)^(title:\s*".*plan|#\s+.*plan\b|workflow:\s*pydev-workflow|source_plan:)'
)

if ($looksLikePlan -and $relativePath -match '(?i)\.md$') {
    $allowed = (
        $relativePath -match '^dev-doc/plans/' -or
        $relativePath -match '^\.copilot/session-state/.+/plan\.md$'
    )
    if (-not $allowed) {
        Deny-Hook 'Blocked plan artifact outside dev-doc/plans/. Keep persistent plans under dev-doc/plans/.'
    }
}

exit 0
