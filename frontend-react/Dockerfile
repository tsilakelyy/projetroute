# Utiliser une image Node.js légère
FROM node:20-alpine

# Installer les dépendances système requises par @mapbox/mbtiles
# On utilise --virtual pour regrouper les dépendances de build
# et on nettoie le cache pour réduire la taille de l'image
RUN apk add --no-cache --virtual .gyp python3 make g++ && \
    apk del .gyp

# Définir le module Node.js en mode production
ENV NODE_ENV=production

# Définir le répertoire de travail
WORKDIR /app

# Copier les fichiers de gestion des paquets (package.json, package-lock.json)
# AVANT de copier le reste du code source pour tirer parti du cache Docker
COPY package*.json ./

# Installer les dépendances de production uniquement
# L'option --production évite d'installer les dépendances de développement (devDependencies)
RUN npm ci --only=production

# Copier le reste du code source et les fichiers de configuration
COPY . .

# Exposer le port 3000 (celui utilisé par server.js)
EXPOSE 3000

# Commande de démarrage du serveur
CMD ["node", "server.js"]
