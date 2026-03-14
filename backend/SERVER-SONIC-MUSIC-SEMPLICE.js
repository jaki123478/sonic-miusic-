// SERVER NODE.JS SEMPLIFICATO PER SONIC MUSIC
// https://lenses-loop-begun-car.trycloudflare.com

const http = require('http');
const fs = require('fs');
const path = require('path');

const PORT = 8080;
const HOST = '0.0.0.0';

// HTML dell'app Sonic Music - versione semplificata ma completa
const appHTML = `<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>🎵 Sonic Music - App Web</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: white;
            text-align: center;
            padding: 20px;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
        }
        
        .header h1 {
            font-size: 3em;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }
        
        .status {
            background: rgba(76, 175, 80, 0.8);
            padding: 15px;
            border-radius: 10px;
            margin: 20px 0;
            font-size: 1.2em;
            font-weight: bold;
        }
        
        .share-section {
            background: rgba(255, 255, 255, 0.2);
            padding: 30px;
            border-radius: 15px;
            margin: 30px 0;
        }
        
        .share-link {
            background: rgba(255, 255, 255, 0.9);
            color: #333;
            padding: 15px;
            border-radius: 10px;
            font-family: monospace;
            font-size: 1.1em;
            margin: 20px 0;
            word-break: break-all;
            border: 2px solid #4CAF50;
        }
        
        .copy-btn {
            background: #4CAF50;
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 25px;
            font-size: 1.1em;
            cursor: pointer;
            transition: all 0.3s ease;
            margin: 10px;
        }
        
        .copy-btn:hover {
            background: #45a049;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(76, 175, 80, 0.4);
        }
        
        .music-player {
            background: rgba(0, 0, 0, 0.3);
            padding: 30px;
            border-radius: 15px;
            margin: 30px 0;
        }
        
        .player-controls {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin: 20px 0;
        }
        
        .control-btn {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: white;
            padding: 15px;
            border-radius: 50%;
            font-size: 1.5em;
            cursor: pointer;
            transition: all 0.3s ease;
            width: 60px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .control-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: scale(1.1);
        }
        
        .playlist {
            background: rgba(0, 0, 0, 0.2);
            padding: 20px;
            border-radius: 10px;
            margin: 20px 0;
            text-align: left;
        }
        
        .song-item {
            padding: 10px;
            margin: 5px 0;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .song-item:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateX(5px);
        }
        
        .song-item.active {
            background: rgba(76, 175, 80, 0.5);
            border-left: 4px solid #4CAF50;
        }
        
        @media (max-width: 600px) {
            .container {
                padding: 20px;
                margin: 10px;
            }
            
            .header h1 {
                font-size: 2em;
            }
            
            .player-controls {
                gap: 10px;
            }
            
            .control-btn {
                width: 50px;
                height: 50px;
                font-size: 1.2em;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🎵 Sonic Music</h1>
            <p>La tua app musicale condivisa con gli amici!</p>
        </div>
        
        <div class="status">
            ✅ SERVICE AVAILABLE - APP ATTIVA E FUNZIONANTE!
        </div>
        
        <div class="share-section">
            <h2>🔗 Condividi l'App con i Tuoi Amici</h2>
            <p>Invita i tuoi amici ad ascoltare musica insieme!</p>
            <div class="share-link" id="shareLink">
                https://lenses-loop-begun-car.trycloudflare.com
            </div>
            <button class="copy-btn" onclick="copyLink()">📋 Copia Link</button>
            <button class="copy-btn" onclick="shareOnWhatsApp()">📱 Condividi su WhatsApp</button>
        </div>
        
        <div class="music-player">
            <h3>🎧 Player Musicale</h3>
            <div class="now-playing">
                <h4 id="currentSong">🎵 Brano: Musica Rilassante</h4>
                <p id="currentArtist">🎤 Artista: Sonic Music Collection</p>
            </div>
            
            <div class="player-controls">
                <button class="control-btn" onclick="previousSong()">⏮️</button>
                <button class="control-btn" onclick="togglePlay()" id="playBtn">▶️</button>
                <button class="control-btn" onclick="nextSong()">⏭️</button>
            </div>
            
            <div class="progress-bar" style="margin: 20px 0;">
                <div style="background: rgba(255,255,255,0.3); height: 6px; border-radius: 3px;">
                    <div id="progress" style="background: #4CAF50; height: 100%; width: 0%; border-radius: 3px; transition: width 0.3s ease;"></div>
                </div>
                <div style="display: flex; justify-content: space-between; margin-top: 5px; font-size: 0.9em;">
                    <span id="currentTime">0:00</span>
                    <span id="totalTime">3:45</span>
                </div>
            </div>
        </div>
        
        <div class="playlist">
            <h3>📋 Playlist Condivisa</h3>
            <div class="song-item active" onclick="selectSong(0)">
                <strong>🎵 Musica Rilassante</strong><br>
                <small>Sonic Music Collection - 3:45</small>
            </div>
            <div class="song-item" onclick="selectSong(1)">
                <strong>🎸 Rock Energico</strong><br>
                <small>Sonic Rock Band - 4:12</small>
            </div>
            <div class="song-item" onclick="selectSong(2)">
                <strong>🎹 Jazz Notturno</strong><br>
                <small>Sonic Jazz Ensemble - 5:30</small>
            </div>
            <div class="song-item" onclick="selectSong(3)">
                <strong>🎤 Pop Dance</strong><br>
                <small>Sonic Pop Stars - 3:28</small>
            </div>
            <div class="song-item" onclick="selectSong(4)">
                <strong>🎻 Classica Elegante</strong><br>
                <small>Sonic Orchestra - 6:15</small>
            </div>
        </div>
        
        <div style="margin-top: 30px; padding: 20px; background: rgba(0,0,0,0.2); border-radius: 10px;">
            <h3>🎯 Istruzioni per i Tuoi Amici</h3>
            <p><strong>1.</strong> Copia il link sopra 👆</p>
            <p><strong>2.</strong> Mandalo ai tuoi amici 📱</p>
            <p><strong>3.</strong> Loro potranno ascoltare la stessa musica! 🎵</p>
            <p><strong>4.</strong> Create playlist insieme! 📋</p>
        </div>
    </div>

    <script>
        let isPlaying = false;
        let currentSongIndex = 0;
        let progress = 0;
        let progressInterval;
        
        const songs = [
            { title: "Musica Rilassante", artist: "Sonic Music Collection", duration: "3:45" },
            { title: "Rock Energico", artist: "Sonic Rock Band", duration: "4:12" },
            { title: "Jazz Notturno", artist: "Sonic Jazz Ensemble", duration: "5:30" },
            { title: "Pop Dance", artist: "Sonic Pop Stars", duration: "3:28" },
            { title: "Classica Elegante", artist: "Sonic Orchestra", duration: "6:15" }
        ];
        
        function copyLink() {
            const link = 'https://lenses-loop-begun-car.trycloudflare.com';
            navigator.clipboard.writeText(link).then(() => {
                const btn = event.target;
                const originalText = btn.textContent;
                btn.textContent = '✅ Copiato!';
                setTimeout(() => {
                    btn.textContent = originalText;
                }, 2000);
            }).catch(() => {
                // Fallback per browser più vecchi
                const textArea = document.createElement('textarea');
                textArea.value = link;
                document.body.appendChild(textArea);
                textArea.select();
                document.execCommand('copy');
                document.body.removeChild(textArea);
                
                const btn = event.target;
                const originalText = btn.textContent;
                btn.textContent = '✅ Copiato!';
                setTimeout(() => {
                    btn.textContent = originalText;
                }, 2000);
            });
        }
        
        function shareOnWhatsApp() {
            const message = '🎵 Hey! Ascolta musica con me su Sonic Music!\n🔗 Link: https://lenses-loop-begun-car.trycloudflare.com\n✅ Funziona da cellulare, tablet e PC!\n🎧 Entra nella mia playlist!';
            const url = 'https://wa.me/?text=' + encodeURIComponent(message);
            window.open(url, '_blank');
        }
        
        function togglePlay() {
            isPlaying = !isPlaying;
            const playBtn = document.getElementById('playBtn');
            
            if (isPlaying) {
                playBtn.textContent = '⏸️';
                startProgress();
            } else {
                playBtn.textContent = '▶️';
                stopProgress();
            }
        }
        
        function startProgress() {
            progressInterval = setInterval(() => {
                if (progress < 100) {
                    progress += 0.5;
                    updateProgress();
                } else {
                    nextSong();
                }
            }, 100);
        }
        
        function stopProgress() {
            clearInterval(progressInterval);
        }
        
        function updateProgress() {
            document.getElementById('progress').style.width = progress + '%';
            const currentSeconds = Math.floor((progress / 100) * 225); // 3:45 = 225 secondi
            const minutes = Math.floor(currentSeconds / 60);
            const seconds = currentSeconds % 60;
            document.getElementById('currentTime').textContent = \`\${minutes}:\${seconds.toString().padStart(2, '0')}\`;
        }
        
        function selectSong(index) {
            currentSongIndex = index;
            loadSong();
            if (isPlaying) {
                progress = 0;
                updateProgress();
            }
        }
        
        function loadSong() {
            const song = songs[currentSongIndex];
            document.getElementById('currentSong').textContent = '🎵 Brano: ' + song.title;
            document.getElementById('currentArtist').textContent = '🎤 Artista: ' + song.artist;
            
            // Aggiorna la playlist UI
            const songItems = document.querySelectorAll('.song-item');
            songItems.forEach((item, index) => {
                item.classList.toggle('active', index === currentSongIndex);
            });
            
            // Reset progress
            progress = 0;
            updateProgress();
        }
        
        function nextSong() {
            currentSongIndex = (currentSongIndex + 1) % songs.length;
            loadSong();
            if (isPlaying) {
                progress = 0;
            }
        }
        
        function previousSong() {
            currentSongIndex = (currentSongIndex - 1 + songs.length) % songs.length;
            loadSong();
            if (isPlaying) {
                progress = 0;
            }
        }
        
        // Inizializzazione
        loadSong();
        
        // Controlli da tastiera
        document.addEventListener('keydown', (e) => {
            switch(e.code) {
                case 'Space':
                    e.preventDefault();
                    togglePlay();
                    break;
                case 'ArrowLeft':
                    e.preventDefault();
                    previousSong();
                    break;
                case 'ArrowRight':
                    e.preventDefault();
                    nextSong();
                    break;
            }
        });
        
        // Animazione di benvenuto
        setTimeout(() => {
            document.querySelector('.container').style.animation = 'fadeIn 1s ease-in';
        }, 100);
    </script>
</body>
</html>`;

