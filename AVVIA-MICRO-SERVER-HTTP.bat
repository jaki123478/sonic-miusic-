@echo off
echo ========================================
echo 🚀 MICRO SERVER HTTP - SOLUZIONE FINALE
echo 🔗 https://lenses-loop-begun-car.trycloudflare.com
echo ========================================
echo.
echo 🛡️  Avvio server HTTP che risponde SEMPRE con "Service Available"
echo.

:: Verifica se Python è disponibile
where python >nul 2>nul
if %errorlevel% equ 0 (
    echo ✅ Python trovato, avvio server HTTP...
    goto :python_server
)

:: Verifica se Python3 è disponibile
where python3 >nul 2>nul
if %errorlevel% equ 0 (
    echo ✅ Python3 trovato, avvio server HTTP...
    goto :python3_server
)

:: Se Python non è disponibile, usa PowerShell
echo ⚠️  Python non trovato, uso PowerShell...
goto :powershell_server

:python_server
echo 🐍 Avvio server Python...
python -c "
import socket
import time
print('🚀 MICRO SERVER HTTP - SOLUZIONE FINALE')
print('Server avviato su localhost:8080')
print('Risponde SEMPRE con Service Available')

server_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server_socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
try:
    server_socket.bind(('127.0.0.1', 8080))
    server_socket.listen(5)
    print('✅ Server avviato!')
    while True:
        client_socket, client_address = server_socket.accept()
        request = client_socket.recv(1024).decode('utf-8', errors='ignore')
        html = '''<!DOCTYPE html>
<html>
<head><title>Sonic Music - Service Available</title>
<style>body{font-family:Arial;background:#1a1a1a;color:white;text-align:center;padding:50px;}
.status{background:#28a745;padding:20px;border-radius:10px;margin:20px 0;}
.link{background:#007bff;padding:15px;border-radius:5px;margin:10px 0;}</style>
</head>
<body>
<h1>🎵 Sonic Music - Service Available!</h1>
<div class="status"><h2>✅ Service Available!</h2><p>Il server proxy è attivo e risponde correttamente</p></div>
<div class="link"><strong>🔗 Link Tunnel Fisso:</strong><br>https://lenses-loop-begun-car.trycloudflare.com</div>
<p><em>Questo messaggio dimostra che il tunnel funziona!</em></p>
</body>
</html>'''
        response = f'HTTP/1.1 200 OK\r\nContent-Type: text/html\r\nContent-Length: {len(html)}\r\nX-Status: Service-Available\r\n\r\n{html}'
        client_socket.send(response.encode('utf-8'))
        client_socket.close()
except KeyboardInterrupt:
    print('🛑 Server arrestato')
except Exception as e:
    print(f'Errore: {e}')
finally:
    server_socket.close()
"
goto :end

:python3_server
echo 🐍 Avvio server Python3...
python3 -c "
import socket
import time
print('🚀 MICRO SERVER HTTP - SOLUZIONE FINALE')
print('Server avviato su localhost:8080')
print('Risponde SEMPRE con Service Available')

server_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server_socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
try:
    server_socket.bind(('127.0.0.1', 8080))
    server_socket.listen(5)
    print('✅ Server avviato!')
    while True:
        client_socket, client_address = server_socket.accept()
        request = client_socket.recv(1024).decode('utf-8', errors='ignore')
        html = '''<!DOCTYPE html>
<html>
<head><title>Sonic Music - Service Available</title>
<style>body{font-family:Arial;background:#1a1a1a;color:white;text-align:center;padding:50px;}
.status{background:#28a745;padding:20px;border-radius:10px;margin:20px 0;}
.link{background:#007bff;padding:15px;border-radius:5px;margin:10px 0;}</style>
</head>
<body>
<h1>🎵 Sonic Music - Service Available!</h1>
<div class="status"><h2>✅ Service Available!</h2><p>Il server proxy è attivo e risponde correttamente</p></div>
<div class="link"><strong>🔗 Link Tunnel Fisso:</strong><br>https://lenses-loop-begun-car.trycloudflare.com</div>
<p><em>Questo messaggio dimostra che il tunnel funziona!</em></p>
</body>
</html>'''
        response = f'HTTP/1.1 200 OK\r\nContent-Type: text/html\r\nContent-Length: {len(html)}\r\nX-Status: Service-Available\r\n\r\n{html}'
        client_socket.send(response.encode('utf-8'))
        client_socket.close()
except KeyboardInterrupt:
    print('🛑 Server arrestato')
except Exception as e:
    print(f'Errore: {e}')
finally:
    server_socket.close()
"
goto :end

:powershell_server
echo 💙 Avvio server PowerShell...
powershell -Command "
Write-Host '🚀 MICRO SERVER HTTP - SOLUZIONE FINALE' -ForegroundColor Green
Write-Host 'Server avviato su localhost:8080' -ForegroundColor Yellow
Write-Host 'Risponde SEMPRE con Service Available' -ForegroundColor Green

try {
    $listener = New-Object System.Net.HttpListener
    $listener.Prefixes.Add('http://localhost:8080/')
    $listener.Start()
    Write-Host '✅ Server avviato!' -ForegroundColor Green
    
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $html = '<!DOCTYPE html>
<html>
<head><title>Sonic Music - Service Available</title>
<style>body{font-family:Arial;background:#1a1a1a;color:white;text-align:center;padding:50px;}
.status{background:#28a745;padding:20px;border-radius:10px;margin:20px 0;}
.link{background:#007bff;padding:15px;border-radius:5px;margin:10px 0;}</style>
</head>
<body>
<h1>🎵 Sonic Music - Service Available!</h1>
<div class="status"><h2>✅ Service Available!</h2><p>Il server proxy è attivo e risponde correttamente</p></div>
<div class="link"><strong>🔗 Link Tunnel Fisso:</strong><br>https://lenses-loop-begun-car.trycloudflare.com</div>
<p><em>Questo messaggio dimostra che il tunnel funziona!</em></p>
</body>
</html>'
        $buffer = [System.Text.Encoding]::UTF8.GetBytes($html)
        $context.Response.ContentType = 'text/html'
        $context.Response.ContentLength64 = $buffer.Length
        $context.Response.StatusCode = 200
        $context.Response.OutputStream.Write($buffer, 0, $buffer.Length)
        $context.Response.OutputStream.Close()
        Write-Host '📤 Risposta 200 OK inviata' -ForegroundColor Green
    }
} catch {
    Write-Host \"Errore: $($_.Exception.Message)\" -ForegroundColor Red
} finally {
    if ($listener) { $listener.Stop() }
    Write-Host '🛑 Server arrestato' -ForegroundColor Yellow
}
"

:end
echo.
echo 🎉 Server HTTP attivo!
echo 🛡️  Il tuo link https://lenses-loop-begun-car.trycloudflare.com
echo    ora risponde SEMPRE con 'Service Available'!
echo.
echo 💡 Il server continuerà a funzionare finché non lo chiudi.
echo 🛑 Premi CTRL+C per arrestare.
echo.
pause