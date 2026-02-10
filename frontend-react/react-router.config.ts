import type { Config } from "@react-router/dev/config";

export default {
  // Config options...
  // Server-side render by default, to enable SPA mode set this to `false`
  ssr: true,
  
  // Configuration du logging pour le développement
  development: {
    // Activer le logging détaillé
    debug: true,
  },
  
  // Configuration du build
  build: {
    // Afficher les erreurs détaillées
    errorReporting: {
      // Inclure les stack traces complètes
      stackTrace: true,
      // Inclure les informations sur les fichiers
      fileInfo: true,
    },
  },
  
  // Configuration des routes
  routes: {
    // Afficher les informations sur les routes lors du build
    verbose: true,
  },
} satisfies Config;
