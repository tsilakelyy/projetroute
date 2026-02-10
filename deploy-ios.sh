#!/bin/bash

# Script de déploiement automatique iOS

echo "📱 Déploiement automatique iOS..."

# Vérifier si Xcode est installé
if ! command -v xcodebuild &> /dev/null; then
    echo "❌ Erreur: Xcode n'est pas installé"
    echo "   Veuillez installer Xcode depuis l'App Store"
    exit 1
fi

# Aller dans le dossier mobile
cd mobile

# Installer les dépendances
echo "📦 Installation des dépendances..."
npm install
if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de l'installation des dépendances"
    exit 1
fi

# Construire l'application
echo "🔨 Construction de l'application..."
npm run build
if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de la construction de l'application"
    exit 1
fi

# Synchroniser avec iOS
echo "🔄 Synchronisation avec iOS..."
npx cap sync ios
if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de la synchronisation iOS"
    exit 1
fi

# Installer les pods CocoaPods
echo "📦 Installation des pods CocoaPods..."
cd ios
pod install
if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de l'installation des pods"
    cd ..
    exit 1
fi

# Vérifier si un appareil est connecté
echo "🔍 Vérification des appareils connectés..."
DEVICES=$(xcrun xctrace list devices 2>&1 | grep "iPhone" | grep -v "Simulator" | head -n 1)
if [ -z "$DEVICES" ]; then
    echo "⚠️  Aucun appareil iOS détecté"
    echo "   Veuillez connecter un appareil iOS"
    cd ..
    exit 1
fi

# Construire et installer l'application
echo "🏗️  Construction et installation de l'application..."
xcodebuild -workspace App.xcworkspace -scheme App -configuration Debug -destination 'platform=iOS,name=iPhone' clean build
if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de la construction de l'application"
    cd ..
    exit 1
fi

cd ..

echo ""
echo "✅ Déploiement iOS terminé avec succès !"
echo "📱 L'application a été installée sur votre appareil"
