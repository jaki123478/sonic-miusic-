@echo off
echo ========================================
echo 🔍 DIAGNOSTICA AMBIENTE - CONTROLLO COMPLETO
echo ========================================
echo.

echo 🔍 Controllo ambiente Windows...
echo.

echo 1️⃣ Controllo sistema operativo:
ver
echo.

echo 2️⃣ Controllo ambiente PATH:
echo %PATH%
echo.

echo 3️⃣ Controllo variabili ambiente:
echo USERPROFILE: %USERPROFILE%
echo TEMP: %TEMP%
echo.

echo 4️⃣ Controllo directory corrente:
cd
echo.

echo 5️⃣ Controllo file nella directory:
dir
echo.

echo 6️⃣ Controllo processi attivi:
tasklist | findstr /i "python node powershell"
echo.

echo 7️⃣ Controllo porte in uso:
netstat -ano | findstr ":8080"
echo.

echo 8️⃣ Controllo permessi:
echo Sono amministratore?
net session >nul 2>nul
if %errorlevel% equ 0 (
    echo ✅ Sì, hai permessi di amministratore
) else (
    echo ⚠️  No, non hai permessi di amministratore
)
echo.

echo 9️⃣ Controllo antivirus/firewall:
echo Controllo Windows Defender...
sc query windefend | findstr "RUNNING"
if %errorlevel% equ 0 (
    echo ⚠️  Windows Defender è attivo (potrebbe bloccare le porte)
) else (
    echo ✅ Windows Defender non è attivo
)
echo.

echo 🔟 Controllo esecuzione script:
echo Provo a eseguire un comando semplice...
echo Test > test_file.txt 2>nul
if %errorlevel% equ 0 (
    echo ✅ Posso creare file
    del test_file.txt >nul 2>nul
) else (
    echo ❌ Non posso creare file (problemi di permessi?)
)
echo.

echo ========================================
echo 🔧 SOLUZIONI SUGGERITE:
echo ========================================
echo.
echo 💡 Se hai problemi con i server:
echo 1. Prova a eseguire come amministratore
echo 2. Disattiva temporaneamente antivirus/firewall
echo 3. Controlla che la porta 8080 sia libera
echo 4. Prova a usare una porta diversa (8081, 8082, ecc.)
echo.
echo 💡 Alternative immediate:
echo 1. Usa un server web esterno (XAMPP, WAMP, IIS)
echo 2. Apri direttamente il file HTML nel browser
echo 3. Usa un servizio di hosting gratuito
echo.
echo 🔗 Link da testare: https://lenses-loop-begun-car.trycloudflare.com
echo.
pause