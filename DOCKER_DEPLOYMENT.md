# Guide de déploiement Docker

## Prérequis

- Docker installé sur votre machine
- Docker Compose installé

## Configuration

1. Copiez le fichier `.env.example` vers `.env` si ce n'est pas déjà fait :
```bash
cp .env.example .env
```

2. Modifiez les variables d'environnement dans `.env` selon vos besoins :
   - `POSTGRES_USER`: Utilisateur PostgreSQL
   - `POSTGRES_PASSWORD`: Mot de passe PostgreSQL
   - `SPRING_DATASOURCE_URL`: URL de connexion à la base de données
   - `SPRING_DATASOURCE_USERNAME`: Utilisateur de la base de données
   - `SPRING_DATASOURCE_PASSWORD`: Mot de passe de la base de données
   - `SPRING_JPA_HIBERNATE_DDL_AUTO`: Mode de gestion du schéma (update, validate, create, etc.)

## Services

Le projet comprend les services suivants :

1. **backend** (Spring Boot) - API REST
   - Port interne: 8080
   - Dépend de: postgres

2. **postgres** (PostgreSQL) - Base de données
   - Port interne: 5432
   - Volume: postgres_data

3. **carte** (TileServer-GL) - Service de cartes
   - Port externe: 3000
   - Port interne: 8080

4. **web** (Vite/React) - Interface web principale
   - Port: 5173

5. **frontend-react** (React Router) - Interface web secondaire
   - Port: 3001

## Déploiement

### 1. Pull des images Docker

```bash
docker pull postgres:15-alpine
docker pull maven:3.9-eclipse-temurin-17
docker pull eclipse-temurin:17-jdk
docker pull node:20-alpine
docker pull maptiler/tileserver-gl
```

### 2. Construction des images

```bash
docker-compose build
```

### 3. Démarrage des services

```bash
docker-compose up -d
```

### 4. Vérification des services

```bash
docker-compose ps
```

### 5. Visualisation des logs

```bash
# Tous les services
docker-compose logs -f

# Service spécifique
docker-compose logs -f backend
docker-compose logs -f postgres
docker-compose logs -f carte
docker-compose logs -f web
docker-compose logs -f frontend-react
```

### 6. Arrêt des services

```bash
docker-compose down
```

### 7. Arrêt et suppression des volumes

```bash
docker-compose down -v
```

## Accès aux services

Une fois les services démarrés, vous pouvez y accéder via :

- Backend API: http://localhost:8080
- Interface web principale: http://localhost:5173
- Interface React Router: http://localhost:3001
- Service de cartes: http://localhost:3000

## Dépannage

### Problème de port déjà utilisé

Si un port est déjà utilisé, modifiez le mapping dans `docker-compose.yml` :
```yaml
ports:
  - "nouveau_port:port_interne"
```

### Problème de connexion à la base de données

Vérifiez que le service postgres est bien démarré :
```bash
docker-compose ps postgres
```

Consultez les logs du service postgres :
```bash
docker-compose logs postgres
```

### Rebuild d'un service spécifique

```bash
docker-compose build nom_du_service
docker-compose up -d nom_du_service
```

## Déploiement en production

Pour un déploiement en production, envisagez :

1. Utiliser des secrets Docker pour les informations sensibles
2. Configurer des volumes persistants pour les données
3. Utiliser un reverse proxy (nginx) pour gérer les requêtes
4. Configurer HTTPS avec des certificats SSL/TLS
5. Mettre en place une stratégie de sauvegarde pour la base de données
6. Configurer des health checks pour tous les services
7. Utiliser Docker Swarm ou Kubernetes pour l'orchestration
