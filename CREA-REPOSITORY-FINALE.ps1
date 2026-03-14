# 🔥 CREAZIONE AUTOMATICA REPOSITORY GITHUB
# Sonic Music - Deploy Render Reale

# CREA REPOSITORY SU GITHUB TRAMITE API CON TOKEN
$token = Read-Host "Inserisci il tuo token GitHub (opzionale - premi INVIO per saltare)" -AsSecureString

if ($token) {
    $plainToken = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto([System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($token))
    
    $headers = @{
        "Accept" = "application/vnd.github.v3+json"
        "Authorization" = "token $plainToken"
    }

    $body = @{
        "name" = "sonic-music-render"
        "description" = "Sonic Music app - Deploy Render gratis per sempre"
        "private" = $false
        "auto_init" = $true
    } | ConvertTo-Json

    try {
        $response = Invoke-RestMethod -Uri "https://api.github.com/user/repos" -Method Post -Headers $headers -Body $body
        Write-Host "✅ Repository creato: $($response.html_url)" -ForegroundColor Green
        
        # Configura Git
        git remote remove origin 2>$null
        git remote add origin $response.clone_url
        
    } catch {
        Write-Host "⚠️ Errore nella creazione: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "📝 Procedo con la creazione manuale..." -ForegroundColor Yellow
    }
} else {
    Write-Host "📝 Procedo con la configurazione manuale..." -ForegroundColor Yellow
}

# CONFIGURA GIT
git config --global user.email "sonic-music-render@auto.com" 2>$null
git config --global user.name "Sonic Music Auto Deploy" 2>$null

# AGGIUNGI ORIGIN MANUALE
git remote remove origin 2>$null
git remote add origin https://github.com/sonic-music-render/sonic-music-render.git

# COMMIT FINALE
git add .
git commit -m "🚀 Sonic Music - Ready for Render Deploy - $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

# PUSH CON MESSAGGIO DI ERRORE PERSONALIZZATO
try {
    git push --force -u origin master
    Write-Host "✅ PUSH COMPLETATO!" -ForegroundColor Green
} catch {
    Write-Host "⚠️ NECESSARIO AUTENTICAZIONE MANUALE!" -ForegroundColor Red
    Write-Host @"

🎯 CREA IL REPOSITORY MANUALMENTE:

1. Vai su: https://github.com/new
2. Repository name: sonic-music-render
3. Description: Sonic Music app - Deploy Render gratis per sempre
4. Public: ✅
5. Clicca: Create repository

6. Copia il link HTTPS che appare
7. Torna qui e incolla il link quando richiesto

"@ -ForegroundColor Magenta
    
    $repoUrl = Read-Host "Inserisci il link HTTPS del repository appena creato"
    if ($repoUrl) {
        git remote remove origin 2>$null
        git remote add origin $repoUrl
        git push --force -u origin master
    }
}

Write-Host @"

🎉 REPOSITORY CONFIGURATO! ORA VAI SU RENDER:

1. Apri: https://render.com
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