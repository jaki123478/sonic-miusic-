const express = require('express'); 
const cors = require('cors'); 
const path = require('path'); 
const YTMusic = require('ytmusic-api');

const app = express(); 
const ytmusic = new YTMusic(); 
const PORT = process.env.PORT || 3000; 

app.use(cors()); 
app.use(express.json()); 

// Inizializzazione API 
const init = async () => { 
    await ytmusic.initialize(); 
    console.log("✅ Motore Sonic Music Online"); 
}; 
init(); 

// Endpoint API 
app.get('/api/search', async (req, res) => { 
    try { 
        const query = req.query.q; 
        if (!query) return res.json([]); 
        const results = await ytmusic.searchSongs(query); 
        const cleanResults = results.map(track => ({ 
            id: track.videoId, 
            title: track.name, 
            artist: track.artist.name || track.artist, 
            thumbnail: track.thumbnails[track.thumbnails.length - 1]?.url, 
            duration: track.durationText || "3:00" 
        })); 
        res.json(cleanResults); 
    } catch (error) { 
        res.status(500).json({ error: "Errore API" }); 
    } 
}); 

app.get('/api/random-music', async (req, res) => {
    try {
        const page = parseInt(req.query.page) || 1;
        const limit = parseInt(req.query.limit) || 20;
        const offset = (page - 1) * limit;
        
        // Array di query generiche per variare i risultati
        const queries = [
            "top songs 2024",
            "popular music",
            "trending songs",
            "viral hits",
            "chart toppers",
            "hot tracks",
            "new releases",
            "bestsellers",
            "most played",
            "global hits"
        ];
        
        // Seleziona una query diversa per ogni pagina
        const queryIndex = (page - 1) % queries.length;
        const genericQuery = queries[queryIndex];
        
        console.log(`Richiesta musica casuale - Pagina: ${page}, Limite: ${limit}, Query: ${genericQuery}`);
        
        const results = await ytmusic.searchSongs(genericQuery);
        const cleanResults = results.map(track => ({
            id: track.videoId,
            title: track.name,
            artist: track.artist.name || track.artist,
            thumbnail: track.thumbnails[track.thumbnails.length - 1]?.url,
            duration: track.durationText || "3:00"
        }));

        // Seleziona un sottoinsieme casuale di brani per la pagina richiesta
        const randomTracks = [];
        const availableTracks = [...cleanResults]; // Copia per non modificare l'originale
        const numberOfTracks = Math.min(limit, availableTracks.length);
        
        for (let i = 0; i < numberOfTracks; i++) {
            const randomIndex = Math.floor(Math.random() * availableTracks.length);
            randomTracks.push(availableTracks.splice(randomIndex, 1)[0]);
        }
        
        console.log(`Restituite ${randomTracks.length} tracce casuali per la pagina ${page}`);
        res.json(randomTracks);
    } catch (error) {
        console.error("Errore durante il recupero della musica casuale:", error);
        res.status(500).json({ error: "Errore durante il recupero della musica casuale" });
    }
});

// SERVIZIO FILE STATICI - Disabilitato per tunnel Cloudflare
// Il frontend è su porta 3001, il tunnel punta direttamente al backend API
app.get('/', (req, res) => { 
    res.json({ message: "Sonic Music Backend API - Usa il frontend su porta 3001", tunnel: "https://lenses-loop-begun-car.trycloudflare.com" }); 
}); 

app.listen(PORT, '0.0.0.0', () => console.log(`Server attivo sulla porta ${PORT}`));