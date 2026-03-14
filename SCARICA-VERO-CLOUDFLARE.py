#!/usr/bin/env python3
"""
SCARICATORE AUTOMATICO DI CLOUDFLARED
Versione definitiva con tutti i metodi possibili
"""

import os
import sys
import time
import urllib.request
import urllib.error
import ssl
import subprocess

def scarica_con_urllib():
    """Metodo 1: urllib con SSL"""
    try:
        print("📥 Provo con urllib...")
        
        # Disabilita verifica SSL (per test)
        ssl._create_default_https_context = ssl._create_unverified_context
        
        url = "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe"
        file_path = "cloudflared.exe"
        
        print(f"🔗 URL: {url}")
        print(f"📁 File di destinazione: {file_path}")
        
        # Download con progress bar semplice
        def download_progress(block_num, block_size, total_size):
            downloaded = block_num * block_size
            if total_size > 0:
                percent = min(downloaded * 100 / total_size, 100)
                print(f"⏳ Progresso: {percent:.1f}%", end='\r')
        
        urllib.request.urlretrieve(url, file_path, reporthook=download_progress)
        
        # Verifica che il file esista e abbia dimensione > 0
        if os.path.exists(file_path) and os.path.getsize(file_path) > 0:
            size = os.path.getsize(file_path) / (1024*1024)  # MB
            print(f"\n✅ Download completato! ({size:.1f} MB)")
            return True
        else:
            print("❌ File vuoto o non scaricato")
            return False
            
    except Exception as e:
        print(f"❌ urllib fallito: {e}")
        return False

def scarica_con_powershell():
    """Metodo 2: PowerShell diretto"""
    try:
        print("📥 Provo con PowerShell...")
        
        comando = """
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
            Invoke-WebRequest -Uri 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -OutFile 'cloudflared.exe' -UseBasicParsing
            Write-Host '✅ PowerShell: Download completato!' -ForegroundColor Green
            exit 0
        } catch {
            Write-Host '❌ PowerShell fallito!' -ForegroundColor Red
            exit 1
        }
        """
        
        result = subprocess.run(["powershell", "-Command", comando], capture_output=True, text=True)
        
        if result.returncode == 0:
            print("✅ PowerShell: Download completato!")
            return True
        else:
            print("❌ PowerShell fallito")
            return False
            
    except Exception as e:
        print(f"❌ PowerShell errore: {e}")
        return False

def scarica_con_bits():
    """Metodo 3: BITS Transfer"""
    try:
        print("📥 Provo con BITS Transfer...")
        
        comando = """
        try {
            Start-BitsTransfer -Source 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -Destination 'cloudflared.exe' -ErrorAction Stop
            Write-Host '✅ BITS: Download completato!' -ForegroundColor Green
            exit 0
        } catch {
            Write-Host '❌ BITS fallito!' -ForegroundColor Red
            exit 1
        }
        """
        
        result = subprocess.run(["powershell", "-Command", comando], capture_output=True, text=True)
        
        if result.returncode == 0:
            print("✅ BITS: Download completato!")
            return True
        else:
            print("❌ BITS fallito")
            return False
            
    except Exception as e:
        print(f"❌ BITS errore: {e}")
        return False

def scarica_mirror_alternativo():
    """Metodo 4: Mirror alternativo"""
    try:
        print("📥 Provo con mirror alternativo...")
        
        # Lista di mirror alternativi
        mirrors = [
            "https://dl.cloudflared.com/cloudflared-windows-amd64.exe",
            "https://github.com/cloudflare/cloudflared/releases/download/2024.1.0/cloudflared-windows-amd64.exe"
        ]
        
        for mirror in mirrors:
            try:
                print(f"🔗 Provo mirror: {mirror}")
                urllib.request.urlretrieve(mirror, "cloudflared.exe")
                
                if os.path.exists("cloudflared.exe") and os.path.getsize("cloudflared.exe") > 0:
                    print(f"✅ Mirror riuscito: {mirror}")
                    return True
                    
            except Exception as e:
                print(f"❌ Mirror fallito: {e}")
                continue
        
        print("❌ Tutti i mirror falliti")
        return False
        
    except Exception as e:
        print(f"❌ Mirror errore: {e}")
        return False

def main():
    """Funzione principale"""
    print("🚀 SCARICATORE AUTOMATICO CLOUDFLARED")
    print("=" * 50)
    print("")
    print("⚡ Procedo con tutti i metodi possibili...")
    print("")
    
    metodi = [
        ("urllib", scarica_con_urllib),
        ("PowerShell", scarica_con_powershell),
        ("BITS Transfer", scarica_con_bits),
        ("Mirror Alternativi", scarica_mirror_alternativo)
    ]
    
    for nome_metodo, funzione in metodi:
        print(f"\n🔄 Metodo: {nome_metodo}")
        print("-" * 30)
        
        if funzione():
            # Verifica finale
            if os.path.exists("cloudflared.exe") and os.path.getsize("cloudflared.exe") > 1000000:  # > 1MB
                size = os.path.getsize("cloudflared.exe") / (1024*1024)
                print(f"\n🎉 SUCCESSO! Cloudflared scaricato: {size:.1f} MB")
                print("✅ Ora puoi usare: cloudflared.exe tunnel --url http://localhost:3000")
                return 0
            else:
                print("⚠️  File scaricato ma dimensione sospetta")
        
        time.sleep(1)  # Pausa tra i metodi
    
    print("\n❌ TUTTI I METODI HANNO FALLITO!")
    print("📋 Procedura manuale:")
    print("   1. Vai su: https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/")
    print("   2. Scarica: cloudflared-windows-amd64.exe")
    print("   3. Rinomina in: cloudflared.exe")
    print("   4. Copia qui")
    
    return 1

if __name__ == "__main__":
    sys.exit(main())