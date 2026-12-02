#!/bin/bash

# GitHub Push Helper für RPG-OS - Korrigierte Version

echo "=== RPG-OS GitHub Push Helper ==="
echo ""
echo "WICHTIG: Du musst einen Personal Access Token erstellen!"
echo ""

echo "SCHNELLE ANLEITUNG:"
echo ""
echo "1. Gehe zu: https://github.com/settings/tokens"
echo "2. Klicke auf 'Tokens (classic)' > 'Generate new token (classic)'"
echo "3. Ablauf: 'No expiration' oder '90 days'"
echo "4. Berechtigungen: Hake bei 'repo' ALLES an"
echo "5. Klicke auf 'Generate token'"
echo "6. Kopiere den vollen Token (beginnt mit 'ghp_...')"
echo ""
echo "7. Füge den Token in folgender URL ein:"
echo "   https://Kjeld76:DEIN-TOKEN-HER@github.com/Kjeld76/rpg-os.git"
echo ""

echo "Möchtest du die Token-Eingabe starten? (y/n)"
read -r ANSWER

if [ "$ANSWER" = "y" ]; then
    echo ""
    echo "Gib deinen GitHub Benutzernamen ein (Kjeld76):"
    read -r USERNAME
    
    echo "Gib dein GitHub Personal Access Token ein:"
    read -s TOKEN
    
    echo ""
    echo "Verbinde mit GitHub..."
    
    # Token in Remote URL einfügen
    git remote set-url origin https://$USERNAME:$TOKEN@github.com/Kjeld76/rpg-os.git
    
    # Push
    if git push -u origin main; then
        echo ""
        echo "✅ Push erfolgreich!"
        echo "Repository: https://github.com/Kjeld76/rpg-os"
    else
        echo ""
        echo "❌ Push fehlgeschlagen!"
        echo "Prüfe dein Token und versuche es erneut."
    fi
else
    echo "Abgebrochen. Führe das Skript erneut aus, wenn du bereit bist."
fi
