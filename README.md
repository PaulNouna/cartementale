# Carte mentale - Immobilier de tourisme

Projet local contenant une carte mentale interactive sur l'immobilier de tourisme, fournie sous la forme d'un unique fichier HTML autonome.

## Fichiers du projet

- `index.html` : carte mentale complete avec HTML, CSS et JavaScript integres
- `ouvrir-la-carte.bat` : ouvre directement le fichier local
- `ouvrir-en-ligne.bat` : lance une URL locale puis ouvre la carte dans le navigateur
- `ouvrir-en-ligne.ps1` : script du serveur local
- `vercel.json` : configuration minimale pour le deploiement Vercel

## Ouverture du projet

Deux options sont disponibles :

1. Ouvrir `index.html` directement dans un navigateur.
2. Double-cliquer sur `ouvrir-la-carte.bat`.

## Fonctionnement

Le projet fonctionne sans serveur ni dependance externe : tout est integre dans `index.html` (HTML, CSS et JavaScript).

## Publication sur GitHub

Depuis le dossier du projet :

```powershell
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/VOTRE-UTILISATEUR/VOTRE-REPO.git
git push -u origin main
```

Si le depot GitHub existe deja, remplace simplement l'URL `origin` par la tienne.

## Deploiement sur Vercel

1. Pousser le projet sur GitHub.
2. Se connecter a Vercel.
3. Cliquer sur `Add New...` puis `Project`.
4. Importer le depot GitHub `carte-mentale-immo-tourisme`.
5. Laisser les reglages par defaut.
6. Cliquer sur `Deploy`.

Le projet est statique et peut etre deploye tel quel, sans build complexe ni serveur applicatif.
