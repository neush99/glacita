# =============================================================
#  DEPLOY.PS1 — La Glacita
#  Vérification locale + déploiement sur GitHub Pages
# =============================================================
#
#  USAGE :
#    Clic-droit → "Exécuter avec PowerShell"
#    OU dans un terminal : .\deploy.ps1
#    OU avec un message de commit : .\deploy.ps1 "Mise à jour horaires"
#
# =============================================================

param(
    [string]$Message = ""
)

$ErrorActionPreference = "Stop"
$ProjectDir = $PSScriptRoot

# Couleurs
function Write-Step  { param($t) Write-Host "`n  ✦ $t" -ForegroundColor Cyan }
function Write-Ok    { param($t) Write-Host "  ✔ $t" -ForegroundColor Green }
function Write-Warn  { param($t) Write-Host "  ⚠ $t" -ForegroundColor Yellow }
function Write-Err   { param($t) Write-Host "  ✘ $t" -ForegroundColor Red }

Write-Host ""
Write-Host "  🍦  La Glacita — Script de déploiement" -ForegroundColor White
Write-Host "  ─────────────────────────────────────────" -ForegroundColor DarkGray

Set-Location $ProjectDir

# ── 1. Vérifier que git est initialisé ──────────────────────
Write-Step "Vérification du dépôt Git..."
if (-not (Test-Path ".git")) {
    Write-Warn "Git non initialisé. Initialisation en cours..."
    git init
    git remote add origin https://github.com/neush99/glacita.git
    Write-Ok "Dépôt Git initialisé. Remote : https://github.com/neush99/glacita.git"
} else {
    Write-Ok "Dépôt Git OK"
}

# ── 2. Vérifier qu'index.html existe ────────────────────────
Write-Step "Vérification des fichiers..."
if (-not (Test-Path "index.html")) {
    Write-Warn "index.html introuvable !"
    Write-Host ""
    Write-Host "  Choisissez la version à déployer :" -ForegroundColor White
    Write-Host "  [1] version-fun.html           (style joyeux et animé)" -ForegroundColor Gray
    Write-Host "  [2] version-coloree.html       (style graphique et vibrant)" -ForegroundColor Gray
    Write-Host "  [3] version-mediterraneen.html (style élégant Provence)" -ForegroundColor Gray
    Write-Host "  [Q] Annuler" -ForegroundColor Gray
    Write-Host ""
    $choice = Read-Host "  Votre choix"
    switch ($choice) {
        "1" { Copy-Item "version-fun.html"           "index.html"; Write-Ok "index.html créé depuis version-fun.html" }
        "2" { Copy-Item "version-coloree.html"       "index.html"; Write-Ok "index.html créé depuis version-coloree.html" }
        "3" { Copy-Item "version-mediterraneen.html" "index.html"; Write-Ok "index.html créé depuis version-mediterraneen.html" }
        default { Write-Err "Annulé."; exit 0 }
    }
} else {
    Write-Ok "index.html trouvé"
}

# ── 3. Démarrer serveur local ────────────────────────────────
Write-Step "Démarrage du serveur local sur http://localhost:8080 ..."
$port = 8080

# Chercher Python disponible
$pythonCmd = $null
if (Get-Command "python" -ErrorAction SilentlyContinue) { $pythonCmd = "python" }
elseif (Get-Command "python3" -ErrorAction SilentlyContinue) { $pythonCmd = "python3" }

if ($pythonCmd) {
    $serverJob = Start-Job -ScriptBlock {
        param($dir, $cmd, $p)
        Set-Location $dir
        & $cmd -m http.server $p --bind 127.0.0.1 2>$null
    } -ArgumentList $ProjectDir, $pythonCmd, $port

    Start-Sleep -Seconds 2
    Write-Ok "Serveur démarré ($pythonCmd)"
    Start-Process "http://localhost:$port"
} else {
    Write-Warn "Python non trouvé — ouverture directe du fichier HTML"
    Start-Process (Join-Path $ProjectDir "index.html")
    $serverJob = $null
}

# ── 4. Attendre validation visuelle ─────────────────────────
Write-Host ""
Write-Host "  ┌──────────────────────────────────────────────┐" -ForegroundColor Yellow
Write-Host "  │  📺  Vérifiez le site dans votre navigateur  │" -ForegroundColor Yellow
Write-Host "  │  → http://localhost:$port                        │" -ForegroundColor Yellow
Write-Host "  │                                              │" -ForegroundColor Yellow
Write-Host "  │  Appuyez sur ENTRÉE pour déployer           │" -ForegroundColor Yellow
Write-Host "  │  Tapez 'N' + ENTRÉE pour annuler            │" -ForegroundColor Yellow
Write-Host "  └──────────────────────────────────────────────┘" -ForegroundColor Yellow
Write-Host ""
$confirm = Read-Host "  Valider et déployer"

# Arrêter le serveur
if ($serverJob) {
    Stop-Job $serverJob -ErrorAction SilentlyContinue
    Remove-Job $serverJob -ErrorAction SilentlyContinue
}

if ($confirm -eq "N" -or $confirm -eq "n") {
    Write-Warn "Déploiement annulé."
    exit 0
}

# ── 5. Commit et push ────────────────────────────────────────
Write-Step "Préparation du commit..."

# Message de commit
if ($Message -eq "") {
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm"
    $Message = "Mise à jour site La Glacita — $timestamp"
}

try {
    git add .
    $status = git status --short
    if ($status) {
        git commit -m $Message
        Write-Ok "Commit : $Message"
    } else {
        Write-Warn "Aucune modification détectée — rien à committer."
        exit 0
    }
} catch {
    Write-Err "Erreur lors du commit : $_"
    exit 1
}

Write-Step "Push vers GitHub..."
try {
    git push origin main 2>&1 | ForEach-Object { Write-Host "  $_" -ForegroundColor DarkGray }
    Write-Ok "Push réussi !"
} catch {
    # Essayer avec --set-upstream si première fois
    try {
        git push --set-upstream origin main 2>&1 | ForEach-Object { Write-Host "  $_" -ForegroundColor DarkGray }
        Write-Ok "Push réussi (upstream défini) !"
    } catch {
        Write-Err "Erreur lors du push : $_"
        Write-Warn "Vérifiez que le repo GitHub existe : https://github.com/neush99/glacita"
        exit 1
    }
}

# ── 6. Résumé ────────────────────────────────────────────────
Write-Host ""
Write-Host "  ─────────────────────────────────────────" -ForegroundColor DarkGray
Write-Host "  🎉 Déploiement terminé !" -ForegroundColor Green
Write-Host ""
Write-Host "  🌐 Site en ligne dans ~1 minute :" -ForegroundColor White
Write-Host "     https://neush99.github.io/glacita/" -ForegroundColor Cyan
Write-Host ""
Write-Host "  ⚙️  Pour activer GitHub Pages (première fois) :" -ForegroundColor White
Write-Host "     GitHub → Repo glacita → Settings → Pages" -ForegroundColor Gray
Write-Host "     Source : Deploy from branch → main → / (root)" -ForegroundColor Gray
Write-Host ""
