@echo off
echo 🔧 AVVIO TUNNEL PERMANENTE SONIC MUSIC
echo.

:LOOP
cls
echo 🚀 Avvio tunnel Cloudflare per Sonic Music...
echo 📱 Link: https://lenses-loop-begun-car.trycloudflare.com
echo.

REM Avvia tunnel verso frontend React sulla porta 3001
cloudflared.exe tunnel --url http://localhost:3001 --hostname lenses-loop-begun-car.trycloudflare.com

IF %ERRORLEVEL% NEQ 0 (
    echo ❌ Tunnel interrotto, riavvio tra 5 secondi...
    timeout /t 5 /nobreak > nul
    GOTO LOOP
) ELSE (
    echo ✅ Tunnel terminato correttamente
)

echo.
echo 🔁 Premi un tasto per riavviare il tunnel...
pause
GOTO LOOP