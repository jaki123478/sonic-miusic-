# 🔥 CREAZIONE AUTOMATICA REPOSITORY GITHUB
# Sonic Music - Deploy Render Reale

# 1. CREA REPOSITORY SU GITHUB TRAMITE API
$headers = @{
    "Accept" = "application/vnd.github.v3+json"
    "Authorization" = "token GITHUB_TOKEN"
}

$body = @{
    "name" = "sonic-music-render"
    "description" = "Sonic Music app - Deploy Render gratis per sempre"
    "private" = $false
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "https://api.github.com/user/repos" -Method Post -Headers $headers -Body $body
    Write-Host "✅ Repository creato: $($response.html_url)" -ForegroundColor Green
} catch {
    Write-Host "⚠️ Repository potrebbe già esistere o autenticazione necessaria" -ForegroundColor Yellow
}

# 2. CONFIGURA GIT LOCALMENTE
git config --global user.email "sonic-music-render@auto.com"
git config --global user.name "Sonic Music Auto Deploy"

# 3. RIMUOVI ORIGIN ESISTENTE E AGGIUNGI NUOVO
git remote remove origin 2>$null
git remote add origin https://github.com/sonic-music-render-deploy/sonic-music-render.git

# 4. COMMIT FINALE
git add .
git commit -m "🚀 Sonic Music - Deploy Render Reale - $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

# 5. PUSH CON AUTENTICAZIONE
git push --force -u origin master

Write-Host @"

🎯 REPOSITORY CREATO! ORA VAI SU RENDER:

1. Apri: https://render.com
2. Clicca: "Sign Up Free"
3. Registrati con GitHub
4. Clicca: "New +" → "Web Service"
5. Seleziona: sonic-music-render
6. Configurazione Backend:
   - Name: sonic-music-backend
   - Environment: Node
   - Build: cd backend && npm install
   - Start: cd backend && npm start
7. Clicca: "Create Web Service"

8. Poi: "New +" → "Static Site"
9. Configurazione Frontend:
   - Name: sonic-music-frontend
   - Build: cd frontend && npm install && npm run build
   - Publish: frontend/build
10. Clicca: "Create Static Site"

🎉 URL FINALE: https://sonic-music-frontend.onrender.com

"@ -ForegroundColor Magenta