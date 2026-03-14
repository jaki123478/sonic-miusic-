// Test server per simulare offline/online
const http = require('http');
const fs = require('fs');
const path = require('path');

const PORT = 3002;

const server = http.createServer((req, res) => {
    console.log(`[${new Date().toISOString()}] ${req.method} ${req.url}`);
    
    // Simula test offline
    if (req.url === '/test-offline.json') {
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({
            message: 'Dati di test per modalità offline',
            timestamp: Date.now(),
            status: 'offline-data'
        }));
        return;
    }
    
    // Endpoint per testare la sincronizzazione
    if (req.url === '/sync-test' && req.method === 'POST') {
        let body = '';
        req.on('data', chunk => {
            body += chunk.toString();
        });
        req.on('end', () => {
            console.log('Dati ricevuti per sync:', body);
            res.writeHead(200, { 'Content-Type': 'application/json' });
            res.end(JSON.stringify({ 
                status: 'sync-ok',
                received: JSON.parse(body)
            }));
        });
        return;
    }
    
    // Servi file statici
    let filePath = '.' + req.url;
    if (filePath === './') {
        filePath = './test-pwa.html';
    }
    
    const extname = String(path.extname(filePath)).toLowerCase();
    const mimeTypes = {
        '.html': 'text/html',
        '.js': 'text/javascript',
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
    
    const contentType = mimeTypes[extname] || 'application/octet-stream';
    
    fs.readFile(filePath, (error, content) => {
        if (error) {
            if (error.code === 'ENOENT') {
                res.writeHead(404, { 'Content-Type': 'text/html' });
                res.end('<h1>404 - File non trovato</h1>', 'utf-8');
            } else {
                res.writeHead(500);
                res.end(`Errore server: ${error.code}`, 'utf-8');
            }
        } else {
            res.writeHead(200, { 'Content-Type': contentType });
            res.end(content, 'utf-8');
        }
    });
});

server.listen(PORT, () => {
    console.log(`Server di test PWA avviato su http://localhost:${PORT}`);
    console.log(`Apri http://localhost:${PORT} nel browser per testare le funzionalità PWA`);
});

// Gestione graceful shutdown
process.on('SIGINT', () => {
    console.log('\nSpegnimento server...');
    server.close(() => {
        console.log('Server spento');
        process.exit(0);
    });
});