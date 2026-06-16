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

$toolInput = $payload.tool_input
$content = [string]($toolInput.content ?? $toolInput.new_str ?? '')
if ([string]::IsNullOrWhiteSpace($content)) {
    exit 0
}

$deadTargets = @(
    'TABLE-OF-CONTENTS.md',
    'IMPLEMENTATION-CHECKLIST.md',
    'origin/main'
)

foreach ($target in $deadTargets) {
    if ($content.IndexOf($target, [StringComparison]::OrdinalIgnoreCase) -ge 0) {
        @{
            hookSpecificOutput = @{
                permissionDecision = 'deny'
                permissionDecisionReason = "Blocked stale instruction/workflow target: $target"
            }
        } | ConvertTo-Json -Compress
        exit 2
    }
}

$activeLegacyAuthorityPatterns = @(
    '(?is)(source of truth|canonical|primary|read first|operating instructions|active onboarding dependency|execute that workflow|route(?:s|d)? to|maps? to existing).{0,160}(CLAUDE\.md|\.claude/|\.cursor/)',
    '(?is)(CLAUDE\.md|\.claude/|\.cursor/).{0,160}(source of truth|canonical|primary|read first|operating instructions|active onboarding dependency|execute that workflow|route(?:s|d)? to|maps? to existing)'
)

$legacyContextPattern = '(?is)(legacy|historical|migration|provenance|retired|harvest|archive).{0,80}(CLAUDE\.md|\.claude/|\.cursor/)|(CLAUDE\.md|\.claude/|\.cursor/).{0,80}(legacy|historical|migration|provenance|retired|harvest|archive)'

foreach ($pattern in $activeLegacyAuthorityPatterns) {
    if (($content -match $pattern) -and -not ($content -match $legacyContextPattern)) {
        @{
            hookSpecificOutput = @{
                permissionDecision = 'deny'
                permissionDecisionReason = 'Blocked legacy authority claim. Active instruction and workflow references must point to .github surfaces.'
            }
        } | ConvertTo-Json -Compress
        exit 2
    }
}

exit 0
