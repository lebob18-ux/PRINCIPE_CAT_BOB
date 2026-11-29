# Outils SNCF – Massifs & Consoles

Application web (PWA) pour :
- **Massifs de fondation** (anciens + actuels) : recherche par type, dessin technique, filtres a/b/H
- **Consoles droites en U** (80 / 100 / 120) : identification par plan, symbole ou mesure

## Installation depuis GitHub Pages

1. Crée un dépôt GitHub (ex. `sncf-outils`)
2. Envoie **tout le contenu de ce dossier** à la racine du dépôt
3. Dans le dépôt → **Settings → Pages** → Source : branch `main` (ou `master`), dossier `/ (root)`
4. Ouvre l’URL Pages (ex. `https://TON-USER.github.io/sncf-outils/`)

### Sur téléphone
- **Android (Chrome)** : menu ⋮ → **Installer l’application** / Ajouter à l’écran d’accueil  
- **iPhone (Safari)** : Partager → **Sur l’écran d’accueil**

L’app s’ouvre en plein écran (standalone) et fonctionne aussi hors ligne après la 1re visite.

## Contenu du dépôt

```
index.html              ← application
manifest.webmanifest    ← PWA
sw.js                   ← cache hors-ligne
icons/
  icon-16.png
  icon-32.png
  icon-180.png          ← Apple
  icon-192.png
  icon-512.png
```

## Licence / usage

Outil personnel de consultation. Documents de référence SNCF (mementos fondations / consoles).

## Supabase

1. **Consoles** : exécuter `supabase_consoles.sql` dans le SQL Editor  
2. **Massifs / fouilles** : exécuter `supabase_massifs.sql` dans le SQL Editor  

L’app charge les deux tables au démarrage (fallback local si hors-ligne / table absente).

Pour ajouter une console ou un massif : **Table Editor** → Insert row.
