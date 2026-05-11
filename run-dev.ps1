# MealMate — start Django dev server (uses project .venv)
$ErrorActionPreference = "Stop"
$Root = $PSScriptRoot
Set-Location $Root

$py = Join-Path $Root ".venv\Scripts\python.exe"
if (-not (Test-Path $py)) {
    Write-Host "Virtual env not found. Run: python -m venv .venv && .\.venv\Scripts\pip install -r requirements.txt" -ForegroundColor Red
    exit 1
}

$env:DJANGO_SETTINGS_MODULE = "meal_buddy.settings"
$env:DJANGO_DEBUG = "1"

$port = 8000
if ($args.Count -ge 1) { $port = [int]$args[0] }

Write-Host "Starting Django at http://127.0.0.1:$port/ (Ctrl+C to stop)" -ForegroundColor Cyan
& $py manage.py runserver "127.0.0.1:$port"
