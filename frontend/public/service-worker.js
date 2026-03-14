const CACHE_NAME = 'sonic-music-v1';
const urlsToCache = [
  '/',
  '/static/js/bundle.js',
  '/static/css/main.css',
  '/favicon.ico',
  '/logo192.png',
  '/logo512.png'
];

// Installazione service worker
self.addEventListener('install', event => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then(cache => {
        console.log('Cache aperta');
        return cache.addAll(urlsToCache);
      })
  );
});

// Attivazione service worker
self.addEventListener('activate', event => {
  event.waitUntil(
    caches.keys().then(cacheNames => {
      return Promise.all(
        cacheNames.map(cacheName => {
          if (cacheName !== CACHE_NAME) {
            console.log('Rimozione vecchia cache:', cacheName);
            return caches.delete(cacheName);
          }
        })
      );
    })
  );
});

// Intercettazione richieste
self.addEventListener('fetch', event => {
  event.respondWith(
    caches.match(event.request)
      .then(response => {
        // Cache hit - restituisci risposta
        if (response) {
          return response;
        }

        // Clona la richiesta
        const fetchRequest = event.request.clone();

        return fetch(fetchRequest).then(response => {
          // Controlla se riceviamo una risposta valida
          if (!response || response.status !== 200 || response.type !== 'basic') {
            return response;
          }

          // Clona la risposta
          const responseToCache = response.clone();

          caches.open(CACHE_NAME)
            .then(cache => {
              cache.put(event.request, responseToCache);
            });

          return response;
        });
      })
  );
});

// Background sync per musica
self.addEventListener('sync', event => {
  if (event.tag === 'background-music-sync') {
    event.waitUntil(syncMusicData());
  }
});

// Notifiche push per musica in background
self.addEventListener('push', event => {
  const options = {
    body: 'Riproduzione in background attiva',
    icon: '/logo192.png',
    badge: '/logo192.png',
    vibrate: [200, 100, 200],
    data: {
      dateOfArrival: Date.now(),
      primaryKey: 1
    }
  };

  event.waitUntil(
    self.registration.showNotification('Sonic Music', options)
  );
});

// Gestione notifiche
self.addEventListener('notificationclick', event => {
  console.log('Notifica cliccata');
  event.notification.close();
  event.waitUntil(
    clients.openWindow('/')
  );
});

// Funzione per sincronizzare dati musica
async function syncMusicData() {
  try {
    console.log('Sincronizzazione dati musica in background...');
    
    // Recupera dati dal localStorage (favoriti, ultima canzone, etc.)
    const clients = await self.clients.matchAll();
    
    // Sincronizza preferiti
    if (clients.length > 0) {
      clients.forEach(client => {
        client.postMessage({
          type: 'SYNC_FAVORITES',
          timestamp: Date.now()
        });
      });
    }
    
    // Salva stato attuale per ripresa offline
    const musicState = {
      timestamp: Date.now(),
      lastSync: new Date().toISOString(),
      backgroundActive: true
    };
    
    // Salva nello storage del service worker
    await caches.open('sonic-music-state').then(cache => {
      cache.put('/music-state', new Response(JSON.stringify(musicState)));
    });
    
    console.log('Sincronizzazione completata:', musicState);
    
  } catch (error) {
    console.error('Errore sincronizzazione:', error);
  }
}