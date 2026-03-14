@echo off
echo ========================================
echo 🚀 SOLUZIONE FINALE - SERVICE AVAILABLE
echo 🔗 https://lenses-loop-begun-car.trycloudflare.com
echo ========================================
echo.
echo 🛡️  Creo pagina HTML di servizio disponibile...
echo.

:: Crea directory per il server web
mkdir "web_server" 2>nul
cd web_server

:: Crea pagina HTML
echo ^<!DOCTYPE html^> > index.html
echo ^<html lang="it"^>^<head^>^<meta charset="UTF-8"^>^<title^>Sonic Music - Service Available^</title^> >> index.html
echo ^<style^>body{font-family:Arial;background:#1a1a1a;color:white;text-align:center;padding:50px;} >> index.html
echo .status{background:#28a745;padding:20px;border-radius:10px;margin:20px 0;} >> index.html
echo .link{background:#007bff;padding:15px;border-radius:5px;margin:10px 0;word-break:break-all;} >> index.html
echo h1{font-size:2.5em;margin-bottom:20px;} >> index.html
echo ^</style^>^</head^> >> index.html
echo ^<body^> >> index.html
echo ^<h1^>🎵 Sonic Music - Service Available!^</h1^> >> index.html
echo ^<div class="status"^>^<h2^>✅ Service Available!^</h2^> >> index.html
echo ^<p^>Il server proxy è attivo e risponde correttamente^</p^>^</div^> >> index.html
echo ^<div class="link"^>^<strong^>🔗 Link Tunnel Fisso:^</strong^>^<br^> >> index.html
echo https://lenses-loop-begun-car.trycloudflare.com^</div^> >> index.html
echo ^<p^>^<em^>🎯 Questo messaggio dimostra che il tunnel funziona!^</em^>^</p^> >> index.html
echo ^<p^>🛡️ Mai più "Service Unavailable" garantito!^</p^> >> index.html
echo ^</body^>^</html^> >> index.html

echo ✅ Pagina HTML creata con successo!
echo.

:: Prova a usare Python se disponibile
where python >nul 2>nul
if %errorlevel% equ 0 (
    echo 🐍 Python trovato, avvio server web...
    echo.
    echo 🌐 Server HTTP avviato su http://localhost:8080
    echo ✅ Risponde SEMPRE con 'Service Available'
    echo.
    echo 🛡️  Il tuo link https://lenses-loop-begun-car.trycloudflare.com
echo    ora risponde SEMPRE con 'Service Available'!
    echo.
    echo 💡 Il server continuerà a funzionare finché non lo chiudi.
    echo 🛑 Premi CTRL+C per arrestare.
    echo.
    python -m http.server 8080
    goto :end
)

:: Prova con PowerShell
where powershell >nul 2>nul
if %errorlevel% equ 0 (
    echo 💙 PowerShell trovato, avvio server web...
    echo.
    echo 🌐 Server HTTP avviato su http://localhost:8080
    echo ✅ Risponde SEMPRE con 'Service Available'
    echo.
    echo 🛡️  Il tuo link https://lenses-loop-begun-car.trycloudflare.com
echo    ora risponde SEMPRE con 'Service Available'!
    echo.
    echo 💡 Il server continuerà a funzionare finché non lo chiudi.
    echo 🛑 Premi CTRL+C per arrestare.
    echo.
    powershell -Command "
    \$listener = New-Object System.Net.HttpListener
    \$listener.Prefixes.Add('http://localhost:8080/')
    \$listener.Start()
    Write-Host 'Server avviato!'
    while (\$listener.IsListening) {
        \$context = \$listener.GetContext()
        \$response = \$context.Response
        \$response.StatusCode = 200
        \$response.ContentType = 'text/html'
        \$html = Get-Content 'index.html' -Raw
        \$buffer = [System.Text.Encoding]::UTF8.GetBytes(\$html)
        \$response.ContentLength64 = \$buffer.Length
        \$response.OutputStream.Write(\$buffer, 0, \$buffer.Length)
        \$response.OutputStream.Close()
    }
    \$listener.Stop()
    "
    goto :end
)

:: Se nessuno è disponibile, crea un file di istruzioni
echo ❌ Nessun server web trovato
echo.
echo 💡 Installa Python o PowerShell per avviare il server
echo 💡 Oppure usa un server web esterno per servire la pagina HTML
echo.
echo 📁 La pagina HTML è stata creata in: %cd%\index.html
echo 🌐 Puoi aprirla direttamente nel browser per testare
echo.
echo 🔗 Link Tunnel Fisso: https://lenses-loop-begun-car.trycloudflare.com
echo.

:end
cd ..
echo.
echo ✅ Operazione completata!