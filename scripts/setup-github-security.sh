#!/bin/bash
# Configuration GitHub Sécurisée - SSH + GPG
# Usage: ./setup-github-security.sh

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_success() { echo -e "${GREEN}✅ $1${NC}"; }
print_error() { echo -e "${RED}❌ $1${NC}"; }
print_info() { echo -e "${BLUE}ℹ️  $1${NC}"; }
print_warning() { echo -e "${YELLOW}⚠️  $1${NC}"; }

# ============================================================================
# CONFIGURATION UTILISATEUR - À COMPLÉTER
# ============================================================================
# Récupérez votre email anonyme GitHub sur : https://github.com/settings/emails
# Cochez "Keep my email addresses private"
# Format : VOTRE_ID+VOTRE_USERNAME@users.noreply.github.com

EMAIL=""  # Ex: 123456789+username@users.noreply.github.com
USERNAME=""  # Ex: username

# Vérification
if [ -z "$EMAIL" ] || [ -z "$USERNAME" ]; then
    print_error "Veuillez configurer EMAIL et USERNAME dans le script avant de l'exécuter"
    echo ""
    echo "Éditez ce fichier et remplissez :"
    echo "  EMAIL=\"VOTRE_ID+VOTRE_USERNAME@users.noreply.github.com\""
    echo "  USERNAME=\"VOTRE_USERNAME\""
    echo ""
    echo "Trouvez votre email sur : https://github.com/settings/emails"
    exit 1
