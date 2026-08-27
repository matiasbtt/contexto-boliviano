#!/bin/bash
# Script para subir contexto-boliviano a GitHub
# Uso: bash GITHUB_UPLOAD.sh

set -e

echo "🚀 Subiendo contexto-boliviano a GitHub..."
echo ""

# Pedir datos al usuario
read -p "¿Tu usuario de GitHub? (ej: mattvargg65) " GITHUB_USER
read -p "¿Nombre del repositorio? (default: contexto-boliviano) " REPO_NAME
REPO_NAME=${REPO_NAME:-contexto-boliviano}

echo ""
echo "Repo: https://github.com/$GITHUB_USER/$REPO_NAME"
echo ""

# 1. Inicializar git (si no existe)
if [ ! -d .git ]; then
    echo "✓ Inicializando repositorio git..."
    git init
    git config user.email "$(git config --global user.email || echo 'noreply@github.com')"
    git config user.name "$(git config --global user.name || echo 'Claude Upload')"
else
    echo "✓ Repositorio git ya existe"
fi

# 2. Agregar archivos
echo "✓ Agregando archivos..."
git add .

# 3. Commit
echo "✓ Creando commit inicial..."
git commit -m "Initial commit: contexto-boliviano skill v2.0.0

- 8 reglas estratégicas para negocios en Bolivia
- Marco de importación, aduanas, tributación
- Marketing por región (Cochabamba, Santa Cruz, La Paz)
- Datos actualizables con volatilidad marcada
- Listo para usar en Claude Code" 2>/dev/null || echo "   (Archivos ya estaban commiteados)"

# 4. Conectar a GitHub
echo "✓ Conectando a GitHub..."
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"

# 5. Renombrar rama principal a 'main'
git branch -M main

# 6. Push
echo "✓ Subiendo a GitHub..."
echo "   (Te pedirá credenciales de GitHub o token)"
echo ""
git push -u origin main

echo ""
echo "✅ ¡Listo! Tu skill está en:"
echo "   https://github.com/$GITHUB_USER/$REPO_NAME"
echo ""
echo "Próximos pasos:"
echo "1. Abre el repo en GitHub"
echo "2. Edita la descripción: 'Una skill de Claude Code para contexto boliviano'"
echo "3. Comparte el link con quien la necesite"
echo ""
