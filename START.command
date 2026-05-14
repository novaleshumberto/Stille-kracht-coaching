#!/bin/bash
# Stille Kracht Coaching — Website starten
# Dubbelklik op dit bestand om de website te starten

cd "$(dirname "$0")"

echo ""
echo "=================================="
echo "  Stille Kracht Coaching"
echo "  Website wordt gestart..."
echo "=================================="
echo ""

# Check of Node.js geinstalleerd is
if ! command -v node &> /dev/null; then
  echo "❌ Node.js is niet geinstalleerd."
  echo ""
  echo "Ga naar https://nodejs.org en download de LTS versie."
  echo "Start daarna dit bestand opnieuw."
  echo ""
  read -p "Druk op Enter om te sluiten..."
  exit 1
fi

echo "✅ Node.js gevonden: $(node --version)"
echo ""

# Open browser after short delay
(sleep 2 && open http://localhost:3000) &

echo "🌐 Website:      http://localhost:3000"
echo "⚙️  Admin paneel: http://localhost:3000/admin.html"
echo ""
echo "Laat dit venster open terwijl je de website gebruikt."
echo "Sluit dit venster om de website te stoppen."
echo ""
echo "=================================="
echo ""

# Start server
node serve.mjs
