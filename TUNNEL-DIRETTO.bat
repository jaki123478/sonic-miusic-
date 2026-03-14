@echo off
echo ========================================
echo 🚀 TUNNEL CLOUDFLARE - METODO DIRETTO
echo ========================================
echo.
echo ⚡ Controllo se Cloudflared è installato...

:: Prova a eseguire cloudflared direttamente
cloudflared.exe --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Cloudflared trovato!
    echo 🌐 Avvio tunnel su porta 3000...
    cloudflared.exe tunnel --url http://localhost:3000
) else (
    echo ❌ Cloudflared non trovato
    echo 📥 Provo a scaricare...
    powershell -Command "try { Invoke-WebRequest -Uri 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -OutFile 'cloudflared.exe'; Write-Host '✅ Download completato!' } catch { Write-Host '❌ Download fallito' }"
    
    :: Riprova dopo il download
    cloudflared.exe --version >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✅ Cloudflared installato!
        echo 🌐 Avvio tunnel su porta 3000...
        cloudflared.exe tunnel --url http://localhost:3000
    ) else (
        echo ❌ Installazione fallita
        echo 📋 Prova a scaricare manualmente da:
        echo    https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/
    )
)
echo.
pause