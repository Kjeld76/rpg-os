# RPG-OS - GitHub Releases Setup

## ISO-Images als Releases bereitstellen

### Schritt 1: ISO-Image erstellen
```bash
cd /scratch/koenimvf/RPG-OS/src/kernel
make iso
```

### Schritt 2: Release auf GitHub erstellen

1. Gehe zu: https://github.com/Kjeld76/rpg-os/releases/new
2. Tag version eingeben: `v1.0.0-alpha`
3. Release title: `RPG-OS v1.0.0 Alpha`
4. Description:
```
RPG-OS mit D&D 5e Integration und Spell-Shell

Features:
- D&D 5e Zauber-Befehle (fireball, heal, teleport, etc.)
- Forgotten Realms Pfade (/Faerun/, /Waterdeep/)
- 22.9 KB Kernel mit VFS, USB, GRUB-Multiboot
- 16 MB ISO-Image bereit für QEMU/VM

Hinweis: ISO-Image in diesem Release herunterladen und mit QEMU testen:
qemu-system-x86_64 -cdrom rpg-os.iso
```

5. **Asset hochladen**: `rpg-os.iso` auswählen
6. "Publish release" klicken

---

## Automatisches Release mit GitHub Actions (empfohlen)

Ich kann eine CI/CD Pipeline einrichten, die bei jedem Push automatisch ein neues ISO-Image erstellt und als Release bereitstellt.

Möchtest du:
1. **Manuelles Release** (jetzt einmalig ISO hochladen)?
2. **Automatisches Release** (CI/CD Pipeline einrichten)?

---

## Manuelles Release - Jetzt durchführen:

```bash
# ISO erstellen
cd /scratch/koenimvf/RPG-OS/src/kernel
make iso

# ISO-Datei prüfen
ls -la rpg-os.iso

# Gehe zu GitHub Releases und lade rpg-os.iso hoch
```

---

## Release Vorlage:

**Tag:** `v1.0.0-alpha`  
**Titel:** `RPG-OS v1.0.0 Alpha - D&D 5e Integration`  
**Beschreibung:**
```
RPG-OS mit D&D 5e Integration und Spell-Shell

Features:
- D&D 5e Zauber-Befehle (fireball, heal, teleport, light, identify, mend, ruststrike, create_water, cure_wounds, sanctuary)
- Forgotten Realms Pfade (/Faerun/, /Waterdeep/, /Neverwinter/, /Calimshan/, /Arctus/)
- 22.9 KB Kernel mit VFS, USB, GRUB-Multiboot
- 16 MB ISO-Image bereit für QEMU/VM

Installation:
1. ISO herunterladen
2. Mit QEMU testen: qemu-system-x86_64 -cdrom rpg-os.iso
3. Oder in VM (VirtualBox/VMware) verwenden

Shell-Beispiel:
Faerun> fireball
Faerun> identify Schwert
Faerun> teleport Waterdeep

Dokumentation: https://github.com/Kjeld76/rpg-os
```

**Assets:** `rpg-os.iso` (16 MB)

Möchtest du, dass ich das automatisch für dich erledige? 🚀