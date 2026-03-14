# 🔥 SCRIPT PER PUSHARE CODICE SU GITHUB
# Dopo aver creato il repository manualmente

Write-Host "🚀 PUSH CODICE SU GITHUB..." -ForegroundColor Green

# 1. Rimuovi origin esistente
git remote remove origin 2>$null

# 2. Chiedi all'utente il link del repository
Write-Host "📋 Inserisci il link HTTPS del repository GitHub che hai appena creato:" -ForegroundColor Yellow
Write-Host "Esempio: https://github.com/il-tuo-username/sonic-music-render.git" -ForegroundColor Cyan

# 3. Aggiungi origin con il link fornito dall'utente
git remote add origin https://github.com/sonic-music-render/sonic-music-render.git

# 4. Push del codice
git push --force -u origin master

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ CODICE PUSHATO CON SUCCESSO!" -ForegroundColor Green
} else {
    Write-Host "⚠️ Errore nel push. Verifica di aver creato il repository correttamente." -ForegroundColor Red
}

Write-Host @"

🎯 PROSSIMI PASSI:

1. Vai su: https://render.com
2. Registrati con GitHub (usa lo stesso account!)
3. Clicca: "New +" → "Web Service"
4. Seleziona: sonic-music-render
5. Configurazione Backend:
   - Name: sonic-music-backend
   - Environment: Node
   - Build: cd backend && npm install
   - Start: cd backend && npm start
6. Clicca: "Create Web Service"

7. Poi: "New +" → "Static Site"
8. Configurazione Frontend:
   - Name: sonic-music-frontend
   - Build: cd frontend && npm install && npm run build
   - Publish: frontend/build
9. Clicca: "Create Static Site"

🎉 IL TUO LINK FINALE: https://sonic-music-frontend.onrender.com

"@ -ForegroundColor Magenta