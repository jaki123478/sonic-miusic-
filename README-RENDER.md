# Sonic Music - Deploy su Render

## 🎵 Applicazione Musicale Full-Stack

### 📋 Requisiti
- Node.js 16+
- React 18+
- PostgreSQL (fornito da Render)

### 🚀 Deploy Automatico

1. **Connetti GitHub a Render:**
   - Vai su https://render.com
   - Clicca "New +" → "Web Service"
   - Connetti il tuo repository GitHub

2. **Configurazione Backend:**
   - Name: `sonic-music-backend`
   - Environment: `Node`
   - Build Command: `cd backend && npm install`
   - Start Command: `cd backend && npm start
   - Auto-deploy: ✅ Abilitato

3. **Configurazione Frontend:**
   - Name: `sonic-music-frontend`
   - Environment: `Static Site`
   - Build Command: `cd frontend && npm install && npm run build`
   - Publish Directory: `frontend/build`
   - Auto-deploy: ✅ Abilitato

4. **Database PostgreSQL:**
   - Name: `sonic-music-db`
   - Plan: `Free`
   - Database: `sonic_music`
   - User: `sonic_user`

### 🔗 URL Finali
- Frontend: `https://sonic-music-frontend.onrender.com`
- Backend API: `https://sonic-music-backend.onrender.com`

### ⚙️ Variabili d'Ambiente
Il file `render.yaml` contiene tutte le configurazioni necessarie.

### 📱 Accesso Mobile
L'app sarà accessibile da qualsiasi dispositivo mobile con connessione internet!