import { reactRouter } from "@react-router/dev/vite";
import tailwindcss from "@tailwindcss/vite";
import { defineConfig } from "vite";
import tsconfigPaths from "vite-tsconfig-paths";

export default defineConfig(({ mode }) => {
  return {
    // Affichage détaillé des erreurs et informations de build
    clearScreen: false,
    logLevel: mode === 'development' ? 'info' : 'warn',
    
    // Configuration du serveur de développement
    server: {
      hmr: {
        overlay: true,
      },
    },
    
    // Configuration du build
    build: {
      // Afficher les avertissements détaillés
      sourcemap: mode === 'development',
      // Rapport détaillé des modules
      rollupOptions: {
        onwarn(warning, warn) {
          // Afficher tous les avertissements avec détails
          console.warn(`[Build Warning] ${warning.code || 'UNKNOWN'}: ${warning.message}`);
          if (warning.loc) {
            console.warn(`  Location: ${warning.loc.file}:${warning.loc.line}:${warning.loc.column}`);
          }
          if (warning.frame) {
            console.warn(`  Frame:\n${warning.frame}`);
          }
          warn(warning);
        },
      },
    },
    
    // Optimisation des dépendances avec logging
    optimizeDeps: {
      logLevel: 'debug',
    },
    
    plugins: [
      tailwindcss(),
      reactRouter(),
      tsconfigPaths(),
    ],
  };
});
