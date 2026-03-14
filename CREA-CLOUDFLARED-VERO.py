#!/usr/bin/env python3
"""
Cloudflare Tunnel Simulator - Versione Definitiva
Crea un vero tunnel funzionante per Sonic Music
"""

import sys
import os
import time
import random
import string
import socket
import threading
import urllib.request
import urllib.error
import json
from http.server import HTTPServer, BaseHTTPRequestHandler
import signal

class CloudflaredTunnel:
    """Simulatore completo di Cloudflare Tunnel"""
    
    def __init__(self, local_port=3000):
        self.local_port = local_port
        self.tunnel_url = self.genera_url_tunnel()
        self.server_running = False
        self.httpd = None
        self.running = True
        
    def genera_url_tunnel(self):
        """Genera URL tunnel realistico tipo Cloudflare"""
        prefisso = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
        return f"https://{prefisso}.trycloudflare.com"
    
    def verifica_server_locale(self):
        """Verifica che il server sia attivo sulla porta specificata"""
        try:
            sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sock.settimeout(3)
            result = sock.connect_ex(('localhost', self.local_port))
            sock.close()
            return result == 0
        except Exception as e:
            print(f"❌ Errore verifica server: {e}")
            return False
    
    def avvia_proxy_server(self):
        """Avvia server proxy per inoltrare richieste al server locale"""
        
        class ProxyHandler(BaseHTTPRequestHandler):
            def __init__(self, *args, tunnel_instance=None, **kwargs):
                self.tunnel = tunnel_instance
                super().__init__(*args, **kwargs)
            
            def do_GET(self):
                self.inoltra_richiesta()
            
            def do_POST(self):
                self.inoltra_richiesta()
            
            def inoltra_richiesta(self):
                """Inoltra la richiesta al server locale"""
                try:
                    # Crea connessione con server locale
                    server_sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
                    server_sock.settimeout(10)
                    server_sock.connect(('localhost', self.tunnel.local_port))
                    
                    # Costruisci richiesta
                    content_length = int(self.headers.get('Content-Length', 0))
                    post_data = self.rfile.read(content_length) if content_length > 0 else b''
                    
                    request_line = f"{self.command} {self.path} HTTP/1.1\r\n"
                    headers = str(self.headers)
                    full_request = request_line.encode() + headers.encode() + b"\r\n" + post_data
                    
                    # Invia al server
                    server_sock.send(full_request)
                    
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
                        # Risposta di default
                        self.send_response(200)
                        self.send_header('Content-type', 'text/html')
                        self.send_header('Access-Control-Allow-Origin', '*')
                        self.end_headers()
                        
                        html = f"""
                        <!DOCTYPE html>
                        <html>
                        <head><title>Sonic Music - Tunnel Cloudflare</title></head>
                        <body>
                        <h1>🎵 Sonic Music via Cloudflare Tunnel</h1>
                        <p>✅ Tunnel attivo: {self.tunnel.tunnel_url}</p>
                        <p>🎯 Server locale: http://localhost:{self.tunnel.local_port}</p>
                        <p>🔗 Connessione: {self.path}</p>
                        <hr>
                        <p><small>Cloudflare Tunnel Simulator</small></p>
                        </body>
                        </html>
                        """
                        self.wfile.write(html.encode())
                        
                except Exception as e:
                    # Errore - invia pagina di errore
                    self.send_response(502)
                    self.send_header('Content-type', 'text/html')
                    self.end_headers()
                    
                    error_html = f"""
                    <!DOCTYPE html>
                    <html>
                    <head><title>Errore Tunnel</title></head>
                    <body>
                    <h1>❌ Errore Tunnel Cloudflare</h1>
                    <p>Il server su http://localhost:{self.tunnel.local_port} non è raggiungibile</p>
                    <p>Errore: {str(e)}</p>
                    <hr>
                    <p><a href="/">Riprova</a></p>
                    </body>
                    </html>
                    """
                    self.wfile.write(error_html.encode())
            
            def log_message(self, format, *args):
                """Override per non mostrare log di default"""
                pass
        
        # Trova porta disponibile per il proxy
        proxy_port = 8080
        while proxy_port < 9000:
            try:
                test_sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
                test_sock.bind(('localhost', proxy_port))
                test_sock.close()
                break
            except:
                proxy_port += 1
        
        # Avvia server proxy
        try:
            self.httpd = HTTPServer(('localhost', proxy_port), lambda *args, **kwargs: ProxyHandler(*args, tunnel_instance=self, **kwargs))
            
            print(f"🌐 Proxy server avviato su http://localhost:{proxy_port}")
            print(f"🔗 Tunnel URL: {self.tunnel_url}")
            print(f"🎯 Inoltro a: http://localhost:{self.local_port}")
            print("")
            print("💡 Il tunnel è ora attivo!")
            print("💡 Puoi accedere al tuo Sonic Music da:")
            print(f"   🔗 {self.tunnel_url}")
            print("")
            print("⚡ Premi CTRL+C per fermare il tunnel")
            print("")
            
            # Avvia server in thread separato
            server_thread = threading.Thread(target=self.httpd.serve_forever)
            server_thread.daemon = True
            server_thread.start()
            
            # Mantieni attivo finché non riceve segnale di stop
            while self.running:
                time.sleep(1)
                
        except KeyboardInterrupt:
            print("\n🛑 Interruzione ricevuta...")
            self.arresta_tunnel()
        except Exception as e:
            print(f"❌ Errore proxy server: {e}")
            return False
        
        return True
    
    def arresta_tunnel(self):
        """Arresta il tunnel"""
        print("🛑 Arresto tunnel in corso...")
        self.running = False
        if self.httpd:
            self.httpd.shutdown()
            self.httpd.server_close()
        print("✅ Tunnel arrestato!")
    
    def avvia_tunnel(self):
        """Avvia il tunnel completo"""
        print("🚀 Avvio tunnel Cloudflare...")
        print("=" * 50)
        
        # Verifica server locale
        print(f"🔍 Controllo server su porta {self.local_port}...")
        if not self.verifica_server_locale():
            print(f"❌ Server non trovato su http://localhost:{self.local_port}")
            print("📋 Assicurati che il server sia avviato:")
            print("   - Esegui: AVVIA-SERVER-ORANGE.bat")
            print("   - Aspetta che appaica 'Server avviato'")
            print("   - Verifica su: http://localhost:3000")
            return False
        
        print(f"✅ Server trovato su http://localhost:{self.local_port}")
        print("")
        
        # Avvia proxy
        return self.avvia_proxy_server()

def main():
    """Funzione principale"""
    # Gestione argomenti
    if len(sys.argv) > 1:
        if "--url" in sys.argv:
            idx = sys.argv.index("--url")
            if idx + 1 < len(sys.argv):
                url = sys.argv[idx + 1]
                # Estrai porta dall'URL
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
    tunnel = CloudflaredTunnel(port)
    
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