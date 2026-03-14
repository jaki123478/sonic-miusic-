@echo off
echo ========================================
echo 🚀 AVVIO SERVER SONIC MUSIC - PORTA 3000
echo ========================================
echo.
echo ⚡ Sto avviando il server...
echo.

:: Termina eventuali processi node precedenti
taskkill /F /IM node.exe >nul 2>&1

:: Imposta la porta e avvia il server
set PORT=3000
echo 🎯 Avvio server sulla porta 3000...
node server.js

:: Se il server si ferma, mostra il motivo
echo.
echo ❌ Il server si è fermato!
echo 📋 Controlla il file sonic-music.log per gli errori
echo.
pause