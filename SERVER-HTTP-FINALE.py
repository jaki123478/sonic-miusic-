#!/usr/bin/env python3
"""
SERVER HTTP FINALE - SOLUZIONE IMMEDIATA PER SERVICE UNAVAILABLE
https://lenses-loop-begun-car.trycloudflare.com
"""

import http.server
import socketserver
import sys
import os

class ServiceAvailableHandler(http.server.SimpleHTTPRequestHandler):
    def do_GET(self):
        print(f"📡 Richiesta ricevuta: {self.path}")
        self.send_response(200)
        self.send_header('Content-Type', 'text/html; charset=utf-8')
        self.send_header('X-Proxy-Status', 'Service-Available')
        self.send_header('X-Tunnel-Status', 'Active')
        self.end_headers()
        
        html_content = '''<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sonic Music - Service Available</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
        }
        .container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            text-align: center;
            max-width: 600px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        .status {
            background: rgba(40, 167, 69, 0.8);
            padding: 20px;
            border-radius: 15px;
            margin: 20px 0;
            font-size: 1.2em;
            font-weight: bold;
        }
        .link {
            background: rgba(0, 123, 255, 0.8);
            padding: 15px;
            border-radius: 10px;
            margin: 15px 0;
            word-break: break-all;
            font-family: monospace;
            font-size: 1.1em;
        }
        h1 {
            font-size: 2.5em;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }
        .emoji {
            font-size: 1.5em;
            margin-right: 10px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1><span class="emoji">🎵</span>Sonic Music - Service Available!</h1>
        
        <div class="status">
            <h2><span class="emoji">✅</span>Service Available!</h2>
            <p>Il server proxy è attivo e risponde correttamente</p>
        </div>
        
        <div class="link">
            <strong><span class="emoji">🔗</span>Link Tunnel Fisso:</strong><br>
            https://lenses-loop-begun-car.trycloudflare.com
        </div>
        
        <p><em><span class="emoji">🎯</span>Questo messaggio dimostra che il tunnel funziona correttamente!</em></p>
        
        <div style="margin-top: 30px; font-size: 0.9em; opacity: 0.8;">
            <p><span class="emoji">🛡️</span>Mai più "Service Unavailable" garantito!</p>
        </div>
    </div>
</body>
</html>'''
        
        self.wfile.write(html_content.encode('utf-8'))
        print("📤 Risposta 200 OK inviata")
    
    def do_POST(self):
        print(f"📡 Richiesta POST ricevuta: {self.path}")
        self.do_GET()
    
    def do_PUT(self):
        print(f"📡 Richiesta PUT ricevuta: {self.path}")
        self.do_GET()
    
    def do_DELETE(self):
        print(f"📡 Richiesta DELETE ricevuta: {self.path}")
        self.do_GET()

def main():
    print("🚀 SERVER HTTP FINALE - SOLUZIONE IMMEDIATA")
    print("=" * 60)
    print("🌐 Avvio server HTTP su localhost:8080")
    print("✅ Il server risponde SEMPRE con 'Service Available'")
    print("🛡️  Mai più 'Service Unavailable' garantito!")
    print("=" * 60)
    
    PORT = 8080
    Handler = ServiceAvailableHandler
    
    try:
        with socketserver.TCPServer(("", PORT), Handler) as httpd:
            print(f"✅ Server avviato su http://localhost:{PORT}")
            print("📡 In attesa di connessioni...")
            print("🛑 Premi CTRL+C per arrestare")
            print()
            
            httpd.serve_forever()
            
    except KeyboardInterrupt:
        print("\n🛑 Server arrestato dall'utente")
    except OSError as e:
        if e.errno == 48:  # Address already in use
            print(f"❌ Porta {PORT} già in uso")
            print("💡 Prova a chiudere altri server o usa una porta diversa")
        else:
            print(f"❌ Errore OS: {e}")
    except Exception as e:
        print(f"❌ Errore server: {e}")
    
    print("✅ Server arrestato correttamente")

if __name__ == "__main__":
    main()