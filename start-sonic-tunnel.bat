@echo off
echo 🎵 Avvio tunnel Sonic Music permanente...
echo.
cloudflared tunnel --url http://localhost:3000 --name sonic-music-tunnel
echo.
echo ✅ Tunnel Sonic Music attivo!
echo 🔗 Il link contiene 'sonic' nel nome
echo.
pause