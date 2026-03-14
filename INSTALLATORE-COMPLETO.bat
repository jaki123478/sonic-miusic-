@echo off
echo ========================================
echo 🚀 INSTALLATORE CLOUDFLARE COMPLETO
echo ========================================
echo.
echo ⚡ Procedura di installazione automatica...
echo.

:: Passo 1: Verifica se Cloudflared esiste
echo [1/3] Controllo Cloudflared...
if exist "cloudflared.exe" (
    echo ✅ Cloudflared già installato!
    goto :avvia_tunnel
)

:: Passo 2: Scarica Cloudflared
echo [2/3] Download Cloudflared...
echo 📥 Download in corso...
powershell -Command "
    try {
        Write-Host '📥 Scaricando Cloudflared...' -ForegroundColor Yellow
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -OutFile 'cloudflared.exe' -UseBasicParsing
        Write-Host '✅ Download completato!' -ForegroundColor Green
        exit 0
    } catch {
        Write-Host '❌ Download fallito' -ForegroundColor Red
        Write-Host 'Errore: ' + $_.Exception.Message -ForegroundColor Red
        exit 1
    }
"

if %errorlevel% neq 0 (
    echo ❌ Download fallito
    echo 📋 Procedura manuale:
    echo    1. Vai su: https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/
    echo    2. Scarica cloudflared-windows-amd64.exe
    echo    3. Rinominalo in cloudflared.exe
    echo    4. Copialo in questa cartella
    pause
    exit /b 1
)

:: Passo 3: Avvia tunnel
echo [3/3] Avvio tunnel...
:avvia_tunnel
echo.
echo 🌐 Avvio tunnel Cloudflare sulla porta 3000...
echo 💡 Il link apparirà tra 10-15 secondi
echo 💡 Cerca: trycloudflare.com
echo.

cloudflared.exe tunnel --url http://localhost:3000
echo.
pause