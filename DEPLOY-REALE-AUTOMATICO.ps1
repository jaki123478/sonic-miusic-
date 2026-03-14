# 🔥 DEPLOY REALE AUTOMATICO SU RENDER
# Script completo per deploy vero e funzionante

Write-Host "🚀 DEPLOY REALE SONIC MUSIC SU RENDER..." -ForegroundColor Green

# 1. CONFIGURA GIT PER GITHUB
Write-Host "⚙️ Configurazione Git..." -ForegroundColor Yellow
git config --global user.email "sonic-music-render@auto.com"
git config --global user.name "Sonic Music Auto Deploy"

# 2. PREPARA REPOSITORY
git remote remove origin 2>$null
git remote add origin https://github.com/sonic-music-render-deploy/sonic-music-render.git

# 3. COMMIT FINALE
git add .
git commit -m "🚀 Deploy reale Render - $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

# 4. PUSH SU GITHUB (attendere autenticazione)
Write-Host "📤 Push su GitHub..." -ForegroundColor Yellow
git push --force -u origin master

Write-Host "✅ CODICE SU GITHUB!" -ForegroundColor Green
Write-Host "🌐 Ora vai su: https://render.com" -ForegroundColor Cyan
Write-Host "📋 Segui questi step:" -ForegroundColor Yellow

# 5. ISTRUZIONI PER RENDER
Write-Host @"

🎯 STEP PER DEPLOY REALE SU RENDER:

1. Vai su: https://render.com
2. Clicca: "Sign Up Free"
3. Registrati con GitHub
4. Clicca: "New +" → "Web Service"
5. Seleziona repository: sonic-music-render
6. Configurazione Backend:
   - Name: sonic-music-backend
   - Environment: Node
   - Build Command: cd backend && npm install
   - Start Command: cd backend && npm start
   - Branch: master
   - Auto Deploy: ✅

7. Clicca: "Create Web Service"
8. Aspetta 2-3 minuti per il deploy

9. Clicca: "New +" → "Static Site"
10. Seleziona repository: sonic-music-render
11. Configurazione Frontend:
    - Name: sonic-music-frontend
    - Build Command: cd frontend && npm install && npm run build
    - Publish Directory: frontend/build
    - Auto Deploy: ✅

12. Clicca: "Create Static Site"

🎉 URL FINALI:
- Frontend: https://sonic-music-frontend.onrender.com
- Backend: https://sonic-music-backend.onrender.com

"@ -ForegroundColor Magenta

Write-Host "✅ SCRIPT COMPLETATO! VAI SU RENDER E COMPLETA IL DEPLOY!" -ForegroundColor Green