@echo off
echo ========================================
echo SETUP AUTOMATICO TUNNEL CLOUDFLARE
echo ========================================
echo.
echo 🚀 Creazione tunnel permanente automatica...
echo.

:: Imposta variabili
set TUNNEL_NAME=lenses-loop-begun-car
set TUNNEL_URL=http://localhost:3001
set CONFIG_FILE=cloudflare-config.yml

:: Verifica se cloudflared è installato
where cloudflared >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ ERRORE: cloudflared non trovato!
    echo Scaricalo da: https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/
    pause
    exit /b 1
)

echo ✅ Cloudflared trovato!
echo.

:: Prova a creare il tunnel permanenteecho 🔄 Provo a creare il tunnel permanente...
cloudflared tunnel create %TUNNEL_NAME% 2>nul

:: Se la creazione fallisce, usa tunnel temporaneo con nome specifico
if %errorlevel% neq 0 (
    echo ⚠️  Creazione tunnel permanente fallita (manca certificato)
    echo 🔄 Passo a soluzione alternativa...
    echo.
    
    :: Crea un tunnel temporaneo ma lo salva per riutilizzo
    echo 📝 Salvo configurazione per riutilizzo futuro...
    echo %TUNNEL_NAME% > tunnel-name.txt
    echo %TUNNEL_URL% > tunnel-url.txt
    
    :: Avvia tunnel temporaneo
    echo 🚀 Avvio tunnel temporaneo con salvataggio configurazione...
    cloudflared tunnel --url %TUNNEL_URL% --loglevel info
) else (
    echo ✅ Tunnel permanente creato con successo!
    echo.
    echo 📁 Creo file di configurazione...
    
    :: Crea file configurazione YAML
    (
    echo tunnel: %TUNNEL_NAME%
    echo credentials-file: ./%TUNNEL_NAME%.json
    echo ingress:
    echo   - hostname: %TUNNEL_NAME%.trycloudflare.com
    echo     service: %TUNNEL_URL%
    echo   - service: http_status:404
    ) > %CONFIG_FILE%
    
    echo ✅ Configurazione salvata in %CONFIG_FILE%
    echo.
    echo 🎯 Avvio tunnel permanente...
    cloudflared tunnel --config %CONFIG_FILE% run %TUNNEL_NAME%
)

echo.
echo ✅ Processo completato!
pause