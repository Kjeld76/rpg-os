#!/bin/bash

# RPG-OS Release Creator (mit Token aus Umgebungsvariable)

set -e

echo "=== RPG-OS Release Creator ==="
echo ""

# Konfiguration
REPO="Kjeld76/rpg-os"
TAG="v1.0.0-alpha"
TITLE="RPG-OS v1.0.0 Alpha - D&D 5e Integration"
ISO_FILE="/scratch/koenimvf/RPG-OS/src/kernel/rpg-os.iso"

# Prüfen ob ISO existiert
if [ ! -f "$ISO_FILE" ]; then
    echo "❌ ISO-Datei nicht gefunden: $ISO_FILE"
    exit 1
fi

# Token aus Umgebungsvariable
GITHUB_TOKEN="${GITHUB_TOKEN:-}"

if [ -z "$GITHUB_TOKEN" ]; then
    echo "❌ GITHUB_TOKEN Umgebungsvariable nicht gesetzt!"
    echo "Setze: export GITHUB_TOKEN=dein_token_hier"
    exit 1
fi

echo "Erstelle Release..."

# Release erstellen
RESPONSE=$(curl -s -X POST \
    -H "Authorization: token $GITHUB_TOKEN" \
    -H "Accept: application/vnd.github.v3+json" \
    https://api.github.com/repos/$REPO/releases \
    -d "{
        \"tag_name\": \"$TAG\",
        \"target_commitish\": \"main\",
        \"name\": \"$TITLE\",
        \"body\": \"RPG-OS mit D&D 5e Integration und Spell-Shell\n\n## Features\n- D&D 5e Zauber-Befehle (fireball, heal, teleport, light, identify, mend, ruststrike, create_water, cure_wounds, sanctuary)\n- Forgotten Realms Pfade (/Faerun/, /Waterdeep/, /Neverwinter/, /Calimshan/, /Arctus/)\n- 22.9 KB Kernel mit VFS, USB, GRUB-Multiboot\n- 16 MB ISO-Image bereit für QEMU/VM\n\n## Installation\n1. ISO herunterladen\n2. Mit QEMU testen: qemu-system-x86_64 -cdrom rpg-os.iso\n3. Oder in VirtualBox/VMware verwenden\n\n## Shell-Beispiel\n\`\`\`\nFaerun> fireball\nFaerun> identify Schwert\nFaerun> teleport Waterdeep\n\`\`\`\n\n## Assets\n- rpg-os.iso (16 MB)\n\n## Changelog\n- Initial release mit D&D 5e Shell\n- USB-Treiber (OHCI)\n- GRUB-Multiboot Setup\n- ISO-Builder (mkiso.py)\n\n---\n\nGitHub: https://github.com/$REPO\n\",
        \"draft\": false,
        \"prerelease\": true
    }")

# Release ID extrahieren
RELEASE_ID=$(echo "$RESPONSE" | grep -o '"id":[0-9]*' | head -1 | cut -d: -f2)

if [ -z "$RELEASE_ID" ]; then
    echo "❌ Release-Erstellung fehlgeschlagen!"
    echo "$RESPONSE"
    exit 1
fi

echo "✅ Release erstellt (ID: $RELEASE_ID)"

# Asset hochladen
UPLOAD_URL=$(echo "$RESPONSE" | grep -o '"upload_url":"[^"]*"' | head -1 | cut -d'"' -f4)

echo "Lade ISO-Asset hoch..."
curl -s -X POST \
    -H "Authorization: token $GITHUB_TOKEN" \
    -H "Content-Type: application/x.iso" \
    -T "$ISO_FILE" \
    "${UPLOAD_URL}?name=rpg-os-v1.0.0-alpha.iso"

echo ""
echo "✅ Release erfolgreich erstellt!"
echo "https://github.com/$REPO/releases/tag/$TAG"
