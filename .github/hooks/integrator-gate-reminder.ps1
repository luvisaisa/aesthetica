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

$mentionsIntegrationGate = $content -match '(?is)(merge validation|integration clone|merge conflict|conflict escalation|integration verification)'
if ($mentionsIntegrationGate -and ($content -notmatch '(?i)\bintegrator\b')) {
    Deny-Hook 'Blocked integration workflow text without explicit integrator clone guidance.'
}

exit 0
