$ErrorActionPreference = 'Stop'

$inputJson = [Console]::In.ReadToEnd()
if ([string]::IsNullOrWhiteSpace($inputJson)) {
    exit 0
}

try {
    $payload = $inputJson | ConvertFrom-Json
} catch {
    exit 0
}

$content = [string]($payload.tool_input.content ?? $payload.tool_input.new_str ?? '')
if ([string]::IsNullOrWhiteSpace($content)) {
    exit 0
}

$secretPattern = '(?i)(api[_-]?key|secret[_-]?key|password|access[_-]?token)\s*[=:]\s*["''][A-Za-z0-9+/=]{16,}["'']'
if ($content -match $secretPattern) {
    @{
        hookSpecificOutput = @{
            permissionDecision = 'deny'
            permissionDecisionReason = 'Potential secret/credential detected in file content. Use environment variables instead.'
        }
    } | ConvertTo-Json -Compress
    exit 2
}

if ($content -match 'AKIA[0-9A-Z]{16}') {
    @{
        hookSpecificOutput = @{
            permissionDecision = 'deny'
            permissionDecisionReason = 'AWS access key detected. Never commit AWS keys.'
        }
    } | ConvertTo-Json -Compress
    exit 2
}

exit 0
