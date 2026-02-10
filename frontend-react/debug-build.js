#!/usr/bin/env node

/**
 * Script de debugging pour le build React Router
 * Ce script permet de capturer et d'afficher les erreurs détaillées lors du build
 */

const { spawn } = require('child_process');
const fs = require('fs');
const path = require('path');

// Couleurs pour l'affichage
const colors = {
  reset: '\x1b[0m',
  red: '\x1b[31m',
  green: '\x1b[32m',
  yellow: '\x1b[33m',
  blue: '\x1b[34m',
  magenta: '\x1b[35m',
  cyan: '\x1b[36m',
};

// Fonction pour afficher un message avec une couleur
function log(message, color = colors.reset) {
  console.log(`${color}${message}${colors.reset}`);
}

// Fonction pour afficher une erreur
function logError(message) {
  log(`❌ ERROR: ${message}`, colors.red);
}

// Fonction pour afficher un avertissement
function logWarning(message) {
  log(`⚠️  WARNING: ${message}`, colors.yellow);
}

// Fonction pour afficher une information
function logInfo(message) {
  log(`ℹ️  INFO: ${message}`, colors.blue);
}

// Fonction pour afficher un succès
function logSuccess(message) {
  log(`✅ SUCCESS: ${message}`, colors.green);
}

// Fonction pour analyser et afficher les erreurs
function analyzeError(error) {
  logError('Build failed!');
  log('', colors.reset);
  
  if (error.message) {
    logError(`Message: ${error.message}`);
  }
  
  if (error.stack) {
    log('Stack trace:', colors.cyan);
    log(error.stack, colors.cyan);
  }
  
  if (error.code) {
    logError(`Error code: ${error.code}`);
  }
  
  if (error.loc) {
    logError(`Location: ${error.loc.file}:${error.loc.line}:${error.loc.column}`);
  }
  
  if (error.frame) {
    log('Frame:', colors.cyan);
    log(error.frame, colors.cyan);
  }
}

// Fonction pour analyser et afficher les avertissements
function analyzeWarning(warning) {
  logWarning(warning.message || warning);
  
  if (warning.loc) {
    logWarning(`Location: ${warning.loc.file}:${warning.loc.line}:${warning.loc.column}`);
  }
  
  if (warning.frame) {
    log('Frame:', colors.cyan);
    log(warning.frame, colors.cyan);
  }
}

// Fonction pour exécuter le build avec logging détaillé
function runBuild() {
  logInfo('Starting build with detailed logging...');
  log('', colors.reset);
  
  const startTime = Date.now();
  const buildProcess = spawn('npm', ['run', 'build'], {
    stdio: ['inherit', 'pipe', 'pipe'],
    shell: true,
  });
  
  let output = [];
  let errors = [];
  let warnings = [];
  
  buildProcess.stdout.on('data', (data) => {
    const text = data.toString();
    output.push(text);
    process.stdout.write(text);
    
    // Analyser la sortie pour détecter les erreurs et avertissements
    if (text.includes('error') || text.includes('Error') || text.includes('ERROR')) {
      errors.push(text);
    }
    
    if (text.includes('warning') || text.includes('Warning') || text.includes('WARNING')) {
      warnings.push(text);
    }
  });
  
  buildProcess.stderr.on('data', (data) => {
    const text = data.toString();
    output.push(text);
    process.stderr.write(text);
    
    // Analyser la sortie pour détecter les erreurs et avertissements
    if (text.includes('error') || text.includes('Error') || text.includes('ERROR')) {
      errors.push(text);
    }
    
    if (text.includes('warning') || text.includes('Warning') || text.includes('WARNING')) {
      warnings.push(text);
    }
  });
  
  buildProcess.on('close', (code) => {
    const endTime = Date.now();
    const duration = ((endTime - startTime) / 1000).toFixed(2);
    
    log('', colors.reset);
    log('=' .repeat(80), colors.cyan);
    log('BUILD SUMMARY', colors.cyan);
    log('=' .repeat(80), colors.cyan);
    log('', colors.reset);
    
    if (code === 0) {
      logSuccess(`Build completed successfully in ${duration}s`);
    } else {
      logError(`Build failed with code ${code} after ${duration}s`);
    }
    
    if (errors.length > 0) {
    log('', colors.reset);
      logError(`Found ${errors.length} error(s):`);
      errors.forEach((error, index) => {
        log(`\n${index + 1}. ${error}`, colors.red);
      });
    }
    
    if (warnings.length > 0) {
      log('', colors.reset);
      logWarning(`Found ${warnings.length} warning(s):`);
      warnings.forEach((warning, index) => {
        log(`\n${index + 1}. ${warning}`, colors.yellow);
      });
    }
    
    log('', colors.reset);
    log('=' .repeat(80), colors.cyan);
    log('PERFORMANCE METRICS', colors.cyan);
    log('=' .repeat(80), colors.cyan);
    log(`Build duration: ${duration}s`, colors.reset);
    
    // Analyser la sortie pour extraire les métriques de performance
    const outputText = output.join('');
    
    // Chercher les informations sur les chunks
    const chunkMatches = outputText.match(/chunk\s+(\w+)\s+\((\d+)\s+bytes\)/g);
    if (chunkMatches) {
      log('', colors.reset);
      log('Chunks:', colors.cyan);
      chunkMatches.forEach((match) => {
        log(`  ${match}`, colors.reset);
      });
    }
    
    // Chercher les informations sur les modules
    const moduleMatches = outputText.match(/modules\s+transformed\s+(\d+)/g);
    if (moduleMatches) {
      log('', colors.reset);
      log('Modules:', colors.cyan);
      moduleMatches.forEach((match) => {
        log(`  ${match}`, colors.reset);
      });
    }
    
    // Sauvegarder le rapport de build
    const reportPath = path.join(__dirname, 'build-report.json');
    const report = {
      timestamp: new Date().toISOString(),
      duration: parseFloat(duration),
      exitCode: code,
      success: code === 0,
      errors: errors,
      warnings: warnings,
      output: output,
    };
    
    fs.writeFileSync(reportPath, JSON.stringify(report, null, 2));
    log('', colors.reset);
    logInfo(`Build report saved to: ${reportPath}`);
    
    process.exit(code);
  });
}

// Exécuter le build
runBuild();
