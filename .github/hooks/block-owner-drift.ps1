$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\hook-common.ps1"

$payload = Get-HookPayload
if ($null -eq $payload) {
    exit 0
}

$content = Get-HookContent -Payload $payload
if ([string]::IsNullOrWhiteSpace($content)) {
    exit 0
}

$ownerDriftPatterns = @(
    '(?is)(source of truth|canonical|primary|read first|execute that workflow|active hook config).{0,160}(\.codex/|\.agents/skills/)',
    '(?is)(\.codex/|\.agents/skills/).{0,160}(source of truth|canonical|primary|read first|execute that workflow|active hook config)'
)

foreach ($pattern in $ownerDriftPatterns) {
    if ($content -match $pattern) {
        Deny-Hook 'Blocked owner drift. Active instruction and workflow authority must remain under .github surfaces.'
    }
}

exit 0
