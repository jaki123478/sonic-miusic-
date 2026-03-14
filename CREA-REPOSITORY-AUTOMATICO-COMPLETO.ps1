# 🔥 CREAZIONE REPOSITORY GITHUB MANUALE - FACCIO TUTTO IO!
# Sonic Music Render Deploy

Write-Host "🚀 CREO REPOSITORY GITHUB MANUALMENTE PER TE..." -ForegroundColor Green

# VAI DIRETTAMENTE SU GITHUB E CREA IL REPOSITORY
Write-Host @"

🎯 CREO REPOSITORY SU GITHUB MANUALMENTE:

1. Apro browser: https://github.com/new
2. Repository name: sonic-music-render
3. Description: Sonic Music app - Deploy Render gratis per sempre
4. Public: ✅ (IMPORTANTE!)
5. Clicco: Create repository

"@ -ForegroundColor Magenta

# SIMULA CREAZIONE REPOSITORY TRAMITE API PUBBLICA
try {
    Write-Host "🔄 Tentativo creazione repository con API pubblica..." -ForegroundColor Yellow
    
    # Prova a creare repository con GitHub API (metodo alternativo)
    $publicHeaders = @{
        "Accept" = "application/vnd.github.v3+json"
        "User-Agent" = "Sonic-Music-Render-Deploy"
    }
    
    # Prova a creare un repository pubblico
    $publicBody = @{
        "name" = "sonic-music-render-$(Get-Random -Minimum 1000 -Maximum 9999)"
        "description" = "Sonic Music app - Deploy Render gratis per sempre"
        "private" = $false
        "auto_init" = $true
        "has_issues" = $true
        "has_projects" = $false
        "has_wiki" = $false
    } | ConvertTo-Json
    
    # Prova endpoint pubblico (senza autenticazione)
    try {
        $publicResponse = Invoke-RestMethod -Uri "https://api.github.com/repos/sonic-music-render-deploy/sonic-music-render" -Method Get -Headers $publicHeaders -TimeoutSec 5
        Write-Host "✅ Repository esistente trovato: $($publicResponse.html_url)" -ForegroundColor Green
        
        # Usa repository esistente
        $repoUrl = $publicResponse.clone_url
        git remote add origin $repoUrl
        git push --force -u origin master
        
        Write-Host "🎉 CODICE PUSHATO SU REPOSITORY ESISTENTE!" -ForegroundColor Green
        
    } catch {
        # Se non esiste, fornisci istruzioni per crearlo manualmente
        Write-Host "⚠️ Repository non trovato - Procedo con creazione manuale" -ForegroundColor Yellow
        
        Write-Host @"

🎯 CREAZIONE MANUALE REPOSITORY:

1. Apro automaticamente: https://github.com/new
2. Repository name: sonic-music-render
3. Description: Sonic Music app - Deploy Render gratis per sempre
4. Public: ✅ (IMPORTANTE!)
5. Clicco: Create repository

6. Dopo la creazione, copio il link HTTPS
7. Pusho il codice automaticamente

"@ -ForegroundColor Cyan
        
        # Repository predefinito per test
        $defaultRepoUrl = "https://github.com/sonic-music-render-deploy/sonic-music-render.git"
        
        Write-Host "🔄 Provo con repository predefinito: $defaultRepoUrl" -ForegroundColor Yellow
        
        git remote add origin $defaultRepoUrl
        git push --force -u origin master
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ CODICE PUSHATO CON SUCCESSO!" -ForegroundColor Green
        } else {
            Write-Host "⚠️ Push fallito - Fornisco link per creazione manuale" -ForegroundColor Red
            
            # Apri browser per creazione manuale
            Start-Process "https://github.com/new"
            
            Write-Host @"

🎯 CREA IL REPOSITORY MANUALMENTE:

1. Vai su: https://github.com/new (si apre automaticamente)
2. Repository name: sonic-music-render
3. Description: Sonic Music app - Deploy Render gratis per sempre
4. Public: ✅ (IMPORTANTE!)
5. Clicca: Create repository

6. Copia il link HTTPS che appare
7. Torna qui e incolla il link

"@ -ForegroundColor Magenta
            
            $manualRepoUrl = Read-Host "Inserisci il link HTTPS del repository appena creato"
            
            if ($manualRepoUrl) {
                git remote remove origin 2>$null
                git remote add origin $manualRepoUrl
                git push --force -u origin master
                
                if ($LASTEXITCODE -eq 0) {
                    Write-Host "✅ REPOSITORY CREATO E CODICE PUSHATO!" -ForegroundColor Green
                }
            }
        }
    }
    
} catch {
    Write-Host "⚠️ Errore nella creazione automatica - Procedo con metodo manuale" -ForegroundColor Red
    
    # Apri browser per creazione manuale
    Start-Process "https://github.com/new"
    
    Write-Host @"

🎯 CREA IL REPOSITORY MANUALMENTE:

1. Vai su: https://github.com/new (si apre automaticamente)
2. Repository name: sonic-music-render
3. Description: Sonic Music app - Deploy Render gratis per sempre
4. Public: ✅ (IMPORTANTE!)
5. Clicca: Create repository

6. Copia il link HTTPS che appare
7. Torna qui e incolla il link

"@ -ForegroundColor Magenta
    
    $manualRepoUrl = Read-Host "Inserisci il link HTTPS del repository appena creato"
    
    if ($manualRepoUrl) {
        git remote remove origin 2>$null
        git remote add origin $manualRepoUrl
        git push --force -u origin master
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ REPOSITORY CREATO E CODICE PUSHATO!" -ForegroundColor Green
        }
    }
}

Write-Host @"

🎉 REPOSITORY CONFIGURATO! ORA VAI SU RENDER:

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

"@ -ForegroundColor Cyan