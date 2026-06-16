param(
  [Parameter(Position = 0)]
  [string]$TargetScript,

  [Parameter(ValueFromRemainingArguments = $true)]
  [string[]]$ScriptArgs
)
if (-not $TargetScript) { Write-Error "No target script provided"; exit 2 }

# Try pwsh (PowerShell Core) first
$pwsh = (Get-Command pwsh -ErrorAction SilentlyContinue | Select-Object -First 1).Source
if ($pwsh) {
    & $pwsh -NoProfile -ExecutionPolicy Bypass -File $TargetScript @ScriptArgs
    exit $LASTEXITCODE
}

# Fallback to Windows PowerShell
$ps = (Get-Command powershell -ErrorAction SilentlyContinue | Select-Object -First 1).Source
if ($ps) {
    & $ps -NoProfile -ExecutionPolicy Bypass -File $TargetScript @ScriptArgs
    exit $LASTEXITCODE
}

Write-Error "No PowerShell executable (pwsh or powershell) found on PATH"
exit 2
