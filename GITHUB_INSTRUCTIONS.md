# RPG-OS - GitHub Push Anleitung

## Schritt 1: GitHub Repository erstellen

1. Gehe zu https://github.com/new
2. Repository-Name: `rpg-os`
3. Wähle Public (oder Private)
4. Hake "Add a README file" ab (wir haben bereits Dateien)
5. Klicke auf "Create repository"

## Schritt 2: Remote URL konfigurieren

```bash
cd /scratch/koenimvf/RPG-OS

# HTTPS-Variante (mit Personal Access Token)
git remote set-url origin https://USERNAME:TOKEN@github.com/USERNAME/rpg-os.git

# ODER SSH-Variante (empfohlen)
git remote set-url origin git@github.com:USERNAME/rpg-os.git
```

### SSH-Variante einrichten (empfohlen):

1. SSH-Key generieren (falls nicht vorhanden):
```bash
ssh-keygen -t ed25519 -C "deine@email.de"
# Drücke Enter für Standard-Pfad
# Optional: Passphrase eingeben

# Key anzeigen
cat ~/.ssh/id_ed25519.pub
```

2. SSH-Key zu GitHub hinzufügen:
   - Gehe zu Settings > SSH and GPG keys > New SSH key
   - Titel eingeben (z.B. "RPG-OS Server")
   - Den Key aus der Zwischenablage einfügen
   - Klicke auf "Add SSH key"

3. Testen:
```bash
ssh -T git@github.com
```

## Schritt 3: Pushen

```bash
cd /scratch/koenimvf/RPG-OS

# Pushen
git push -u origin main
```

## Alternative: HTTPS mit Token

1. Personal Access Token erstellen:
   - Gehe zu Settings > Developer settings > Personal access tokens
   - Click "Tokens (classic)" > "Generate new token"
   - Ablaufdatum wählen
   - Berechtigungen: `repo` (vollständiger Repository-Zugriff)
   - Token generieren und kopieren!

2. Push mit Token:
```bash
cd /scratch/koenimvf/RPG-OS
git remote set-url origin https://USERNAME:TOKEN@github.com/USERNAME/rpg-os.git
git push -u origin main
```

## GitHub Actions (optional)

Das Repository enthält bereits `.github/workflows/ci.yml` für automatische Tests.

## Nach dem Push

- Repository unter https://github.com/USERNAME/rpg-os aufrufen
- Branch-Schutz einrichten (Settings > Branches)
- Releases erstellen
- Wiki/Documentation bearbeiten
