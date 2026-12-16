# Navigateur + IA sur Render

## Déployer
1. Crée un dépôt GitHub privé avec `server.js`, `package.json`, `Dockerfile`.
2. Sur render.com : New > Web Service > ce dépôt (Render détecte Docker).
3. Ajoute les variables d'environnement :
   - `PASSWORD` : un mot de passe long
   - `AI_KEY` : clé d'une API IA (par défaut Groq, console.groq.com)
   - `AI_MODEL` : nom d'un modèle listé dans la console du fournisseur
   - `AI_URL` (facultatif) : autre API compatible OpenAI
4. Ouvre `client.html` sur ton ordi, colle l'URL Render et le mot de passe.

## Limites
- L'IA ne tourne pas sur Render : le serveur relaie vers une API externe.
- Offre gratuite : mise en veille (réveil lent) et 512 Mo de RAM, les sites lourds peuvent planter.
- Images fixes : pas de vidéo ni de son.
- Un seul navigateur partagé : ne donne pas le mot de passe, et évite d'y saisir des comptes sensibles.
