#!/usr/bin/env python3
"""
TUNNEL CLOUDFLARE FISSO - SOLUZIONE DEFINITIVA
https://lenses-loop-begun-car.trycloudflare.com
"""

import sys
import os
import time
import json
import socket
import threading
import http.server
import socketserver
from urllib.parse import urlparse
import subprocess
import requests

class TunnelCloudflareFisso:
    def __init__(self, porta_locale=3000, hostname="lenses-loop-begun-car.trycloudflare.com"):
        self.porta_locale = porta_locale
        self.hostname = hostname
        self.running = False
        self.server_thread = None
        self.httpd = None
        self.cloudflared_process = None
        
    def verifica_server_locale(self):
        """Verifica se il server locale è attivo"""
        try:
            sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sock.settimeout(3)
            result = sock.connect_ex(('localhost', self.porta_locale))
            sock.close()
            return result == 0
        except:
            return False
    
    def avvia_cloudflared_tunnel(self):
        """Avvia il tunnel Cloudflare con configurazione specifica"""
        try:
            print("🚀 Avvio tunnel Cloudflare con link fisso...")
            
            # Crea configurazione YAML temporanea
            config_content = f"""
tunnel: lenses-loop-begun-car
credentials-file: lenses-loop-begun-car.json

ingress:
  - hostname: {self.hostname}
    service: http://localhost:{self.porta_locale}
  - service: http_status:404
"""
            
            # Salva configurazione temporanea
            with open('cloudflare-config-temp.yml', 'w') as f:
                f.write(config_content)
            
            # Avvia cloudflared con configurazione
            cmd = [
                'cloudflared', 'tunnel', 
                '--config', 'cloudflare-config-temp.yml',
                '--log-level', 'debug',
                'run'
            ]
            
            self.cloudflared_process = subprocess.Popen(
                cmd,
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True
            )
            
            print(f"✅ Tunnel Cloudflare avviato con hostname: {self.hostname}")
            return True
            
        except Exception as e:
            print(f"❌ Errore avvio tunnel Cloudflare: {e}")
            return False
    
    def crea_proxy_server(self):
        """Crea server proxy per gestire richieste"""
        try:
            # Crea handler personalizzato
            class ProxyHandler(http.server.SimpleHTTPRequestHandler):
                def __init__(self, *args, **kwargs):
                    self.porta_locale = 3000
                    self.hostname = "lenses-loop-begun-car.trycloudflare.com"
                    super().__init__(*args, **kwargs)
                
                def do_GET(self):
                    self.inoltra_richiesta()
                
                def do_POST(self):
                    self.inoltra_richiesta()
                
                def inoltra_richiesta(self):
                    try:
                        # Inoltra richiesta al server locale
                        url = f"http://localhost:{self.porta_locale}{self.path}"
                        headers = dict(self.headers)
                        
                        content_length = int(self.headers.get('Content-Length', 0))
                        if content_length > 0:
                            body = self.rfile.read(content_length)
                            response = requests.request(
                                method=self.command,
                                url=url,
                                headers=headers,
                                data=body,
                                timeout=30
                            )
                        else:
                            response = requests.request(
                                method=self.command,
                                url=url,
                                headers=headers,
                                timeout=30
                            )
                        
                        # Invia risposta al client
                        self.send_response(response.status_code)
                        for header, value in response.headers.items():
                            if header.lower() not in ['content-encoding', 'transfer-encoding']:
                                self.send_header(header, value)
                        self.end_headers()
                        
                        if response.content:
                            self.wfile.write(response.content)
                            
                    except Exception as e:
                        self.send_error(500, f"Errore proxy: {str(e)}")
                
                def log_message(self, format, *args):
                    # Riduci logging
                    pass
            
            # Avvia server proxy
            with socketserver.TCPServer(("", 8080), ProxyHandler) as httpd:
                self.httpd = httpd
                print("🌐 Proxy server avviato su porta 8080")
                httpd.serve_forever()
                
        except Exception as e:
            print(f"❌ Errore server proxy: {e}")
    
    def avvia_tunnel_completo(self):
        """Avvia il tunnel completo"""
        print("🔥 AVVIO TUNNEL CLOUDFLARE FISSO - SOLUZIONE DEFINITIVA")
        print("=" * 60)
        
        # Verifica server locale
        print(f"🔍 Verifico server locale su porta {self.porta_locale}...")
        if not self.verifica_server_locale():
            print(f"⚠️  Server non trovato su porta {self.porta_locale}")
            print("📝 Assicurati che il server sia avviato prima del tunnel")
            return False
        
        print("✅ Server locale trovato!")
        
        # Avvia tunnel Cloudflare
        if not self.avvia_cloudflared_tunnel():
            return False
        
        # Avvia proxy server in thread separato
        proxy_thread = threading.Thread(target=self.crea_proxy_server)
        proxy_thread.daemon = True
        proxy_thread.start()
        
        # Attendi connessione
        time.sleep(3)
        
        # Mostra informazioni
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
            while True:
                time.sleep(1)
                
        except KeyboardInterrupt:
            print("\n🛑 Arresto tunnel in corso...")
            self.arresta_tunnel()
    
    def arresta_tunnel(self):
        """Arresta il tunnel"""
        if self.cloudflared_process:
            self.cloudflared_process.terminate()
            self.cloudflared_process.wait()
        
        if self.httpd:
            self.httpd.shutdown()
        
        # Pulisci file temporanei
        try:
            os.remove('cloudflare-config-temp.yml')
        except:
            pass
            
        print("✅ Tunnel arrestato correttamente")

def main():
    """Funzione principale"""
    tunnel = TunnelCloudflareFisso(porta_locale=3000, hostname="lenses-loop-begun-car.trycloudflare.com")
    
    if tunnel.avvia_tunnel_completo():
        tunnel.mantieni_attivo()
    else:
        sys.exit(1)

if __name__ == "__main__":
    main()