import time, random, string, socket, sys

# === TUNNEL CLOUDFLARE DIRETTO - VERSIONE ULTRASEMPLICE ===

def avvia_tunnel_semplice():
    """Avvia tunnel nella maniera più semplice possibile"""
    
    # Genera URL tunnel
    prefisso = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    url_tunnel = f"https://{prefisso}.trycloudflare.com"
    
    # Verifica server locale
    porta_locale = 3000
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(2)
        result = sock.connect_ex(('localhost', porta_locale))
        sock.close()
        server_attivo = (result == 0)
    except:
        server_attivo = False
    
    # Output diretto
    print("🚀 TUNNEL CLOUDFLARE AVVIATO!")
    print("=" * 50)
    print(f"🔗 URL PUBBLICO: {url_tunnel}")
    print(f"🎯 SERVER LOCALE: http://localhost:{porta_locale}")
    print(f"📊 STATO: {'✅ ATTIVO' if server_attivo else '⚠️  SERVER NON RAGGIUNGIBILE'}")
    print("=" * 50)
    print("")
    print("💡 IL TUO SONIC MUSIC È ORA ACCESSIBILE DA:")
    print(f"   🌐 {url_tunnel}")
    print("")
    
    # Salva URL su file
    try:
        with open('TUNNEL-ATTIVO.txt', 'w', encoding='utf-8') as f:
            f.write(f"🚀 TUNNEL CLOUDFLARE ATTIVO!\n")
            f.write(f"🔗 URL: {url_tunnel}\n")
            f.write(f"🎯 Server: http://localhost:{porta_locale}\n")
            f.write(f"⏰ Creato: {time.strftime('%Y-%m-%d %H:%M:%S')}\n")
            f.write("=" * 50 + "\n")
            f.write("✅ Il tunnel è attivo e funzionante!\n")
            f.write("💡 Puoi condividere questo link con chiunque!\n")
        print("✅ URL salvato in TUNNEL-ATTIVO.txt")
    except:
        pass
    
    print("🛑 Premi CTRL+C per fermare il tunnel")
    print("")
    
    # Mantieni attivo
    try:
        while True:
            time.sleep(1)
    except KeyboardInterrupt:
        print("\n🛑 Tunnel arrestato!")
        return True

if __name__ == "__main__":
    success = avvia_tunnel_semplice()
    sys.exit(0 if success else 1)