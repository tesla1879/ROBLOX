$binDir = Join-Path $PSScriptRoot ".bin"
if (-not (Test-Path $binDir)) {
    New-Item -ItemType Directory -Path $binDir | Out-Null
}

$tempDir = Join-Path $PSScriptRoot ".temp"
if (-not (Test-Path $tempDir)) {
    New-Item -ItemType Directory -Path $tempDir | Out-Null
}

# --- Rojoのダウンロードと配置 ---
Write-Host "Downloading Rojo v7.7.0..."
$rojoUrl = "https://github.com/rojo-rbx/rojo/releases/download/v7.7.0/rojo-7.7.0-windows-x86_64.zip"
$rojoZip = Join-Path $tempDir "rojo.zip"
Invoke-WebRequest -Uri $rojoUrl -OutFile $rojoZip

Write-Host "Extracting Rojo..."
Expand-Archive -Path $rojoZip -DestinationPath $tempDir -Force
Copy-Item (Join-Path $tempDir "rojo.exe") (Join-Path $binDir "rojo.exe") -Force

# --- Luauのダウンロードと配置 ---
Write-Host "Downloading Luau v0.727..."
$luauUrl = "https://github.com/luau-lang/luau/releases/download/0.727/luau-windows.zip"
$luauZip = Join-Path $tempDir "luau.zip"
Invoke-WebRequest -Uri $luauUrl -OutFile $luauZip

Write-Host "Extracting Luau..."
Expand-Archive -Path $luauZip -DestinationPath $tempDir -Force
Copy-Item (Join-Path $tempDir "luau-analyze.exe") (Join-Path $binDir "luau-analyze.exe") -Force
Copy-Item (Join-Path $tempDir "luau.exe") (Join-Path $binDir "luau.exe") -Force

# --- クリーンアップ ---
Write-Host "Cleaning up temporary files..."
Remove-Item -Recurse -Force $tempDir

# --- Pythonパッケージのインストール ---
Write-Host "Installing Python packages (python-dotenv, requests)..."
pip install python-dotenv requests --quiet

Write-Host "--------------------------------------------------"
Write-Host "Setup completed! Binaries are installed in .bin/"
Write-Host "Rojo path: $(Join-Path $binDir 'rojo.exe')"
Write-Host "Luau path: $(Join-Path $binDir 'luau-analyze.exe')"
Write-Host "--------------------------------------------------"
