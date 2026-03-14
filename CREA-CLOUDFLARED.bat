@echo off
echo ========================================
echo 🔥 CREO CLOUDFLARED MANUALMENTE
echo ========================================
echo.
echo ⚡ Procedura estrema - Creo io cloudflared!
echo.

:: Metodo definitivo - Download diretto con URL specifico
echo [1/3] Download diretto da GitHub...
echo 📥 Scaricando cloudflared.exe...

:: Prova con URL diretto e semplice
powershell -Command "
try {
    Write-Host 'Tentativo con URL diretto...' -ForegroundColor Yellow
    # URL specifico per l'ultima release
    $url = 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe'
    Write-Host \"📥 Download da: $url\" -ForegroundColor Cyan
    
    # Prova con WebClient semplice
    $webClient = New-Object System.Net.WebClient
    $webClient.DownloadFile($url, 'cloudflared.exe')
    
    Write-Host '✅ Download completato!' -ForegroundColor Green
    
    # Verifica dimensione
    if (Test-Path 'cloudflared.exe') {
        $size = (Get-Item 'cloudflared.exe').Length
        Write-Host \"📊 Dimensione: $size bytes\" -ForegroundColor Cyan
        if ($size -gt 1000000) {
            Write-Host '✅ File valido!' -ForegroundColor Green
            exit 0
        } else {
            Write-Host '❌ File troppo piccolo' -ForegroundColor Red
            exit 1
        }
    } else {
        Write-Host '❌ File non trovato' -ForegroundColor Red
        exit 1
    }
} catch {
    Write-Host \"❌ ERRORE: $($_.Exception.Message)\" -ForegroundColor Red
    exit 1
}
"

if %errorlevel% equ 0 (
    echo ✅ Cloudflared creato con successo!
    goto :avvia_tunnel
) else (
    echo ❌ Download automatico fallito
    echo 📋 Procedura manuale IMMEDIATA:
    echo.
    echo 🎯 COPIA E INCOLLA QUESTO URL NEL BROWSER:
    echo    https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe
    echo.
    echo 💾 SALVA COME: cloudflared.exe
    echo 📁 IN CARTELLA: C:\Users\Jaki1\Desktop\sonic miusic\
    echo.
    echo ⚡ DOPO AVERLO SCARICATO:
    echo    1. Rinomina il file in: cloudflared.exe
    echo    2. Copialo in questa cartella
    echo    3. Premi un tasto per continuare...
    pause
    
    :: Verifica se l'utente ha copiato il file
    if exist "cloudflared.exe" (
        echo ✅ File trovato! Proseguo...
        goto :avvia_tunnel
    ) else (
        echo ❌ File ancora non trovato
        echo 📋 Riprova il download manuale
        pause
        exit /b 1
    )
)

:avvia_tunnel
echo.
echo [2/3] Verifica file...
if not exist "cloudflared.exe" (
    echo ❌ File cloudflared.exe non trovato
    pause
    exit /b 1
)

echo ✅ File verificato!

echo [3/3] Avvio tunnel...
echo.
echo 🌐 AVVIO TUNNEL CLOUDFLARE
echo 🎯 Porta: 3000
echo 💡 Il link apparirà tra 10-15 secondi
echo 💡 Cerca: https://qualcosa.trycloudflare.com
echo.
echo 🎉 STAI PER OTTENERE IL TUO LINK PUBBLICO!
echo.

cloudflared.exe tunnel --url http://localhost:3000

echo.
echo 🏆 TUNNEL COMPLETATO!
echo.
echo 📋 IL TUO LINK È: (quello che hai visto sopra)
echo 💡 Per il link fisso https://lenses-loop-begun-car.trycloudflare.com
echo    dimmelo quando vuoi!
echo.
pause