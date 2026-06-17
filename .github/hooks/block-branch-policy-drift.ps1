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

$blockedPatterns = @(
    '(?i)\borigin/main\b',
    '(?i)\bgit\s+(switch|checkout)\s+main\b',
    '(?i)\bgit\s+(switch|checkout)\s+master\b',
    '(?i)\b(work on|develop on|commit on|start from)\s+master\b'
)

foreach ($pattern in $blockedPatterns) {
    if ($content -match $pattern) {
        Deny-Hook 'Blocked branch-policy drift. Use a feature branch for work and reserve origin/master for remote-baseline comparisons only.'
    }
}

exit 0
