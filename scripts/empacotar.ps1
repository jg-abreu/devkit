# Gera dist/mentor.zip: o plugin inteiro, para enviar ao app do Claude
# em Customize > Plugins > Add > Upload plugin (útil para testar antes de publicar).
# Depois de publicado no GitHub, o jeito normal de instalar é pelo marketplace.
#
# Uso, na raiz do repositório:
#   powershell -ExecutionPolicy Bypass -File scripts\empacotar.ps1

$ErrorActionPreference = "Stop"
$raiz = Split-Path -Parent $PSScriptRoot
$dist = Join-Path $raiz "dist"
$zip = Join-Path $dist "mentor.zip"

if (Test-Path $dist) { Remove-Item -Recurse -Force $dist }
New-Item -ItemType Directory -Path $dist | Out-Null

# tar.exe (já vem no Windows 10 e 11) grava os caminhos com "/",
# que é o que o app espera. O Compress-Archive do PowerShell 5.1 grava com "\".
# Caminho completo para não pegar o tar do Git Bash, que não gera .zip.
& "$env:SystemRoot\System32\tar.exe" -a -c -f $zip -C $raiz .claude-plugin skills README.md LICENSE CHANGELOG.md
if ($LASTEXITCODE -ne 0) { throw "Falha ao gerar $zip" }

Write-Host "Pronto: dist\mentor.zip"
