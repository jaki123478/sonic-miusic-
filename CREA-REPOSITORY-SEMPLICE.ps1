# 🔥 CREAZIONE REPOSITORY GITHUB - VERSIONE SEMPLICE
Write-Host "🚀 CREAZIONE REPOSITORY GITHUB..." -ForegroundColor Green

# CONFIGURA GIT
git config --global user.email "sonic-music-render@auto.com"
git config --global user.name "Sonic Music Auto Deploy"

# RIMUOVI ORIGIN ESISTENTE
git remote remove origin 2>$null

# COMMIT FINALE
git add .
git commit -m "🚀 Sonic Music - Ready for Render Deploy"

# MESSAGGIO PER L'UTENTE
Write-Host @"

🎯 CREA IL REPOSITORY MANUALMENTE SU GITHUB:

1. Vai su: https://github.com/new
2. Repository name: sonic-music-render
3. Description: Sonic Music app - Deploy Render gratis per sempre
4. Public: ✅ (IMPORTANTE!)
5. Clicca: Create repository

6. Dopo aver creato, copia il link HTTPS che appare
7. Incolla il link qui sotto quando richiesto

"@ -ForegroundColor Magenta

# ASPETTA INPUT DALL'UTENTE
$repoUrl = Read-Host "Inserisci il link HTTPS del repository appena creato (es: https://github.com/tuo-username/sonic-music-render.git)"

if ($repoUrl) {
    git remote add origin $repoUrl
    git push --force -u origin master
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ REPOSITORY CREATO E CODICE PUSHATO!" -ForegroundColor Green
    } else {
        Write-Host "⚠️ Errore nel push. Riprova." -ForegroundColor Red
    }
} else {
    Write-Host "⚠️ Nessun link fornito. Riprova il processo." -ForegroundColor Red
}

Write-Host @"

🎯 PROSSIMI PASSI:

1. Vai su: https://render.com
2. Clicca: Sign Up Free
3. Registrati con GitHub
4. Clicca: New + → Web Service
5. Seleziona: sonic-music-render
6. Configurazione Backend:
   - Name: sonic-music-backend
   - Environment: Node
   - Build: cd backend && npm install
   - Start: cd backend && npm start
7. Clicca: Create Web Service

8. Poi: New + → Static Site
9. Configurazione Frontend:
   - Name: sonic-music-frontend
   - Build: cd frontend && npm install && npm run build
   - Publish: frontend/build
10. Clicca: Create Static Site

🎉 URL FINALE: https://sonic-music-frontend.onrender.com

"@ -ForegroundColor Cyan