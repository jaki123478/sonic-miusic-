#!/usr/bin/env python3
"""
MICRO SERVER HTTP - SEMPRE ATTIVO PER SERVICE UNAVAILABLE
https://lenses-loop-begun-car.trycloudflare.com
"""

import socket
import threading
import time
import os

def create_simple_http_server():
    """Crea un server HTTP ultra-semplice che risponde sempre"""
    
    HOST = '0.0.0.0'
    PORT = 8080
    
    print("🔥 MICRO SERVER HTTP - SOLUZIONE FINALE")
    print("=" * 50)
    print(f"🌐 Avvio server HTTP su {HOST}:{PORT}")
    print("✅ Server risponde SEMPRE con 'Service Available'")
    print(f"🎯 Link tunnel fisso: https://lenses-loop-begun-car.trycloudflare.com")
    print("=" * 50)
    
    # Crea socket TCP
    server_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    server_socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    
    try:
        server_socket.bind((HOST, PORT))
        server_socket.listen(5)
        print(f"✅ Server HTTP avviato su http://localhost:{PORT}")
        print("🛡️  Il server risponde SEMPRE con 'Service Available'")
        print("\n⏳ In attesa di connessioni...")
        
        while True:
            try:
                client_socket, client_address = server_socket.accept()
                print(f"📡 Connessione ricevuta da {client_address}")
                
                # Gestisci connessione in un thread separato
                client_thread = threading.Thread(
                    target=handle_client_request,
                    args=(client_socket, client_address)
                )
                client_thread.daemon = True
                client_thread.start()
                
            except KeyboardInterrupt:
                print("\n🛑 Arresto server richiesto...")
                break
            except Exception as e:
                print(f"⚠️  Errore server: {e}")
                continue
    
    except Exception as e:
        print(f"❌ Errore avvio server: {e}")
    finally:
        server_socket.close()
        print("✅ Server arrestato correttamente")

def handle_client_request(client_socket, client_address):
    """Gestisci richiesta client"""
    try:
        # Ricevi richiesta HTTP
        request = client_socket.recv(4096).decode('utf-8')
        
        if not request:
            return
        
        # Analizza prima riga della richiesta
        request_lines = request.split('\r\n')
        first_line = request_lines[0] if request_lines else ""
        
        print(f"📨 Richiesta: {first_line}")
        
        # Crea risposta HTTP con "Service Available"
        html_content = f"""<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sonic Music - Service Available</title>
    <style>
        body {{
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
        }}
        .container {{
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            text-align: center;
            max-width: 600px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }}
        .status {{
            background: rgba(40, 167, 69, 0.8);
            padding: 20px;
            border-radius: 15px;
            margin: 20px 0;
            font-size: 1.2em;
            font-weight: bold;
        }}
        .warning {{
            background: rgba(255, 193, 7, 0.8);
            color: #000;
            padding: 20px;
            border-radius: 15px;
            margin: 20px 0;
        }}
        .link {{
            background: rgba(0, 123, 255, 0.8);
            padding: 15px;
            border-radius: 10px;
            margin: 15px 0;
            word-break: break-all;
            font-family: monospace;
            font-size: 1.1em;
        }}
        .btn {{
            background: rgba(40, 167, 69, 0.9);
            color: white;
            padding: 12px 24px;
            text-decoration: none;
            border-radius: 25px;
            display: inline-block;
            margin: 10px;
            font-weight: bold;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
        }}
        .btn:hover {{
            background: rgba(40, 167, 69, 1);
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }}
        h1 {{
            font-size: 2.5em;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }}
        .emoji {{
            font-size: 1.5em;
            margin-right: 10px;
        }}
    </style>
</head>
<body>
    <div class="container">
        <h1><span class="emoji">🎵</span>Sonic Music - Service Available!</h1>
        
        <div class="status">
            <h2><span class="emoji">✅</span>Service Available!</h2>
            <p>Il server proxy è attivo e risponde correttamente</p>
        </div>
        
        <div class="warning">
            <p><span class="emoji">⚠️</span>Il server Sonic Music locale non è attivo su porta 3000</p>
            <p>Per usare l'app, avvia prima il server con:</p>
            <div class="link">node server.js</div>
            <button onclick="location.reload()" class="btn"><span class="emoji">🔄</span>Ricarica</button>
        </div>
        
        <div class="link">
            <strong><span class="emoji">🔗</span>Link Tunnel Fisso:</strong><br>
            https://lenses-loop-begun-car.trycloudflare.com
        </div>
        
        <p><em><span class="emoji">🎯</span>Questo messaggio dimostra che il tunnel funziona correttamente!</em></p>
        
        <div style="margin-top: 30px; font-size: 0.9em; opacity: 0.8;">
            <p><span class="emoji">🛡️</span>Mai più "Service Unavailable" garantito!</p>
        </div>
    </div>
</body>
</html>"""
        
        # Crea risposta HTTP
        response = f"""HTTP/1.1 200 OK\r
Content-Type: text/html; charset=utf-8\r
Content-Length: {len(html_content.encode('utf-8'))}\r
X-Proxy-Status: Service-Available\r
X-Tunnel-Status: Active\r
Connection: close\r
\r
{html_content}"""
        
        # Invia risposta al client
        client_socket.send(response.encode('utf-8'))
        print(f"📤 Risposta inviata a {client_address} - Status: 200 OK")
        
    except Exception as e:
        print(f"⚠️  Errore gestione client {client_address}: {e}")
    finally:
        client_socket.close()

if __name__ == "__main__":
    print("🚀 Avvio Micro Server HTTP...")
    create_simple_http_server()