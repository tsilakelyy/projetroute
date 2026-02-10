#!/bin/bash

# Script d'initialisation automatique du projet
# Ce script configure et lance tous les services Docker

echo "🚀 Initialisation du projet Projet Route..."

# Vérifier si le fichier .env existe
if [ ! -f .env ]; then
    echo "📝 Création du fichier .env..."
    cat > .env << EOF
# Configuration PostgreSQL
POSTGRES_USER=postgres
POSTGRES_PASSWORD=postgres

# Configuration Backend Spring
SPRING_DATASOURCE_URL=jdbc:postgresql://postgres:5432/projet_route
SPRING_DATASOURCE_USERNAME=postgres
SPRING_DATASOURCE_PASSWORD=postgres
SPRING_JPA_HIBERNATE_DDL_AUTO=update
EOF
    echo "✅ Fichier .env créé avec succès"
else
    echo "✅ Fichier .env déjà existant"
fi

# Vérifier si le fichier base.sql existe
if [ ! -f postgres/base.sql ]; then
    echo "⚠️  Attention: Le fichier postgres/base.sql n'existe pas"
    echo "   Assurez-vous que le script d'initialisation de la base de données est présent"
else
    echo "✅ Script d'initialisation de la base de données trouvé"
fi

# Arrêter les containers existants
echo "🛑 Arrêt des containers existants..."
docker-compose down 2>/dev/null

# Pull des images Docker
echo "📥 Pull des images Docker..."
docker pull postgres:15-alpine
docker pull maven:3.9-eclipse-temurin-17
docker pull eclipse-temurin:17-jdk
docker pull node:20-alpine
docker pull maptiler/tileserver-gl

# Construction des images
echo "🔨 Construction des images Docker..."
docker-compose build

# Démarrage des services
echo "▶️  Démarrage des services..."
docker-compose up -d

# Attendre que PostgreSQL soit prêt
echo "⏳ Attente du démarrage de PostgreSQL..."
until docker-compose exec -T postgres pg_isready -U postgres -d projet_route > /dev/null 2>&1; do
    echo "   En attente de PostgreSQL..."
    sleep 2
done

echo "✅ PostgreSQL est prêt"

# Attendre que le backend soit prêt
echo "⏳ Attente du démarrage du backend..."
until curl -s http://localhost:8080 > /dev/null 2>&1; do
    echo "   En attente du backend..."
    sleep 2
done

echo "✅ Backend est prêt"

# Afficher l'état des services
echo ""
echo "📊 État des services:"
docker-compose ps

echo ""
echo "✅ Initialisation terminée avec succès !"
echo ""
echo "🌐 Services disponibles:"
echo "   - Backend API: http://localhost:8080"
echo "   - Interface web: http://localhost:5173"
echo "   - Interface React: http://localhost:3001"
echo "   - Service de cartes: http://localhost:3000"
echo ""
echo "📝 Pour voir les logs, utilisez: docker-compose logs -f"
