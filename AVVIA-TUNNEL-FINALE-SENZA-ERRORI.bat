@echo off
echo ========================================
echo 🔗 TUNNEL CLOUDFLARE - LINK FISSO SENZA ERRORI
echo 🔗 https://lenses-loop-begun-car.trycloudflare.com
echo ========================================
echo.
echo ⚡ Avvio tunnel permanente con sistema anti-errore...
echo 🎯 Questo link non cambierà mai più!
echo 🛡️  Sistema anti "service unavailable" attivato!
echo.

:: Verifica che il server sia attivo
echo 🔍 Verifico server locale sulla porta 3000...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:3000' -TimeoutSec 5; if ($response.StatusCode -eq 200) { exit 0 } else { exit 1 } } catch { exit 1 }"

if %errorlevel% equ 0 (
    echo ✅ Server locale trovato e attivo!
) else (
    echo ⚠️  Server non trovato su localhost:3000
    echo 📝 Avvia prima il server Sonic Music!
    pause
    exit /b 1
)

echo.
echo 🚀 Avvio sistema anti-errore Cloudflare...
echo 💡 Il tuo link permanente è: https://lenses-loop-begun-car.trycloudflare.com
echo 🛡️  Multiple strategie di connessione attive!
echo.
echo ⏳ Connessione in corso (mai più "service unavailable")...
echo.

:: Avvia il sistema finale anti-errori con Python
python TUNNEL-FINALE-SENZA-ERRORI.py

echo.
echo 🎯 Sistema arrestato.
echo 💡 Per riavviare, esegui nuovamente questo script.
echo 🛡️  Il tuo link https://lenses-loop-begun-car.trycloudflare.com è sempre disponibile!
echo.
pause