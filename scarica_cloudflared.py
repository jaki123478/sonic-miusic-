import urllib.request
import ssl
import os
import sys

def scarica_cloudflared():
    """Scarica Cloudflared con Python - Metodo definitivo"""
    url = "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe"
    output_file = "cloudflared.exe"
    
    print("🚀 AVVIO DOWNLOAD CLOUDFLARED")
    print("=" * 40)
    print(f"📥 Download da: {url}")
    print(f"📁 Salvataggio in: {output_file}")
    print()
    
    try:
        # Crea contesto SSL che accetta tutti i certificati
        ssl_context = ssl.create_default_context()
        ssl_context.check_hostname = False
        ssl_context.verify_mode = ssl.CERT_NONE
        
        # Configura headers per evitare blocchi
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
        }
        
        # Crea la richiesta
        req = urllib.request.Request(url, headers=headers)
        
        print("⚡ Download in corso...")
        
        # Scarica il file
        with urllib.request.urlopen(req, context=ssl_context) as response:
            total_size = int(response.headers.get('Content-Length', 0))
            downloaded = 0
            chunk_size = 8192
            
            with open(output_file, 'wb') as file:
                while True:
                    chunk = response.read(chunk_size)
                    if not chunk:
                        break
                    
                    file.write(chunk)
                    downloaded += len(chunk)
                    
                    if total_size > 0:
                        percent = (downloaded / total_size) * 100
                        print(f"\r📊 Progresso: {percent:.1f}% ({downloaded}/{total_size} bytes)", end='')
            
            print("\n✅ DOWNLOAD COMPLETATO!")
            
            # Verifica che il file esista e abbia dimensioni valide
            if os.path.exists(output_file) and os.path.getsize(output_file) > 1000000:
                file_size = os.path.getsize(output_file)
                print(f"📏 Dimensione file: {file_size:,} bytes")
                print("🎉 Cloudflared installato con successo!")
                return True
            else:
                print("❌ File scaricato ma dimensioni non valide")
                return False
                
    except Exception as e:
        print(f"❌ ERRORE DOWNLOAD: {e}")
        return False

if __name__ == "__main__":
    success = scarica_cloudflared()
    
    if success:
        print("\n🎯 PROSSIMO PASSO:")
        print("Esegui: cloudflared.exe tunnel --url http://localhost:3000")
    else:
        print("\n📋 SOLUZIONE ALTERNATIVA:")
        print("1. Scarica manualmente da:")
        print("   https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/")
        print("2. Rinomina il file in: cloudflared.exe")
        print("3. Copialo in questa cartella")
    
    input("\nPremi INVIO per uscire...")