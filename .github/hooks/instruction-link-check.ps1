$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\hook-common.ps1"

$payload = Get-HookPayload
if ($null -eq $payload) {
    exit 0
}

$repoRoot = Get-RepoRoot -ScriptRoot $PSScriptRoot
$content = Get-HookContent -Payload $payload
if ([string]::IsNullOrWhiteSpace($content)) {
    exit 0
}

$pattern = '(AGENTS\.md|README\.md|\.github/[A-Za-z0-9._/\-]+|\.codex/[A-Za-z0-9._/\-]+|\.agents/[A-Za-z0-9._/\-]+|dev-doc/[A-Za-z0-9._/\-]+|scripts/[A-Za-z0-9._/\-]+|src/[A-Za-z0-9._/\-]+)'
$matches = [regex]::Matches($content, $pattern)

foreach ($match in $matches) {
    $candidate = $match.Value
    if (
        $candidate.Contains('*') -or
        $candidate.Contains('{') -or
        $candidate.Contains('}') -or
        $candidate.Contains('<') -or
        $candidate.Contains('>') -or
        $candidate.EndsWith('...')
    ) {
        continue
    }

    $resolved = Resolve-RepoPath -RepoRoot $repoRoot -PathValue $candidate
    if (-not (Test-Path -LiteralPath $resolved)) {
        Deny-Hook "Blocked reference to missing path: $candidate"
    }
}

exit 0
