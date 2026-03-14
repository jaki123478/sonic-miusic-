@echo off
echo Gestione Tunnel Cloudflare per Sonic Music
echo.

:: Controlla se esiste un file con l'ultimo tunnel
if exist tunnel-last.txt (
    set /p LAST_TUNNEL=<tunnel-last.txt
    echo Ultimo tunnel utilizzato: %LAST_TUNNEL%
    echo.
    echo Vuoi riutilizzare questo tunnel? (s/n)
    choice /c sn /n
    if errorlevel 2 goto NEW_TUNNEL
    if errorlevel 1 goto USE_LAST
)

:NEW_TUNNEL
echo Creazione nuovo tunnel...
cd /d "%~dp0"
cloudflared tunnel --url http://localhost:3001 > tunnel-output.txt 2>&1

:: Estrai il nuovo URL dal file di output
for /f "tokens=2" %%i in ('findstr /C:"https://" tunnel-output.txt') do (
    echo %%i > tunnel-last.txt
    echo Nuovo tunnel creato: %%i
echo Il tunnel e' attivo! Premi Ctrl+C per fermarlo.
)
goto END

:USE_LAST
echo Riprovando l'ultimo tunnel...
cd /d "%~dp0"
cloudflared tunnel --url http://localhost:3001

:END
pause