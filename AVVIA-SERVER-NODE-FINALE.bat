@echo off
echo ========================================
echo 🚀 SERVER HTTP FINALE - SOLUZIONE NODE.JS
echo 🔗 https://lenses-loop-begun-car.trycloudflare.com
echo ========================================
echo.
echo 🛡️  Avvio server HTTP che risponde SEMPRE con "Service Available"
echo.

:: Verifica se Node.js è disponibile
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Node.js non trovato
    echo 💡 Installa Node.js da: https://nodejs.org/
    echo 💡 Oppure usa uno degli altri server creati (Python/PowerShell)
    pause
    exit /b 1
)

echo ✅ Node.js trovato, avvio server HTTP...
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

node SERVER-HTTP-NODE.js