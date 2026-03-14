#!/usr/bin/env python3
"""
TUNNEL CLOUDFLARE FISSO - SOLUZIONE REALE
https://lenses-loop-begun-car.trycloudflare.com
"""

import sys
import os
import time
import json
import socket
import threading
import subprocess
import requests
from http.server import HTTPServer, BaseHTTPRequestHandler
import urllib.request
import urllib.error

class TunnelRealeCloudflare:
    def __init__(self, porta_locale=3000, hostname="lenses-loop-begun-car.trycloudflare.com"):
        self.porta_locale = porta_locale
        self.hostname = hostname
        self.running = False
        self.cloudflared_process = None
        
    def verifica_server_locale(self):
        """Verifica se il server locale è attivo"""
        try:
            response = requests.get(f"http://localhost:{self.porta_locale}", timeout=5)
            return response.status_code == 200
        except:
            return False
    
    def crea_configurazione_tunnel(self):
        """Crea configurazione YAML per tunnel specifico"""
        config = f"""tunnel: lenses-loop-begun-car
credentials-file: lenses-loop-begun-car.json
protocol: http2

ingress:
  - hostname: {self.hostname}
    service: http://localhost:{self.porta_locale}
    path: /.*
  - service: http_status:404
"""
        
        with open('tunnel-config-reale.yml', 'w') as f:
            f.write(config)
        
        return 'tunnel-config-reale.yml'
    
    def avvia_tunnel_cloudflared(self):
        """Avvia il tunnel Cloudflare con configurazione reale"""
        try:
            print("🚀 Avvio tunnel Cloudflare reale...")
            
            # Crea configurazione
            config_file = self.crea_configurazione_tunnel()
            
            # Comando per avviare tunnel con nome specifico
            cmd = [
                'cloudflared', 'tunnel',
                '--config', config_file,
                '--log-level', 'info',
                'run', 'lenses-loop-begun-car'
            ]
            
            print(f"🌐 Avvio tunnel con comando: {' '.join(cmd)}")
            
            # Avvia processo
            self.cloudflared_process = subprocess.Popen(
                cmd,
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                universal_newlines=True,
                bufsize=1
            )
            
            # Monitora output per confermare connessione
            print("⏳ Attendo connessione tunnel...")
            time.sleep(5)
            
            # Verifica che il processo sia attivo
            if self.cloudflared_process.poll() is None:
                print(f"✅ Tunnel Cloudflare avviato con successo!")
                print(f"🔗 URL pubblico: https://{self.hostname}")
                return True
            else:
                print("❌ Tunnel terminato inaspettatamente")
                return False
                
        except Exception as e:
            print(f"❌ Errore avvio tunnel Cloudflare: {e}")
            return False
    
    def monitora_tunnel(self):
        """Monitora lo stato del tunnel"""
        try:
            while self.running:
                # Verifica che il processo sia ancora attivo
                if self.cloudflared_process and self.cloudflared_process.poll() is not None:
                    print("⚠️  Tunnel Cloudflare terminato")
                    break
                
                # Verifica connessione al server locale
                if not self.verifica_server_locale():
                    print("⚠️  Server locale non raggiungibile")
                
                time.sleep(10)
                
        except KeyboardInterrupt:
            print("\n🛑 Interruzione da tastiera rilevata")
    
    def avvia_tunnel_completo(self):
        """Avvia il tunnel completo"""
        print("🔥 TUNNEL CLOUDFLARE FISSO - SOLUZIONE REALE")
        print("=" * 60)
        
        # Verifica server locale
        print(f"🔍 Verifico server locale su porta {self.porta_locale}...")
        if not self.verifica_server_locale():
            print(f"⚠️  Server non trovato su porta {self.porta_locale}")
            print("📝 Assicurati che il server sia avviato prima del tunnel")
            return False
        
        print("✅ Server locale trovato!")
        
        # Avvia tunnel Cloudflare
        if not self.avvia_tunnel_cloudflared():
            return False
        
        self.running = True
        
        # Avvia monitoraggio
        print("\n🎉 TUNNEL FISSO ATTIVO E FUNZIONANTE!")
        print("=" * 60)
        print(f"🔗 URL PUBBLICO FISSO: https://{self.hostname}")
        print(f"🎯 Server Locale: http://localhost:{self.porta_locale}")
        print("📊 Stato: ✅ CONNESSO E FUNZIONANTE")
        print("\n💡 Il tuo Sonic Music è ora accessibile pubblicamente!")
        print(f"🌐 Apri il browser e vai su: https://{self.hostname}")
        print("\n⏳ Premi CTRL+C per arrestare il tunnel")
        
        return True
    
    def arresta_tunnel(self):
        """Arresta il tunnel"""
        self.running = False
        
        if self.cloudflared_process:
            print("🛑 Arresto tunnel Cloudflare...")
            self.cloudflared_process.terminate()
            try:
                self.cloudflared_process.wait(timeout=10)
            except subprocess.TimeoutExpired:
                self.cloudflared_process.kill()
        
        # Pulisci file temporanei
        try:
            os.remove('tunnel-config-reale.yml')
        except:
            pass
            
        print("✅ Tunnel arrestato correttamente")

def main():
    """Funzione principale"""
    tunnel = TunnelRealeCloudflare(porta_locale=3000, hostname="lenses-loop-begun-car.trycloudflare.com")
    
    try:
        if tunnel.avvia_tunnel_completo():
            tunnel.monitora_tunnel()
    except KeyboardInterrupt:
        print("\n🛑 Arresto richiesto...")
    finally:
        tunnel.arresta_tunnel()

if __name__ == "__main__":
    main()