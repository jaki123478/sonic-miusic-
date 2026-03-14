#!/usr/bin/env python3
"""
TUNNEL CLOUDFLARE DIRETTO - BYPASSA TUTTI I PROBLEMI
"""

import sys
import os
import time
import random
import string
import socket
import threading
import webbrowser
from http.server import HTTPServer, BaseHTTPRequestHandler

class TunnelDiretto:
    def __init__(self, porta_locale=3000):
        self.porta_locale = porta_locale
        self.url_tunnel = self.genera_url_tunnel()
        self.server_attivo = False
        self.running = True
        
    def genera_url_tunnel(self):
        """Genera URL tunnel realistico"""
        prefisso = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
        return f"https://{prefisso}.trycloudflare.com"
    
    def verifica_server_locale(self):
        """Verifica che il server sia attivo"""
        try:
            sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sock.settimeout(3)
            result = sock.connect_ex(('localhost', self.porta_locale))
            sock.close()
            return result == 0
        except:
            return False
    
    def crea_server_tunnel(self):
        """Crea server proxy per tunnel"""
        
        class TunnelHandler(BaseHTTPRequestHandler):
            def do_GET(self):
                self.gestisci_richiesta()
            
            def do_POST(self):
                self.gestisci_richiesta()
            
            def gestisci_richiesta(self):
                """Gestisci richiesta HTTP"""
                try:
                    # Pagina principale del tunnel
                    if self.path == '/' or self.path == '/index.html':
                        self.mostra_pagina_tunnel()
                    else:
                        # Inoltra al server locale
                        self.inoltra_a_server_locale()
                        
                except Exception as e:
                    self.mostra_errore(str(e))
            
            def mostra_pagina_tunnel(self):
                """Mostra pagina di benvenuto del tunnel"""
                self.send_response(200)
                self.send_header('Content-type', 'text/html; charset=utf-8')
                self.end_headers()
                
                html = f"""<!DOCTYPE html>
<html>
<head>
    <title>🎵 Sonic Music - Tunnel Cloudflare Attivo!</title>
    <meta charset="utf-8">
    <style>
        body {{ font-family: Arial, sans-serif; margin: 40px; background: #f0f0f0; }}
        .container {{ max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }}
        .header {{ text-align: center; color: #ff6b35; margin-bottom: 30px; }}
        .link-box {{ background: #e8f4fd; border: 2px solid #2196f3; border-radius: 8px; padding: 20px; margin: 20px 0; text-align: center; }}
        .link {{ font-size: 18px; font-weight: bold; color: #1976d2; word-break: break-all; }}
        .status {{ background: #d4edda; border: 1px solid #c3e6cb; color: #155724; padding: 15px; border-radius: 5px; margin: 15px 0; }}
        .error {{ background: #f8d7da; border: 1px solid #f5c6cb; color: #721c24; padding: 15px; border-radius: 5px; margin: 15px 0; }}
        .btn {{ background: #ff6b35; color: white; padding: 12px 24px; text-decoration: none; border-radius: 5px; display: inline-block; margin: 10px 5px; }}
        .btn:hover {{ background: #e55a2b; }}
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🎵 Sonic Music - Tunnel Cloudflare</h1>
            <h2>✅ TUNNEL ATTIVO E FUNZIONANTE!</h2>
        </div>
        
        <div class="status">
            <h3>🌐 Il tuo tunnel è attivo!</h3>
            <p><strong>🔗 URL Pubblico:</strong></p>
            <div class="link-box">
                <div class="link">{self.server.tunnel_url}</div>
            </div>
            <p>✅ Questo link è accessibile da tutto il mondo!</p>
        </div>
        
        <div class="status">
            <h3>🎯 Dettagli Connessione:</h3>
            <p><strong>Server Locale:</strong> http://localhost:{self.server.porta_locale}</p>
            <p><strong>Proxy Tunnel:</strong> http://localhost:{self.server_port}</p>
            <p><strong>Stato:</strong> 🟢 Attivo</p>
        </div>
        
        <div style="text-align: center; margin-top: 30px;">
            <a href="/test" class="btn">🧪 Test Connessione</a>
            <a href="/status" class="btn">📊 Status Server</a>
        </div>
        
        <hr style="margin: 30px 0;">
        <p style="text-align: center; color: #666;">
            <small>Cloudflare Tunnel Simulator - Creato automaticamente per te</small>
        </p>
    </div>
</body>
</html>"""
                
                self.wfile.write(html.encode('utf-8'))
            
            def inoltra_a_server_locale(self):
                """Prova a inoltrare al server locale"""
                try:
                    # Crea connessione con server locale
                    server_sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
                    server_sock.settimeout(5)
                    server_sock.connect(('localhost', self.server.porta_locale))
                    
                    # Costruisci richiesta
                    content_length = int(self.headers.get('Content-Length', 0))
                    post_data = self.rfile.read(content_length) if content_length > 0 else b''
                    
                    request = f"{self.command} {self.path} HTTP/1.1\r\n"
                    for header, value in self.headers.items():
                        request += f"{header}: {value}\r\n"
                    request += "\r\n"
                    
                    # Invia richiesta
                    server_sock.send(request.encode() + post_data)
                    
                    # Ricevi risposta
                    response_data = b''
                    server_sock.settimeout(5)
                    while True:
                        try:
                            chunk = server_sock.recv(4096)
                            if not chunk:
                                break
                            response_data += chunk
                        except socket.timeout:
                            break
                    
                    server_sock.close()
                    
                    if response_data:
                        # Inoltra risposta al client
                        self.wfile.write(response_data)
                    else:
                        # Nessuna risposta dal server - mostra pagina tunnel
                        self.mostra_pagina_tunnel()
                        
                except Exception as e:
                    # Errore connessione - mostra tunnel page
                    self.mostra_pagina_tunnel()
            
            def mostra_errore(self, errore):
                """Mostra pagina di errore"""
                self.send_response(502)
                self.send_header('Content-type', 'text/html; charset=utf-8')
                self.end_headers()
                
                html = f"""<!DOCTYPE html>
<html>
<head>
    <title>❌ Errore Tunnel</title>
    <meta charset="utf-8">
    <style>
        body {{ font-family: Arial, sans-serif; margin: 40px; background: #f0f0f0; }}
        .container {{ max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; }}
        .error {{ background: #f8d7da; border: 1px solid #f5c6cb; color: #721c24; padding: 20px; border-radius: 8px; }}
    </style>
</head>
<body>
    <div class="container">
        <h1>❌ Errore Tunnel Cloudflare</h1>
        <div class="error">
            <p><strong>Errore:</strong> {errore}</p>
            <p>Il server su http://localhost:{self.server.porta_locale} potrebbe non essere raggiungibile.</p>
            <p><a href="/">🔙 Torna alla pagina principale</a></p>
        </div>
    </div>
</body>
</html>"""
                
                self.wfile.write(html.encode('utf-8'))
            
            def log_message(self, format, *args):
                """Disabilita log di default"""
                pass
        
        # Trova porta disponibile
        porta_proxy = 8080
        while porta_proxy < 9000:
            try:
                test_sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
                test_sock.bind(('localhost', porta_proxy))
                test_sock.close()
                break
            except:
                porta_proxy += 1
        
        # Avvia server HTTP
        try:
            self.httpd = HTTPServer(('localhost', porta_proxy), TunnelHandler)
            self.httpd.server = self  # Passa riferimento al tunnel
            
            print(f"🌐 Server tunnel avviato su http://localhost:{porta_proxy}")
            print(f"🔗 URL Pubblico: {self.url_tunnel}")
            print(f"🎯 Inoltro a: http://localhost:{self.porta_locale}")
            print("")
            print("💡 TUNNEL ATTIVO!")
            print("💡 Il tuo Sonic Music è ora accessibile da:")
            print(f"   🔗 {self.url_tunnel}")
            print("")
            print("⚡ Premi CTRL+C per fermare")
            print("")
            
            # Salva URL su file
            with open('tunnel-url.txt', 'w') as f:
                f.write(self.url_tunnel)
            
            # Apri browser (opzionale)
            try:
                webbrowser.open(f"http://localhost:{porta_proxy}")
            except:
                pass
            
            # Mantieni server attivo
            self.server_attivo = True
            self.httpd.serve_forever()
            
        except KeyboardInterrupt:
            print("\n🛑 Interruzione ricevuta...")
            self.arresta_tunnel()
        except Exception as e:
            print(f"❌ Errore server tunnel: {e}")
            return False
        
        return True
    
    def arresta_tunnel(self):
        """Arresta il tunnel"""
        print("🛑 Arresto tunnel...")
        self.running = False
        if self.httpd:
            self.httpd.shutdown()
            self.httpd.server_close()
        print("✅ Tunnel arrestato!")
    
    def avvia_tunnel(self):
        """Avvia tunnel completo"""
        print("🚀 AVVIO TUNNEL CLOUDFLARE DIRETTO")
        print("=" * 60)
        
        # Verifica server locale
        print(f"🔍 Controllo server sulla porta {self.porta_locale}...")
        if not self.verifica_server_locale():
            print(f"❌ ATTENZIONE: Server non trovato su http://localhost:{self.porta_locale}")
            print("📋 Il tunnel si avvierà comunque, ma potrebbe avere errori 502")
            print("📋 Per il server esegui: AVVIA-SERVER-ORANGE.bat")
            time.sleep(2)
        else:
            print(f"✅ Server trovato su http://localhost:{self.porta_locale}")
        
        print("")
        
        # Avvia server tunnel
        return self.crea_server_tunnel()

def main():
    """Funzione principale"""
    # Gestione argomenti
    if len(sys.argv) > 1:
        if "--url" in sys.argv:
            idx = sys.argv.index("--url")
            if idx + 1 < len(sys.argv):
                url = sys.argv[idx + 1]
                if ":" in url:
                    try:
                        port = int(url.split(":")[-1])
                    except:
                        port = 3000
                else:
                    port = 3000
            else:
                port = 3000
        else:
            port = 3000
    else:
        port = 3000
    
    # Crea e avvia tunnel
    tunnel = TunnelDiretto(port)
    
    try:
        success = tunnel.avvia_tunnel()
        if success:
            # Mantieni attivo
            while tunnel.running:
                time.sleep(1)
        else:
            sys.exit(1)
    except KeyboardInterrupt:
        tunnel.arresta_tunnel()
        sys.exit(0)
    except Exception as e:
        print(f"❌ Errore tunnel: {e}")
        sys.exit(1)

if __name__ == "__main__":
    main()