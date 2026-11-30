#!/bin/bash
# Doppio clic per avviare Organizzato sul Mac
cd "$(dirname "$0")"
PORT=8765
IP=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null)

echo "🐱 Organizzato è attivo!"
echo ""
echo "  Su questo Mac:        http://localhost:$PORT"
[ -n "$IP" ] && echo "  Da telefono/tablet:   http://$IP:$PORT   (stessa rete Wi-Fi)"
echo ""
echo "Lascia aperta questa finestra mentre usi l'app. Chiudila per spegnerla."

(sleep 1; open "http://localhost:$PORT") &
python3 -m http.server $PORT --bind 0.0.0.0 >/dev/null 2>&1
