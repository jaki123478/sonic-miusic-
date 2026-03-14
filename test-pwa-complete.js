// Test completo PWA per Sonic Music
// Questo script verifica tutte le funzionalità PWA

console.log('🎵 Test PWA Sonic Music - Avvio...');

// Test 1: Verifica Service Worker
async function testServiceWorker() {
    console.log('\n📱 Test 1: Service Worker');
    
    if (!('serviceWorker' in navigator)) {
        console.log('❌ Service Worker non supportato');
        return false;
    }
    
    try {
        const registration = await navigator.serviceWorker.register('/service-worker.js');
        console.log('✅ Service Worker registrato:', registration.scope);
        
        // Test sync support
        if ('sync' in registration) {
            console.log('✅ Background sync supportato');
        } else {
            console.log('⚠️  Background sync non supportato');
        }
        
        return registration;
    } catch (error) {
        console.log('❌ Errore Service Worker:', error.message);
        return false;
    }
}

// Test 2: Verifica Cache API
async function testCacheAPI() {
    console.log('\n💾 Test 2: Cache API');
    
    if (!('caches' in window)) {
        console.log('❌ Cache API non supportata');
        return false;
    }
    
    try {
        // Test cache per stato musica
        const cache = await caches.open('sonic-music-state');
        
        const testData = {
            timestamp: Date.now(),
            lastSync: new Date().toISOString(),
            backgroundActive: true,
            favorites: ['test-song-1', 'test-song-2'],
            userPreferences: {
                volume: 0.8,
                quality: 'high',
                autoplay: true
            }
        };
        
        await cache.put('/music-state-test', new Response(JSON.stringify(testData)));
        console.log('✅ Dati salvati in cache');
        
        // Recupera i dati
        const response = await cache.match('/music-state-test');
        if (response) {
            const data = await response.json();
            console.log('✅ Dati recuperati dalla cache:', data);
            return true;
        }
        
        return false;
    } catch (error) {
        console.log('❌ Errore Cache API:', error.message);
        return false;
    }
}

// Test 3: Verifica Background Sync
async function testBackgroundSync(registration) {
    console.log('\n🔄 Test 3: Background Sync');
    
    if (!registration || !('sync' in registration)) {
        console.log('❌ Background sync non disponibile');
        return false;
    }
    
    try {
        await registration.sync.register('background-music-sync');
        console.log('✅ Background sync registrato');
        
        // Test invio messaggio al service worker
        if (registration.active) {
            const testData = {
                type: 'SYNC_FAVORITES',
                timestamp: Date.now(),
                data: {
                    favorites: ['song1', 'song2', 'song3'],
                    lastSync: new Date().toISOString(),
                    deviceInfo: {
                        platform: navigator.platform,
                        userAgent: navigator.userAgent.substring(0, 50) + '...'
                    }
                }
            };
            
            registration.active.postMessage(testData);
            console.log('✅ Messaggio inviato al Service Worker');
        }
        
        return true;
    } catch (error) {
        console.log('❌ Errore Background Sync:', error.message);
        return false;
    }
}

// Test 4: Verifica Installazione PWA
async function testPWAInstall() {
    console.log('\n📲 Test 4: Installazione PWA');
    
    // Test manifest
    try {
        const response = await fetch('/manifest.json');
        if (response.ok) {
            const manifest = await response.json();
            console.log('✅ Manifest caricato:', manifest.name || manifest.short_name);
            
            // Verifica icone
            if (manifest.icons && manifest.icons.length > 0) {
                console.log('✅ Icone definite:', manifest.icons.length);
            } else {
                console.log('⚠️  Nessuna icona definita');
            }
            
            // Verifica display mode
            if (manifest.display === 'standalone' || manifest.display === 'fullscreen') {
                console.log('✅ Modalità display appropriata:', manifest.display);
            } else {
                console.log('⚠️  Modalità display:', manifest.display);
            }
        } else {
            console.log('❌ Manifest non trovato');
        }
    } catch (error) {
        console.log('❌ Errore caricamento manifest:', error.message);
    }
    
    // Test install prompt
    if ('BeforeInstallPromptEvent' in window) {
        console.log('✅ Installazione PWA supportata');
    } else {
        console.log('⚠️  Installazione PWA non supportata in questo browser');
    }
}

// Test 5: Verifica Offline Functionality
async function testOfflineFunctionality() {
    console.log('\n📴 Test 5: Funzionalità Offline');
    
    // Test se il browser supporta offline
    if ('onLine' in navigator) {
        console.log('✅ Stato di rete rilevato. Online:', navigator.onLine);
        
        // Aggiungi listener per cambi di stato
        window.addEventListener('online', () => {
            console.log('🟢 Connessione ripristinata');
        });
        
        window.addEventListener('offline', () => {
            console.log('🔴 Connessione persa - modalità offline attiva');
        });
        
        return true;
    } else {
        console.log('⚠️  Stato di rete non rilevabile');
        return false;
    }
}

