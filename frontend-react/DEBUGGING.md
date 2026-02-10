# Guide de Debugging pour le Build React Router

Ce guide explique comment utiliser les outils de debugging pour identifier et résoudre les problèmes de build dans votre projet React Router.

## Scripts Disponibles

### build:debug

Ce script exécute le build avec un logging détaillé et génère un rapport complet des erreurs et avertissements.

```bash
npm run build:debug
```

Ce script va :
- Afficher toutes les erreurs et avertissements avec des détails
- Capturer et analyser les stack traces
- Mesurer le temps de build
- Générer un rapport JSON détaillé dans `build-report.json`

### build

Le script de build standard avec logging de base.

```bash
npm run build
```

## Configuration du Logging

### Vite Configuration

Le fichier `vite.config.ts` contient plusieurs options de logging :

- `logLevel`: Définit le niveau de détail des logs (`info` en développement, `warn` en production)
- `clearScreen`: Empêche l'effacement de l'écran pour conserver l'historique des logs
- `sourcemap`: Génère des sourcemaps en mode développement pour faciliter le debugging

### React Router Configuration

Le fichier `react-router.config.ts` contient des options pour le logging détaillé :

- `development.debug`: Active le mode debug en développement
- `build.errorReporting.stackTrace`: Inclut les stack traces complètes dans les erreurs
- `build.errorReporting.fileInfo`: Inclut les informations sur les fichiers dans les erreurs
- `routes.verbose`: Affiche les informations détaillées sur les routes lors du build

## Rapport de Build

Après avoir exécuté `npm run build:debug`, un fichier `build-report.json` est généré avec les informations suivantes :

```json
{
  "timestamp": "2024-02-10T15:30:00.000Z",
  "duration": 45.23,
  "exitCode": 0,
  "success": true,
  "errors": [],
  "warnings": [],
  "output": "..." 
}
```

## Types d'Erreurs Courantes

### Erreurs de TypeScript

Si vous rencontrez des erreurs de TypeScript, vérifiez :

1. Les types manquants dans vos composants
2. Les imports incorrects
3. Les incompatibilités de versions entre les dépendances

### Erreurs de Build

Si le build échoue, vérifiez :

1. Les dépendances manquantes (exécutez `npm install`)
2. Les fichiers de configuration incorrects
3. Les chemins d'accès incorrects dans vos imports

### Erreurs de Performance

Si le build est lent, vérifiez :

1. La taille de vos bundles (utilisez le rapport de build)
2. Les dépendances inutiles
3. La configuration de Vite et de React Router

## Conseils de Debugging

1. **Utilisez le mode développement** : Le mode développement fournit plus d'informations que le mode production

2. **Vérifiez les sourcemaps** : Les sourcemaps vous aident à retracer les erreurs dans votre code source

3. **Analysez le rapport de build** : Le fichier `build-report.json` contient des informations détaillées sur le build

4. **Vérifiez les avertissements** : Les avertissements peuvent indiquer des problèmes potentiels

5. **Utilisez les outils de développement** : Les outils de développement de votre navigateur peuvent aider à identifier les problèmes

## Résolution de Problèmes

### Le build échoue avec des erreurs de types

1. Exécutez `npm run typecheck` pour identifier les erreurs de types
2. Corrigez les erreurs de types dans vos fichiers
3. Réexécutez le build

### Le build est lent

1. Exécutez `npm run build:debug` pour analyser les performances
2. Vérifiez la taille de vos bundles dans le rapport de build
3. Optimisez vos dépendances et votre code

### Les erreurs ne sont pas claires

1. Vérifiez le fichier `build-report.json` pour plus de détails
2. Utilisez les stack traces pour retracer l'origine des erreurs
3. Activez le mode debug dans `react-router.config.ts`

## Ressources Supplémentaires

- [Documentation React Router](https://reactrouter.com/)
- [Documentation Vite](https://vitejs.dev/)
- [Documentation TypeScript](https://www.typescriptlang.org/docs/)

## Support

Si vous ne parvenez pas à résoudre un problème :

1. Consultez la documentation officielle
2. Recherchez dans les issues GitHub
3. Posez une question sur les forums de la communauté
