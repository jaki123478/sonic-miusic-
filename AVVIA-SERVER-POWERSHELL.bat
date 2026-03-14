@echo off
echo ========================================
echo 🚀 AVVIA SERVER HTTP POWERSELL - SONIC MUSIC
echo 🔗 https://lenses-loop-begun-car.trycloudflare.com
echo ========================================
echo.

:: Controlla se PowerShell è disponibile
where powershell >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ PowerShell non trovato!
    pause
    exit /b 1
)

echo ✅ PowerShell trovato!
echo 📡 Avvio server HTTP sulla porta 8080...
echo.

:: Crea lo script PowerShell inline
set "psScript=$listener = New-Object System.Net.HttpListener;"
set "psScript=%psScript% $listener.Prefixes.Add('http://+:8080/');"
set "psScript=%psScript% $listener.Start();"
set "psScript=%psScript% Write-Host '🚀 SERVER SONIC MUSIC ATTIVO SU PORTA 8080!' -ForegroundColor Green;"
set "psScript=%psScript% Write-Host '🔗 Link: https://lenses-loop-begun-car.trycloudflare.com' -ForegroundColor Yellow;"
set "psScript=%psScript% Write-Host '📡 In attesa di connessioni...' -ForegroundColor Cyan;"
set "psScript=%psScript% while ($listener.IsListening) {"
set "psScript=%psScript%     $context = $listener.GetContext();"
set "psScript=%psScript%     $request = $context.Request;"
set "psScript=%psScript%     $response = $context.Response;"
set "psScript=%psScript%     Write-Host \"📡 Richiesta ricevuta: $($request.Url)\" -ForegroundColor Magenta;"
set "psScript=%psScript%     $html = '<!DOCTYPE html><html lang=\"it\"><head><meta charset=\"UTF-8\"><meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\"><title>🎵 Sonic Music - Service Available</title><style>*{margin:0;padding:0;box-sizing:border-box;}body{font-family:Segoe UI,Tahoma,Geneva,Verdana,sans-serif;background:linear-gradient(135deg,#667eea 0%,#764ba2 100%);min-height:100vh;color:white;text-align:center;padding:20px;display:flex;align-items:center;justify-content:center;}.container{background:rgba(255,255,255,0.1);backdrop-filter:blur(10px);border-radius:20px;padding:40px;box-shadow:0 8px 32px rgba(0,0,0,0.3);max-width:600px;width:100%;}.status{background:rgba(76,175,80,0.9);padding:20px;border-radius:15px;margin:20px 0;font-size:1.5em;font-weight:bold;animation:pulse 2s infinite;}.link{background:rgba(255,255,255,0.2);padding:15px;border-radius:10px;margin:20px 0;font-size:1.2em;word-break:break-all;}.btn{background:rgba(255,255,255,0.2);border:2px solid white;color:white;padding:15px 30px;border-radius:25px;font-size:1.1em;cursor:pointer;transition:all 0.3s ease;margin:10px;}.btn:hover{background:white;color:#667eea;transform:translateY(-2px);}@keyframes pulse{0%{opacity:1;}50%{opacity:0.8;}100%{opacity:1;}}</style></head><body><div class=\"container\"><div class=\"header\"><h1>🎵 Sonic Music</h1><p>La tua app musicale è ATTIVA e FUNZIONANTE!</p></div><div class=\"status\">✅ SERVICE AVAILABLE - SERVER ATTIVO!</div><div class=\"link\">🔗 Link: https://lenses-loop-begun-car.trycloudflare.com</div><div><button class=\"btn\" onclick=\"copyLink()\">📋 Copia Link</button><button class=\"btn\" onclick=\"shareWhatsApp()\">📱 Condividi</button></div><div style=\"margin-top:30px;font-size:1.1em;\"><p>🎧 L app è pronta per i tuoi amici!</p><p>🚀 Funziona su tutti i dispositivi!</p></div></div><script>function copyLink(){const link=\"https://lenses-loop-begun-car.trycloudflare.com\";navigator.clipboard.writeText(link).then(()=>{alert(\"✅ Link copiato!\")}).catch(()=>{const textArea=document.createElement(\"textarea\");textArea.value=link;document.body.appendChild(textArea);textArea.select();document.execCommand(\"copy\");document.body.removeChild(textArea);alert(\"✅ Link copiato!\")});}function shareWhatsApp(){const message=\"🎵 Hey! Ascolta musica con me su Sonic Music!\\n🔗 Link: https://lenses-loop-begun-car.trycloudflare.com\\n✅ Funziona da cellulare, tablet e PC!\";window.open(\"https://wa.me/?text=\"+encodeURIComponent(message),\"_blank\");}</script></body></html>';"
set "psScript=%psScript%     $buffer = [System.Text.Encoding]::UTF8.GetBytes($html);"
set "psScript=%psScript%     $response.ContentType = 'text/html; charset=utf-8';"
set "psScript=%psScript%     $response.Headers.Add('X-App-Status', 'Sonic-Music-Active');"
set "psScript=%psScript%     $response.Headers.Add('X-Service', 'Available');"
set "psScript=%psScript%     $response.Headers.Add('X-Powered-By', 'PowerShell-Sonic-Music');"
set "psScript=%psScript%     $response.ContentLength64 = $buffer.Length;"
set "psScript=%psScript%     $response.OutputStream.Write($buffer, 0, $buffer.Length);"
set "psScript=%psScript%     $response.OutputStream.Close();"
set "psScript=%psScript%     Write-Host '✅ Risposta inviata con Service Available!' -ForegroundColor Green;"
set "psScript=%psScript% }"

:: Esegui PowerShell
powershell -ExecutionPolicy Bypass -Command "%psScript%"

echo.
echo 🛑 Server arrestato.
pause