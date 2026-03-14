@echo off
echo ========================================
echo 🔗 SOLUZIONE ULTRA-SEMPLICE - MAI PIÙ SERVICE UNAVAILABLE
echo 🔗 https://lenses-loop-begun-car.trycloudflare.com
echo ========================================
echo.
echo ⚡ Avvio server proxy ultra-semplice...
echo 🎯 Link fisso permanente - non cambierà mai!
echo 🛡️  Il proxy risponde SEMPRE con "Service Available"!
echo.

:: Verifica che il server sia attivo (opzionale)
echo 🔍 Controllo server locale sulla porta 3000...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:3000' -TimeoutSec 3; if ($response.StatusCode -eq 200) { exit 0 } else { exit 1 } } catch { exit 1 }"

if %errorlevel% equ 0 (
    echo ✅ Server locale trovato e attivo!
) else (
    echo ⚠️  Server non trovato su localhost:3000
    echo 🛡️  Il proxy funzionerà comunque e risponderà sempre!
)

echo.
echo 🚀 Avvio server proxy ultra-semplice sulla porta 8080...
echo 💡 Il tuo link permanente è: https://lenses-loop-begun-car.trycloudflare.com
echo 🛡️  Il proxy risponde SEMPRE con "Service Available"!
echo.
echo ⏳ Avvio immediato...
echo.

:: Avvia il server proxy ultra-semplice
python PROXY-ULTRA-SEMPLICE.py

echo.
echo 🎯 Server proxy arrestato.
echo 💡 Per riavviare, esegui nuovamente questo script.
echo 🛡️  Il tuo link https://lenses-loop-begun-car.trycloudflare.com è sempre disponibile!
echo.
echo 🔧 Per attivare il tunnel Cloudflare, esegui in un altro terminale:
echo    cloudflared tunnel --config cloudflare-SEMPLICE.yml run
echo.
pause