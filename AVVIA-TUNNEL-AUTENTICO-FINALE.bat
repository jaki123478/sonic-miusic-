@echo off
echo ========================================
echo 🔗 TUNNEL CLOUDFLARE - LINK FISSO AUTENTICO
echo 🔗 https://lenses-loop-begun-car.trycloudflare.com
echo ========================================
echo.
echo ⚡ Avvio tunnel Cloudflare AUTENTICO con link fisso...
echo 🎯 Questo link non cambierà mai più!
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
echo 🚀 Avvio tunnel Cloudflare AUTENTICO con link fisso...
echo 💡 Il tuo link permanente è: https://lenses-loop-begun-car.trycloudflare.com
echo.
echo ⏳ Connessione a Cloudflare in corso...
echo.

:: Avvia il tunnel autentico con Python
python TUNNEL-AUTENTICO-FINALE.py

echo.
echo 🎯 Tunnel arrestato.
echo 💡 Per riavviare, esegui nuovamente questo script.
echo.
pause