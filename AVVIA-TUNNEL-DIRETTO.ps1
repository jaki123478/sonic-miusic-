# PowerShell Script per Cloudflare Tunnel
echo "🚀 AVVIO TUNNEL CLOUDFLARE - PORTA 3000"
echo "========================================"
echo ""
echo "⚡ Installazione e avvio automatico..."
echo ""

# Funzione per download con retry
function Download-Cloudflared {
    $url = "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe"
    $output = "cloudflared.exe"
    
    try {
        echo "📥 Download Cloudflared in corso..."
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri $url -OutFile $output -UseBasicParsing
        echo "✅ Download completato!"
        return $true
    } catch {
        echo "❌ Download fallito: $($_.Exception.Message)"
        return $false
    }
}

# Verifica se Cloudflared esiste
if (Test-Path "cloudflared.exe") {
    echo "✅ Cloudflared già installato!"
} else {
    echo "📥 Cloudflared non trovato, installazione in corso..."
    if (-not (Download-Cloudflared)) {
        echo "❌ Installazione fallita"
        echo "📋 Procedura manuale:"
        echo "   1. Scarica da: https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/"
        echo "   2. Rinomina il file in cloudflared.exe"
        echo "   3. Copialo in questa cartella"
        Read-Host "Premi INVIO per uscire"
        exit 1
    }
}

echo ""
echo "🌐 Avvio tunnel sulla porta 3000..."
echo "💡 Il link apparirà tra 10-15 secondi"
echo "💡 Cerca una riga che finisce con: trycloudflare.com"
echo ""

# Avvia tunnel
& ".\cloudflared.exe" tunnel --url http://localhost:3000

echo ""
Read-Host "Premi INVIO per chiudere"