fi

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${GREEN}   GitHub Security Setup${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# ============================================================================
# PHASE 1: SSH Key Setup
# ============================================================================

print_info "Phase 1: Configuration clé SSH"
echo ""

# Vérifier si clé existe
if [ -f ~/.ssh/id_ed25519 ]; then
    print_warning "Une clé SSH ed25519 existe déjà"
    read -p "Voulez-vous en créer une nouvelle ? (y/N): " create_new
    if [[ ! $create_new =~ ^[Yy]$ ]]; then
        print_info "Utilisation de la clé existante"
        SSH_EXISTS=true
    fi
fi

if [ -z "$SSH_EXISTS" ]; then
    print_info "Génération d'une nouvelle clé SSH Ed25519..."
    ssh-keygen -t ed25519 -C "$EMAIL" -f ~/.ssh/id_ed25519
    print_success "Clé SSH créée"
fi

# Démarrer ssh-agent
print_info "Démarrage de ssh-agent..."
eval "$(ssh-agent -s)"

# Ajouter la clé à ssh-agent
print_info "Ajout de la clé à ssh-agent..."
ssh-add ~/.ssh/id_ed25519

# Copier la clé publique dans le presse-papiers
print_info "Copie de la clé publique dans le presse-papiers..."
pbcopy < ~/.ssh/id_ed25519.pub

print_success "Clé SSH publique copiée dans le presse-papiers"
echo ""
print_warning "Action requise:"
echo "1. Ouvrez: https://github.com/settings/ssh/new"
echo "2. Titre: MacBook Pro ($(date +%Y))"
echo "3. Collez la clé (déjà dans le presse-papiers)"
echo "4. Cliquez 'Add SSH key'"
echo ""
read -p "Appuyez sur Entrée après avoir ajouté la clé SSH sur GitHub..."

# Test connexion SSH
print_info "Test de la connexion SSH à GitHub..."
if ssh -T git@github.com 2>&1 | grep -q "successfully authenticated"; then
    print_success "Connexion SSH à GitHub réussie !"
else
    print_warning "Connexion en cours de vérification..."
fi

# ============================================================================
# PHASE 2: GPG Key Setup (Signature des commits)
# ============================================================================

echo ""
print_info "Phase 2: Configuration clé GPG (signature des commits)"
echo ""

# Vérifier si GPG est installé
if ! command -v gpg &> /dev/null; then
    print_info "Installation de GPG via Homebrew..."
    brew install gnupg
fi

# Vérifier les clés existantes
if gpg --list-secret-keys --keyid-format=long | grep -q "$EMAIL"; then
    print_warning "Une clé GPG existe déjà pour $EMAIL"
    read -p "Voulez-vous en créer une nouvelle ? (y/N): " create_new_gpg
    if [[ ! $create_new_gpg =~ ^[Yy]$ ]]; then
        GPG_EXISTS=true
    fi
fi

if [ -z "$GPG_EXISTS" ]; then
    print_info "Génération d'une nouvelle clé GPG..."
    echo ""
    print_warning "Suivez les instructions:"
    echo "1. Choisissez RSA and RSA"
    echo "2. Taille: 4096"
    echo "3. Validité: 2y (2 ans)"
    echo "4. Nom: $USERNAME"
    echo "5. Email: $EMAIL"
    echo "6. Utilisez un mot de passe fort !"
    echo ""
    read -p "Appuyez sur Entrée pour continuer..."
    
    gpg --full-generate-key
    print_success "Clé GPG créée"
fi

# Récupérer l'ID de la clé
GPG_KEY_ID=$(gpg --list-secret-keys --keyid-format=long "$EMAIL" | grep sec | awk '{print $2}' | cut -d'/' -f2 | head -1)

if [ -z "$GPG_KEY_ID" ]; then
    print_error "Impossible de trouver l'ID de la clé GPG"
    exit 1
fi

print_info "ID de la clé GPG: $GPG_KEY_ID"

# Exporter la clé publique
print_info "Export de la clé publique GPG..."
gpg --armor --export "$GPG_KEY_ID" | pbcopy

print_success "Clé GPG publique copiée dans le presse-papiers"
echo ""
print_warning "Action requise:"
echo "1. Ouvrez: https://github.com/settings/gpg/new"
echo "2. Collez la clé (déjà dans le presse-papiers)"
echo "3. Cliquez 'Add GPG key'"
echo ""
read -p "Appuyez sur Entrée après avoir ajouté la clé GPG sur GitHub..."

# ============================================================================
# PHASE 3: Git Configuration
# ============================================================================

echo ""
print_info "Phase 3: Configuration Git globale"
echo ""

# Configuration de base
print_info "Configuration de l'identité Git..."
git config --global user.name "$USERNAME"
git config --global user.email "$EMAIL"

# Configuration GPG
print_info "Configuration de la signature GPG..."
git config --global user.signingkey "$GPG_KEY_ID"
git config --global commit.gpgsign true
git config --global tag.gpgsign true

# Autres configurations utiles
print_info "Configuration des options Git..."
git config --global color.ui auto
git config --global core.editor "code --wait"
git config --global init.defaultBranch main
git config --global pull.rebase false
git config --global push.autoSetupRemote true

# GPG TTY pour macOS
echo 'export GPG_TTY=$(tty)' >> ~/.zshrc
echo 'if [ -f ~/.gnupg/.gpg-agent-info ]; then . ~/.gnupg/.gpg-agent-info; export GPG_AGENT_INFO; fi' >> ~/.zshrc

print_success "Configuration Git complète"

# ============================================================================
# PHASE 4: .gitignore global
# ============================================================================

echo ""
print_info "Phase 4: Configuration .gitignore global"
echo ""

cat > ~/.gitignore_global << 'EOF'
# macOS
.DS_Store
.AppleDouble
.LSOverride
._*
.DocumentRevisions-V100
.fseventsd
.Spotlight-V100
.TemporaryItems
.Trashes
.VolumeIcon.icns
.com.apple.timemachine.donotpresent

# Secrets et credentials
.env
.env.local
.env.*.local
*.key
*.pem
*.p12
secrets/
secret.*
*_SECRET
*_KEY
*_TOKEN
credentials/
.credentials

# API Keys patterns
*api_key*
*apikey*
*API_KEY*
*APIKEY*

# IDE
.vscode/
.idea/
*.swp
*.swo
*~

# Logs
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# Temporary
*.tmp
*.bak
*.backup
.cache/

# OS
Thumbs.db
ehthumbs.db
Desktop.ini
EOF

git config --global core.excludesfile ~/.gitignore_global
print_success ".gitignore global configuré"

# ============================================================================
# PHASE 5: Vérification et résumé
# ============================================================================

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${GREEN}   Configuration Terminée !${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

print_success "Résumé de la configuration:"
echo ""
echo "✅ SSH Key: ~/.ssh/id_ed25519"
echo "✅ GPG Key ID: $GPG_KEY_ID"
echo "✅ Git User: $USERNAME <$EMAIL>"
echo "✅ Commits signés: Activé"
echo "✅ .gitignore global: ~/.gitignore_global"
echo ""

print_info "Vérification de la configuration Git:"
git config --global --list | grep -E "(user|signing|gpg)"
echo ""

print_warning "Prochaines étapes:"
echo "1. Testez un commit signé: cd ~/Work/Personal/1-Projects/ytplay-youtube-terminal"
echo "2. Configurez LazyGit (optionnel)"
echo "3. Publiez ytplay sur GitHub"
echo ""

print_success "Configuration GitHub sécurisée complète ! 🎉"
