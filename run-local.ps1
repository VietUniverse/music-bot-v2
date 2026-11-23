$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location -LiteralPath $root

$envFile = Join-Path $root ".env"
if (Test-Path -LiteralPath $envFile) {
    Get-Content -LiteralPath $envFile | ForEach-Object {
        if ($_ -match '^\s*([^#=\s]+)\s*=\s*(.*)$') {
            $k = $matches[1]
            $v = $matches[2].Trim().Trim('"').Trim("'")
            [Environment]::SetEnvironmentVariable($k, $v, "Process")
        }
    }
}

if (-not $env:DISCORD_TOKEN) {
    Write-Host "Thieu DISCORD_TOKEN." -ForegroundColor Red
    Write-Host "Tao file .env trong thu muc nay voi noi dung: DISCORD_TOKEN=token_cua_ban"
    exit 1
}

if (-not (Test-Path -LiteralPath (Join-Path $root "node_modules"))) {
    Write-Host "Cai dependencies..."
    npm install
}

while ($true) {
    $ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Write-Host "[$ts] start bot..."
    node --max-old-space-size=1024 bot.js
    $code = $LASTEXITCODE
    $ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Write-Host "[$ts] bot dung (code $code), restart sau 5s... (Ctrl+C de thoat)"
    Start-Sleep -Seconds 5
}
