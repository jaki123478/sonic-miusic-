import React from 'react';
import ReactDOM from 'react-dom/client';
import './index.css'; // Potrebbe essere necessario creare questo file
import App from './App';
import reportWebVitals from './reportWebVitals'; // Potrebbe essere necessario creare questo file

const root = ReactDOM.createRoot(document.getElementById('root'));
root.render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);

// Registrazione Service Worker per PWA
if ('serviceWorker' in navigator) {
  window.addEventListener('load', () => {
    navigator.serviceWorker.register('/service-worker.js')
      .then(registration => {
        console.log('Service Worker registrato con successo:', registration.scope);
        
        // Registra sync per sincronizzazione in background
        if ('sync' in registration) {
          registration.sync.register('background-music-sync')
            .then(() => console.log('Background sync registrato'))
            .catch(err => console.error('Errore registrazione sync:', err));
        }
        
        // Gestisci aggiornamenti
        registration.addEventListener('updatefound', () => {
          const newWorker = registration.installing;
          newWorker.addEventListener('statechange', () => {
            if (newWorker.state === 'installed' && navigator.serviceWorker.controller) {
              console.log('Nuovo service worker disponibile');
            }
          });
        });
      })
      .catch(error => {
        console.error('Errore registrazione Service Worker:', error);
      });
  });
  
  // Gestisci messaggi dal service worker
  navigator.serviceWorker.addEventListener('message', event => {
    if (event.data && event.data.type === 'SYNC_FAVORITES') {
      console.log('Sincronizzazione preferiti richiesta:', event.data.timestamp);
      // Puoi aggiungere logica per sincronizzare i preferiti qui
    }
  });
}

// Registra notifiche push se supportate
if ('Notification' in window && 'PushManager' in window) {
  Notification.requestPermission().then(permission => {
    console.log('Permessi notifiche:', permission);
  });
}

// If you want to start measuring performance in your app, pass a function
// to log results (for example: reportWebVitals(console.log))
// or send to an analytics endpoint. Learn more: https://bit.ly/CRA-vitals
reportWebVitals();
