@echo off
echo ========================================
echo 🚀 TUNNEL CLOUDFLARE - MANUALE
echo ========================================
echo.
echo ⚡ Procedura manuale per il tunnel
echo.

:: Scarica cloudflared manualmente
echo 📥 Scaricando Cloudflared...
powershell -Command "Invoke-WebRequest -Uri 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -OutFile 'cloudflared-manuale.exe'"

:: Verifica download
if exist "cloudflared-manuale.exe" (
    echo ✅ Download completato!
    echo 🌐 Avvio tunnel sulla porta 3000...
    echo.
    echo 📝 Il tuo tunnel si sta avviando...
    echo 💡 Il link apparirà tra 10-15 secondi
    echo.
    cloudflared-manuale.exe tunnel --url http://localhost:3000
) else (
    echo ❌ Download fallito
    echo 📋 Procedura alternativa:
    echo    1. Scarica da: https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/
    echo    2. Estrai il file .exe
    echo    3. Esegui: cloudflared.exe tunnel --url http://localhost:3000
)
echo.
pause