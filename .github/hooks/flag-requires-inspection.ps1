$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\hook-common.ps1"

$payload = Get-HookPayload
if ($null -eq $payload) {
    exit 0
}

$filePath = Get-HookPath -Payload $payload
$content = Get-HookContent -Payload $payload
if ([string]::IsNullOrWhiteSpace($content)) {
    exit 0
}

$interestingPath = $filePath -match '(?i)(\.github/.*\.md|dev-doc/.*\.md|AGENTS\.md$)'
if (-not $interestingPath) {
    exit 0
}

$ambiguityPattern = '(?is)(under review|unresolved|ambiguous|contradict|duplicate ownership|retain-vs-retire|retire-vs-retain)'
if (($content -match $ambiguityPattern) -and ($content -notmatch 'REQUIRES INSPECTION')) {
    Deny-Hook 'Blocked ambiguous workflow wording without REQUIRES INSPECTION.'
}

exit 0
