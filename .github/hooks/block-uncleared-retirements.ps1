$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\hook-common.ps1"

$payload = Get-HookPayload
if ($null -eq $payload) {
    exit 0
}

$command = Get-HookCommand -Payload $payload
if ([string]::IsNullOrWhiteSpace($command)) {
    exit 0
}

$protectedSurface = '(?i)(\.github/(skills|agents|hooks)/|\.codex/|\.agents/skills/|AGENTS\.md|CLAUDE\.md|\.claude/|\.cursor/)'
$deleteIntent = '(?i)\b(git\s+rm|rm\b|del\b|erase\b|remove-item\b)\b'

if (($command -match $deleteIntent) -and ($command -match $protectedSurface)) {
    Deny-Hook 'Blocked direct retirement of protected instruction surfaces. Clear references and complete gate.retire review before deletion.'
}

exit 0
