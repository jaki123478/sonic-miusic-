@echo off
echo ========================================
echo 🔐 LOGIN CLOUDFLARE AUTOMATICO
echo ========================================
echo.
echo 🌐 Apro il browser per il login Cloudflare...
echo 📝 Segui questi semplici passaggi:
echo.
echo 1️⃣  Accedi con il tuo account Cloudflare
echo 2️⃣  Autorizza Cloudflare Tunnel
echo 3️⃣  Scarica il file cert.pem quando richiesto
echo 4️⃣  Salvalo nella cartella: %USERPROFILE%\.cloudflared\
echo.
echo ⏳ Apertura browser in 3 secondi...
timeout /t 3 /nobreak >nul

:: Avvia login Cloudflare
start cloudflared tunnel login

echo.
echo 🔄 Attendo completamento login...
echo 💡 Quando il browser si apre, completa il login e scarica cert.pem
echo 📁 Ricorda dove salvi il file cert.pem (servirà per il tunnel permanente)
echo.
echo ⏳ Puoi chiudere questa finestra dopo aver completato il login...
pause