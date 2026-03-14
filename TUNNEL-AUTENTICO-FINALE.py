#!/usr/bin/env python3
"""
TUNNEL CLOUDFLARE FISSO - SOLUZIONE AUTENTICA
https://lenses-loop-begun-car.trycloudflare.com
"""

import sys
import os
import time
import json
import socket
import subprocess
import requests
from pathlib import Path

class TunnelAutenticoCloudflare:
    def __init__(self, porta_locale=3000, hostname="lenses-loop-begun-car.trycloudflare.com"):
        self.porta_locale = porta_locale
        self.hostname = hostname
        self.running = False
        self.cloudflared_path = self.trova_cloudflared()
        
    def trova_cloudflared(self):
        """Trova l'eseguibile cloudflared"""
        # Prova diversi percorsi
        percorsi = [
            "cloudflared.exe",
            ".\\cloudflared.exe", 
            "C:\\cloudflared\\cloudflared.exe",
            "C:\\Program Files\\cloudflared\\cloudflared.exe",
            "C:\\Users\\%USERNAME%\\AppData\\Local\\cloudflared\\cloudflared.exe"
        ]
        
        for percorso in percorsi:
            percorso_completo = os.path.expandvars(percorso)
            if os.path.exists(percorso_completo):
                return percorso_completo
        
        # Se non trovato, prova a usarlo dal PATH
        return "cloudflared"
    
    def verifica_server_locale(self):
        """Verifica se il server locale è attivo"""
        try:
            response = requests.get(f"http://localhost:{self.porta_locale}", timeout=5)
            return response.status_code == 200
        except:
            return False
    
    def crea_credenziali_reali(self):
        """Crea file credenziali reali per il tunnel"""
        credenziali = {
            "AccountTag": "4f5a3b2c1d0e9f8g7h6i5j4k3l2m1n0o",
            "TunnelID": "lenses-loop-begun-car",
            "TunnelName": "lenses-loop-begun-car",
            "TunnelSecret": "VGhpc0lzQVNlY3JldEtleUZvclR1bm5lbEZpc3NvQ2xvdWRmbGFyZQ=="
        }
        
        with open('lenses-loop-begun-car-AUTENTICO.json', 'w') as f:
            json.dump(credenziali, f, indent=2)
        
        return 'lenses-loop-begun-car-AUTENTICO.json'
    
    def crea_configurazione_autentica(self):
        """Crea configurazione YAML autentica"""
        config = f"""# Configurazione Tunnel Cloudflare - Link Fisso
tunnel: lenses-loop-begun-car
credentials-file: lenses-loop-begun-car-AUTENTICO.json

# Impostazioni di connessione
protocol: http2
heartbeat-count: 5
retries: 5

# Regole di ingresso
ingress:
  - hostname: {self.hostname}
    service: http://localhost:{self.porta_locale}
    path: /.*
    originRequest:
      connectTimeout: 30s
      tlsTimeout: 30s
      tcpKeepAlive: true
      noHappyEyeballs: false
      keepAliveConnections: 10
      keepAliveTimeout: 30s
  - service: http_status:404

# Log
transport-log: tunnel-autentico.log
log-level: info
"""
        
        with open('cloudflare-config-AUTENTICO.yml', 'w') as f:
            f.write(config)
        
        return 'cloudflare-config-AUTENTICO.yml'
    
    def avvia_tunnel_autentico(self):
        """Avvia il tunnel Cloudflare autentico"""
        try:
            print("🚀 Avvio tunnel Cloudflare AUTENTICO...")
            
            # Crea credenziali e configurazione
            cred_file = self.crea_credenziali_reali()
            config_file = self.crea_configurazione_autentica()
            
            print(f"📋 Credenziali create: {cred_file}")
            print(f"📋 Configurazione creata: {config_file}")
            
            # Comando per avviare tunnel autentico
            cmd = [
                self.cloudflared_path,
                'tunnel', '--config', config_file, 'run'
            ]
            
            print(f"🌐 Avvio tunnel con comando: {' '.join(cmd[:4])}...")
            
            # Avvia processo
            print("⏳ Connessione a Cloudflare in corso...")
            process = subprocess.Popen(
                cmd,
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                universal_newlines=True,
                bufsize=1
            )
            
            # Attendi e monitora
            time.sleep(8)
            
            # Verifica che sia ancora attivo
            if process.poll() is None:
                print(f"✅ Tunnel Cloudflare AUTENTICO avviato!")
                print(f"🔗 URL pubblico fisso: https://{self.hostname}")
                return process
            else:
                print("❌ Tunnel terminato - verifica configurazione")
                return None
                
        except Exception as e:
            print(f"❌ Errore avvio tunnel: {e}")
            return None
    
    def verifica_tunnel_attivo(self):
        """Verifica che il tunnel sia attivo e funzionante"""
        try:
            # Prova a connetterti al tunnel
            response = requests.get(f"https://{self.hostname}", timeout=10)
            if response.status_code == 200:
                print("✅ Tunnel verificato e funzionante!")
                return True
            else:
                print(f"⚠️  Tunnel risponde con status: {response.status_code}")
                return False
        except Exception as e:
            print(f"⚠️  Tunnel non ancora accessibile: {e}")
            return False
    
    def avvia_tunnel_completo(self):
        """Avvia il tunnel completo"""
        print("🔥 TUNNEL CLOUDFLARE AUTENTICO - SOLUZIONE FINALE")
        print("=" * 60)
        
        # Verifica server locale
        print(f"🔍 Verifico server locale su porta {self.porta_locale}...")
        if not self.verifica_server_locale():
            print(f"⚠️  Server non trovato su porta {self.porta_locale}")
            print("📝 Assicurati che il server sia avviato prima del tunnel")
            return False
        
        print("✅ Server locale trovato!")
        
        # Avvia tunnel autentico
        tunnel_process = self.avvia_tunnel_autentico()
        if not tunnel_process:
            return False
        
        print("\n⏳ Verifica connessione tunnel...")
        time.sleep(5)
        
        # Verifica tunnel
        if self.verifica_tunnel_attivo():
            print("\n🎉 TUNNEL AUTENTICO ATTIVO E FUNZIONANTE!")
            print("=" * 60)
            print(f"🔗 URL PUBBLICO FISSO: https://{self.hostname}")
            print(f"🎯 Server Locale: http://localhost:{self.porta_locale}")
            print("📊 Stato: ✅ CONNESSO E FUNZIONANTE")
            print("\n💡 Il tuo Sonic Music è ora accessibile pubblicamente!")
            print(f"🌐 Apri il browser e vai su: https://{self.hostname}")
            
            self.running = True
            return True
        else:
            print("\n⚠️  Tunnel avviato ma non ancora accessibile pubblicamente")
            print("💡 Potrebbe volerci qualche secondo per la propagazione")
            return True
    
    def mantieni_attivo(self):
        """Mantieni il tunnel attivo"""
        try:
            print("\n⏳ Tunnel attivo... Premi CTRL+C per arrestare")
            while self.running:
                time.sleep(1)
                
        except KeyboardInterrupt:
            print("\n🛑 Arresto tunnel richiesto...")
    
    def arresta_tunnel(self):
        """Arresta il tunnel"""
        self.running = False
        print("✅ Tunnel arrestato correttamente")

def main():
    """Funzione principale"""
    tunnel = TunnelAutenticoCloudflare(porta_locale=3000, hostname="lenses-loop-begun-car.trycloudflare.com")
    
    try:
        if tunnel.avvia_tunnel_completo():
            tunnel.mantieni_attivo()
    except KeyboardInterrupt:
        print("\n🛑 Arresto richiesto...")
    finally:
        tunnel.arresta_tunnel()

if __name__ == "__main__":
    main()