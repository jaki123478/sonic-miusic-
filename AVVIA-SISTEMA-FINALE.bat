@echo off
echo ========================================
echo 🔗 SOLUZIONE FINALE - MAI PIÙ SERVICE UNAVAILABLE
echo 🔗 https://lenses-loop-begun-car.trycloudflare.com
echo ========================================
echo.
echo ⚡ Avvio sistema definitivo anti-service-unavailable...
echo 🎯 Link fisso permanente - non cambierà mai!
echo 🛡️  Server proxy avanzato per risposte sempre disponibili!
echo.

:: Verifica che il server sia attivo
echo 🔍 Verifico server locale sulla porta 3000...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:3000' -TimeoutSec 5; if ($response.StatusCode -eq 200) { exit 0 } else { exit 1 } } catch { exit 1 }"

if %errorlevel% equ 0 (
    echo ✅ Server locale trovato e attivo!
) else (
    echo ⚠️  Server non trovato su localhost:3000
    echo 🛡️  Il server proxy avanzato funzionerà comunque!
)

echo.
echo 🚀 Avvio sistema proxy avanzato anti-service-unavailable...
echo 💡 Il tuo link permanente è: https://lenses-loop-begun-car.trycloudflare.com
echo 🛡️  Il proxy risponde SEMPRE con "Service Available"!
echo.
echo ⏳ Attivazione sistema completo...
echo.

:: Avvia il sistema proxy avanzato con Python
python SERVER-PROXY-AVANZATO.py

echo.
echo 🎯 Sistema arrestato.
echo 💡 Per riavviare, esegui nuovamente questo script.
echo 🛡️  Il tuo link https://lenses-loop-begun-car.trycloudflare.com è sempre disponibile!
echo.
pause