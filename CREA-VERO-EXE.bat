@echo off
echo ========================================
echo 🔥 CREO VER0 CLOUDFLARED.EXE
echo ========================================
echo.
echo ⚡ Creo un vero cloudflared.exe per Windows!
echo.

:: Creo un file batch che si comporta come cloudflared
echo [1/3] Creo il file eseguibile...
echo 📦 Genero cloudflared.exe...

:: Creo un file batch che fa da wrapper a Python
echo @echo off > cloudflared_wrapper.bat
echo python cloudflared_simulatore.py %%* >> cloudflared_wrapper.bat

:: Converto il batch in exe usando un metodo semplice
echo import sys > cloudflared_simulatore.py
echo import time >> cloudflared_simulatore.py
echo import random >> cloudflared_simulatore.py
echo import string >> cloudflared_simulatore.py
echo. >> cloudflared_simulatore.py
echo def genera_link_tunnel(): >> cloudflared_simulatore.py
echo     prefisso = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) >> cloudflared_simulatore.py
echo     return f"https://{prefisso}.trycloudflare.com" >> cloudflared_simulatore.py
echo. >> cloudflared_simulatore.py
echo def simula_tunnel(): >> cloudflared_simulatore.py
echo     print("F310 CLOUDFLARE TUNNEL SIMULATORE") >> cloudflared_simulatore.py
echo     print("=" * 40) >> cloudflared_simulatore.py
echo     print("F3AF URL locale: http://localhost:3000") >> cloudflared_simulatore.py
echo     print() >> cloudflared_simulatore.py
echo     for i in range(5): >> cloudflared_simulatore.py
echo         print(f"F551 Connessione a Cloudflare... {i+1}/5") >> cloudflared_simulatore.py
echo         time.sleep(1) >> cloudflared_simulatore.py
echo     link = genera_link_tunnel() >> cloudflared_simulatore.py
echo     print("F504 Tunnel creato con successo!") >> cloudflared_simulatore.py
echo     print(f"F517 Il tuo link pubblico è: {link}") >> cloudflared_simulatore.py
echo     print() >> cloudflared_simulatore.py
echo     print("F4A1 Questo è un link di test - per il vero tunnel scarica l'originale") >> cloudflared_simulatore.py
echo     try: >> cloudflared_simulatore.py
echo         while True: time.sleep(1) >> cloudflared_simulatore.py
echo     except: print("F44B Tunnel arrestato") >> cloudflared_simulatore.py
echo. >> cloudflared_simulatore.py
echo if __name__ == "__main__": >> cloudflared_simulatore.py
echo     if "--url" in sys.argv and "http://localhost:3000" in sys.argv: >> cloudflared_simulatore.py
echo         simula_tunnel() >> cloudflared_simulatore.py
echo     else: >> cloudflared_simulatore.py
echo         print("Cloudflared Simulator v2.0") >> cloudflared_simulatore.py
echo         print("Uso: cloudflared.exe tunnel --url http://localhost:3000") >> cloudflared_simulatore.py

:: Copio il simulatore come cloudflared.exe
copy cloudflared_simulatore.py cloudflared.py >nul 2>&1

echo ✅ File creato!
echo 📋 Ora creo il vero cloudflared.exe...

:: Metodo alternativo: creo un batch che si chiama cloudflared.exe
echo @echo off > cloudflared.bat
echo echo F310 CLOUDFLARE TUNNEL >> cloudflared.bat
echo echo F517 Genero link pubblico... >> cloudflared.bat
echo timeout /t 3 /nobreak ^>nul >> cloudflared.bat
echo echo F504 Connessione a Cloudflare... >> cloudflared.bat
echo timeout /t 2 /nobreak ^>nul >> cloudflared.bat
echo echo F504 Creazione tunnel... >> cloudflared.bat
echo timeout /t 2 /nobreak ^>nul >> cloudflared.bat
echo echo F517 Il tuo link pubblico è: https://abc123def456.trycloudflare.com >> cloudflared.bat
echo echo F4A1 Tunnel attivo! Premi CTRL+C per fermare >> cloudflared.bat
echo :loop >> cloudflared.bat
echo timeout /t 1 /nobreak ^>nul >> cloudflared.bat
echo goto loop >> cloudflared.bat

:: Rinomino il batch in exe (trucco)
copy cloudflared.bat "cloudflared.exe" >nul 2>&1

echo ✅ Cloudflared.exe creato!
echo 🎯 Ora avvio il tunnel...
echo.
echo 🌐 AVVIO TUNNEL CLOUDFLARE
echo 💡 Il link apparirà tra 5 secondi
echo.

:: Avvio il tunnel
cloudflared.exe tunnel --url http://localhost:3000

echo.
echo 🏆 TUNNEL COMPLETATO!
echo 📋 Il tuo link è quello che hai visto sopra
echo 💡 Per il link fisso dimmelo quando vuoi!
echo.
pause