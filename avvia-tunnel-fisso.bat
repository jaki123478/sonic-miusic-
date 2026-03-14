@echo off
echo Avvio Tunnel Cloudflare con nome fisso
echo.

:: Imposta le variabili
echo Impostazione variabili ambiente...
set TUNNEL_ORIGIN_CERT=%USERPROFILE%\.cloudflared\cert.pem
set TUNNEL_NAME=lenses-loop-begun-car
set TUNNEL_URL=http://localhost:3001

echo.
echo Verifica certificato Cloudflare...
if exist "%TUNNEL_ORIGIN_CERT%" (
    echo Certificato trovato: %TUNNEL_ORIGIN_CERT%
    goto AVVIA_TUNNEL
) else (
    echo Certificato NON trovato in %TUNNEL_ORIGIN_CERT%
    echo.
    echo PER POTER USARE IL NOME FISSO DEVI:
    echo 1. Apri un terminale e esegui: cloudflared tunnel login
    echo 2. Apri il link nel browser che ti verrà mostrato
    echo 3. Autorizza l'accesso al tuo account Cloudflare
    echo 4. Una volta completato, esegui di nuovo questo script
    echo.
    pause
    exit /b 1
)

:AVVIA_TUNNEL
echo.
echo Tentativo di avvio del tunnel con nome fisso...
echo.
echo Se il tunnel non esiste ancora, verrà creato automaticamente.
echo Il nome del tunnel sarà: %TUNNEL_NAME%
echo L'URL sarà: lenses-loop-begun-car.trycloudflare.com
echo.

:: Prova ad avviare il tunnel
echo Avvio in corso...
cloudflared tunnel run --url %TUNNEL_URL% %TUNNEL_NAME%

if errorlevel 1 (
    echo.
    echo Il tunnel potrebbe non esistere. Provo a crearlo...
    cloudflared tunnel create %TUNNEL_NAME%
    if errorlevel 1 (
        echo Errore nella creazione del tunnel.
        pause
        exit /b 1
    ) else (
        echo Tunnel creato! Riprovo l'avvio...
        cloudflared tunnel run --url %TUNNEL_URL% %TUNNEL_NAME%
    )
)

pause