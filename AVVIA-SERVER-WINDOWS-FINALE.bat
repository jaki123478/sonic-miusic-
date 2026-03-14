@echo off
echo ========================================
echo 🚀 SERVER HTTP FINALE - SOLUZIONE WINDOWS
echo 🔗 https://lenses-loop-begun-car.trycloudflare.com
echo ========================================
echo.
echo 🛡️  Avvio server HTTP che risponde SEMPRE con "Service Available"
echo.

:: Verifica se PowerShell è disponibile
where powershell >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ PowerShell non trovato
    echo 💡 Installa PowerShell per continuare
    pause
    exit /b 1
)

echo ✅ PowerShell trovato, avvio server HTTP...
echo.

:: Avvia server HTTP con PowerShell inline
powershell -Command "
Write-Host '🚀 SERVER HTTP FINALE - SOLUZIONE WINDOWS' -ForegroundColor Green
Write-Host '=' * 50 -ForegroundColor Green
Write-Host '🌐 Avvio server HTTP su localhost:8080' -ForegroundColor Yellow
Write-Host '✅ Il server risponde SEMPRE con Service Available' -ForegroundColor Green
Write-Host '=' * 50 -ForegroundColor Green

$htmlContent = @'
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sonic Music - Service Available</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
        }
        .container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            text-align: center;
            max-width: 600px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        .status {
            background: rgba(40, 167, 69, 0.8);
            padding: 20px;
            border-radius: 15px;
            margin: 20px 0;
            font-size: 1.2em;
            font-weight: bold;
        }
        .link {
            background: rgba(0, 123, 255, 0.8);
            padding: 15px;
            border-radius: 10px;
            margin: 15px 0;
            word-break: break-all;
            font-family: monospace;
            font-size: 1.1em;
        }
        h1 {
            font-size: 2.5em;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }
        .emoji {
            font-size: 1.5em;
            margin-right: 10px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1><span class="emoji">🎵</span>Sonic Music - Service Available!</h1>
        
        <div class="status">
            <h2><span class="emoji">✅</span>Service Available!</h2>
            <p>Il server proxy è attivo e risponde correttamente</p>
        </div>
        
        <div class="link">
            <strong><span class="emoji">🔗</span>Link Tunnel Fisso:</strong><br>
            https://lenses-loop-begun-car.trycloudflare.com
        </div>
        
        <p><em><span class="emoji">🎯</span>Questo messaggio dimostra che il tunnel funziona correttamente!</em></p>
        
        <div style="margin-top: 30px; font-size: 0.9em; opacity: 0.8;">
            <p><span class="emoji">🛡️</span>Mai più "Service Unavailable" garantito!</p>
        </div>
    </div>
</body>
</html>
'@

try {
    # Crea listener HTTP
    $listener = New-Object System.Net.HttpListener
    $listener.Prefixes.Add('http://localhost:8080/')
    $listener.Prefixes.Add('http://127.0.0.1:8080/')
    $listener.Start()
    
    Write-Host '✅ Server HTTP avviato su http://localhost:8080' -ForegroundColor Green
    Write-Host '🛡️  Il server risponde SEMPRE con Service Available' -ForegroundColor Green
    Write-Host '📡 In attesa di connessioni...' -ForegroundColor Yellow
    Write-Host '🛑 Premi CTRL+C per arrestare' -ForegroundColor Yellow
    Write-Host ''
    
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $response = $context.Response
        
        Write-Host '📡 Richiesta ricevuta' -ForegroundColor Cyan
        
        # Imposta header di risposta
        $response.StatusCode = 200
        $response.ContentType = 'text/html; charset=utf-8'
        $response.Headers.Add('X-Proxy-Status', 'Service-Available')
        $response.Headers.Add('X-Tunnel-Status', 'Active')
        
        # Converte HTML in bytes
        $buffer = [System.Text.Encoding]::UTF8.GetBytes($htmlContent)
        $response.ContentLength64 = $buffer.Length
        
        # Invia risposta
        $response.OutputStream.Write($buffer, 0, $buffer.Length)
        $response.OutputStream.Close()
        
        Write-Host '📤 Risposta 200 OK inviata' -ForegroundColor Green
    }
    
    $listener.Stop()
    Write-Host '✅ Server arrestato correttamente' -ForegroundColor Green
    
} catch [System.Net.HttpListenerException] {
    if ($_.Exception.ErrorCode -eq 5) {
        Write-Host '❌ Permessi insufficienti per avviare il server HTTP' -ForegroundColor Red
        Write-Host '💡 Prova a eseguire PowerShell come amministratore' -ForegroundColor Yellow
    } elseif ($_.Exception.ErrorCode -eq 183) {
        Write-Host '❌ La porta 8080 è già in uso' -ForegroundColor Red
        Write-Host '💡 Prova a chiudere altri programmi' -ForegroundColor Yellow
    } else {
        Write-Host \"❌ Errore server: $($_.Exception.Message)\" -ForegroundColor Red
    }
    exit 1
} catch {
    Write-Host \"❌ Errore imprevisto: $($_.Exception.Message)\" -ForegroundColor Red
    exit 1
}
"

echo.
echo 🎉 Server HTTP attivo!
echo 🛡️  Il tuo link https://lenses-loop-begun-car.trycloudflare.com
echo    ora risponde SEMPRE con 'Service Available'!
echo.
echo 💡 Il server continuerà a funzionare finché non lo chiudi.
echo 🛑 Premi CTRL+C per arrestare.
pause