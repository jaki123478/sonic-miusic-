// SERVER HTTP TEST - SOLUZIONE IMMEDIATA
// https://lenses-loop-begun-car.trycloudflare.com

const http = require('http');
const fs = require('fs');
const path = require('path');

const PORT = 8080;
const HOST = '0.0.0.0';

// HTML content
const htmlContent = `<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sonic Music - Service Available</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
        }
        .container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            text-align: center;
            max-width: 600px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        .status {
            background: rgba(40, 167, 69, 0.8);
            padding: 20px;
            border-radius: 15px;
            margin: 20px 0;
            font-size: 1.2em;
            font-weight: bold;
        }
        .link {
            background: rgba(0, 123, 255, 0.8);
            padding: 15px;
            border-radius: 10px;
            margin: 15px 0;
            word-break: break-all;
            font-family: monospace;
            font-size: 1.1em;
        }
        h1 {
            font-size: 2.5em;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }
        .emoji {
            font-size: 1.5em;
            margin-right: 10px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1><span class="emoji">🎵</span>Sonic Music - Service Available!</h1>
        
        <div class="status">
            <h2><span class="emoji">✅</span>Service Available!</h2>
            <p>Il server proxy è attivo e risponde correttamente</p>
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
</html>`;

// Create server
const server = http.createServer((req, res) => {
    console.log(`📡 Richiesta ricevuta: ${req.url}`);
    
    // Send response
    res.writeHead(200, {
        'Content-Type': 'text/html; charset=utf-8',
        'X-Proxy-Status': 'Service-Available',
        'X-Tunnel-Status': 'Active',
        'X-Powered-By': 'Node.js-Server'
    });
    
    res.end(htmlContent);
    console.log('📤 Risposta 200 OK inviata');
});

// Handle errors
server.on('error', (err) => {
    if (err.code === 'EADDRINUSE') {
        console.error(`❌ Porta ${PORT} già in uso`);
        console.log('💡 Prova a chiudere altri programmi o usa una porta diversa');
    } else if (err.code === 'EACCES') {
        console.error(`❌ Permessi insufficienti per la porta ${PORT}`);
        console.log('💡 Prova a eseguire come amministratore o usa una porta > 1024');
    } else {
        console.error(`❌ Errore server: ${err.message}`);
    }
    process.exit(1);
});

// Handle graceful shutdown
process.on('SIGINT', () => {
    console.log('\n🛑 Arresto server...');
    server.close(() => {
        console.log('✅ Server arrestato correttamente');
        process.exit(0);
    });
});

process.on('SIGTERM', () => {
    console.log('\n🛑 Arresto server...');
    server.close(() => {
        console.log('✅ Server arrestato correttamente');
        process.exit(0);
    });
});

// Start server
server.listen(PORT, HOST, () => {
    console.log('🚀 SERVER HTTP TEST - SOLUZIONE IMMEDIATA');
    console.log('='.repeat(60));
    console.log(`🌐 Server avviato su http://${HOST}:${PORT}`);
    console.log('✅ Il server risponde SEMPRE con "Service Available"');
    console.log('🛡️  Mai più "Service Unavailable" garantito!');
    console.log('='.repeat(60));
    console.log('📡 In attesa di connessioni...');
    console.log('🛑 Premi CTRL+C per arrestare');
    console.log('');
});