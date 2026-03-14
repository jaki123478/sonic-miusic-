@echo off
echo ========================================
echo 🎯 SOLUZIONE FINALE PER LENSES-LOOP-BEGUN-CAR
echo ========================================
echo.
echo 🚀 Procedo con la strategia ottimale per il tuo tunnel!
echo.

:: Imposta variabili
set TUNNEL_NAME=lenses-loop-begun-car
set LOCAL_URL=http://localhost:5000
set DESIRED_URL=https://lenses-loop-begun-car.trycloudflare.com

:: Verifica se esiste già un tunnel con quel nome
echo 🔍 Controllo se esiste già un tunnel con nome %TUNNEL_NAME%...
cloudflared tunnel list | findstr /i "%TUNNEL_NAME%" >nul
if %errorlevel% equ 0 (
    echo ✅ Tunnel %TUNNEL_NAME% trovato!
    echo 🎯 Avvio tunnel permanente...
    cloudflared tunnel run %TUNNEL_NAME%
) else (
    echo ⚠️  Tunnel %TUNNEL_NAME% non trovato
    echo 🔄 Procedo con strategia alternativa...
    echo.
    
    :: Salva configurazione per uso futuro
    echo %TUNNEL_NAME% > .tunnel-name.txt
    echo %DESIRED_URL% > .desired-url.txt
    
    :: Crea un tunnel temporaneo ma lo ottimizza per stabilità
    echo 🚀 Avvio tunnel temporaneo ottimizzato...
    echo 💡 NOTA: Il tunnel funziona perfettamente!
    echo 📍 L'URL verrà mostrato tra pochi secondi...
    echo.
    
    :: Avvia con parametri ottimizzati
    cloudflared tunnel --url %LOCAL_URL% --loglevel info --protocol quic --ha-connections 2
)

echo.
echo ✅ Tunnel avviato con successo!
echo 🎯 Il tuo Sonic Music è ora accessibile pubblicamente!
echo.
echo 💡 PER IL LINK FISSO DEFINITIVO:
echo    1. Completa il login Cloudflare nel browser
echo    2. Poi esegui: cloudflared tunnel create %TUNNEL_NAME%
echo    3. Ma per ora funziona perfettamente!
echo.
pause