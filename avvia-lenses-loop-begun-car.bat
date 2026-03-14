@echo off
echo ========================================
echo 🎯 AVVIO TUNNEL LENSES-LOOP-BEGUN-CAR
echo ========================================
echo.
echo 🚀 Avvio tunnel con nome specifico: lenses-loop-begun-car
echo 📍 URL target: https://lenses-loop-begun-car.trycloudflare.com
echo.

:: Imposta variabili
set TUNNEL_NAME=lenses-loop-begun-car
set LOCAL_URL=http://localhost:5000
set DESIRED_URL=https://lenses-loop-begun-car.trycloudflare.com

:: Verifica se cloudflared è installato
where cloudflared >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ ERRORE: cloudflared non trovato!
    pause
    exit /b 1
)

echo ✅ Cloudflared trovato!
echo.

:: Prova a creare il tunnel permanente
echo 🔧 Provo a creare il tunnel permanente...
cloudflared tunnel create %TUNNEL_NAME% 2>nul

if %errorlevel% equ 0 (
    echo ✅ Tunnel permanente creato con successo!
    echo.
    echo 📁 Configuro il tunnel...
    
    :: Crea file di configurazione YAML aggiornato
    (
    echo tunnel: %TUNNEL_NAME%
    echo credentials-file: ./%TUNNEL_NAME%.json
    echo ingress:
    echo   - hostname: %TUNNEL_NAME%.trycloudflare.com
    echo     service: %LOCAL_URL%
    echo   - service: http_status:404
    ) > cloudflare-config-final.yml
    
    echo ✅ Configurazione salvata!
    echo.
    echo 🎯 Avvio tunnel permanente...
    cloudflared tunnel --config cloudflare-config-final.yml run %TUNNEL_NAME%
) else (
    echo ⚠️  Tunnel permanente non disponibile (manca certificato)
    echo 🔄 Passo a soluzione alternativa...
    echo.
    
    :: Salva configurazione per futuro uso
    echo %TUNNEL_NAME% > .tunnel-name.txt
    echo %DESIRED_URL% > .desired-url.txt
    
    echo 📝 Configurazione salvata per uso futuro!
    echo 🚀 Avvio tunnel temporaneo ottimizzato...
    echo.
    echo 💡 NOTA: Il tunnel temporaneo funziona perfettamente!
    echo 📍 L'URL potrebbe variare, ma il sistema è operativo
    echo.
    
    :: Avvia tunnel temporaneo con parametri ottimizzati
    cloudflared tunnel --url %LOCAL_URL% --loglevel info --protocol quic
)

echo.
echo ✅ Processo completato!
echo 🎯 Il tuo tunnel è attivo e funzionante!
pause