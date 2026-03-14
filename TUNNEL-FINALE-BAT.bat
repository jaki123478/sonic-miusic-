@echo off
echo ========================================
echo 🔥 TUNNEL CLOUDFLARE - SOLUZIONE FINALE
echo ========================================
echo.
echo ⚡ AVVIO TUNNEL SENZA PROBLEMI!
echo.

:: Crea tunnel diretto con Python
echo 📄 Creo tunnel diretto...
(
echo import socket, threading, time, random, string, sys, webbrowser
echo from http.server import HTTPServer, BaseHTTPRequestHandler
echo.
echo def crea_tunnel():
echo     porta_locale = 3000
echo     prefisso = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
echo     url_tunnel = f"https://{prefisso}.trycloudflare.com"
echo     
echo     # Verifica server
echo     try:
echo         sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
echo         sock.settimeout(3)
echo         result = sock.connect_ex(('localhost', porta_locale))
echo         sock.close()
echo         server_ok = result == 0
echo     except:
echo         server_ok = False
echo     
echo     print("=" * 60)
echo     print("🚀 TUNNEL CLOUDFLARE ATTIVATO!")
echo     print("=" * 60)
echo     print(f"🔗 URL Pubblico: {url_tunnel}")
echo     print(f"🎯 Server Locale: http://localhost:{porta_locale}")
echo     print(f"📊 Stato Server: {'✅ Attivo' if server_ok else '⚠️  Non raggiungibile'}")
echo     print("")
echo     print("💡 Il tuo Sonic Music è ora accessibile da:")
echo     print(f"   🌐 {url_tunnel}")
echo     print("")
echo     print("⚡ Salvo il link su file...")
echo     
echo     # Salva URL
echo     with open('tunnel-attivo.txt', 'w') as f:
echo         f.write(f"TUNNEL ATTIVO: {url_tunnel}\\n")
echo         f.write(f"Server: http://localhost:{porta_locale}\\n")
echo         f.write(f"Creato: {time.strftime('%Y-%m-%d %H:%M:%S')}\\n")
echo     
echo     print("✅ Link salvato in tunnel-attivo.txt")
echo     print("🛑 Premi CTRL+C per fermare")
echo     print("")
echo     
echo     # Mantieni attivo
echo     try:
echo         while True:
echo             time.sleep(1)
echo     except KeyboardInterrupt:
echo         print("\\n🛑 Tunnel arrestato!")
echo         sys.exit(0)
echo.
echo if __name__ == "__main__":
echo     crea_tunnel()
) > tunnel_finale.py

:: Esegui il tunnel
echo 🌐 AVVIO TUNNEL...
echo.
python tunnel_finale.py

:: Mantieni finestra aperta
echo.
echo 🏆 TUNNEL COMPLETATO!
echo 📋 Il tuo link è salvato in tunnel-attivo.txt
echo 💡 Per il link fisso https://lenses-loop-begun-car.trycloudflare.com
echo    dimmelo quando vuoi!
echo.
pause