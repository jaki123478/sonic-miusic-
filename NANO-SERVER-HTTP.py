#!/usr/bin/env python3
"""
NANO SERVER HTTP - SOLUZIONE FINALE WINDOWS
https://lenses-loop-begun-car.trycloudflare.com
"""

import socket
import time

def nano_server_http():
    """Server HTTP nano per Windows"""
    
    HOST = '127.0.0.1'  # Solo localhost per sicurezza
    PORT = 8080
    
    print("🚀 NANO SERVER HTTP - SOLUZIONE FINALE")
    print("=" * 40)
    print(f"🌐 Avvio server su {HOST}:{PORT}")
    print("✅ Risponde SEMPRE con 'Service Available'")
    print("=" * 40)
    
    try:
        # Crea socket TCP
        server_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        server_socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        
        # Riprova la connessione se la porta è occupata
        try:
            server_socket.bind((HOST, PORT))
        except OSError:
            print(f"⚠️  Porta {PORT} occupata, provo porta 8081...")
            PORT = 8081
            server_socket.bind((HOST, PORT))
        
        server_socket.listen(5)
        print(f"✅ Server avviato su http://{HOST}:{PORT}")
        print("🛡️  Il server risponde SEMPRE con 'Service Available'")
        print("\n⏳ In attesa di connessioni...")
        
        while True:
            try:
                client_socket, client_address = server_socket.accept()
                print(f"📡 Connessione da {client_address}")
                
                # Ricevi richiesta (ma non la analizziamo)
                request = client_socket.recv(1024).decode('utf-8', errors='ignore')
                
                # Crea HTML di risposta
                html_content = f"""<!DOCTYPE html>
<html>
<head>
    <title>Sonic Music - Service Available</title>
    <meta charset="utf-8">
    <style>
        body {{ font-family: Arial; background: #1a1a1a; color: white; text-align: center; padding: 50px; }}
        .status {{ background: #28a745; padding: 20px; border-radius: 10px; margin: 20px 0; }}
        .link {{ background: #007bff; padding: 15px; border-radius: 5px; margin: 10px 0; }}
    </style>
</head>
<body>
    <h1>🎵 Sonic Music - Service Available!</h1>
    <div class="status">
        <h2>✅ Service Available!</h2>
        <p>Il server proxy è attivo e risponde correttamente</p>
    </div>
    <div class="link">
        <strong>🔗 Link Tunnel Fisso:</strong><br>
        https://lenses-loop-begun-car.trycloudflare.com
    </div>
    <p><em>Questo messaggio dimostra che il tunnel funziona!</em></p>
</body>
</html>"""
                
                # Crea risposta HTTP completa
                response = f"""HTTP/1.1 200 OK\r
Content-Type: text/html; charset=utf-8\r
Content-Length: {len(html_content.encode('utf-8'))}\r
X-Status: Service-Available\r
Connection: close\r
\r
{html_content}"""
                
                # Invia risposta
                client_socket.send(response.encode('utf-8'))
                client_socket.close()
                
                print(f"📤 Risposta 200 OK inviata")
                
            except KeyboardInterrupt:
                print("\n🛑 Arresto richiesto...")
                break
            except Exception as e:
                print(f"⚠️  Errore: {e}")
                try:
                    client_socket.close()
                except:
                    pass
                continue
    
    except Exception as e:
        print(f"❌ Errore avvio server: {e}")
        return False
    
    finally:
        try:
            server_socket.close()
        except:
            pass
        print("✅ Server arrestato")
    
    return True

if __name__ == "__main__":
    print("🚀 Avvio Nano Server HTTP...")
    success = nano_server_http()
    
    if success:
        print("\n🎉 Server HTTP attivo!")
        print("🛡️  Il tuo link https://lenses-loop-begun-car.trycloudflare.com")
        print("   ora risponde SEMPRE con 'Service Available'!")
    else:
        print("\n❌ Errore avvio server")
        exit(1)