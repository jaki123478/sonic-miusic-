@echo off
echo ========================================
echo 🚀 AVVIO COMPLETO SERVER + TUNNEL
echo ========================================
echo.
echo ⚡ Controllo stato del sistema...
echo.

:: Passo 1: Termina processi precedenti
echo [1/4] Pulizia processi precedenti...
taskkill /F /IM node.exe >nul 2>&1
taskkill /F /IM cloudflared.exe >nul 2>&1
echo ✅ Processi terminati

:: Passo 2: Avvia server Sonic Music
echo.
echo [2/4] Avvio server Sonic Music...
start cmd /k "set PORT=3000 && node server.js"
timeout /t 5 /nobreak >nul
echo ✅ Server avviato su http://localhost:3000

:: Passo 3: Controllo server
echo.
echo [3/4] Controllo server...
powershell -Command "try { Invoke-WebRequest -Uri 'http://localhost:3000' -UseBasicParsing -TimeoutSec 3; Write-Host '✅ Server OK!' } catch { Write-Host '❌ Server non raggiungibile' }"

:: Passo 4: Avvia tunnel
echo.
echo [4/4] Avvio tunnel Cloudflare...
echo 🌐 Creazione tunnel in corso...
echo 💡 Il link apparirà tra 10-15 secondi
echo.
echo 📋 ISTRUZIONI:
echo    1. Il tunnel si sta avviando in un nuovo terminale
echo    2. Cerca il link che finisce con: trycloudflare.com
echo    3. Copia il link per accedere al tuo Sonic Music
echo.

:: Avvia tunnel in un nuovo terminale
start cmd /k "echo 🌐 TUNNEL CLOUDFLARE IN AVVIO... && echo 💡 Attendi 10-15 secondi per il link... && echo. && cloudflared.exe tunnel --url http://localhost:3000 2>nul || echo ❌ Cloudflared non installato. Vedi TUNNEL-GUIDA-RAPIDA.txt"

echo.
echo 🎉 SISTEMA AVVIATO!
echo ========================================
echo 📍 Server locale: http://localhost:3000
echo 🔗 Tunnel: In avvio nel terminale accanto
echo 📖 Guida: TUNNEL-GUIDA-RAPIDA.txt
echo.
echo 💡 Per il link fisso https://lenses-loop-begun-car.trycloudflare.com
echo    chiedimi quando il tunnel temporaneo funziona!
echo.
pause