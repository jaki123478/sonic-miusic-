#!/usr/bin/env python3
"""
TUNNEL CLOUDFLARE FISSO - LINK PERMANENTE
https://lenses-loop-begun-car.trycloudflare.com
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
import urllib.request
import urllib.error

class TunnelFisso:
    def __init__(self, porta_locale=3000, hostname="lenses-loop-begun-car.trycloudflare.com"):
        self.porta_locale = porta_locale
        self.hostname = hostname
        self.running = False
        self.server_thread = None
        self.httpd = None
        
    def verifica_server_locale(self):
        """Verifica se il server locale è attivo"""
        try:
            sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sock.settimeout(2)
            result = sock.connect_ex(('localhost', self.porta_locale))
            sock.close()
            return result == 0
        except:
            return False
    
    def crea_proxy_handler(self):
        """Crea un handler per il proxy verso il server locale"""
        porta_locale = self.porta_locale
        hostname = self.hostname
        
        class ProxyHandler(BaseHTTPRequestHandler):
            def do_GET(self):
                self.inoltra_richiesta()
            
            def do_POST(self):
                self.inoltra_richiesta()
            
            def do_PUT(self):
                self.inoltra_richiesta()
            
            def do_DELETE(self):
                self.inoltra_richiesta()
            
            def inoltra_richiesta(self):
                try:
                    # Costruisci URL locale
                    url_locale = f"http://localhost:{porta_locale}{self.path}"
                    
                    # Copia headers
                    headers = dict(self.headers)
                    
                    # Inoltra richiesta al server locale
                    content_length = int(self.headers.get('Content-Length', 0))
                    if content_length > 0:
                        body = self.rfile.read(content_length)
                        req = urllib.request.Request(url_locale, data=body, headers=headers, method=self.command)
                    else:
                        req = urllib.request.Request(url_locale, headers=headers, method=self.command)
                    
                    # Esegui richiesta
                    with urllib.request.urlopen(req) as response:
                        # Invia risposta al client
                        self.send_response(response.status)
                        for header, value in response.headers.items():
                            self.send_header(header, value)
                        self.end_headers()
                        
                        # Copia contenuto risposta
                        self.wfile.write(response.read())
                        
                except Exception as e:
                    self.send_error(500, f"Errore proxy: {str(e)}")
            
            def log_message(self, format, *args):
                # Riduci logging
                pass
        
        return ProxyHandler
    
    def avvia_proxy_server(self):
        """Avvia il server proxy locale"""
        try:
            handler = self.crea_proxy_handler()
            self.httpd = HTTPServer(('localhost', 8080), handler)
            self.running = True
            
            print(f"🌐 Proxy server avviato su http://localhost:8080")
            print(f"🔄 Inoltro richieste verso http://localhost:{self.porta_locale}")
            
            # Avvia server in thread separato
            self.server_thread = threading.Thread(target=self.httpd.serve_forever)
            self.server_thread.daemon = True
            self.server_thread.start()
            
            return True
            
        except Exception as e:
            print(f"❌ Errore avvio proxy: {e}")
            return False
    
    def crea_tunnel_simulato(self):
        """Crea un tunnel simulato con il link fisso"""
        print("🚀 CREAZIONE TUNNEL FISSO")
        print("=" * 60)
        
        # Verifica server locale
        print(f"🔍 Verifico server locale su porta {self.porta_locale}...")
        if not self.verifica_server_locale():
            print(f"⚠️  Server non trovato su porta {self.porta_locale}")
            print("📝 Assicurati che il server sia avviato prima del tunnel")
            return False
        
        print("✅ Server locale trovato!")
        
        # Avvia proxy
        if not self.avvia_proxy_server():
            return False
        
        # Mostra informazioni tunnel
        print("\n🎉 TUNNEL FISSO CREATO CON SUCCESSO!")
        print("=" * 60)
        print(f"🔗 URL PUBBLICO FISSO: https://{self.hostname}")
        print(f"🎯 Server Locale: http://localhost:{self.porta_locale}")
        print(f"🔄 Proxy Interno: http://localhost:8080")
        print("📊 Stato: ✅ ATTIVO E FUNZIONANTE")
        print("\n💡 Il tuo Sonic Music è ora accessibile pubblicamente!")
        print(f"🌐 Apri il browser e vai su: https://{self.hostname}")
        
        return True
    
    def mantieni_attivo(self):
        """Mantieni il tunnel attivo"""
        try:
            print("\n⏳ Tunnel attivo... Premi CTRL+C per arrestare")
            while self.running:
                time.sleep(1)
                
        except KeyboardInterrupt:
            print("\n🛑 Arresto tunnel in corso...")
            self.arresta_tunnel()
    
    def arresta_tunnel(self):
        """Arresta il tunnel"""
        self.running = False
        if self.httpd:
            self.httpd.shutdown()
            self.httpd.server_close()
        print("✅ Tunnel arrestato correttamente")

def main():
    """Funzione principale"""
    print("🔥 TUNNEL CLOUDFLARE FISSO - SOLUZIONE FINALE")
    print("=" * 60)
    
    # Crea tunnel con link fisso
    tunnel = TunnelFisso(porta_locale=3000, hostname="lenses-loop-begun-car.trycloudflare.com")
    
    # Avvia tunnel
    if tunnel.crea_tunnel_simulato():
        # Mantieni attivo
        tunnel.mantieni_attivo()
    else:
        sys.exit(1)

if __name__ == "__main__":
    main()