import React, { useState, useRef, useEffect } from 'react'; 
import ReactPlayer from 'react-player/youtube'; 
import { Play, Pause, SkipForward, SkipBack, Search, Zap, Layout, Heart, Volume2, Settings } from 'lucide-react'; 
import './App.css'; 

const App = () => { 
  const [query, setQuery] = useState(''); 
  const [results, setResults] = useState([]); 
  const [currentTrack, setCurrentTrack] = useState(null); 
  const [isPlaying, setIsPlaying] = useState(() => {
    const savedIsPlaying = localStorage.getItem('isPlaying');
    return savedIsPlaying ? JSON.parse(savedIsPlaying) : false;
  }); 
  const [loading, setLoading] = useState(false); 
  const [favorites, setFavorites] = useState(() => {
    const savedFavorites = localStorage.getItem('favorites');
    return savedFavorites ? JSON.parse(savedFavorites) : [];
  }); 
  const [volume, setVolume] = useState(() => {
    const savedVolume = localStorage.getItem('volume');
    return savedVolume ? parseFloat(savedVolume) : 0.5;
  }); 
  const [progress, setProgress] = useState(0); 
  const [duration, setDuration] = useState(0);
  const playerRef = useRef(null);
  const [audioQualityMessage, setAudioQualityMessage] = useState('');
  const [selectedQuality, setSelectedQuality] = useState('hd1080');
  const [showQualitySelector, setShowQualitySelector] = useState(false);
  const [activeView, setActiveView] = useState(() => {
    const savedActiveView = localStorage.getItem('activeView');
    return savedActiveView ? savedActiveView : 'home';
  }); // 'home', 'favorites' o 'dashboard'
  const [installPrompt, setInstallPrompt] = useState(null);
  const [showInstallButton, setShowInstallButton] = useState(false);

  // Register service worker for PWA
  useEffect(() => {
    if ('serviceWorker' in navigator) {
      window.addEventListener('load', () => {
        navigator.serviceWorker.register('/service-worker.js')
          .then(registration => {
            console.log('ServiceWorker registrato:', registration);
          })
          .catch(error => {
            console.log('ServiceWorker registrazione fallita:', error);
          });
      });
    }

    // Gestisci l'evento di installazione PWA
    const handleBeforeInstallPrompt = (e) => {
      e.preventDefault();
      setInstallPrompt(e);
      setShowInstallButton(true);
    };

    window.addEventListener('beforeinstallprompt', handleBeforeInstallPrompt);

    return () => {
      window.removeEventListener('beforeinstallprompt', handleBeforeInstallPrompt);
    };
  }, []);
  const [randomTracks, setRandomTracks] = useState([]);
  const [bassLevel, setBassLevel] = useState(0);
  const [trebleLevel, setTrebleLevel] = useState(0);
  const [dashboardLoading, setDashboardLoading] = useState(false);
  const [dashboardPage, setDashboardPage] = useState(1);
  const [hasMoreDashboard, setHasMoreDashboard] = useState(true);
  const [dashboardCache, setDashboardCache] = useState({});
  const audioContextRef = useRef(null);
  const bassFilterRef = useRef(null);
  const trebleFilterRef = useRef(null);
  const sourceRef = useRef(null);

  // Effects for saving state to localStorage
  useEffect(() => {
    localStorage.setItem('isPlaying', JSON.stringify(isPlaying));
  }, [isPlaying]);

  useEffect(() => {
    localStorage.setItem('favorites', JSON.stringify(favorites));
  }, [favorites]);

  useEffect(() => {
    localStorage.setItem('volume', volume.toString());
  }, [volume]);

  useEffect(() => {
    localStorage.setItem('activeView', activeView);
  }, [activeView]);

  // Media Session API for system-level playback controls
  useEffect(() => {
    if ('mediaSession' in navigator && currentTrack) {
      navigator.mediaSession.metadata = new MediaMetadata({
        title: currentTrack.title,
        artist: currentTrack.artist,
        album: 'Sonic Music',
        artwork: [
          { src: currentTrack.thumbnail, sizes: '96x96', type: 'image/jpeg' },
          { src: currentTrack.thumbnail, sizes: '128x128', type: 'image/jpeg' },
          { src: currentTrack.thumbnail, sizes: '192x192', type: 'image/jpeg' },
          { src: currentTrack.thumbnail, sizes: '256x256', type: 'image/jpeg' },
          { src: currentTrack.thumbnail, sizes: '384x384', type: 'image/jpeg' },
          { src: currentTrack.thumbnail, sizes: '512x512', type: 'image/jpeg' },
        ]
      });

      // Media session action handlers
      navigator.mediaSession.setActionHandler('play', () => {
        setIsPlaying(true);
      });

      navigator.mediaSession.setActionHandler('pause', () => {
        setIsPlaying(false);
      });

      navigator.mediaSession.setActionHandler('previoustrack', () => {
        // Play previous track logic - usa la stessa logica dei pulsanti
        if (!currentTrack) return;
        
        // Determina la lista corrente basata sulla vista attiva
        let currentList = [];
        if (activeView === 'favorites') {
          currentList = favorites;
        } else if (activeView === 'dashboard') {
          currentList = randomTracks;
        } else {
          currentList = results;
        }
        
        if (currentList.length === 0) return;
        
        const currentIndex = currentList.findIndex(track => track.id === currentTrack.id);
        if (currentIndex === -1) return;
        
        const prevIndex = currentIndex > 0 ? currentIndex - 1 : currentList.length - 1;
        setCurrentTrack(currentList[prevIndex]);
        setIsPlaying(true);
      });

      navigator.mediaSession.setActionHandler('nexttrack', () => {
        // Play next track logic - usa la stessa logica dei pulsanti
        if (!currentTrack) return;
        
        // Determina la lista corrente basata sulla vista attiva
        let currentList = [];
        if (activeView === 'favorites') {
          currentList = favorites;
        } else if (activeView === 'dashboard') {
          currentList = randomTracks;
        } else {
          currentList = results;
        }
        
        if (currentList.length === 0) return;
        
        const currentIndex = currentList.findIndex(track => track.id === currentTrack.id);
        if (currentIndex === -1) return;
        
        const nextIndex = currentIndex < currentList.length - 1 ? currentIndex + 1 : 0;
        setCurrentTrack(currentList[nextIndex]);
        setIsPlaying(true);
      });
    }
  }, [currentTrack, favorites, activeView, results, randomTracks]);

  // Funzione migliorata per caricare musica casuale con infinite scroll
  const fetchRandomMusic = async (page = 1, append = false) => {
    // Controlla se abbiamo i dati in cache
    const cacheKey = `page_${page}`;
    if (dashboardCache[cacheKey]) {
      if (append) {
        setRandomTracks(prev => [...prev, ...dashboardCache[cacheKey]]);
      } else {
        setRandomTracks(dashboardCache[cacheKey]);
      }
      return;
    }

    setDashboardLoading(true);
    try {
      const res = await fetch(`/api/random-music?page=${page}&limit=20`);
      const data = await res.json();
      
      // Salva in cache
      setDashboardCache(prev => ({
        ...prev,
        [cacheKey]: data
      }));
      
      if (append) {
        setRandomTracks(prev => [...prev, ...data]);
      } else {
        setRandomTracks(data);
      }
      
      // Se riceviamo meno di 20 tracce, probabilmente non ci sono più dati
      if (data.length < 20) {
        setHasMoreDashboard(false);
      }
      
      setDashboardPage(page);
    } catch (error) {
      console.error("Errore durante il recupero della musica casuale:", error);
      console.log(`Errore dashboard: ${error.message}`);
    } finally {
      setDashboardLoading(false);
    }
  };

  // Carica musica casuale quando si entra nella dashboard
  useEffect(() => {
    if (activeView === 'dashboard') {
      // Resetta lo stato se stiamo entrando nella dashboard per la prima volta
      if (randomTracks.length === 0) {
        fetchRandomMusic(1, false);
      }
    }
  }, [activeView]);

  // Infinite scroll handler
  const handleDashboardScroll = (e) => {
    if (dashboardLoading || !hasMoreDashboard) return;
    
    const { scrollTop, scrollHeight, clientHeight } = e.target;
    const scrolledToBottom = Math.abs(scrollHeight - scrollTop - clientHeight) < 10;
    
    if (scrolledToBottom) {
      fetchRandomMusic(dashboardPage + 1, true);
    }
  };

  // Auto-refresh dashboard ogni 5 minuti quando è attiva
  useEffect(() => {
    let interval;
    if (activeView === 'dashboard') {
      interval = setInterval(() => {
        // Carica nuova musica solo se non stiamo già caricando
        if (!dashboardLoading) {
          fetchRandomMusic(1, false);
        }
      }, 5 * 60 * 1000); // 5 minuti
    }
    
    return () => {
      if (interval) clearInterval(interval);
    };
  }, [activeView, dashboardLoading]);

  // Funzione per gestire l'installazione PWA
  const handleInstallClick = async () => {
    if (!installPrompt) {
      return;
    }

    installPrompt.prompt();
    const { outcome } = await installPrompt.userChoice;
    
    if (outcome === 'accepted') {
      console.log('Utente ha accettato l\'installazione');
    } else {
      console.log('Utente ha rifiutato l\'installazione');
    }
    
    setInstallPrompt(null);
    setShowInstallButton(false);
  };

  // Initialize audio context and filters
  useEffect(() => {
    const initAudioContext = () => {
      if (!audioContextRef.current) {
        audioContextRef.current = new (window.AudioContext || window.webkitAudioContext)();
        
        // Create bass filter (low shelf)
        bassFilterRef.current = audioContextRef.current.createBiquadFilter();
        bassFilterRef.current.type = 'lowshelf';
        bassFilterRef.current.frequency.value = 320;
        bassFilterRef.current.gain.value = bassLevel;
        
        // Create treble filter (high shelf)
        trebleFilterRef.current = audioContextRef.current.createBiquadFilter();
        trebleFilterRef.current.type = 'highshelf';
        trebleFilterRef.current.frequency.value = 3200;
        trebleFilterRef.current.gain.value = trebleLevel;
        
        // Connect filters in series
        bassFilterRef.current.connect(trebleFilterRef.current);
        trebleFilterRef.current.connect(audioContextRef.current.destination);
      }
    };

    if (currentTrack && isPlaying) {
      initAudioContext();
    }

    return () => {
      if (audioContextRef.current && audioContextRef.current.state !== 'closed') {
        // Don't close the context, just disconnect if needed
      }
    };
  }, [currentTrack, isPlaying]);

  // Chiudi il selettore di qualità quando si clicca fuori
  useEffect(() => {
    const handleClickOutside = (event) => {
      if (showQualitySelector && !event.target.closest('.quality-control')) {
        setShowQualitySelector(false);
      }
    };

    document.addEventListener('mousedown', handleClickOutside);
    return () => {
      document.removeEventListener('mousedown', handleClickOutside);
    };
  }, [showQualitySelector]);

  const handleAudioQuality = (quality = null) => {
    const qualityToSet = quality || selectedQuality;
    try {
      if (playerRef.current) {
        const internalPlayer = playerRef.current.getInternalPlayer();
        if (internalPlayer && internalPlayer.setPlaybackQuality) {
          // Imposta la qualità specificata
          internalPlayer.setPlaybackQuality(qualityToSet);
          setSelectedQuality(qualityToSet);
          const qualityNames = {
            'small': 'Bassa (240p)',
            'medium': 'Media (360p)', 
            'large': 'Alta (480p)',
            'hd720': 'HD (720p)',
            'hd1080': 'Full HD (1080p)',
            'hd1440': 'QHD (1440p)',
            'hd2160': '4K (2160p)'
          };
          setAudioQualityMessage(`Qualità audio impostata a: ${qualityNames[qualityToSet] || qualityToSet}`);
        } else {
          setAudioQualityMessage('Impossibile modificare la qualità: player non disponibile');
        }
      } else {
        setAudioQualityMessage('Player non inizializzato');
      }
    } catch (error) {
      console.error('Errore nel settare la qualità audio:', error);
      setAudioQualityMessage('Errore nel miglioramento della qualità audio');
    }
    setTimeout(() => setAudioQualityMessage(''), 3000);
  }; 

  const searchMusic = async (e) => { 
    e.preventDefault(); 
    if(!query) return; 
    setLoading(true); 
    try { 
      // NOTA: Usiamo URL relativo per farlo funzionare ovunque 
      const res = await fetch(`/api/search?q=${encodeURIComponent(query)}`); 
      const data = await res.json(); 
      setResults(data); 
    } catch (err) { console.error("Errore di caricamento"); } 
    setLoading(false); 
  }; 

  const toggleFavorite = (track) => { 
    const isFav = favorites.some(fav => fav.id === track.id); 
    if (isFav) { 
      setFavorites(favorites.filter(fav => fav.id !== track.id)); 
      console.log('Rimosso dai preferiti:', track.title, favorites.filter(fav => fav.id !== track.id));
    } else { 
      setFavorites([...favorites, track]); 
      console.log('Aggiunto ai preferiti:', track.title, [...favorites, track]);
    } 
  }; 

  const skipToPrevious = () => { 
    if (!currentTrack) return; 
    
    // Determina la lista corrente basata sulla vista attiva
    let currentList = [];
    if (activeView === 'favorites') {
      currentList = favorites;
    } else if (activeView === 'dashboard') {
      currentList = randomTracks;
    } else {
      currentList = results;
    }
    
    if (currentList.length === 0) return; 
    
    const currentIndex = currentList.findIndex(track => track.id === currentTrack.id); 
    if (currentIndex === -1) return; // Traccia non trovata nella lista corrente
    
    const prevIndex = currentIndex > 0 ? currentIndex - 1 : currentList.length - 1; 
    setCurrentTrack(currentList[prevIndex]); 
    setIsPlaying(true); 
  }; 

  const skipToNext = () => { 
    if (!currentTrack) return; 
    
    // Determina la lista corrente basata sulla vista attiva
    let currentList = [];
    if (activeView === 'favorites') {
      currentList = favorites;
    } else if (activeView === 'dashboard') {
      currentList = randomTracks;
    } else {
      currentList = results;
    }
    
    if (currentList.length === 0) return; 
    
    const currentIndex = currentList.findIndex(track => track.id === currentTrack.id); 
    if (currentIndex === -1) return; // Traccia non trovata nella lista corrente
    
    const nextIndex = currentIndex < currentList.length - 1 ? currentIndex + 1 : 0; 
    setCurrentTrack(currentList[nextIndex]); 
    setIsPlaying(true); 
  }; 

  const handleVolumeChange = (e) => { 
    setVolume(parseFloat(e.target.value)); 
  }; 

  const handleProgress = (state) => { 
    setProgress(state.played); 
  }; 

  const handleDuration = (duration) => {
    setDuration(duration);
  }; 

  const formatTime = (seconds) => { 
    if (isNaN(seconds)) return '0:00'; 
    const mins = Math.floor(seconds / 60); 
    const secs = Math.floor(seconds % 60); 
    return `${mins}:${secs.toString().padStart(2, '0')}`; 
  }; 

  const handleSeek = (e) => {
    if (playerRef.current && duration > 0) {
      const progressBar = e.currentTarget;
      const clickX = e.clientX - progressBar.getBoundingClientRect().left;
      const newProgress = clickX / progressBar.offsetWidth;
      playerRef.current.seekTo(newProgress, 'fraction');
    }
  };

  const handleBassChange = (e) => {
    const newBassLevel = parseFloat(e.target.value);
    setBassLevel(newBassLevel);
    // Nota: L'equalizzatore richiede file audio locali o streaming diretto
    // YouTube iframe non permette elaborazione audio per motivi di sicurezza
    console.log(`Bass level changed to: ${newBassLevel}dB`);
  };

  const handleTrebleChange = (e) => {
    const newTrebleLevel = parseFloat(e.target.value);
    setTrebleLevel(newTrebleLevel);
    // Nota: L'equalizzatore richiede file audio locali o streaming diretto
    // YouTube iframe non permette elaborazione audio per motivi di sicurezza
    console.log(`Treble level changed to: ${newTrebleLevel}dB`);
  };

  return ( 
    <div className="sonic-app"> 
      {currentTrack && ( 
        <ReactPlayer 
          ref={playerRef}
          url={`https://www.youtube.com/watch?v=${currentTrack.id}`} 
          playing={isPlaying} 
          volume={volume} 
          onProgress={handleProgress} 
          onDuration={handleDuration}
          width="0" 
          height="0"
          playsinline={true}
          webkit-playsinline="true"
          config={{
            youtube: {
              playerVars: {
                playsinline: 1,
                modestbranding: 1,
                rel: 0,
                showinfo: 0,
                iv_load_policy: 3
              }
            }
          }}
          onStart={() => {
            // Connect audio to our filters when playback starts and optimize quality
            setTimeout(() => {
              if (playerRef.current && audioContextRef.current) {
                try {
                  // Get the actual audio element from ReactPlayer
                  const internalPlayer = playerRef.current.getInternalPlayer();
                  let audioElement = null;
                  
                  // ReactPlayer might return different types depending on the source
                  if (internalPlayer && internalPlayer.tagName === 'VIDEO') {
                    audioElement = internalPlayer;
                  } else if (internalPlayer && internalPlayer.getInternalPlayer) {
                    // Sometimes it's nested
                    const nestedPlayer = internalPlayer.getInternalPlayer();
                    if (nestedPlayer && nestedPlayer.tagName === 'VIDEO') {
                      audioElement = nestedPlayer;
                    }
                  }
                  
                  // Imposta automaticamente la qualità massima quando il video inizia
                  if (internalPlayer && internalPlayer.setPlaybackQuality) {
                    try {
                      internalPlayer.setPlaybackQuality('hd1080');
                      console.log('Qualità audio automaticamente impostata a HD 1080p');
                    } catch (qualityError) {
                      console.warn('Impossibile impostare la qualità automaticamente:', qualityError);
                    }
                  }
                  
                  if (audioElement && audioElement.tagName === 'VIDEO') {
                    // Create media source from the audio element
                    const audioSource = audioContextRef.current.createMediaElementSource(audioElement);
                    
                    // Disconnect from default destination and connect to our filter chain
                    audioSource.disconnect();
                    audioSource.connect(bassFilterRef.current);
                    
                    // Store reference for cleanup
                    sourceRef.current = audioSource;
                    
                    console.log('Audio filters connected successfully');
                  }
                } catch (error) {
                  console.log('Could not connect audio filters:', error);
                }
              }
            }, 100); // Small delay to ensure player is ready
          }}
        /> 
      )} 
      <aside className="sidebar"> 
        <div className="logo"><Zap size={20} fill="#a855f7" /> SONIC MUSIC</div> 
        <nav> 
          <div className={`nav-item ${activeView === 'home' ? 'active' : ''}`} onClick={() => setActiveView('home')}><Layout size={20}/> Home</div> 
          <div className="nav-item" onClick={() => { setActiveView('home'); setResults([]); setQuery(''); }}><Search size={20}/> Esplora</div> 
          <div className={`nav-item ${activeView === 'dashboard' ? 'active' : ''}`} onClick={() => setActiveView('dashboard')}><Zap size={20}/> Dashboard</div>
          <div className={`nav-item ${activeView === 'favorites' ? 'active' : ''}`} onClick={() => setActiveView('favorites')}><Heart size={20}/> Preferiti</div> 
        </nav> 
      </aside> 
      <main> 
        <header>
          <form onSubmit={searchMusic} className="search-bar">
            <Search className="search-icon" size={20} />
            <input
              placeholder="Cerca musica..."
              value={query}
              onChange={(e) => {
                setQuery(e.target.value);
                if (!e.target.value) setResults([]); // Clear results if query is empty
              }}
            />
          </form>
          {showInstallButton && (
            <button 
              onClick={handleInstallClick}
              className="install-button"
              style={{
                background: 'linear-gradient(45deg, #1db954, #1ed760)',
                color: 'white',
                border: 'none',
                padding: '10px 20px',
                borderRadius: '25px',
                fontSize: '14px',
                fontWeight: 'bold',
                cursor: 'pointer',
                marginLeft: '15px',
                transition: 'all 0.3s ease',
                boxShadow: '0 4px 15px rgba(29, 185, 84, 0.3)'
              }}
              onMouseEnter={(e) => {
                e.target.style.transform = 'translateY(-2px)';
                e.target.style.boxShadow = '0 6px 20px rgba(29, 185, 84, 0.4)';
              }}
              onMouseLeave={(e) => {
                e.target.style.transform = 'translateY(0)';
                e.target.style.boxShadow = '0 4px 15px rgba(29, 185, 84, 0.3)';
              }}
            >
              📱 Installa App
            </button>
          )}
        </header>

        {results.length > 0 ? (
          <section className="results">
            <h2>{loading ? 'Caricamento...' : 'Risultati di ricerca'}</h2>
            <div className="track-list">
              {results.map(t => (
                <div key={t.id} onClick={() => { setCurrentTrack(t); setIsPlaying(true); }} className={`track ${currentTrack?.id === t.id ? 'active' : ''}`}>
                  <img src={t.thumbnail} alt="" />
                  <div className="info"><b>{t.title}</b><p>{t.artist}</p></div>
                  <span className="time">{t.duration}</span>
                  <button
                    onClick={(e) => { e.stopPropagation(); toggleFavorite(t); }}
                    className={`favorite-btn ${favorites.some(fav => fav.id === t.id) ? 'active' : ''}`}
                  >
                    <Heart size={16} fill={favorites.some(fav => fav.id === t.id) ? '#a855f7' : 'none'} />
                  </button>
                </div>
              ))}
            </div>
          </section>
        ) : (
          <>
            {activeView === 'home' && (
              <section className="results">
                <h2>Benvenuto su Sonic Music!</h2>
              </section>
            )}
            {activeView === 'favorites' && (
              <section className="favorites-list results">
                <h2>Le tue canzoni preferite</h2>
                <div className="track-list">
                  {favorites.length > 0 ? (
                    favorites.map(t => (
                      <div key={t.id} onClick={() => { setCurrentTrack(t); setIsPlaying(true); }} className={`track ${currentTrack?.id === t.id ? 'active' : ''}`}>
                        <img src={t.thumbnail} alt="" />
                        <div className="info"><b>{t.title}</b><p>{t.artist}</p></div>
                        <span className="time">{t.duration}</span>
                        <button
                          onClick={(e) => { e.stopPropagation(); toggleFavorite(t); }}
                          className={`favorite-btn ${favorites.some(fav => fav.id === t.id) ? 'active' : ''}`}
                        >
                          <Heart size={16} fill={favorites.some(fav => fav.id === t.id) ? '#a855f7' : 'none'} />
                        </button>
                      </div>
                    ))
                  ) : (
                    <p className="no-favorites">Nessuna canzone preferita aggiunta.</p>
                  )}
                </div>
              </section>
            )}
            {activeView === 'dashboard' && (
              <section className="dashboard-list results">
                <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '20px' }}>
                  <h2>Musica Casuale</h2>
                  <div style={{ display: 'flex', gap: '10px', alignItems: 'center' }}>
                    <button 
                      onClick={() => {
                        setDashboardPage(1);
                        setRandomTracks([]);
                        setDashboardCache({});
                        setHasMoreDashboard(true);
                        fetchRandomMusic(1, false);
                      }}
                      className="refresh-btn"
                      disabled={dashboardLoading}
                      style={{ 
                        background: 'rgba(168, 85, 247, 0.1)', 
                        border: '1px solid rgba(168, 85, 247, 0.3)', 
                        color: '#a855f7', 
                        padding: '8px 16px', 
                        borderRadius: '8px', 
                        cursor: 'pointer',
                        display: 'flex',
                        alignItems: 'center',
                        gap: '5px',
                        transition: 'all 0.3s ease'
                      }}
                    >
                      <Zap size={16} />
                      {dashboardLoading ? 'Caricamento...' : 'Nuova Musica'}
                    </button>
                    <span style={{ fontSize: '0.9em', color: '#666' }}>
                      {randomTracks.length} tracce
                    </span>
                  </div>
                </div>
                <div 
                  className="track-list dashboard-scroll" 
                  onScroll={handleDashboardScroll}
                  style={{ maxHeight: '60vh', overflowY: 'auto' }}
                >
                  {randomTracks.length > 0 ? (
                    randomTracks.map(t => (
                      <div key={t.id} onClick={() => { setCurrentTrack(t); setIsPlaying(true); }} className={`track ${currentTrack?.id === t.id ? 'active' : ''}`}>
                        <img src={t.thumbnail} alt="" />
                        <div className="info"><b>{t.title}</b><p>{t.artist}</p></div>
                        <span className="time">{t.duration}</span>
                        <button
                          onClick={(e) => { e.stopPropagation(); toggleFavorite(t); }}
                          className={`favorite-btn ${favorites.some(fav => fav.id === t.id) ? 'active' : ''}`}
                        >
                          <Heart size={16} fill={favorites.some(fav => fav.id === t.id) ? '#a855f7' : 'none'} />
                        </button>
                      </div>
                    ))
                  ) : (
                    <p className="no-tracks">Nessuna traccia casuale disponibile.</p>
                  )}
                  {dashboardLoading && (
                    <div style={{ textAlign: 'center', padding: '20px' }}>
                      <div className="loading-spinner" style={{ 
                        width: '30px', 
                        height: '30px', 
                        border: '3px solid rgba(168, 85, 247, 0.1)', 
                        borderTop: '3px solid #a855f7', 
                        borderRadius: '50%', 
                        animation: 'spin 1s linear infinite',
                        margin: '0 auto'
                      }}></div>
                      <p style={{ marginTop: '10px', color: '#666' }}>Caricamento nuove tracce...</p>
                    </div>
                  )}
                  {!hasMoreDashboard && randomTracks.length > 0 && (
                    <div style={{ textAlign: 'center', padding: '20px', color: '#666' }}>
                      <p>🎵 Hai raggiunto la fine della collezione</p>
                      <button 
                        onClick={() => fetchRandomMusic(1, false)}
                        style={{ 
                          background: 'none', 
                          border: 'none', 
                          color: '#a855f7', 
                          cursor: 'pointer', 
                          textDecoration: 'underline' 
                        }}
                      >
                        Ricomincia dall'inizio
                      </button>
                    </div>
                  )}
                </div>
              </section>
            )}
          </>
        )}
      </main> 
      {currentTrack && ( 
        <footer className="player"> 
          <div className="track-info"> 
            <img src={currentTrack.thumbnail} alt="" /> 
            <div><b>{currentTrack.title}</b><p>{currentTrack.artist}</p></div>
            <button
              onClick={(e) => { e.stopPropagation(); toggleFavorite(currentTrack); }}
              className={`favorite-btn ${favorites.some(fav => fav.id === currentTrack.id) ? 'active' : ''}`}
            >
              <Heart size={20} fill={favorites.some(fav => fav.id === currentTrack.id) ? '#a855f7' : 'none'} />
            </button>
          </div> 
          <div className="controls"> 
            <div className="btns"> 
              <button onClick={skipToPrevious} className="control-btn"><SkipBack size={20} /></button> 
              <button onClick={() => setIsPlaying(!isPlaying)} className="play-btn"> 
                {isPlaying ? <Pause fill="black" /> : <Play fill="black" />} 
              </button> 
              <button onClick={skipToNext} className="control-btn"><SkipForward size={20} /></button> 
            </div> 
            <div className="progress-container" onClick={handleSeek}> 
              <span className="time-current">{formatTime(progress * duration)}</span> 
              <div className="bar"><div className="fill" style={{width: `${progress * 100}%`}} /></div> 
              <span className="time-duration">{formatTime(duration)}</span> 
            </div> 
          </div> 
          <div className="extra"> 
            <button 
              onClick={() => toggleFavorite(currentTrack)} 
              className={`favorite-btn ${favorites.some(fav => fav.id === currentTrack.id) ? 'active' : ''}`} 
            > 
              <Heart size={18} fill={favorites.some(fav => fav.id === currentTrack.id) ? '#a855f7' : 'none'} /> 
            </button> 
            <div className="quality-control" style={{position: 'relative'}}>
              <button onClick={() => setShowQualitySelector(!showQualitySelector)} className="quality-btn"> 
                <Settings size={18} /> 
              </button>
              {showQualitySelector && (
                <div className="quality-selector" style={{
                  position: 'absolute',
                  bottom: '100%',
                  right: '0',
                  backgroundColor: '#2a2a2a',
                  border: '1px solid #444',
                  borderRadius: '8px',
                  padding: '10px',
                  minWidth: '150px',
                  zIndex: '1000',
                  boxShadow: '0 4px 12px rgba(0,0,0,0.3)'
                }}>
                  <div style={{marginBottom: '8px', fontSize: '12px', color: '#aaa'}}>Qualità Audio:</div>
                  {[
                    {value: 'small', label: 'Bassa (240p)'},
                    {value: 'medium', label: 'Media (360p)'},
                    {value: 'large', label: 'Alta (480p)'},
                    {value: 'hd720', label: 'HD (720p)'},
                    {value: 'hd1080', label: 'Full HD (1080p)'},
                    {value: 'hd1440', label: 'QHD (1440p)'},
                    {value: 'hd2160', label: '4K (2160p)'}
                  ].map(quality => (
                    <button
                      key={quality.value}
                      onClick={() => {
                        handleAudioQuality(quality.value);
                        setShowQualitySelector(false);
                      }}
                      style={{
                        display: 'block',
                        width: '100%',
                        padding: '6px 8px',
                        marginBottom: '2px',
                        backgroundColor: selectedQuality === quality.value ? '#a855f7' : '#333',
                        color: 'white',
                        border: 'none',
                        borderRadius: '4px',
                        cursor: 'pointer',
                        fontSize: '11px',
                        textAlign: 'left'
                      }}
                    >
                      {quality.label}
                    </button>
                  ))}
                </div>
              )}
            </div> 
            <div className="equalizer-controls">
              <div className="eq-control">
                <span className="eq-label">Bassi</span>
                <input 
                  type="range" 
                  min="-20" 
                  max="20" 
                  step="1" 
                  value={bassLevel} 
                  onChange={handleBassChange} 
                  className="eq-slider bass-slider" 
                  disabled={true}
                  title="EQ non disponibile con YouTube"
                />
                <span className="eq-value">{bassLevel}dB</span>
              </div>
              <div className="eq-control">
                <span className="eq-label">Alti</span>
                <input 
                  type="range" 
                  min="-20" 
                  max="20" 
                  step="1" 
                  value={trebleLevel} 
                  onChange={handleTrebleChange} 
                  className="eq-slider treble-slider" 
                  disabled={true}
                  title="EQ non disponibile con YouTube"
                />
                <span className="eq-value">{trebleLevel}dB</span>
              </div>
              <div style={{fontSize: '10px', color: '#666', textAlign: 'center', marginTop: '5px', maxWidth: '120px'}}>
                EQ non disponibile con YouTube
              </div>
            </div>
            <Volume2 size={18} /> 
            <input 
              type="range" 
              min="0" 
              max="1" 
              step="0.01" 
              value={volume} 
              onChange={handleVolumeChange} 
              className="volume-slider" 
            /> 
            {audioQualityMessage && <span className="audio-quality-message">{audioQualityMessage}</span>} 
          </div> 
        </footer> 
      )} 
    </div> 
  ); 
}; 
export default App;