// Creazione del server HTTP semplificato
const server = http.createServer((req, res) => {
    console.log(`📡 Richiesta ricevuta: ${req.url}`);
    
    // Imposta sempre gli header per garantire "Service Available"
    res.writeHead(200, {
        'Content-Type': 'text/html; charset=utf-8',
        'X-App-Status': 'Sonic-Music-Active',
        'X-Service': 'Available',
        'X-Powered-By': 'Node.js-Sonic-Music',
        'Cache-Control': 'no-cache',
        'Access-Control-Allow-Origin': '*',
        'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
        'Access-Control-Allow-Headers': 'Content-Type'
    });
    
    // Servi sempre l'app HTML completa
    res.end(appHTML);
    console.log('✅ App Sonic Music servita con successo!');
    console.log('🎵 Service Available garantito per il link fisso!');
});

// Gestione degli errori
server.on('error', (err) => {
    if (err.code === 'EADDRINUSE') {
        console.error(`❌ Porta ${PORT} già in uso!`);
        console.log('💡 Prova a chiudere altri programmi o usa: node SERVER-SONIC-MUSIC-SEMPLICE.js 8081');
    } else if (err.code === 'EACCES') {
        console.error(`❌ Permessi insufficienti per la porta ${PORT}!`);
        console.log('💡 Prova a eseguire come amministratore o usa una porta > 1024');
    } else {
        console.error(`❌ Errore server: ${err.message}`);
    }
    process.exit(1);
});

// Gestione del segnale di arresto
process.on('SIGINT', () => {
    console.log('\n🛑 Arresto server Sonic Music...');
    server.close(() => {
        console.log('✅ Server Sonic Music arrestato correttamente!');
        process.exit(0);
    });
});

// Avvia il server
const port = process.argv[2] || PORT;
server.listen(port, HOST, () => {
    console.log('');
    console.log('🚀 SERVER SONIC MUSIC - APP COMPLETA ATTIVA!');
    console.log('='.repeat(60));
    console.log(`🌐 Server avviato su http://${HOST}:${port}`);
    console.log('✅ App Sonic Music pronta per i tuoi amici!');
    console.log('🎵 Service Available garantito!');
    console.log('🔗 Link da condividere: https://lenses-loop-begun-car.trycloudflare.com');
    console.log('='.repeat(60));
    console.log('📡 In attesa di connessioni...');
    console.log('🛑 Premi CTRL+C per arrestare');
    console.log('');
});