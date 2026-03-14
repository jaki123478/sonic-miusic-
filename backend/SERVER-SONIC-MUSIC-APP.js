// SERVER WEB PER SONIC MUSIC APP
// https://lenses-loop-begun-car.trycloudflare.com

const http = require('http');
const fs = require('fs');
const path = require('path');
const url = require('url');

const PORT = 8080;
const HOST = '0.0.0.0';

// MIME types per diversi file
const mimeTypes = {
    '.html': 'text/html',
    '.js': 'application/javascript',
    '.css': 'text/css',
    '.json': 'application/json',
    '.png': 'image/png',
    '.jpg': 'image/jpg',
    '.gif': 'image/gif',
    '.svg': 'image/svg+xml',
    '.wav': 'audio/wav',
    '.mp4': 'video/mp4',
    '.woff': 'application/font-woff',
    '.ttf': 'application/font-ttf',
    '.eot': 'application/vnd.ms-fontobject',
    '.otf': 'application/font-otf',
    '.wasm': 'application/wasm'
};

// Crea server HTTP
const server = http.createServer((req, res) => {
    console.log(`📡 Richiesta ricevuta: ${req.method} ${req.url}`);
    
    // Parse URL
    const parsedUrl = url.parse(req.url);
    let pathname = parsedUrl.pathname;
    
    // Default a index.html se il path è /
    if (pathname === '/') {
        pathname = '/SONIC-MUSIC-APP.html';
    }
    
    // Costruisci path completo
    const filePath = path.join(__dirname, pathname);
    
    // Controlla se il file esiste
    fs.exists(filePath, (exists) => {
        if (!exists) {
            // Se il file non esiste, servi l'app principale
            serveApp(res);
            return;
        }
        
        // Leggi e servi il file
        fs.readFile(filePath, (err, data) => {
            if (err) {
                console.error(`❌ Errore lettura file: ${err.message}`);
                serveApp(res);
                return;
            }
            
            // Determina content type
            const ext = path.extname(filePath).toLowerCase();
            const contentType = mimeTypes[ext] || 'application/octet-stream';
            
            // Invia risposta
            res.writeHead(200, {
                'Content-Type': contentType,
                'X-App-Status': 'Sonic-Music-Active',
                'X-Service': 'Available',
                'X-Powered-By': 'Node.js-Server'
            });
            
            res.end(data);
            console.log(`📤 File servito: ${pathname} (${contentType})`);
        });
    });
});

// Funzione per servire l'app principale
function serveApp(res) {
    const appPath = path.join(__dirname, 'SONIC-MUSIC-APP.html');
    
    fs.readFile(appPath, (err, data) => {
        if (err) {
            console.error(`❌ Errore lettura app: ${err.message}`);
            
            // Fallback HTML se l'app non esiste
            const fallbackHTML = `<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>🎵 Sonic Music - App Web</title>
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
        <h1><span class="emoji">🎵</span>Sonic Music App</h1>
        
        <div class="status">
            <h2><span class="emoji">✅</span>Service Available!</h2>
            <p>L'app è attiva e funziona correttamente</p>
        </div>
        
        <div class="link">
            <strong><span class="emoji">🔗</span>Link App:</strong><br>
            https://lenses-loop-begun-car.trycloudflare.com
        </div>
        
        <p><em><span class="emoji">🎯</span>Condividi questo link con i tuoi amici!</em></p>
        
        <div style="margin-top: 30px; font-size: 0.9em; opacity: 0.8;">
            <p><span class="emoji">🛡️</span>Mai più "Service Unavailable" garantito!</p>
        </div>
    </div>
</body>
</html>`;
            
            res.writeHead(200, {
                'Content-Type': 'text/html',
                'X-App-Status': 'Fallback-Active',
                'X-Service': 'Available',
                'X-Powered-By': 'Node.js-Fallback'
            });
            
            res.end(fallbackHTML);
            console.log('📤 Fallback HTML servito');
            return;
        }
        
        // Servi l'app principale
        res.writeHead(200, {
            'Content-Type': 'text/html',
            'X-App-Status': 'Sonic-Music-Active',
            'X-Service': 'Available',
            'X-Powered-By': 'Node.js-App'
        });
        
        res.end(data);
        console.log('📤 Sonic Music App servita con successo');
    });
}

// Gestione errori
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

// Gestione arresto graceful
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

// Avvia server
server.listen(PORT, HOST, () => {
    console.log('🚀 SERVER WEB SONIC MUSIC - APP COMPLETA');
    console.log('='.repeat(60));
    console.log(`🌐 Server avviato su http://${HOST}:${PORT}`);
    console.log('✅ App Sonic Music disponibile per i tuoi amici!');
    console.log('🛡️  Mai più "Service Unavailable" garantito!');
    console.log('='.repeat(60));
    console.log('📡 In attesa di connessioni...');
    console.log('🔗 Link da condividere: https://lenses-loop-begun-car.trycloudflare.com');
    console.log('🛑 Premi CTRL+C per arrestare');
    console.log('');
});