// Test 6: Verifica Notifiche Push
async function testPushNotifications() {
    console.log('\n🔔 Test 6: Notifiche Push');
    
    if (!('PushManager' in window)) {
        console.log('❌ Push Manager non supportato');
        return false;
    }
    
    try {
        const permission = await Notification.requestPermission();
        console.log('✅ Permessi notifiche:', permission);
        
        if (permission === 'granted') {
            console.log('✅ Notifiche abilitate');
            
            // Test notifica di esempio
            if ('Notification' in window) {
                new Notification('Sonic Music', {
                    body: 'Test notifiche PWA funzionante!',
                    icon: '/logo192.png',
                    badge: '/logo192.png'
                });
                console.log('✅ Notifica di test inviata');
            }
        } else {
            console.log('⚠️  Notifiche non consentite');
        }
        
        return permission === 'granted';
    } catch (error) {
        console.log('❌ Errore notifiche:', error.message);
        return false;
    }
}

// Test 7: Performance e Storage
async function testPerformance() {
    console.log('\n⚡ Test 7: Performance e Storage');
    
    // Test storage quota
    if ('storage' in navigator && 'estimate' in navigator.storage) {
        try {
            const estimate = await navigator.storage.estimate();
            console.log('✅ Storage disponibile:', (estimate.quota / 1024 / 1024).toFixed(2), 'MB');
            console.log('✅ Storage usato:', (estimate.usage / 1024 / 1024).toFixed(2), 'MB');
            
            // Test persistenza
            const persistent = await navigator.storage.persist();
            console.log('✅ Storage persistente:', persistent);
            
            return true;
        } catch (error) {
            console.log('❌ Errore storage:', error.message);
            return false;
        }
    } else {
        console.log('⚠️  Storage API non supportata');
        return false;
    }
}

// Test 8: Simulazione Offline
async function simulateOffline() {
    console.log('\n🌐 Test 8: Simulazione Offline');
    
    console.log('📝 Per testare offline:');
    console.log('   1. Apri Chrome DevTools (F12)');
    console.log('   2. Vai su Network tab');
    console.log('   3. Seleziona "Offline" dal menu a tendina');
    console.log('   4. Prova a riprodurre musica o cambiare canzoni');
    console.log('   5. Il Service Worker dovrebbe intercettare le richieste');
    
    // Test fetch con cache
    try {
        const response = await fetch('/test-offline.json');
        if (response.ok) {
            const data = await response.json();
            console.log('✅ Dati recuperati (online):', data.message);
        }
    } catch (error) {
        console.log('⚠️  Test fetch fallito (aspettato se offline):', error.message);
    }
    
    return true;
}

// Test principale
async function runAllTests() {
    console.log('🚀 Inizio test completi PWA Sonic Music');
    console.log('=====================================');
    
    const results = {
        serviceWorker: false,
        cacheAPI: false,
        backgroundSync: false,
        pwaInstall: false,
        offline: false,
        pushNotifications: false,
        performance: false,
        offlineSimulation: false
    };
    
    // Esegui tutti i test
    const swRegistration = await testServiceWorker();
    results.serviceWorker = !!swRegistration;
    
    results.cacheAPI = await testCacheAPI();
    results.backgroundSync = await testBackgroundSync(swRegistration);
    results.pwaInstall = await testPWAInstall();
    results.offline = await testOfflineFunctionality();
    results.pushNotifications = await testPushNotifications();
    results.performance = await testPerformance();
    results.offlineSimulation = await simulateOffline();
    
    // Riepilogo
    console.log('\n📊 RISULTATI TEST PWA');
    console.log('========================');
    
    const totalTests = Object.keys(results).length;
    const passedTests = Object.values(results).filter(Boolean).length;
    const successRate = Math.round((passedTests / totalTests) * 100);
    
    console.log(`✅ Test superati: ${passedTests}/${totalTests} (${successRate}%)`);
    
    Object.entries(results).forEach(([test, passed]) => {
        const status = passed ? '✅' : '❌';
        console.log(`${status} ${test}: ${passed ? 'PASS' : 'FAIL'}`);
    });
    
    if (successRate >= 80) {
        console.log('\n🎉 PWA configurata correttamente!');
        console.log('💡 La tua app può funzionare offline e in background');
    } else if (successRate >= 60) {
        console.log('\n⚠️  PWA parzialmente funzionante');
        console.log('💡 Alcune funzionalità potrebbero non funzionare correttamente');
    } else {
        console.log('\n❌ PWA non configurata correttamente');
        console.log('💡 Verifica la configurazione e riprova');
    }
    
    // Suggerimenti
    console.log('\n💡 SUGGERIMENTI:');
    console.log('   • Testa offline con Chrome DevTools > Network > Offline');
    console.log('   • Verifica le notifiche push nelle impostazioni del browser');
    console.log('   • Installa la PWA sul tuo telefono per testare il background');
    console.log('   • Usa Application tab in DevTools per vedere Service Worker e Cache');
    
    return results;
}

// Avvia i test quando il DOM è pronto
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', runAllTests);
} else {
    runAllTests();
}