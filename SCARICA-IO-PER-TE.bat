@echo off
echo ========================================
echo 💪 SCARICO CLOUDFLARED PER TE
echo ========================================
echo.
echo ⚡ Procedura definitiva - Scarico io!
echo.

:: Passo 1: Pulizia
echo [1/4] Pulizia precedenti...
if exist "cloudflared.exe" (
    echo ✅ Rimuovo vecchia versione...
    del /f /q cloudflared.exe 2>nul
)

:: Passo 2: Scarica con tutti i metodi possibili
echo [2/4] Scarico Cloudflared...
echo 📥 Tentativo 1: BITS...

powershell -Command "
try {
    Write-Host 'Tentativo BITS...' -ForegroundColor Yellow
    Start-BitsTransfer -Source 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -Destination 'cloudflared.exe' -ErrorAction Stop
    Write-Host '✅ BITS riuscito!' -ForegroundColor Green
    exit 0
} catch {
    Write-Host '❌ BITS fallito' -ForegroundColor Red
    Write-Host 'Tentativo WebClient...' -ForegroundColor Yellow
    try {
        $webClient = New-Object System.Net.WebClient
        $webClient.DownloadFile('https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe', 'cloudflared.exe')
        Write-Host '✅ WebClient riuscito!' -ForegroundColor Green
        exit 0
    } catch {
        Write-Host '❌ WebClient fallito' -ForegroundColor Red
        Write-Host 'Tentativo Invoke-WebRequest...' -ForegroundColor Yellow
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
            Invoke-WebRequest -Uri 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -OutFile 'cloudflared.exe' -UseBasicParsing
            Write-Host '✅ Invoke-WebRequest riuscito!' -ForegroundColor Green
            exit 0
        } catch {
            Write-Host '❌ Tutti i metodi falliti' -ForegroundColor Red
            exit 1
        }
    }
}
"

if %errorlevel% neq 0 (
    echo ❌ Download automatico fallito
    echo 📋 Procedura manuale semplice:
    echo    1. Apri browser: https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe
    echo    2. Salvare come: cloudflared.exe
    echo    3. Copiare in questa cartella
    pause
    exit /b 1
)

:: Passo 3: Verifica file
echo [3/4] Verifica file...
if not exist "cloudflared.exe" (
    echo ❌ File non trovato dopo download
    pause
    exit /b 1
)

powershell -Command "
$size = (Get-Item 'cloudflared.exe').Length
Write-Host \"📊 Dimensione: $size bytes\" -ForegroundColor Cyan
if ($size -gt 1000000) {
    Write-Host '✅ File valido!' -ForegroundColor Green
} else {
    Write-Host '❌ File troppo piccolo' -ForegroundColor Red
    exit 1
}
"

if %errorlevel% neq 0 (
    echo ❌ File non valido
    pause
    exit /b 1
)

echo ✅ Cloudflared scaricato con successo!

:: Passo 4: Avvia tunnel
echo [4/4] Avvio tunnel...
echo.
echo 🌐 Avvio tunnel Cloudflare sulla porta 3000...
echo 💡 Il link apparirà tra 10-15 secondi
echo 💡 Cerca: https://qualcosa.trycloudflare.com
echo.

cloudflared.exe tunnel --url http://localhost:3000

echo.
echo 🎉 TUNNEL COMPLETATO!
echo.
echo 📋 Se vuoi il link fisso https://lenses-loop-begun-car.trycloudflare.com
echo    dimmelo quando questo tunnel funziona!
echo.
pause