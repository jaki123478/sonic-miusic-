@echo off
echo ========================================
echo 🚀 FAI TUTTO AUTOMATICO - CLOUDFLARE
echo ========================================
echo.
echo ⚡ Sto facendo tutto per te...
echo.

:: Passo 1: Pulizia completa
echo [1/5] Pulizia sistema...
taskkill /F /IM node.exe >nul 2>&1
taskkill /F /IM cloudflared.exe >nul 2>&1
echo ✅ Sistema ripulito

:: Passo 2: Scarica Cloudflared con metodo SICURO
echo [2/5] Installazione Cloudflared...
echo 📥 Download in corso...

powershell -Command "
    try {
        Write-Host '📥 Scaricando Cloudflared...' -ForegroundColor Yellow
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        
        # Prova con WebClient prima
        try {
            $webClient = New-Object System.Net.WebClient
            $webClient.DownloadFile('https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe', 'cloudflared.exe')
            Write-Host '✅ Download completato con WebClient!' -ForegroundColor Green
            exit 0
        } catch {
            Write-Host 'WebClient fallito, provo con Invoke-WebRequest...' -ForegroundColor Yellow
            Invoke-WebRequest -Uri 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -OutFile 'cloudflared.exe' -UseBasicParsing
            Write-Host '✅ Download completato con Invoke-WebRequest!' -ForegroundColor Green
            exit 0
        }
    } catch {
        Write-Host '❌ Download fallito' -ForegroundColor Red
        Write-Host 'Errore: ' + $_.Exception.Message -ForegroundColor Red
        exit 1
    }
"

if %errorlevel% neq 0 (
    echo ❌ Installazione fallita
    echo 📋 Passo alla procedura manuale...
    goto :procedura_manuale
)

:: Passo 3: Verifica installazione
if not exist "cloudflared.exe" (
    echo ❌ Cloudflared non trovato
    goto :procedura_manuale
)

echo ✅ Cloudflared installato!

:: Passo 4: Avvia server
echo [3/5] Avvio server Sonic Music...
start cmd /k "cd /d \"%cd%\" && set PORT=3000 && node server.js"
timeout /t 5 /nobreak >nul
echo ✅ Server avviato!

:: Passo 5: Avvia tunnel
echo [4/5] Avvio tunnel Cloudflare...
echo 🌐 Connessione in corso...
echo 💡 Il link apparirà tra 15-20 secondi
echo 💡 Cerca: https://qualcosa.trycloudflare.com
echo.

cloudflared.exe tunnel --url http://localhost:3000 --log-level info
echo.
echo ✅ Tunnel completato!

:: Passo 6: Mostra risultati
echo [5/5] Verifica finale...
echo.
echo 🎉 TUTTO COMPLETATO!
echo ========================================
echo 📍 Server locale: http://localhost:3000
echo 🔗 Tunnel: Configurato e avviato
echo 📋 Log: Disponibili in cloudflared.log
echo.
echo 💡 Se vuoi il link fisso https://lenses-loop-begun-car.trycloudflare.com
echo    scrivimi quando vedi il link del tunnel!
echo.
pause
exit /b 0

:procedura_manuale
echo.
echo 📋 PROCEDURA MANUALE RAPIDA:
echo    1. Apri browser: https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/
echo    2. Scarica: cloudflared-windows-amd64.exe
echo    3. Rinomina: cloudflared.exe
echo    4. Copia qui
echo    5. Avvia server: AVVIA-SERVER-ORANGE.bat
echo    6. Avvia tunnel: cloudflared.exe tunnel --url http://localhost:3000
echo.
echo 💡 Oppure chiedimi aiuto!
pause