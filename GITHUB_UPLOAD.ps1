# Script PowerShell para subir contexto-boliviano a GitHub
# Uso: .\GITHUB_UPLOAD.ps1

Write-Host "🚀 Subiendo contexto-boliviano a GitHub..." -ForegroundColor Green
Write-Host ""

# Pedir datos al usuario
$GITHUB_USER = Read-Host "¿Tu usuario de GitHub? (ej: mattvargg65)"
$REPO_NAME = Read-Host "¿Nombre del repositorio? (presiona Enter para 'contexto-boliviano')"
if ([string]::IsNullOrWhiteSpace($REPO_NAME)) {
    $REPO_NAME = "contexto-boliviano"
}

Write-Host ""
Write-Host "Repo: https://github.com/$GITHUB_USER/$REPO_NAME" -ForegroundColor Cyan
Write-Host ""

# 1. Inicializar git (si no existe)
if (-not (Test-Path .git)) {
    Write-Host "✓ Inicializando repositorio git..." -ForegroundColor Green
    git init
    $email = git config --global user.email
    $name = git config --global user.name
    if ([string]::IsNullOrWhiteSpace($email)) { $email = "noreply@github.com" }
    if ([string]::IsNullOrWhiteSpace($name)) { $name = "Claude Upload" }
    git config user.email $email
    git config user.name $name
} else {
    Write-Host "✓ Repositorio git ya existe" -ForegroundColor Green
}

# 2. Agregar archivos
Write-Host "✓ Agregando archivos..." -ForegroundColor Green
git add .

# 3. Commit
Write-Host "✓ Creando commit inicial..." -ForegroundColor Green
$commitMsg = @"
Initial commit: contexto-boliviano skill v2.0.0

- 8 reglas estratégicas para negocios en Bolivia
- Marco de importación, aduanas, tributación
- Marketing por región (Cochabamba, Santa Cruz, La Paz)
- Datos actualizables con volatilidad marcada
- Listo para usar en Claude Code
"@

git commit -m $commitMsg 2>$null || Write-Host "   (Archivos ya estaban commiteados)" -ForegroundColor Yellow

# 4. Conectar a GitHub
Write-Host "✓ Conectando a GitHub..." -ForegroundColor Green
git remote remove origin 2>$null || $null
git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"

# 5. Renombrar rama principal a 'main'
git branch -M main

# 6. Push
Write-Host "✓ Subiendo a GitHub..." -ForegroundColor Green
Write-Host "   (Te pedirá credenciales de GitHub o token)" -ForegroundColor Yellow
Write-Host ""
git push -u origin main

Write-Host ""
Write-Host "✅ ¡Listo! Tu skill está en:" -ForegroundColor Green
Write-Host "   https://github.com/$GITHUB_USER/$REPO_NAME" -ForegroundColor Cyan
Write-Host ""
Write-Host "Próximos pasos:" -ForegroundColor Green
Write-Host "1. Abre el repo en GitHub" -ForegroundColor White
Write-Host "2. Edita la descripción: 'Una skill de Claude Code para contexto boliviano'" -ForegroundColor White
Write-Host "3. Comparte el link con quien la necesite" -ForegroundColor White
Write-Host ""
