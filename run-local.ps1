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
    Write-Host "Chua co DISCORD_TOKEN." -ForegroundColor Yellow
    $secure = Read-Host "Dan token bot Discord vao day (Enter de huy)" -AsSecureString
    $plain = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
        [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure))
    if ([string]::IsNullOrWhiteSpace($plain)) {
        Write-Host "Khong co token, thoat." -ForegroundColor Red
        exit 1
    }
    $env:DISCORD_TOKEN = $plain.Trim()
    $save = Read-Host "Luu token vao .env de lan sau khoi nhap lai? (Y/n)"
    if ($save -eq "" -or $save -match '^[yY]') {
        Set-Content -LiteralPath $envFile -Value ("DISCORD_TOKEN=" + $env:DISCORD_TOKEN) -Encoding UTF8
        Write-Host "Da luu .env" -ForegroundColor Green
    }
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
