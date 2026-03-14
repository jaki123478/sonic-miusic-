@echo off
echo ========================================
echo CREAZIONE TUNNEL CLOUDFLARE PERMANENTE
echo ========================================
echo.
echo Questo script ti guidera' nella creazione del tunnel permanente
echo con il nome fisso: lenses-loop-begun-car.trycloudflare.com
echo.

:: Verifica se cloudflared è installato
where cloudflared >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ ERRORE: cloudflared non è installato!
    echo.
    echo Scaricalo da: https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/
    pause
    exit /b 1
)

:MENU
echo.
echo Scegli un'opzione:
echo 1. Ho gia' fatto il login Cloudflare (procedi con creazione)
echo 2. Devo ancora fare il login (guida)
echo 3. Esci
echo.
set /p scelta=Scegli (1-3): 

if "%scelta%"=="1" goto LOGIN_COMPLETATO
if "%scelta%"=="2" goto GUIDA_LOGIN
if "%scelta%"=="3" goto FINE

echo Scelta non valida!
goto MENU

:GUIDA_LOGIN
echo.
echo ========================================
echo GUIDA LOGIN CLOUDFLARE
echo ========================================
echo.
echo 1. Apri un nuovo terminale PowerShell
echo 2. Esegui: cloudflared tunnel login
echo 3. Apri il link che ti verra' mostrato
echo 4. Accedi con il tuo account Cloudflare
echo 5. Autorizza l'applicazione
echo 6. Una volta completato, torna qui e premi un tasto
echo.
pause
goto LOGIN_COMPLETATO

:LOGIN_COMPLETATO
echo.
echo Verifico il certificato Cloudflare...
if exist "%USERPROFILE%\.cloudflared\cert.pem" (
    echo ✅ Certificato trovato!
    goto CREA_TUNNEL
) else (
    echo ❌ Certificato non trovato!
    echo.
    echo Il certificato dovrebbe essere in: %USERPROFILE%\.cloudflared\cert.pem
    echo Assicurati di aver completato il login.
    pause
    goto MENU
)

:CREA_TUNNEL
echo.
echo ========================================
echo CREAZIONE TUNNEL PERMANENTE
echo ========================================
echo.
echo Creazione tunnel con nome: lenses-loop-begun-car
echo.

cloudflared tunnel create lenses-loop-begun-car
if %errorlevel% neq 0 (
    echo ⚠️  Il tunnel potrebbe gia' esistere o c'e' un errore.
    echo Provo a continuare con la configurazione...
)

echo.
echo ========================================
echo CONFIGURAZIONE TUNNEL
echo ========================================
echo.

:: Crea directory se non esiste
if not exist "%USERPROFILE%\.cloudflared" mkdir "%USERPROFILE%\.cloudflared"

:: Crea file di configurazione
echo Creo file di configurazione...
(
echo tunnel: lenses-loop-begun-car
echo credentials-file: %USERPROFILE%\.cloudflared\lenses-loop-begun-car.json
echo ingress:
echo   - hostname: lenses-loop-begun-car.trycloudflare.com
echo     service: http://localhost:3001
echo   - service: http_status:404
) > "%USERPROFILE%\.cloudflared\config.yml"

echo ✅ File di configurazione creato!
echo.
echo ========================================
echo AVVIO TUNNEL PERMANENTE
echo ========================================
echo.
echo 🚀 Il tuo tunnel permanente e' pronto!
echo 📍 URL: https://lenses-loop-begun-car.trycloudflare.com
echo.
echo Avvio del tunnel in corso...
echo Premi Ctrl+C per fermare il tunnel
echo.

cloudflared tunnel run lenses-loop-begun-car

:FINE
echo.
echo Processo completato!
pause