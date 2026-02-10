# Utiliser une image Node.js légère
FROM node:20-alpine

# Installer les dépendances système requises par @mapbox/mbtiles
# On met à jour les index et on nettoie le cache pour éviter les erreurs
RUN apk update && \
    apk add --no-cache python3 make g++ && \
    rm -rf /var/cache/apk/*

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
