@echo off
echo ========================================
echo 🎯 SOLUZIONE FINALE - TUNNEL CLOUDFLARE
echo ========================================
echo.
echo ⚡ Procedura rapida e sicura...
echo.

:: Passo 1: Verifica connessione
echo [1/4] Controllo connessione internet...
ping -n 1 google.com >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Nessuna connessione internet!
    echo 📋 Controlla la tua connessione e riprova
    pause
    exit /b 1
)
echo ✅ Connessione OK

:: Passo 2: Scarica Cloudflared con metodo alternativo
echo [2/4] Download Cloudflared...
echo 📥 Download in corso...

powershell -Command "
    try {
        Write-Host '📥 Download Cloudflared...' -ForegroundColor Yellow
        # Metodo alternativo con WebClient
        $webClient = New-Object System.Net.WebClient
        $webClient.DownloadFile('https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe', 'cloudflared.exe')
        Write-Host '✅ Download completato!' -ForegroundColor Green
        exit 0
    } catch {
        Write-Host '❌ Download fallito' -ForegroundColor Red
        Write-Host 'Provo con metodo alternativo...' -ForegroundColor Yellow
        try {
            Start-BitsTransfer -Source 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -Destination 'cloudflared.exe' -ErrorAction Stop
            Write-Host '✅ Download completato con BITS!' -ForegroundColor Green
            exit 0
        } catch {
            Write-Host '❌ Anche BITS fallito' -ForegroundColor Red
            exit 1
        }
    }
"

if %errorlevel% neq 0 (
    echo ❌ Installazione fallita
    goto :guida_manuale
)

:: Passo 3: Verifica download
if not exist "cloudflared.exe" (
    echo ❌ File non trovato dopo download
    goto :guida_manuale
)

echo ✅ Cloudflared installato!

:: Passo 4: Avvia tunnel
echo [3/4] Avvio tunnel...
echo 🌐 Connessione a Cloudflare in corso...
echo 💡 Il link apparirà tra 10-15 secondi
echo 💡 Cerca: https://qualcosa.trycloudflare.com
echo.

cloudflared.exe tunnel --url http://localhost:3000
echo.
echo ✅ Tunnel completato!
echo.
echo 📋 Se vuoi il link fisso https://lenses-loop-begun-car.trycloudflare.com
echo    chiedimi quando questo tunnel funziona!
echo.
pause
exit /b 0

:guida_manuale
echo.
echo 📋 GUIDA MANUALE:
echo    1. Apri il browser e vai su:
echo       https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/
echo    2. Scarica: cloudflared-windows-amd64.exe
echo    3. Rinominalo in: cloudflared.exe
echo    4. Copialo in questa cartella
echo    5. Esegui: cloudflared.exe tunnel --url http://localhost:3000
echo.
echo 💡 Oppure usa il file: TUNNEL-GUIDA-RAPIDA.txt
echo.
pause