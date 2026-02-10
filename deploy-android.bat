@echo off
REM Script de déploiement automatique Android

echo 📱 Déploiement automatique Android...

REM Vérifier si ADB est installé
adb version >nul 2>&1
if errorlevel 1 (
    echo ❌ Erreur: ADB n'est pas installé ou n'est pas dans le PATH
    echo    Veuillez installer Android SDK et ajouter ADB à votre PATH
    pause
    exit /b 1
)

REM Aller dans le dossier mobile
cd mobile

REM Installer les dépendances
echo 📦 Installation des dépendances...
call npm install
if errorlevel 1 (
    echo ❌ Erreur lors de l'installation des dépendances
    pause
    exit /b 1
)

REM Construire l'application
echo 🔨 Construction de l'application...
call npm run build
if errorlevel 1 (
    echo ❌ Erreur lors de la construction de l'application
    pause
    exit /b 1
)

REM Synchroniser avec Android
echo 🔄 Synchronisation avec Android...
call npx cap sync android
if errorlevel 1 (
    echo ❌ Erreur lors de la synchronisation Android
    pause
    exit /b 1
)

REM Vérifier si un appareil est connecté
echo 🔍 Vérification des appareils connectés...
adb devices
for /f "skip=1 tokens=1" %%a in ('adb devices') do (
    if not "%%a"=="" (
        set DEVICE_FOUND=1
    )
)

if not defined DEVICE_FOUND (
    echo ⚠️  Aucun appareil Android détecté
    echo    Veuillez connecter un appareil ou démarrer un émulateur
    pause
    exit /b 1
)

REM Construire l'APK
echo 🏗️  Construction de l'APK...
cd android
call gradlew assembleDebug
if errorlevel 1 (
    echo ❌ Erreur lors de la construction de l'APK
    cd ..
    pause
    exit /b 1
)

REM Installer l'APK sur l'appareil
echo 📲 Installation de l'application sur l'appareil...
adb install -r appuild\outputspk\debugpp-debug.apk
if errorlevel 1 (
    echo ❌ Erreur lors de l'installation de l'application
    cd ..
    pause
    exit /b 1
)

cd ..

echo.
echo ✅ Déploiement Android terminé avec succès !
echo 📱 L'application a été installée sur votre appareil
pause
