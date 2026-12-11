# G-Translate — mode sécurisé (micro autorisé)

Un fichier HTML ouvert directement (`file://`) n'est pas un « contexte sécurisé » :
Chrome peut refuser le micro. Il y a deux façons d'avoir le mode sécurisé :

## Sur ton ordinateur Windows (le plus simple)

1. Décompresse ce dossier où tu veux (Bureau, Documents…).
2. Double-clique **`Lancer-G-Translate.bat`**.
3. G-Translate s'ouvre dans ton navigateur à l'adresse `http://localhost:8765/`.
   `localhost` est considéré comme sécurisé par Chrome : le micro peut être autorisé.
4. Touche le bouton micro et clique **Autoriser** quand Chrome le demande.
5. Laisse la fenêtre noire ouverte pendant l'utilisation ; ferme-la pour arrêter.

N'ouvre pas `index.html` directement : passe toujours par le lanceur.

## Sur téléphone / en ligne (HTTPS)

Héberge le contenu de ce dossier en HTTPS (par exemple GitHub Pages ou Netlify Drop,
comme dans le guide tout-en-un). Une adresse `https://…` est un contexte sécurisé :
le micro fonctionne et l'application peut s'installer sur l'écran d'accueil (PWA).

## Contenu

- `index.html` : G-Translate (dernière version)
- `Lancer-G-Translate.bat` + `serveur-g-translate.ps1` : lanceur local sécurisé pour Windows
- `manifest.webmanifest`, `sw.js`, `icons/` : installation PWA et hors ligne
