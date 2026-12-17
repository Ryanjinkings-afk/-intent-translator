$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$start = "<!-- BEGIN INTENT-TRANSLATOR MANAGED BLOCK -->"
$end = "<!-- END INTENT-TRANSLATOR MANAGED BLOCK -->"
$pattern = '(?s)<!-- BEGIN INTENT-TRANSLATOR MANAGED BLOCK -->.*?<!-- END INTENT-TRANSLATOR MANAGED BLOCK -->'
function Install-Block([string]$target, [string]$source) {
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $target) | Out-Null
    $body = Get-Content -Raw -Encoding UTF8 $source
    $block = "$start`r`n$body`r`n$end"
    $old = if (Test-Path $target) { Get-Content -Raw -Encoding UTF8 $target } else { "" }
    if ($old -match $pattern) {
        $new = [regex]::Replace($old, $pattern, [System.Text.RegularExpressions.MatchEvaluator]{ param($m) $block })
    } elseif ([string]::IsNullOrWhiteSpace($old)) {
        $new = $block + "`r`n"
    } else {
        $new = $old.TrimEnd() + "`r`n`r`n" + $block + "`r`n"
    }
    Set-Content -Path $target -Value $new -Encoding UTF8
    Write-Host "Installed: $target"
}
Install-Block (Join-Path $env:USERPROFILE ".codex\AGENTS.md") (Join-Path $root "instructions\codex.md")
Install-Block (Join-Path $env:USERPROFILE ".claude\CLAUDE.md") (Join-Path $root "instructions\claude-code.md")
Write-Host "Restart Codex and Claude Code sessions."
