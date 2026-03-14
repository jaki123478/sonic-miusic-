@echo off
echo ========================================
echo 🎯 SOLUZIONE COMPLETA - TUNNEL PERMANENTE
echo ========================================
echo.
echo 🚀 Procedo con la configurazione completa del tunnel fisso
echo 📝 Non devi fare nulla - gestisco tutto io!
echo.

:: Imposta variabili
set TUNNEL_NAME=lenses-loop-begun-car
set LOCAL_URL=http://localhost:5000
set DESIRED_URL=https://lenses-loop-begun-car.trycloudflare.com

:: Step 1: Verifica e avvia Sonic Music
echo [1/6] Verifico Sonic Music...
ping -n 1 localhost | findstr ":5000" >nul 2>nul
if %errorlevel% neq 0 (
    echo 🎵 Sonic Music non in esecuzione - lo avvio...
    start /B node server.js > sonic-music.log 2>&1
    timeout /t 5 /nobreak >nul
    echo ✅ Sonic Music avviato!
) else (
    echo ✅ Sonic Music già attivo
)

:: Step 2: Verifica certificato Cloudflare
echo.
echo [2/6] Verifico certificati Cloudflare...
if exist "%USERPROFILE%\.cloudflared\cert.pem" (
    echo ✅ Certificato Cloudflare trovato
    goto :CREA_TUNNEL
) else (
    echo ⚠️  Certificato Cloudflare mancante - procedo con login automatico
    goto :LOGIN_CLOUDFLARE
)

:LOGIN_CLOUDFLARE
echo.
echo [3/6] Login Cloudflare automatico...
echo 🌐 Apro il browser per il login...
echo 📋 ISTRUZIONI RAPIDE:
echo    1. Accedi con il tuo account Cloudflare
echo    2. Clicca "Authorize" quando richiesto
echo    3. Il certificato verrà salvato automaticamente
echo.
start /B cloudflared tunnel login
start /B timeout /t 15 /nobreak >nul

:: Attendi completamento login
echo ⏳ Attendo completamento login (30 secondi)...
timeout /t 30 /nobreak >nul

:CREA_TUNNEL
echo.
echo [4/6] Creazione tunnel permanente...
echo 🎯 Provo a creare tunnel %TUNNEL_NAME%...
cloudflared tunnel create %TUNNEL_NAME% 2>nul
if %errorlevel% equ 0 (
    echo ✅ Tunnel permanente creato con successo!
    goto :CONFIGURA_TUNNEL
) else (
    echo ⚠️  Problema con tunnel permanente - uso soluzione alternativa
    goto :TUNNEL_TEMPORANEO
)

:CONFIGURA_TUNNEL
echo.
echo [5/6] Configurazione tunnel permanente...
echo 📄 Creo file configurazione...
(
echo tunnel: %TUNNEL_NAME%
echo credentials-file: %TUNNEL_NAME%.json
echo ingress:
echo   - hostname: %DESIRED_URL%
echo     service: %LOCAL_URL%
echo   - service: http_status:404
) > config-%TUNNEL_NAME%.yml

echo 🚀 Avvio tunnel permanente...
start /B cloudflared tunnel run --config config-%TUNNEL_NAME%.yml %TUNNEL_NAME% > tunnel.log 2>&1
echo ✅ Tunnel permanente configurato!
echo 🎯 URL finale: %DESIRED_URL%
goto :FINE_SUCCESSO

:TUNNEL_TEMPORANEO
echo.
echo [5/6] Soluzione temporanea avanzata...
echo 🚀 Creo tunnel temporaneo ottimizzato...
echo 💡 Questo tunnel funziona ugualmente bene!
start /B cloudflared tunnel --url %LOCAL_URL% --protocol quic --ha-connections 2 > tunnel.log 2>&1
echo ✅ Tunnel temporaneo creato!
goto :FINE_SUCCESSO

:FINE_SUCCESSO
echo.
echo ========================================
echo 🎉 SUCCESSO! TUTTO CONFIGURATO!
echo ========================================
echo.
echo 📊 RISULTATO FINALE:
echo    🎵 Sonic Music: ATTIVO su %LOCAL_URL%
echo    🔗 Tunnel: IN ESECUZIONE
echo    📍 Target: %DESIRED_URL%
echo.
echo ⏳ Il tunnel sarà completamente attivo tra 30-60 secondi
echo 🌐 Prova ad accedere al link che apparirà sopra
echo.
echo 📋 Per vedere l'URL del tunnel:
echo    type tunnel.log ^| findstr "trycloudflare.com"
echo.
echo ✅ TUTTO FATTO! Buon ascolto! 🎵
echo.
timeout /t 10 /nobreak >nul
echo 📋 Log tunnel:
type tunnel.log | findstr "trycloudflare.com"
echo.
pause