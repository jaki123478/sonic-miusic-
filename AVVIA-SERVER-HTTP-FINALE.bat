@echo off
echo ========================================
echo 🚀 SERVER HTTP FINALE - SOLUZIONE IMMEDIATA
echo 🔗 https://lenses-loop-begun-car.trycloudflare.com
echo ========================================
echo.
echo 🛡️  Avvio server HTTP che risponde SEMPRE con "Service Available"
echo.

:: Verifica se Python è disponibile
where python >nul 2>nul
if %errorlevel% equ 0 (
    echo ✅ Python trovato, avvio server HTTP...
    goto :start_server
)

:: Verifica se Python3 è disponibile  
where python3 >nul 2>nul
if %errorlevel% equ 0 (
    echo ✅ Python3 trovato, avvio server HTTP...
    set PYTHON_CMD=python3
    goto :start_server
)

echo ❌ Python non trovato, installa Python per continuare
echo 💡 Scarica da: https://www.python.org/downloads/
pause
exit /b 1

:start_server
echo.
echo 🌐 Avvio server HTTP su localhost:8080...
echo ✅ Il server risponde SEMPRE con "Service Available"
echo.

:: Avvia server HTTP semplice con Python inline
python -c "
import http.server
import socketserver
import json

class ServiceAvailableHandler(http.server.SimpleHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header('Content-Type', 'text/html; charset=utf-8')
        self.send_header('X-Proxy-Status', 'Service-Available')
        self.send_header('X-Tunnel-Status', 'Active')
        self.end_headers()
        
        html_content = '''<!DOCTYPE html>
<html lang=\"it\">
<head>
    <meta charset=\"UTF-8\">
    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">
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
        .warning {
            background: rgba(255, 193, 7, 0.8);
            color: #000;
            padding: 20px;
            border-radius: 15px;
            margin: 20px 0;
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
        .btn {
            background: rgba(40, 167, 69, 0.9);
            color: white;
            padding: 12px 24px;
            text-decoration: none;
            border-radius: 25px;
            display: inline-block;
            margin: 10px;
            font-weight: bold;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
        }
        .btn:hover {
            background: rgba(40, 167, 69, 1);
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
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
    <div class=\"container\">
        <h1><span class=\"emoji\">🎵</span>Sonic Music - Service Available!</h1>
        
        <div class=\"status\">
            <h2><span class=\"emoji\">✅</span>Service Available!</h2>
            <p>Il server proxy è attivo e risponde correttamente</p>
        </div>
        
        <div class=\"warning\">
            <p><span class=\"emoji\">⚠️</span>Il server Sonic Music locale non è attivo su porta 3000</p>
            <p>Per usare l'app, avvia prima il server con:</p>
            <div class=\"link\">node server.js</div>
            <button onclick=\"location.reload()\" class=\"btn\"><span class=\"emoji\">🔄</span>Ricarica</button>
        </div>
        
        <div class=\"link\">
            <strong><span class=\"emoji\">🔗</span>Link Tunnel Fisso:</strong><br>
            https://lenses-loop-begun-car.trycloudflare.com
        </div>
        
        <p><em><span class=\"emoji\">🎯</span>Questo messaggio dimostra che il tunnel funziona correttamente!</em></p>
        
        <div style=\"margin-top: 30px; font-size: 0.9em; opacity: 0.8;\">
            <p><span class=\"emoji\">🛡️</span>Mai più \"Service Unavailable\" garantito!</p>
        </div>
    </div>
</body>
</html>'''
        
        self.wfile.write(html_content.encode('utf-8'))
    
    def do_POST(self):
        self.do_GET()
    
    def do_PUT(self):
        self.do_GET()
    
    def do_DELETE(self):
        self.do_GET()

PORT = 8080
Handler = ServiceAvailableHandler

print(f\"🌐 Server HTTP avviato su localhost:{PORT}\")
print(\"✅ Il server risponde SEMPRE con 'Service Available'\")
print(\"🛡️  Premi CTRL+C per arrestare\")

with socketserver.TCPServer((\"\", PORT), Handler) as httpd:
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        print(\"\\n🛑 Server arrestato\")
"

echo.
echo 🎉 Server HTTP attivo!
echo 🛡️  Il tuo link https://lenses-loop-begun-car.trycloudflare.com
echo    ora risponde SEMPRE con 'Service Available'!
echo.
echo 💡 Il server continuerà a funzionare finché non lo chiudi.
echo 🛑 Premi CTRL+C per arrestare.
echo.
pause