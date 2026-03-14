@echo off
echo ========================================
echo 🚀 INSTALLAZIONE E AVVIO COMPLETO
echo ========================================
echo.
echo ⚡ Sto installando Cloudflared...
echo 📥 Download in corso...

:: Scarica Cloudflared direttamente
powershell -Command "try { 
    Write-Host '📥 Scaricando Cloudflared...' -ForegroundColor Yellow
    Invoke-WebRequest -Uri 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -OutFile 'cloudflared.exe' -UseBasicParsing
    Write-Host '✅ Download completato!' -ForegroundColor Green
} catch {
    Write-Host '❌ Download fallito' -ForegroundColor Red
    Write-Host 'Procedura alternativa avviata...' -ForegroundColor Yellow
}"

:: Verifica installazione
if exist "cloudflared.exe" (
    echo ✅ Cloudflared installato!
    echo 🌐 Avvio tunnel sulla porta 3000...
    echo.
    echo 📝 Il tuo tunnel si sta avviando...
    echo 💡 Il link apparirà tra 10-15 secondi
    echo 💡 Cerca una riga che finisce con: trycloudflare.com
    echo.
    cloudflared.exe tunnel --url http://localhost:3000
) else (
    echo ❌ Installazione fallita
    echo 📋 Procedura alternativa:
    echo    1. Scarica manualmente da:
    echo       https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/
    echo    2. Copia il file cloudflared.exe qui
    echo    3. Esegui: cloudflared.exe tunnel --url http://localhost:3000
    echo.
    echo 💡 Oppure usa il file: TUNNEL-GUIDA-RAPIDA.txt
)
echo.
pause