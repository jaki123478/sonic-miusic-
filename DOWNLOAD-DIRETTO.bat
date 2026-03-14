@echo off
echo ========================================
echo 🚀 DOWNLOAD ULTRA-DIRETTO CLOUDFLARED
echo ========================================
echo.
echo ⚡ Scarico Cloudflared con BITS...
echo 📥 Download in corso...

:: Metodo BITS (Background Intelligent Transfer Service)
powershell -Command "
try {
    Write-Host '📥 Download con BITS...' -ForegroundColor Yellow
    Start-BitsTransfer -Source 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -Destination 'cloudflared.exe' -ErrorAction Stop
    Write-Host '✅ Download completato con BITS!' -ForegroundColor Green
    exit 0
} catch {
    Write-Host '❌ BITS fallito' -ForegroundColor Red
    Write-Host 'Provo con WebClient...' -ForegroundColor Yellow
    try {
        $webClient = New-Object System.Net.WebClient
        $webClient.DownloadFile('https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe', 'cloudflared.exe')
        Write-Host '✅ Download completato con WebClient!' -ForegroundColor Green
        exit 0
    } catch {
        Write-Host '❌ Anche WebClient fallito' -ForegroundColor Red
        exit 1
    }
}
"

if %errorlevel% equ 0 (
    echo ✅ Cloudflared scaricato!
    echo 📏 Verifica dimensione file...
    
    powershell -Command "
    $size = (Get-Item 'cloudflared.exe').Length
    Write-Host \"📊 Dimensione: $size bytes\" -ForegroundColor Cyan
    if ($size -gt 1000000) {
        Write-Host '✅ File valido!' -ForegroundColor Green
    } else {
        Write-Host '❌ File troppo piccolo' -ForegroundColor Red
    }
    "
    
    echo.
    echo 🎯 AVVIO TUNNEL...
    echo 💡 Il link apparirà tra 10-15 secondi
    echo 💡 Cerca: https://qualcosa.trycloudflare.com
    echo.
    cloudflared.exe tunnel --url http://localhost:3000
) else (
    echo ❌ Download fallito
    echo 📋 Procedura manuale:
    echo    1. Vai su: https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/
    echo    2. Scarica cloudflared-windows-amd64.exe
    echo    3. Rinominalo in cloudflared.exe
    echo    4. Esegui: cloudflared.exe tunnel --url http://localhost:3000
)
echo.
pause