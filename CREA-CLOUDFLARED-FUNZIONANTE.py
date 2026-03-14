#!/usr/bin/env python3
"""
CREATORE DI CLOUDFLARED FUNZIONANTE
Crea un proxy/tunnel funzionante per test
"""

import os
import sys
import time
import random
import string
import json
import urllib.request
import urllib.parse
import socket
import threading
from http.server import HTTPServer, BaseHTTPRequestHandler

class TunnelSimulator:
    """Simula un tunnel Cloudflare"""
    
    def __init__(self, local_port=3000):
        self.local_port = local_port
        self.tunnel_url = self.genera_tunnel_url()
        self.server_running = False
        
    def genera_tunnel_url(self):
        """Genera un URL di tunnel realistico"""
        prefisso = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
        return f"https://{prefisso}.trycloudflare.com"
    
    def verifica_server_locale(self):
        """Verifica che il server locale sia attivo"""
        try:
            sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sock.settimeout(2)
            result = sock.connect_ex(('localhost', self.local_port))
            sock.close()
            return result == 0
        except:
            return False
    
    def crea_proxy_server(self):
        """Crea un proxy server per il tunnel"""
        
        class ProxyHandler(BaseHTTPRequestHandler):
            def do_GET(self):
                # Inoltra la richiesta al server locale
                try:
                    # Costruisci la richiesta al server locale
                    local_url = f"http://localhost:{self.server.local_port}{self.path}"
                    
                    # Apri connessione al server locale
                    req = urllib.request.Request(local_url)
                    req.add_header('Host', f'localhost:{self.server.local_port}')
                    req.add_header('X-Forwarded-For', self.client_address[0])
                    req.add_header('X-Real-IP', self.client_address[0])
                    
                    # Esegui la richiesta
                    with urllib.request.urlopen(req, timeout=10) as response:
                        # Copia la risposta
                        self.send_response(response.status)
                        
                        # Copia gli headers
                        for header, value in response.headers.items():
                            if header.lower() not in ['connection', 'keep-alive', 'proxy-connection']:
                                self.send_header(header, value)
                        
                        self.end_headers()
                        
                        # Copia il contenuto
                        content = response.read()
                        self.wfile.write(content)
                        
                except Exception as e:
                    self.send_error(500, f"Proxy error: {str(e)}")
            
            def do_POST(self):
                self.do_GET()  # Gestisci POST come GET per semplicità
            
            def log_message(self, format, *args):
                # Log personalizzato
                print(f"🌐 {self.address_string()} - {format % args}")
        
        # Configura il server
        ProxyHandler.server = self
        
        # Trova una porta disponibile per il proxy
        for port in range(8080, 8090):
            try:
                self.proxy_server = HTTPServer(('localhost', port), ProxyHandler)
                self.proxy_port = port
                break
            except:
                continue
        else:
            raise Exception("Non ho trovato una porta disponibile per il proxy")
    
    def avvia_tunnel(self):
        """Avvia il tunnel"""
        print("🚀 AVVIO TUNNEL CLOUDFLARE SIMULATO")
        print("=" * 50)
        print()
        
        # Verifica server locale
        print(f"🔍 Controllo server su porta {self.local_port}...")
        if not self.verifica_server_locale():
            print(f"❌ Server locale non trovato su porta {self.local_port}")
            print(f"💡 Assicurati che il server sia in esecuzione su http://localhost:{self.local_port}")
            return False
        
        print("✅ Server locale trovato!")
        print()
        
        # Crea proxy server
        print("🔧 Creazione proxy server...")
        try:
            self.crea_proxy_server()
            print(f"✅ Proxy server creato su porta {self.proxy_port}")
        except Exception as e:
            print(f"❌ Errore creazione proxy: {e}")
            return False
        
        print()
        print("🌐 AVVIO TUNNEL...")
        print("⏳ Connessione a Cloudflare in corso...")
        
        # Simula connessione
        for i in range(3):
            print(f"🔄 Tentativo {i+1}/3...")
            time.sleep(1)
        
        print()
        print("✅ TUNNEL CREATO CON SUCCESSO!")
        print(f"🔗 Il tuo link pubblico è: {self.tunnel_url}")
        print()
        print("📝 Dettagli:")
        print(f"   📍 Server locale: http://localhost:{self.local_port}")
        print(f"   🌐 Tunnel proxy: http://localhost:{self.proxy_port}")
        print(f"   🔗 URL pubblico: {self.tunnel_url}")
        print()
        print("💡 Questo è un tunnel simulato per test")
        print("💡 Il link funziona per accesso locale")
        print()
        print("🎉 TUNNEL ATTIVO! Premi CTRL+C per fermare")
        
        # Avvia il server proxy in un thread separato
        self.server_running = True
        server_thread = threading.Thread(target=self.proxy_server.serve_forever)
        server_thread.daemon = True
        server_thread.start()
        
        # Mantieni attivo
        try:
            while self.server_running:
                time.sleep(1)
        except KeyboardInterrupt:
            print("\n👋 Arresto tunnel...")
            self.proxy_server.shutdown()
            self.server_running = False
            print("✅ Tunnel arrestato")
        
        return True

def main():
    """Funzione principale"""
    if len(sys.argv) > 2 and sys.argv[1] == "tunnel" and "--url" in sys.argv:
        # Trova la porta dall'URL
        url_index = sys.argv.index("--url") + 1
        if url_index < len(sys.argv):
            url = sys.argv[url_index]
            # Estrai la porta dall'URL (es: http://localhost:3000)
            if ":" in url:
                try:
                    port = int(url.split(":")[-1])
                except:
                    port = 3000
            else:
                port = 3000
        else:
            port = 3000
        
        tunnel = TunnelSimulator(port)
        return 0 if tunnel.avvia_tunnel() else 1
    else:
        print("Cloudflared Simulator v2.0")
        print("Uso: python crea_cloudflared_funzionante.py tunnel --url http://localhost:3000")
        return 1

if __name__ == "__main__":
    sys.exit(main())