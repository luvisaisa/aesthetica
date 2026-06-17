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

$command = [string]($payload.tool_input.command ?? '')
if ([string]::IsNullOrWhiteSpace($command)) {
    exit 0
}

$dangerousPatterns = @(
    'rm -rf /',
    'rm -rf ~',
    'rm -rf $HOME',
    'DROP DATABASE',
    'DROP TABLE',
    'TRUNCATE',
    'pkill',
    'killall',
    'chmod -R 777',
    ':(){ :|:& };:'
)

foreach ($pattern in $dangerousPatterns) {
    if ($command.IndexOf($pattern, [StringComparison]::OrdinalIgnoreCase) -ge 0) {
        @{
            hookSpecificOutput = @{
                permissionDecision = 'deny'
                permissionDecisionReason = "Blocked dangerous command: $pattern"
            }
        } | ConvertTo-Json -Compress
        exit 2
    }
}

exit 0
