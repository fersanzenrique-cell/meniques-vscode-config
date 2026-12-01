# Instala la configuración de VS Code y las extensiones de meniques-vscode-config.
# Uso: powershell -ExecutionPolicy Bypass -File .\scripts\instalar.ps1
$ErrorActionPreference = "Stop"
$root   = Split-Path -Parent $PSScriptRoot
$user   = Join-Path $env:APPDATA "Code\User"
$target = Join-Path $user "settings.json"
New-Item -ItemType Directory -Force -Path $user | Out-Null
if (Test-Path $target) {
    $bak = "$target.bak-$(Get-Date -Format yyyyMMdd-HHmmss)"
    Copy-Item $target $bak
    Write-Host "Copia de seguridad: $bak"
}
Copy-Item (Join-Path $root "vscode\settings.json") $target -Force
Write-Host "settings.json instalado."
Get-Content (Join-Path $root "vscode\extensions.txt") | Where-Object { $_.Trim() } | ForEach-Object {
    code --install-extension $_ --force | Out-Null
    Write-Host "extensión: $_"
}
Write-Host "Listo. Nota: el plugin llama-vscode NO está incluido; instálalo y configura sus perfiles aparte."
