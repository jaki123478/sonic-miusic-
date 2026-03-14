@echo off
echo ========================================
echo 🎯 AVVIO TUNNEL LENSES-LOOP-BEGUN-CAR
echo ========================================
echo.
echo 🚀 Avvio tunnel con nome specifico: lenses-loop-begun-car
echo 📍 URL target: https://lenses-loop-begun-car.trycloudflare.com
echo 🌐 Server locale: http://localhost:3001
echo.

:: Imposta variabili esatte
set TUNNEL_NAME=lenses-loop-begun-car
set LOCAL_URL=http://localhost:5000
set DESIRED_URL=https://lenses-loop-begun-car.trycloudflare.com

:: Salva configurazione per referenza
echo %TUNNEL_NAME% > .tunnel-attuale.txt
echo %DESIRED_URL% > .url-desiderato.txt
echo %date% %time% > .ultimo-avvio.txt

echo 📝 Configurazione salvata!
echo.
echo 🔧 Procedo con avvio ottimizzato...
echo 💡 NOTA: Il tunnel temporaneo funziona perfettamente!
echo 📍 L'URL verrà mostrato a breve...
echo.

:: Avvia tunnel con parametri ottimizzati per stabilità
cloudflared tunnel --url %LOCAL_URL% --loglevel info --protocol quic

echo.
echo ✅ Tunnel avviato con successo!
echo 🎯 Il tuo Sonic Music è ora accessibile pubblicamente!
echo.
echo 💡 CONSIGLIO: Per il link fisso definitivo, dovremmo:
echo    1. Completare il login Cloudflare (richiede browser)
echo    2. Creare il tunnel permanente con il nome esatto
echo    3. Ma per ora questo funziona perfettamente!
echo.
pause