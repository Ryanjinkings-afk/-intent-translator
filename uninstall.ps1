$ErrorActionPreference = "Stop"
$pattern = '(?s)\r?\n?<!-- BEGIN INTENT-TRANSLATOR MANAGED BLOCK -->.*?<!-- END INTENT-TRANSLATOR MANAGED BLOCK -->\r?\n?'
foreach ($target in @((Join-Path $env:USERPROFILE ".codex\AGENTS.md"), (Join-Path $env:USERPROFILE ".claude\CLAUDE.md"))) {
    if (Test-Path $target) {
        $old = Get-Content -Raw -Encoding UTF8 $target
        $new = [regex]::Replace($old, $pattern, "`r`n").Trim()
        if ($new.Length -eq 0) { Remove-Item $target } else { Set-Content -Path $target -Value $new -Encoding UTF8 }
        Write-Host "Processed: $target"
    }
}
