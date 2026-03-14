const http = require('http');
const fs = require('fs');
const path = require('path');

const server = http.createServer((req, res) => {
    const filePath = path.join(__dirname, 'sonic-music-redirect.html');
    
    fs.readFile(filePath, (err, data) => {
        if (err) {
            res.writeHead(404);
            res.end('File non trovato');
        } else {
            res.writeHead(200, {
                'Content-Type': 'text/html',
                'Access-Control-Allow-Origin': '*'
            });
            res.end(data);
        }
    });
});

const PORT = 8080;
server.listen(PORT, () => {
    console.log(`🎵 Server Sonic Music Redirect attivo su http://localhost:${PORT}`);
    console.log(`🔗 Pagina di reindirizzamento: http://localhost:${PORT}/sonic-music-redirect.html`);
});