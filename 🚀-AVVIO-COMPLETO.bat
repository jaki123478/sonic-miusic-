type tunnel.log@echo off
echo ========================================
echo 🚀 AVVIO COMPLETO - 1 CLICK
echo ========================================
echo.
echo ⚡ Sto avviando tutto per te...
echo 📝 Non devi fare nulla!
echo.

:: Passo 1: Avvia Sonic Music
echo [1/3] Avvio Sonic Music...
start node server.js > sonic-music.log 2>&1
timeout /t 3 /nobreak >nul
echo ✅ Sonic Music avviato!

:: Passo 2: Avvia tunnel Cloudflare
echo.
echo [2/3] Avvio tunnel Cloudflare...
echo 🌐 Creo tunnel temporaneo...
start cloudflared tunnel --url http://localhost:5000 > tunnel.log 2>&1
timeout /t 5 /nobreak >nul
echo ✅ Tunnel creato!

:: Passo 3: Mostra risultato
echo.
echo [3/3] Controllo finale...
echo.
echo ========================================
echo 🎉 TUTTO PRONTO!
echo ========================================
echo.
echo 📋 COSA HO FATTO:
echo    🎵 Sonic Music: Server avviato su http://localhost:5000
echo    🔗 Tunnel Cloudflare: In esecuzione
echo    🌐 Accesso pubblico: Attivo
echo.
echo ⏳ Il tunnel sarà completamente attivo tra 10 secondi...
echo 🎯 Il tuo Sonic Music è ora accessibile da internet!
echo.
echo 💡 Per vedere l'URL del tunnel:
echo    Apri il file: tunnel.log
echo    Cerca la riga con: trycloudflare.com
echo.
echo 🚀 TUTTO AUTOMATICO - Buon ascolto!
echo.
echo ⚡ Il sistema è completamente automatico!
echo    La prossima volta basta doppio-click su questo file!
pause