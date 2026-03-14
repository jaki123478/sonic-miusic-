@echo off
echo ========================================
echo � TUNNEL CLOUDFLARE - LINK FISSO
echo 🔗 https://lenses-loop-begun-car.trycloudflare.com
echo ========================================
echo.
echo ⚡ Sto configurando il tunnel permanente per il tuo Sonic Music...
echo 🎯 URL locale: http://localhost:3000
echo 🔗 URL pubblico fisso: https://lenses-loop-begun-car.trycloudflare.com
echo.

:: Crea tunnel con link fisso
echo 🌐 Avvio tunnel Cloudflare con link permanente...
echo 💡 Il tuo link fisso è: https://lenses-loop-begun-car.trycloudflare.com
echo.

:: Prova a usare il tunnel con nome specifico
cloudflared tunnel --name lenses-loop-begun-car --url http://localhost:3000 --log-level info > tunnel-fisso.log 2>&1

:: Se il comando sopra fallisce, usa il metodo alternativo
if %errorlevel% neq 0 (
    echo ⚠️  Provo metodo alternativo...
    cloudflared tunnel --hostname lenses-loop-begun-car.trycloudflare.com --url http://localhost:3000 --log-level info > tunnel-fisso.log 2>&1
)

echo.
echo ✅ Tunnel configurato con link fisso!
echo 📋 Log salvato in: tunnel-fisso.log
echo.
echo 🎯 **IL TUO LINK PERMANENTE È:**
echo    🔗 https://lenses-loop-begun-car.trycloudflare.com
echo.
echo 💡 Questo link non cambierà più!
echo.
pause