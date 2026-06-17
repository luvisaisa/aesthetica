$ErrorActionPreference = 'Stop'

function Get-HookPayload {
    $inputJson = [Console]::In.ReadToEnd()
    if ([string]::IsNullOrWhiteSpace($inputJson)) {
        return $null
    }

    try {
        return $inputJson | ConvertFrom-Json
    } catch {
        return $null
    }
}

function Get-HookContent {
    param($Payload)

    return [string]($Payload.tool_input.content ?? $Payload.tool_input.new_str ?? '')
}

function Get-HookCommand {
    param($Payload)

    return [string]($Payload.tool_input.command ?? '')
}

function Get-HookPath {
    param($Payload)

    return [string]($Payload.tool_input.file_path ?? $Payload.tool_input.path ?? '')
}

function Get-RepoRoot {
    param([string]$ScriptRoot)

    $projectDir = $env:CODEX_PROJECT_DIR
    if (-not [string]::IsNullOrWhiteSpace($projectDir)) {
        return [System.IO.Path]::GetFullPath($projectDir)
    }

    $gitRoot = (& git rev-parse --show-toplevel 2>$null)
    if ($LASTEXITCODE -eq 0 -and -not [string]::IsNullOrWhiteSpace($gitRoot)) {
        return [System.IO.Path]::GetFullPath($gitRoot)
    }

    return Split-Path -Parent (Split-Path -Parent $ScriptRoot)
}

function Resolve-RepoPath {
    param(
        [string]$RepoRoot,
        [string]$PathValue
    )

    if ([string]::IsNullOrWhiteSpace($PathValue)) {
        return ''
    }

    if ([System.IO.Path]::IsPathRooted($PathValue)) {
        return [System.IO.Path]::GetFullPath($PathValue)
    }

    $candidate = Join-Path $RepoRoot $PathValue
    return [System.IO.Path]::GetFullPath($candidate)
}

function Convert-ToRepoRelativePath {
    param(
        [string]$RepoRoot,
        [string]$PathValue
    )

    $resolved = Resolve-RepoPath -RepoRoot $RepoRoot -PathValue $PathValue
    if ([string]::IsNullOrWhiteSpace($resolved)) {
        return ''
    }

    $normalizedRoot = [System.IO.Path]::GetFullPath($RepoRoot).TrimEnd('\', '/')
    if ($resolved.StartsWith($normalizedRoot, [StringComparison]::OrdinalIgnoreCase)) {
        $relative = $resolved.Substring($normalizedRoot.Length).TrimStart('\', '/')
        return $relative -replace '\\', '/'
    }

    return $PathValue -replace '\\', '/'
}

function Deny-Hook {
    param([string]$Reason)

    @{
        hookSpecificOutput = @{
            permissionDecision = 'deny'
            permissionDecisionReason = $Reason
        }
    } | ConvertTo-Json -Compress
    exit 2
}

function Add-DocSyncEvent {
    param(
        [string]$RepoRoot,
        [string]$Document,
        [string]$Reason,
        [string]$TouchedPath
    )

    $queueDir = Join-Path $RepoRoot '.cw'
    $queuePath = Join-Path $queueDir 'pending-doc-sync-events.jsonl'
    New-Item -ItemType Directory -Path $queueDir -Force | Out-Null

    $entry = @{
        timestamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
        document = $Document
        reason = $Reason
        touched_path = $TouchedPath
        source = $MyInvocation.ScriptName
    } | ConvertTo-Json -Compress

    Add-Content -LiteralPath $queuePath -Value $entry
}
