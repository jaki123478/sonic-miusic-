// Service Worker per Sonic Music App - Permette funzionamento in background
const CACHE_NAME = 'sonic-music-v1';
const urlsToCache = [
  '/',
  '/SONIC-MUSIC-APP.html',
  '/manifest.json'
];

// Installazione Service Worker
self.addEventListener('install', event => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then(cache => {
        console.log('Cache aperta');
        return cache.addAll(urlsToCache);
      })
  );
});

// Attivazione Service Worker
self.addEventListener('activate', event => {
  event.waitUntil(
    caches.keys().then(cacheNames => {
      return Promise.all(
        cacheNames.map(cacheName => {
          if (cacheName !== CACHE_NAME) {
            console.log('Rimozione vecchia cache');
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
        return fetch(event.request);
      })
  );
});

// Gestione messaggi per media session
self.addEventListener('message', event => {
  if (event.data && event.data.type === 'MEDIA_SESSION') {
    // Gestisci i comandi media quando l'app è in background
    const { action } = event.data;
    
    // Invia messaggio a tutti i client connessi
    self.clients.matchAll().then(clients => {
      clients.forEach(client => {
        client.postMessage({
          type: 'MEDIA_CONTROL',
          action: action
        });
      });
    });
  }
});

// Notifiche push per musica in background
self.addEventListener('push', event => {
  const options = {
    body: 'La tua musica sta continuando in background!',
    icon: '/manifest.json',
    badge: '/manifest.json',
    vibrate: [200, 100, 200],
    tag: 'music-background',
    requireInteraction: false
  };

  event.waitUntil(
    self.registration.showNotification('Sonic Music', options)
  );
});