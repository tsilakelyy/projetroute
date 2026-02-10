# Utiliser une image Node.js légère
FROM node:20-alpine

# Définir le répertoire de travail
WORKDIR /app

# Copier les fichiers de gestion des paquets
COPY package*.json ./

# Installer les dépendances proprement
# npm ci est plus rapide et plus sûr que npm install pour les builds automatisés
RUN npm ci

# Copier le reste du code source
COPY . .

# Builder l'application
RUN npm run build

# Exposer le port
EXPOSE 5173

# Commande de démarrage
CMD ["npm", "run", "preview"]
