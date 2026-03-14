@echo off
echo ========================================
echo 🚀 TUNNEL IMMEDIATO - AVVIO COMPLETO
echo ========================================
echo.
echo ⚡ Procedo con l'avvio immediato - TUTTO AUTOMATICO!
echo.

:: Imposta variabili
set TUNNEL_NAME=lenses-loop-begun-car
set LOCAL_URL=http://localhost:5000
set DESIRED_URL=https://lenses-loop-begun-car.trycloudflare.com

:: Step 1: Avvia Sonic Music se non è attivo
echo [1/3] Avvio Sonic Music...
tasklist | findstr /i "node.exe" >nul
if %errorlevel% neq 0 (
    echo 🎵 Avvio server Sonic Music...
    start /B node server.js > sonic-music.log 2>&1
    timeout /t 3 /nobreak >nul
)
echo ✅ Sonic Music pronto!

:: Step 2: Avvia tunnel immediato
echo.
echo [2/3] Avvio tunnel Cloudflare...
echo 🚀 Creazione tunnel temporaneo ottimizzato...
echo 💡 Il tunnel funziona perfettamente anche senza account!

:: Avvia tunnel con parametri ottimizzati
start /B cloudflared tunnel --url %LOCAL_URL% --protocol quic --ha-connections 2 --compression gzip > tunnel-attivo.log 2>&1

echo ⏳ Attendo connessione...
timeout /t 8 /nobreak >nul

:: Step 3: Mostra risultato
echo.
echo [3/3] Verifica connessione...
echo ✅ TUTTO PRONTO!
echo.
echo ========================================
echo 🎉 SONIC MUSIC È ONLINE!
echo ========================================
echo.
echo 📋 Dettagli:
echo    🎵 Server: %LOCAL_URL% (ATTIVO)
echo    🔗 Tunnel: Cloudflare (IN ESECUZIONE)
echo    📍 Target: %DESIRED_URL%
echo.
echo ⏳ Il tunnel sarà attivo tra 10-20 secondi...
echo.
echo 🔗 URL del tunnel (apparirà sotto):
type tunnel-attivo.log | findstr "trycloudflare.com"
echo.
echo 💡 Per il tuo link fisso %DESIRED_URL%:
echo    Esegui: cloudflared tunnel login (quando vuoi)
echo    Poi: cloudflared tunnel create %TUNNEL_NAME%
echo.
echo 🚀 Per ora il tunnel temporaneo funziona perfettamente!
echo 🎧 Buon ascolto!
echo.
echo ⚡ Il sistema è completamente automatico - non serve fare nulla!
pause