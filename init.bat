@echo off
REM Script d'initialisation automatique du projet pour Windows
REM Ce script configure et lance tous les services Docker

echo 🚀 Initialisation du projet Projet Route...

REM Vérifier si le fichier .env existe
if not exist .env (
    echo 📝 Création du fichier .env...
    (
        echo # Configuration PostgreSQL
        echo POSTGRES_USER=postgres
        echo POSTGRES_PASSWORD=postgres
        echo.
        echo # Configuration Backend Spring
        echo SPRING_DATASOURCE_URL=jdbc:postgresql://postgres:5432/projet_route
        echo SPRING_DATASOURCE_USERNAME=postgres
        echo SPRING_DATASOURCE_PASSWORD=postgres
        echo SPRING_JPA_HIBERNATE_DDL_AUTO=update
    ) > .env
    echo ✅ Fichier .env créé avec succès
) else (
    echo ✅ Fichier .env déjà existant
)

REM Vérifier si le fichier base.sql existe
if not exist postgresase.sql (
    echo ⚠️  Attention: Le fichier postgresase.sql n'existe pas
    echo    Assurez-vous que le script d'initialisation de la base de données est présent
) else (
    echo ✅ Script d'initialisation de la base de données trouvé
)

REM Arrêter les containers existants
echo 🛑 Arrêt des containers existants...
docker-compose down 2>nul

REM Pull des images Docker
echo 📥 Pull des images Docker...
docker pull postgres:15-alpine
docker pull maven:3.9-eclipse-temurin-17
docker pull eclipse-temurin:17-jdk
docker pull node:20-alpine
docker pull maptiler/tileserver-gl

REM Construction des images
echo 🔨 Construction des images Docker...
docker-compose build

REM Démarrage des services
echo ▶️  Démarrage des services...
docker-compose up -d

REM Attendre que PostgreSQL soit prêt
echo ⏳ Attente du démarrage de PostgreSQL...
:waitpostgres
docker-compose exec -T postgres pg_isready -U postgres -d projet_route >nul 2>&1
if errorlevel 1 (
    echo    En attente de PostgreSQL...
    timeout /t 2 /nobreak >nul
    goto waitpostgres
)
echo ✅ PostgreSQL est prêt

REM Attendre que le backend soit prêt
echo ⏳ Attente du démarrage du backend...
:waitbackend
curl -s http://localhost:8080 >nul 2>&1
if errorlevel 1 (
    echo    En attente du backend...
    timeout /t 2 /nobreak >nul
    goto waitbackend
)
echo ✅ Backend est prêt

REM Afficher l'état des services
echo.
echo 📊 État des services:
docker-compose ps

echo.
echo ✅ Initialisation terminée avec succès !
echo.
echo 🌐 Services disponibles:
echo    - Backend API: http://localhost:8080
echo    - Interface web: http://localhost:5173
echo    - Interface React: http://localhost:3001
echo    - Service de cartes: http://localhost:3000
echo.
echo 📝 Pour voir les logs, utilisez: docker-compose logs -f

pause
