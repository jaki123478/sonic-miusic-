const natUpnp = require('nat-upnp'); 
const client = natUpnp.createClient(); 
client.portMapping({ 
  public: 5000, 
  private: 5000, 
  ttl: 0 
}, (err) => { 
  if (err) console.log("Errore: Il router ha rifiutato l'apertura automatica."); 
  else console.log("✅ PORTA 5000 APERTA SUL ROUTER! L'app è ora accessibile dall'esterno."); 
});