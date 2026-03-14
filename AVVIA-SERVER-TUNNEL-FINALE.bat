@echo off
echo ========================================
echo 🚀 AVVIA SERVER + TUNNEL CLOUDFLARE
echo 🔗 https://lenses-loop-begun-car.trycloudflare.com
echo ========================================
echo.

:: Controlla se Node.js è installato
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Node.js non trovato!
    echo 💡 Installa Node.js da: https://nodejs.org/
    pause
    exit /b 1
)

:: Controlla se cloudflared è installato
where cloudflared >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Cloudflared non trovato!
    echo 💡 Scarica da: https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/
    pause
    exit /b 1
)

echo ✅ Node.js e Cloudflared trovati!
echo.

:: Avvia il server Node.js in background
echo 📡 Avvio server Sonic Music sulla porta 8080...
start /min cmd /c "cd /d "%~dp0" && node SERVER-SONIC-MUSIC-SEMPLICE.js 8080"
timeout /t 3 /nobreak > nul

:: Controlla se il server è partito
echo 🔍 Controllo server...
curl -s -o nul -w "%%{http_code}" http://localhost:8080 > server_check.txt
set /p SERVER_STATUS=<server_check.txt
del server_check.txt

if "%SERVER_STATUS%"=="200" (
    echo ✅ Server avviato con successo!
) else (
    echo ⚠️  Server in avvio, continuo...
)

echo.
echo 🌐 Avvio Cloudflare tunnel...
echo 💡 Il tuo link fisso: https://lenses-loop-begun-car.trycloudflare.com
echo.

:: Avvia il tunnel Cloudflare
echo 🔄 Connessione al tunnel in corso...
cd /d "%~dp0"
cloudflared tunnel --config CLOUDFLARE-TUNNEL-FINALE.yml run lenses-loop-begun-car

:: Se il tunnel si interrompe, mostra istruzioni
echo.
echo ========================================
echo ❌ Tunnel interrotto o errore rilevato
echo ========================================
echo.
echo 🛡️  SOLUZIONI RAPIDE:
echo.
echo **OPZIONE 1: Apri direttamente l'app**
echo    1. Vai nella cartella: %~dp0
echo    2. Doppio clic su: SONIC-MUSIC-APP.html
echo    3. L'app si aprirà nel browser!
echo.
echo **OPZIONE 2: Usa Python**
echo    python -m http.server 8080
echo    Poi apri: http://localhost:8080/SONIC-MUSIC-APP.html
echo.
echo **OPZIONE 3: Usa Node.js**
echo    npx serve -p 8080
echo    Poi apri: http://localhost:8080/SONIC-MUSIC-APP.html
echo.
echo 🔗 **IL TUO LINK RIMANE SEMPRE:**
echo    https://lenses-loop-begun-car.trycloudflare.com
echo.
pause