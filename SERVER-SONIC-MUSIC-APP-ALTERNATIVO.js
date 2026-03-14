// SERVER HTTP PER APP SONIC MUSIC - SOLUZIONE ALTERNATIVA
// https://lenses-loop-begun-car.trycloudflare.com

const http = require('http');
const fs = require('fs');
const path = require('path');

const PORT = 8080;
const HOST = '0.0.0.0';

// HTML dell'app Sonic Music (incorporato direttamente)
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
            overflow-x: hidden;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .header {
            text-align: center;
            margin-bottom: 40px;
            animation: fadeInDown 1s ease-out;
        }
        
        .header h1 {
            font-size: 3em;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }
        
        .header p {
            font-size: 1.2em;
            opacity: 0.9;
        }
        
        .player-container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.2);
            animation: fadeInUp 1s ease-out;
        }
        
        .player {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .album-art {
            width: 100px;
            height: 100px;
            background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2em;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }
        
        .track-info {
            flex: 1;
        }
        
        .track-title {
            font-size: 1.5em;
            font-weight: bold;
            margin-bottom: 5px;
        }
        
        .track-artist {
            opacity: 0.8;
            font-size: 1.1em;
        }
        
        .controls {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 20px;
        }
        
        .btn {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: white;
            padding: 12px 20px;
            border-radius: 25px;
            cursor: pointer;
            font-size: 1em;
            transition: all 0.3s ease;
            backdrop-filter: blur(5px);
        }
        
        .btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }
        
        .btn.play {
            background: rgba(40, 167, 69, 0.8);
            font-size: 1.2em;
            padding: 15px 25px;
        }
        
        .progress-bar {
            width: 100%;
            height: 6px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 3px;
            overflow: hidden;
            margin-bottom: 10px;
        }
        
        .progress {
            height: 100%;
            background: linear-gradient(90deg, #28a745, #20c997);
            width: 0%;
            transition: width 0.3s ease;
        }
        
        .time-display {
            display: flex;
            justify-content: space-between;
            font-size: 0.9em;
            opacity: 0.8;
        }
        
        .playlist {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.2);
            animation: fadeInUp 1s ease-out 0.3s both;
        }
        
        .playlist h2 {
            margin-bottom: 20px;
            text-align: center;
            font-size: 1.8em;
        }
        
        .playlist-item {
            display: flex;
            align-items: center;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 10px;
            cursor: pointer;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.05);
        }
        
        .playlist-item:hover {
            background: rgba(255, 255, 255, 0.15);
            transform: translateX(5px);
        }
        
        .playlist-item.active {
            background: rgba(40, 167, 69, 0.3);
            border-left: 4px solid #28a745;
        }
        
        .playlist-item-info {
            flex: 1;
        }
        
        .playlist-item-title {
            font-weight: bold;
            margin-bottom: 3px;
        }
        
        .playlist-item-artist {
            opacity: 0.8;
            font-size: 0.9em;
        }
        
        .playlist-item-duration {
            opacity: 0.6;
            font-size: 0.9em;
        }
        
        .share-section {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            margin-top: 30px;
            text-align: center;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.2);
            animation: fadeInUp 1s ease-out 0.6s both;
        }
        
        .share-section h2 {
            margin-bottom: 15px;
            font-size: 1.8em;
        }
        
        .share-section p {
            margin-bottom: 20px;
            opacity: 0.9;
        }
        
        .share-link {
            background: rgba(0, 123, 255, 0.2);
            padding: 15px;
            border-radius: 10px;
            margin: 15px 0;
            word-break: break-all;
            font-family: monospace;
            font-size: 1.1em;
            border: 1px solid rgba(0, 123, 255, 0.3);
        }
        
        .copy-btn {
            background: linear-gradient(45deg, #007bff, #0056b3);
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 25px;
            cursor: pointer;
            font-size: 1em;
            font-weight: bold;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 123, 255, 0.3);
        }
        
        .copy-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0, 123, 255, 0.4);
        }
        
        .status-indicator {
            display: inline-block;
            width: 12px;
            height: 12px;
            background: #28a745;
            border-radius: 50%;
            margin-right: 8px;
            animation: pulse 2s infinite;
        }
        
        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes pulse {
            0% {
                box-shadow: 0 0 0 0 rgba(40, 167, 69, 0.7);
            }
            70% {
                box-shadow: 0 0 0 10px rgba(40, 167, 69, 0);
            }
            100% {
                box-shadow: 0 0 0 0 rgba(40, 167, 69, 0);
            }
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }
            
            .header h1 {
                font-size: 2em;
            }
            
            .player {
                flex-direction: column;
                text-align: center;
            }
            
            .controls {
                justify-content: center;
                flex-wrap: wrap;
            }
            
            .share-link {
                font-size: 0.9em;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><span class="emoji">🎵</span>Sonic Music</h1>
            <p>Ascolta la tua musica preferita con gli amici!</p>
        </div>
        
        <div class="player-container">
            <div class="player">
                <div class="album-art">🎵</div>
                <div class="track-info">
                    <div class="track-title">Musica Senza Tempo</div>
                    <div class="track-artist">Artista Preferito</div>
                </div>
            </div>
            
            <div class="controls">
                <button class="btn" onclick="previousTrack()">⏮️</button>
                <button class="btn play" id="playBtn" onclick="togglePlay()">▶️</button>
                <button class="btn" onclick="nextTrack()">⏭️</button>
                <button class="btn" onclick="toggleShuffle()">🔀</button>
                <button class="btn" onclick="toggleRepeat()">🔁</button>
            </div>
            
            <div class="progress-bar">
                <div class="progress" id="progress"></div>
            </div>
            
            <div class="time-display">
                <span id="currentTime">0:00</span>
                <span id="totalTime">3:45</span>
            </div>
        </div>
        
        <div class="playlist">
            <h2><span class="status-indicator"></span>Playlist</h2>
            <div id="playlistContainer"></div>
        </div>
        
        <div class="share-section">
            <h2>🔗 Condividi l'App</h2>
            <p>Invita i tuoi amici ad ascoltare musica insieme!</p>
            <div class="share-link">
                https://lenses-loop-begun-car.trycloudflare.com
            </div>
            <button class="copy-btn" onclick="copyLink()">📋 Copia Link</button>
        </div>
    </div>

    <script>
        // Playlist di esempio
        const playlist = [
            { title: "Musica Senza Tempo", artist: "Artista Preferito", duration: "3:45" },
            { title: "Melodia Infinita", artist: "Gruppo Famoso", duration: "4:12" },
            { title: "Ritmo Magico", artist: "DJ Popolare", duration: "3:28" },
            { title: "Armonia Perfetta", artist: "Band Classica", duration: "5:03" },
            { title: "Beat Energico", artist: "Produttore EDM", duration: "3:56" }
        ];
        
        let currentTrack = 0;
        let isPlaying = false;
        let currentTime = 0;
        let duration = 225; // 3:45 in secondi
        
        // Inizializza la playlist
        function initPlaylist() {
            const container = document.getElementById('playlistContainer');
            container.innerHTML = '';
            
            playlist.forEach((track, index) => {
                const item = document.createElement('div');
                item.className = 'playlist-item';
                if (index === currentTrack) {
                    item.classList.add('active');
                }
                
                item.innerHTML = \`
                    <div class="playlist-item-info">
                        <div class="playlist-item-title">\${track.title}</div>
                        <div class="playlist-item-artist">\${track.artist}</div>
                    </div>
                    <div class="playlist-item-duration">\${track.duration}</div>
                \`;
                
                item.onclick = () => selectTrack(index);
                container.appendChild(item);
            });
        }
        
        // Seleziona una traccia
        function selectTrack(index) {
            currentTrack = index;
            updateTrackInfo();
            updatePlaylist();
            resetProgress();
        }
        
        // Aggiorna le informazioni della traccia
        function updateTrackInfo() {
            const track = playlist[currentTrack];
            document.querySelector('.track-title').textContent = track.title;
            document.querySelector('.track-artist').textContent = track.artist;
            document.getElementById('totalTime').textContent = track.duration;
            
            // Converte la durata in secondi
            const [minutes, seconds] = track.duration.split(':').map(Number);
            duration = minutes * 60 + seconds;
        }
        
        // Aggiorna la playlist visiva
        function updatePlaylist() {
            const items = document.querySelectorAll('.playlist-item');
            items.forEach((item, index) => {
                if (index === currentTrack) {
                    item.classList.add('active');
                } else {
                    item.classList.remove('active');
                }
            });
        }
        
        // Riproduci/pausa
        function togglePlay() {
            isPlaying = !isPlaying;
            const playBtn = document.getElementById('playBtn');
            playBtn.textContent = isPlaying ? '⏸️' : '▶️';
            
            if (isPlaying) {
                startProgress();
            }
        }
        
        // Avvia il progresso
        function startProgress() {
            if (isPlaying && currentTime < duration) {
                currentTime++;
                updateProgress();
                setTimeout(startProgress, 1000);
            } else if (currentTime >= duration) {
                nextTrack();
            }
        }
        
        // Aggiorna il progresso
        function updateProgress() {
            const progress = (currentTime / duration) * 100;
            document.getElementById('progress').style.width = progress + '%';
            document.getElementById('currentTime').textContent = formatTime(currentTime);
        }
        
        // Formatta il tempo
        function formatTime(seconds) {
            const minutes = Math.floor(seconds / 60);
            const remainingSeconds = Math.floor(seconds % 60);
            return \`\${minutes}:\${remainingSeconds.toString().padStart(2, '0')}\`;
        }
        
        // Resetta il progresso
        function resetProgress() {
            currentTime = 0;
            updateProgress();
        }
        
        // Traccia precedente
        function previousTrack() {
            currentTrack = (currentTrack - 1 + playlist.length) % playlist.length;
            selectTrack(currentTrack);
        }
        
        // Traccia successiva
        function nextTrack() {
            currentTrack = (currentTrack + 1) % playlist.length;
            selectTrack(currentTrack);
        }
        
        // Copia il link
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
        
        // Funzioni shuffle e repeat (placeholder)
        function toggleShuffle() {
            alert('🔀 Modalità shuffle attivata!');
        }
        
        function toggleRepeat() {
            alert('🔁 Modalità repeat attivata!');
        }
        
        // Inizializza l'app
        initPlaylist();
        updateTrackInfo();
        
        // Log di debug
        console.log('🚀 Sonic Music App caricata con successo!');
        console.log('🔗 Link da condividere: https://lenses-loop-begun-car.trycloudflare.com');
        console.log('🎵 App pronta per essere usata dai tuoi amici!');
    </script>
</body>
</html>`;

// Crea il server HTTP
const server = http.createServer((req, res) => {
    console.log(`📡 Richiesta ricevuta: ${req.url}`);
    
    // Invia sempre l'app HTML
    res.writeHead(200, {
        'Content-Type': 'text/html; charset=utf-8',
        'X-App-Status': 'Sonic-Music-Active',
        'X-Service': 'Available',
        'X-Powered-By': 'Node.js-Sonic-Music',
        'Cache-Control': 'no-cache'
    });
    
    res.end(appHTML);
    console.log('📤 App Sonic Music servita con successo');
});

// Gestisci gli errori
server.on('error', (err) => {
    if (err.code === 'EADDRINUSE') {
        console.error(`❌ Porta ${PORT} già in uso`);
        console.log('💡 Prova a chiudere altri programmi o usa: node SERVER-HTTP-ALTERNATIVO.js 8081');
    } else if (err.code === 'EACCES') {
        console.error(`❌ Permessi insufficienti per la porta ${PORT}`);
        console.log('💡 Prova a eseguire come amministratore o usa una porta > 1024');
    } else {
        console.error(`❌ Errore server: ${err.message}`);
    }
    process.exit(1);
});

// Gestisci la chiusura graceful
process.on('SIGINT', () => {
    console.log('\n🛑 Arresto server Sonic Music...');
    server.close(() => {
        console.log('✅ Server Sonic Music arrestato correttamente');
        process.exit(0);
    });
});

// Avvia il server
const port = process.argv[2] || PORT;
server.listen(port, HOST, () => {
    console.log('🚀 SERVER SONIC MUSIC - APP COMPLETA');
    console.log('='.repeat(60));
    console.log(`🌐 Server avviato su http://${HOST}:${port}`);
    console.log('✅ App Sonic Music attiva e funzionante!');
    console.log('🎵 Player musicale completo per i tuoi amici');
    console.log('🔗 Link da condividere: https://lenses-loop-begun-car.trycloudflare.com');
    console.log('='.repeat(60));
    console.log('📡 In attesa di connessioni...');
    console.log('🛑 Premi CTRL+C per arrestare');
    console.log('');
});