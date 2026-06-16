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

if ($relativePath -ne 'dev-doc/main/TODO.md' -or [string]::IsNullOrWhiteSpace($content)) {
    exit 0
}

$activeDirectiveMatches = [regex]::Matches($content, '(?im)^##\s+Stage\s+\d+\s+Active Directive Bunch').Count
if ($activeDirectiveMatches -gt 1) {
    Deny-Hook 'Blocked TODO drift. Keep only one active directive bunch in dev-doc/main/TODO.md.'
}

if (($content -match '(?im)^##\s+Stage\s+0?[1-9]\s+Active Directive Bunch') -and ($content -notmatch '(?im)^##\s+Stage\s+00\s+Active Directive Bunch')) {
    Deny-Hook 'Blocked non-active lane directives in TODO.md. Keep future-stage detail out of the active TODO surface.'
}

exit 0
