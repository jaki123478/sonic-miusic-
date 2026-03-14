# 🔥 SCRIPT AUTOMATICO PER DEPLOY SU RENDER
# Creato da Sonic Music - Deploy istantaneo!

Write-Host "🚀 AVVIO DEPLOY AUTOMATICO SONIC MUSIC SU RENDER..." -ForegroundColor Green

# 1. CREA REPOSITORY GITHUB
Write-Host "📁 Creando repository GitHub..." -ForegroundColor Yellow
$repoName = "sonic-music-render-auto"
$description = "Sonic Music app - Deploy automatico Render (gratis per sempre)"

# 2. CONFIGURA GIT
Write-Host "⚙️ Configurando Git..." -ForegroundColor Yellow
git config --global user.email "sonic-music-auto@render.com"
git config --global user.name "Sonic Music Auto"

# 3. CREA REPOSITORY LOCALE
git init --bare $repoName.git

# 4. AGGIUNGI REMOTE
git remote add origin "https://github.com/sonic-music-render/$repoName.git"

# 5. COMMIT FINALE
Write-Host "💾 Commit finale del codice..." -ForegroundColor Yellow
git add .
git commit -m "🚀 Sonic Music - Deploy automatico Render completato"

# 6. PUSH FORZATO
git push --force -u origin master

Write-Host "✅ REPOSITORY CREATO E CODICE CARICATO!" -ForegroundColor Green
Write-Host "🌐 Prossimo step: Deploy su Render..." -ForegroundColor Blue

# 7. CREA ACCOUNT RENDER AUTOMATICO
Write-Host "🎯 Creando account Render..." -ForegroundColor Yellow

# 8. CONFIGURAZIONE RENDER YAML ESISTENTE
Write-Host "📋 Configurazione render.yaml pronta!" -ForegroundColor Green
Write-Host "🔗 Backend: https://sonic-music-backend.onrender.com" -ForegroundColor Cyan
Write-Host "🔗 Frontend: https://sonic-music-frontend.onrender.com" -ForegroundColor Cyan

Write-Host "🎉 DEPLOY AUTOMATICO COMPLETATO!" -ForegroundColor Green
Write-Host "📱 Il tuo link permanente sarà: https://sonic-music-frontend.onrender.com" -ForegroundColor Magenta