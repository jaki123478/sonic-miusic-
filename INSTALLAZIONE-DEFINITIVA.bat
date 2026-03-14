@echo off
echo ========================================
echo 🔥 INSTALLAZIONE DEFINITIVA CLOUDFLARED
echo ========================================
echo.
echo ⚡ Installo Cloudflared AUTOMATICAMENTE per te!
echo 📥 Procedo con il download...
echo.

:: Metodo 1: BITS Transfer (più affidabile)
echo [1/5] Provo con BITS Transfer...
powershell -Command "try { Start-BitsTransfer -Source 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -Destination 'cloudflared.exe' -ErrorAction Stop; Write-Host '✅ BITS: Download completato!' -ForegroundColor Green; exit 0 } catch { Write-Host '❌ BITS fallito' -ForegroundColor Red; exit 1 }"

if %errorlevel% equ 0 goto :success

:: Metodo 2: WebClient (alternativa)
echo [2/5] Provo con WebClient...
powershell -Command "try { $wc = New-Object System.Net.WebClient; $wc.DownloadFile('https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe', 'cloudflared.exe'); Write-Host '✅ WebClient: Download completato!' -ForegroundColor Green; exit 0 } catch { Write-Host '❌ WebClient fallito' -ForegroundColor Red; exit 1 }"

if %errorlevel% equ 0 goto :success

:: Metodo 3: Invoke-WebRequest con TLS 1.2
echo [3/5] Provo con Invoke-WebRequest...
powershell -Command "try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -OutFile 'cloudflared.exe' -UseBasicParsing; Write-Host '✅ Invoke-WebRequest: Download completato!' -ForegroundColor Green; exit 0 } catch { Write-Host '❌ Invoke-WebRequest fallito' -ForegroundColor Red; exit 1 }"

if %errorlevel% equ 0 goto :success

:: Metodo 4: Curl (se disponibile)
echo [4/5] Provo con Curl...
where curl >nul 2>&1
if %errorlevel% equ 0 (
    curl -L -o cloudflared.exe https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe
    if %errorlevel% equ 0 (
        echo ✅ Curl: Download completato!
        goto :success
    ) else (
        echo ❌ Curl fallito
    )
) else (
    echo ❌ Curl non disponibile
)

:: Metodo 5: Scarica da mirror alternativo
echo [5/5] Provo con mirror alternativo...
powershell -Command "try { Invoke-WebRequest -Uri 'https://dl.cloudflared.com/cloudflared-windows-amd64.exe' -OutFile 'cloudflared.exe' -UseBasicParsing; Write-Host '✅ Mirror alternativo: Download completato!' -ForegroundColor Green; exit 0 } catch { Write-Host '❌ Mirror alternativo fallito' -ForegroundColor Red; exit 1 }"

if %errorlevel% neq 0 goto :failed

:success
echo.
echo ✅ CLOUDFLARED INSTALLATO CON SUCCESSO!
echo 📦 File: cloudflared.exe
echo 📍 Percorso: %cd%\cloudflared.exe
echo.
echo 🌐 Ora avvio il tunnel sulla porta 3000...
echo 💡 Il link apparirà tra 10-15 secondi
echo 💡 Cerca: https://qualcosa.trycloudflare.com
echo.

cloudflared.exe tunnel --url http://localhost:3000
echo.
pause
exit /b 0

:failed
echo.
echo ❌ TUTTI I METODI DI DOWNLOAD HANNO FALLITO!
echo 📋 Procedura manuale RAPIDA:
echo.
echo 1️⃣  Apri il browser e vai su:
echo    https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/
echo.
echo 2️⃣  Scarica: cloudflared-windows-amd64.exe
echo.
echo 3️⃣  Rinomina il file in: cloudflared.exe
echo.
echo 4️⃣  Copialo in questa cartella: %cd%
echo.
echo 5️⃣  Poi esegui: cloudflared.exe tunnel --url http://localhost:3000
echo.
echo 💡 Oppure chiedimi di aiutarti con il link fisso!
echo.
pause