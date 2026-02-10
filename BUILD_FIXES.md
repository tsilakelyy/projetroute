# Projet Route - Corrections de Build

## Résumé des corrections apportées

### 1. Backend (route)
- Nettoyage du Dockerfile en supprimant les lignes commentées inutiles
- Ajout de l'exposition du port 8080 dans docker-compose.yml
- Création du fichier .dockerignore pour optimiser les builds

### 2. Service Web
- Mise à jour de la configuration Vite pour exposer le serveur sur toutes les interfaces (host: 0.0.0.0)
- Correction du proxy pour utiliser le nom du service Docker (backend) au lieu de localhost
- Optimisation du Dockerfile avec un multi-stage build
- Ajout des variables d'environnement et de la dépendance au backend dans docker-compose.yml

### 3. Service Frontend-React
- Correction du Dockerfile pour copier correctement le dossier public
- Ajout des variables d'environnement et de la dépendance au backend dans docker-compose.yml

### 4. Service CARTE
- Ajout de l'exposition du port 8080 dans le Dockerfile
- Ajout de la commande de démarrage du serveur tileserver-gl
- Ajout de la dépendance au backend dans docker-compose.yml

### 5. Service Mobile
- Mise à jour de la configuration TypeScript pour utiliser "moduleResolution": "bundler" au lieu de "Node"

### 6. Docker Compose
- Amélioration de la configuration des services avec les dépendances appropriées
- Ajout des variables d'environnement pour les services web et frontend-react
- Exposition des ports nécessaires pour tous les services

## Instructions de build

Pour construire et démarrer tous les services :

```bash
docker-compose up --build
```

Pour construire un service spécifique :

```bash
docker-compose build <service_name>
```

Par exemple :
```bash
docker-compose build backend
docker-compose build web
docker-compose build frontend-react
docker-compose build carte
```

## Variables d'environnement

Assurez-vous d'avoir un fichier `.env` à la racine du projet avec les variables suivantes :

```
POSTGRES_USER=postgres
POSTGRES_PASSWORD=postgres
```

## Ports exposés

- Backend: 8080
- Web: 5173
- Frontend-React: 3001
- CARTE: 3000
- PostgreSQL: 5432 (interne uniquement)

## Accès aux services

- Backend API: http://localhost:8080
- Web Interface: http://localhost:5173
- Frontend-React: http://localhost:3001
- Map Service: http://localhost:3000
