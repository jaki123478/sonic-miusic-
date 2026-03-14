@echo off
echo Avvio del tunnel Cloudflare per Sonic Music...
echo.

:: Controlla se cloudflared è installato
where cloudflared >nul 2>nul
if %errorlevel% neq 0 (
    echo ERRORE: cloudflared non è installato o non è nel PATH
    echo.
    echo Per installarlo:
    echo 1. Vai su https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/
    echo 2. Scarica e installa cloudflared per Windows
    echo 3. Riavvia il terminale e riprova
    echo.
    pause
    exit /b 1
)

:: Controlla se il server locale è in esecuzione
echo Controllo se il server locale è in esecuzione sulla porta 3001...
curl -s -o nul -w "%%{http_code}" http://localhost:3001 > temp_check.txt
set /p status=<temp_check.txt
del temp_check.txt

if "%status%"=="" (
    echo ERRORE: Il server non risponde su http://localhost:3001
    echo Assicurati che il server sia avviato con: npm start
    echo.
    pause
    exit /b 1
)

echo Server locale trovato! Status: %status%
echo.

:: Avvia il tunnel Cloudflare
echo Avvio del tunnel Cloudflare...
echo Il tunnel sarà disponibile all'indirizzo: https://democrats-drunk-occasions-calculator.trycloudflare.com/
echo.
echo Premi CTRL+C per fermare il tunnel
echo.

cloudflared tunnel --config .cloudflared/config.yml run

:: Messaggio di completamento
echo.
echo Tunnel fermato.
pause