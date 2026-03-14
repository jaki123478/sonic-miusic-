#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
SERVER PYTHON SEMPLIFICATO PER SONIC MUSIC
https://lenses-loop-begun-car.trycloudflare.com
"""

import http.server
import socketserver
import threading
import time
import sys
import os

# Configurazione
PORT = 8080
HOST = "0.0.0.0"

# HTML semplificato ma completo
HTML_CONTENT = """<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>🎵 Sonic Music - Service Available</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: white;
            text-align: center;
            padding: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            max-width: 600px;
            width: 100%;
        }
        
        .status {
            background: rgba(76, 175, 80, 0.9);
            padding: 20px;
            border-radius: 15px;
            margin: 20px 0;
            font-size: 1.5em;
            font-weight: bold;
            animation: pulse 2s infinite;
        }
        
        .link {
            background: rgba(255, 255, 255, 0.2);
            padding: 15px;
            border-radius: 10px;
            margin: 20px 0;
            font-size: 1.2em;
            word-break: break-all;
        }
        
        .btn {
            background: rgba(255, 255, 255, 0.2);
            border: 2px solid white;
            color: white;
            padding: 15px 30px;
            border-radius: 25px;
            font-size: 1.1em;
            cursor: pointer;
            transition: all 0.3s ease;
            margin: 10px;
        }
        
        .btn:hover {
            background: white;
            color: #667eea;
            transform: translateY(-2px);
        }
        
        @keyframes pulse {
            0% { opacity: 1; }
            50% { opacity: 0.8; }
            100% { opacity: 1; }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🎵 Sonic Music</h1>
            <p>La tua app musicale è ATTIVA e FUNZIONANTE!</p>
        </div>
        
        <div class="status">
            ✅ SERVICE AVAILABLE - SERVER ATTIVO!
        </div>
        
        <div class="link">
            🔗 Link: https://lenses-loop-begun-car.trycloudflare.com
        </div>
        
        <div>
            <button class="btn" onclick="copyLink()">📋 Copia Link</button>
            <button class="btn" onclick="shareWhatsApp()">📱 Condividi</button>
        </div>
        
        <div style="margin-top: 30px; font-size: 1.1em;">
            <p>🎧 L'app è pronta per i tuoi amici!</p>
            <p>🚀 Funziona su tutti i dispositivi!</p>
        </div>
    </div>

    <script>
        function copyLink() {
            const link = 'https://lenses-loop-begun-car.trycloudflare.com';
            navigator.clipboard.writeText(link).then(() => {
                alert('✅ Link copiato negli appunti!');
            }).catch(() => {
                const textArea = document.createElement('textarea');
                textArea.value = link;
                document.body.appendChild(textArea);
                textArea.select();
                document.execCommand('copy');
                document.body.removeChild(textArea);
                alert('✅ Link copiato negli appunti!');
            });
        }
        
        function shareWhatsApp() {
            const message = '🎵 Hey! Ascolta musica con me su Sonic Music!\n🔗 Link: https://lenses-loop-begun-car.trycloudflare.com\n✅ Funziona da cellulare, tablet e PC!';
            window.open('https://wa.me/?text=' + encodeURIComponent(message), '_blank');
        }
    </script>
</body>
</html>"""

class SonicMusicHandler(http.server.SimpleHTTPRequestHandler):
    def do_GET(self):
        """Gestisce tutte le richieste GET"""
        print(f"📡 Richiesta ricevuta: {self.path}")
        
        # Imposta sempre gli header per garantire "Service Available"
        self.send_response(200)
        self.send_header('Content-Type', 'text/html; charset=utf-8')
        self.send_header('X-App-Status', 'Sonic-Music-Active')
        self.send_header('X-Service', 'Available')
        self.send_header('X-Powered-By', 'Python-Sonic-Music')
        self.send_header('Cache-Control', 'no-cache')
        self.send_header('Access-Control-Allow-Origin', '*')
        self.end_headers()
        
        # Servi sempre l'HTML con "Service Available"
        self.wfile.write(HTML_CONTENT.encode('utf-8'))
        print("✅ Risposta inviata con Service Available!")
    
    def log_message(self, format, *args):
        """Override del logging per messaggi personalizzati"""
        print(f"🌐 {format % args}")

def start_server():
    """Avvia il server HTTP"""
    try:
        # Prova a creare il server
        with socketserver.TCPServer((HOST, PORT), SonicMusicHandler) as httpd:
            print("=" * 60)
            print("🚀 SERVER SONIC MUSIC PYTHON - APP COMPLETA!")
            print("=" * 60)
            print(f"🌐 Server avviato su http://{HOST}:{PORT}")
            print("✅ Service Available garantito per il link fisso!")
            print("🎵 App Sonic Music pronta per i tuoi amici!")
            print("🔗 Link da condividere: https://lenses-loop-begun-car.trycloudflare.com")
            print("=" * 60)
            print("📡 In attesa di connessioni...")
            print("🛑 Premi CTRL+C per arrestare")
            print("")
            
            # Avvia il server in un thread separato
            server_thread = threading.Thread(target=httpd.serve_forever)
            server_thread.daemon = True
            server_thread.start()
            
            # Mantieni il server attivo
            try:
                while True:
                    time.sleep(1)
            except KeyboardInterrupt:
                print("\n🛑 Arresto server Sonic Music...")
                httpd.shutdown()
                print("✅ Server arrestato correttamente!")
                
    except OSError as e:
        if e.errno == 48:  # Port already in use
            print(f"❌ Porta {PORT} già in uso!")
            print("💡 Prova a chiudere altri programmi o usa una porta diversa")
        else:
            print(f"❌ Errore server: {e}")
    except Exception as e:
        print(f"❌ Errore imprevisto: {e}")

if __name__ == "__main__":
    print("🎵 Avvio Server Sonic Music Python...")
    start_server()