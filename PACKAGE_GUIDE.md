# RPG-OS - Package Publishing Guide

## PyPI Package Publish

### Schritt 1: Build-Tools installieren
```bash
pip install build twine
```

### Schritt 2: Package bauen
```bash
cd /scratch/koenimvf/RPG-OS
python setup.py sdist bdist_wheel
```

### Schritt 3: Test auf TestPyPI
```bash
twine upload --repository testpypi dist/*
```

### Schritt 4: Auf PyPI publishen
```bash
twine upload dist/*
```

---

## Alternative: GitHub Packages

### .pypirc konfigurieren
```ini
[distutils]
index-servers =
    pypi
    testpypi

[testpypi]
repository: https://test.pypi.org/legacy/
username: __token__
password: pypi-DEIN-TOKEN

[pypi]
repository: https://upload.pypi.org/legacy/
username: __token__
password: pypi-DEIN-TOKEN
```

---

## GitHub Actions für automatisches Publishen

Ich kann eine CI/CD Pipeline erstellen, die:
1. Bei Tag-Erstellung (z.B. `v1.0.0`) automatisch baut
2. Auf TestPyPI testet
3. Auf PyPI publishiert

---

## Empfehlung

**Empfohlener Ablauf:**
1. `v1.0.0-alpha` → TestPyPI (zum Testen)
2. `v1.0.0-beta` → PyPI (öffentlich)
3. `v1.0.0` → PyPI (stabiler Release)

---

##package.json (für Node.js Nutzer)

Falls du auch Node.js-Tools haben möchtest:

```json
{
  "name": "rpg-os",
  "version": "1.0.0-alpha",
  "description": "A D&D 5e-themed RPG Operating System",
  "main": "src/index.js",
  "bin": {
    "rpg-os": "src/bin/rpg-os.js"
  },
  "scripts": {
    "test": "jest",
    "build": "webpack"
  },
  "repository": "https://github.com/Kjeld76/rpg-os.git",
  "author": "Kjeld76",
  "license": "MIT"
}
```

---

## Welches Package möchtest du publishen?

1. **Python Package** (py)
2. **Node.js Package** (npm)
3. **Beides**
4. **Nur GitHub Releases** (kein Package)
