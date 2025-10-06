# 📚 Guide Complet - Organisation GitHub & Workflow

> Configuration professionnelle pour développeur sécurité-first

**Date** : 6 Octobre 2025  
**Pour** : alcki (VOTRE_USERNAME)

---

## 🎯 Objectifs

1. ✅ **Sécurité maximale** - SSH + GPG + Protection secrets
2. ✅ **Organisation claire** - Projets perso vs Forks
3. ✅ **Productivité** - LazyGit pour workflow rapide
4. ✅ **Visibilité** - Profil GitHub professionnel (faire savoir)

---

## 🔐 Phase 1 : Configuration Sécurité

### Script Automatique (Recommandé)
```bash
cd ~/Work/Personal/1-Projects/ytplay-youtube-terminal
./setup-github-security.sh
```

**Ce script configure** :
- ✅ Clé SSH Ed25519 (moderne et sécurisée)
- ✅ Clé GPG pour signature commits (vérifiable)
- ✅ Git config global optimal
- ✅ .gitignore global (protection secrets)

### Vérification Post-Installation
```bash
# Test SSH
ssh -T git@github.com

# Vérifier Git config
git config --global --list | grep -E "(user|signing|gpg)"

# Vérifier GPG
gpg --list-secret-keys --keyid-format=long
```

---

## 📁 Phase 2 : Organisation Repositories

### Structure Recommandée

```
GitHub (@VOTRE_USERNAME)
├── 📦 Projets Personnels (repos principaux)
│   ├── ytplay-youtube-terminal    ⭐ Pinned
│   ├── mon-portfolio
│   ├── dotfiles-macos
│   └── [autres projets originaux]
│
├── 🔱 Forks Actifs (contributions)
│   ├── awesome-tool (avec PRs)
│   └── other-project (modifications)
│
└── 🗂️ Forks Archive (référence)
    ├── [topic: archived]
    └── [visibilité réduite]
```

### Stratégie d'Organisation

#### Repositories Principaux (Projets Perso)
**Critères** :
- ✅ Code original ou fork fortement modifié
- ✅ Maintenance active
- ✅ Valeur pour la communauté
- ✅ Documentation complète

**Actions** :
```bash
# Pour chaque projet perso
1. README.md professionnel (EN)
2. Topics/tags pertinents
3. Description claire
4. License (MIT recommandé)
5. Pin sur profil (max 6)
```

#### Forks - Tri et Organisation
**Catégories** :

**A. Forks Actifs** (contributions en cours)
- Garder visibles
- Ajouter topic `contributing`
- Synchro régulière avec upstream

**B. Forks Apprentissage**
- Ajouter topic `learning`
- Peut rester public ou privé

**C. Forks Obsolètes**
- Option 1: Archiver (topic `archived`)
- Option 2: Supprimer si pas utilisé
- Option 3: Rendre privé

### Actions Concrètes

```bash
# 1. Lister tous vos repos
gh repo list --limit 1000

# 2. Pour chaque fork, décider:
#    - Garder (actif, utile)
#    - Archiver (référence)
#    - Supprimer (inutile)

# 3. Archiver un repo
gh repo archive USERNAME/REPO

# 4. Rendre privé
gh repo edit USERNAME/REPO --visibility private

# 5. Supprimer (ATTENTION !)
gh repo delete USERNAME/REPO --confirm
```

---

## 🎨 Phase 3 : Profil GitHub Professionnel

### README Profil (Faire Savoir)

Créez `README.md` dans `github.com/USERNAME/USERNAME` :

```markdown
# 👋 Hi, I'm [Your Name]

> Cybersecurity Engineer | CLI Tools Developer | Open Source Enthusiast

## 🛠️ Tech Stack

**Languages:** Python, Bash, JavaScript  
**Tools:** Docker, Git, MPV, FFmpeg  
**Focus:** Security, Automation, Terminal Productivity

## 🚀 Featured Projects

- **[ytplay](https://github.com/USERNAME/ytplay-youtube-terminal)** - YouTube terminal player with fuzzy search
- **[Project 2]** - Description
- **[Project 3]** - Description

## 📊 GitHub Stats

![Your GitHub stats](https://github-readme-stats.vercel.app/api?username=USERNAME&show_icons=true&theme=dark)

## 📫 Connect

- 🌐 Website: [your-site.com](https://your-site.com)
- 💼 LinkedIn: [Your LinkedIn](https://linkedin.com/in/your-profile)
- 🐦 Twitter: [@yourhandle](https://twitter.com/yourhandle)

---

⭐ Interested in CLI tools, cybersecurity, and developer productivity
```

### Configuration Profil

**À configurer sur** : https://github.com/settings/profile

1. **Bio** : Courte et impactante
   ```
   Cybersecurity Engineer 🔐 | Building CLI tools 🛠️ | Open Source 💚
   ```

2. **Location** : Votre ville/pays

3. **Website** : Portfolio ou LinkedIn

4. **Company** : Votre société/status (ex: @company)

5. **Pinned Repositories** : 6 meilleurs projets
   - ytplay-youtube-terminal ⭐
   - Projets avec plus d'impact
   - Repos bien documentés

6. **Contribution Graph** : Gardez-le vert !
   - Commits réguliers (même petits)
   - Montre constance et engagement

---

## ⚡ Phase 4 : LazyGit - Workflow Productif

### Pourquoi LazyGit ?

**✅ Avantages** :
- Interface TUI rapide et intuitive
- Visualisation claire du status
- Staging interactif
- Commits signés automatiques
- Merge/Rebase visuel
- Parfait pour développeurs expérimentés

**⚠️ Pas un "outil de noob"** :
- Utilisé par devs seniors
- Gain de productivité réel
- Complément CLI, pas remplacement

### Installation

```bash
# Installation
brew install lazygit

# Alias pratique
echo 'alias lg="lazygit"' >> ~/.zshrc
source ~/.zshrc
```

### Configuration LazyGit

Créer `~/.config/lazygit/config.yml` :

```yaml
# LazyGit Configuration
gui:
  theme:
    activeBorderColor:
      - green
      - bold
    inactiveBorderColor:
      - white
  showFileTree: true
  showRandomTip: false
  showCommandLog: false
  
git:
  paging:
    colorArg: always
    pager: delta --dark --paging=never
  commit:
    signOff: false
    autoSign: true  # Signature GPG automatique
  
os:
  editCommand: 'code'
  editCommandTemplate: '{{editor}} {{filename}}'
  
customCommands:
  - key: 'P'
    command: 'git push --force-with-lease'
    context: 'global'
    description: 'Push force (safe)'
    
  - key: 'C'
    command: 'git commit --amend --no-edit'
    context: 'files'
    description: 'Amend commit (no edit)'

refresher:
  refreshInterval: 10
  fetchInterval: 60
```

### Raccourcis LazyGit Essentiels

```
Navigation:
  1-5       : Panneaux (Status, Files, Branches, etc.)
  ↑↓        : Naviguer
  Enter     : Sélectionner
  
Staging:
  Space     : Stage/Unstage fichier
  a         : Stage tous
  d         : Discard changes
  
Commits:
  c         : Commit
  A         : Amend last commit
  
Branches:
  n         : Nouvelle branche
  m         : Merge
  r         : Rebase
  
Push/Pull:
  p         : Pull
  P         : Push
  
Autres:
  ?         : Aide
  q         : Quitter
  x         : Menu contextuel
```

### Workflow Type avec LazyGit

```bash
# 1. Ouvrir LazyGit
lg

# 2. Review changes (panel Files)
# 3. Stage files (Space)
# 4. Commit (c)
# 5. Push (P)
# 6. Done ! ✅
```

---

## 🔒 Phase 5 : Protection Secrets (Critique)

### .gitignore Global (Déjà Configuré)

Vérifie que `~/.gitignore_global` contient :
```gitignore
# Secrets
.env
.env.*
*.key
*.pem
*_SECRET
*_KEY
*_TOKEN
*api_key*
*API_KEY*
secrets/
credentials/
```

### Git-Secrets (Protection Supplémentaire)

```bash
# Installation
brew install git-secrets

# Configuration globale
git secrets --register-aws --global
git secrets --install ~/.git-templates/git-secrets
git config --global init.templateDir ~/.git-templates/git-secrets

# Ajouter patterns personnalisés
git secrets --add 'api[_-]?key[_-]?[=:]' --global
git secrets --add '[Ss][Ee][Cc][Rr][Ee][Tt]' --global
git secrets --add 'password[_-]?[=:]' --global
```

### Pre-Commit Hooks

Créer `.git/hooks/pre-commit` :
```bash
#!/bin/bash
# Pre-commit hook - Vérification secrets

# Liste des patterns dangereux
patterns=(
    "api_key"
    "API_KEY"
    "password"
    "secret"
    "token"
    "-----BEGIN"
)

# Vérifier les fichiers stagés
for pattern in "${patterns[@]}"; do
    if git diff --cached | grep -i "$pattern" > /dev/null; then
        echo "❌ ATTENTION: Possible secret détecté ($pattern)"
        echo "Vérifiez avant de committer !"
        read -p "Continuer quand même? (y/N): " confirm
        if [[ ! $confirm =~ ^[Yy]$ ]]; then
            exit 1
        fi
    fi
done
```

### Gestion API Keys - Bonnes Pratiques

```bash
# ❌ JAMAIS FAIRE
git commit -m "Add config" config.py  # Contient API_KEY="xxx"

# ✅ BONNE APPROCHE

# 1. Utiliser .env (gitignored)
echo "API_KEY=your_key_here" > .env
echo ".env" >> .gitignore

# 2. Template public
cat > .env.example << EOF
API_KEY=your_api_key_here
DATABASE_URL=postgresql://user:pass@localhost/db
EOF

# 3. Dans le code
import os
from dotenv import load_dotenv

load_dotenv()
API_KEY = os.getenv("API_KEY")
```

### Vérification Repo Existant

```bash
# Chercher secrets dans l'historique Git
git log -p | grep -i "api_key\|password\|secret"

# Outil automatique
brew install truffleHog
truffleHog --regex --entropy=True .

# Si secret trouvé - Nettoyer l'historique
git filter-branch --force --index-filter \
  "git rm --cached --ignore-unmatch path/to/secret/file" \
  --prune-empty --tag-name-filter cat -- --all
```

---

## 🚀 Phase 6 : Publication ytplay

### Checklist Avant Publication

- [ ] README.md complet (EN)
- [ ] LICENSE (MIT)
- [ ] .gitignore configuré
- [ ] Secrets vérifiés (aucun)
- [ ] Documentation testée
- [ ] install.sh fonctionnel
- [ ] Commits signés GPG

### Publication Étape par Étape

```bash
cd ~/Work/Personal/1-Projects/ytplay-youtube-terminal

# 1. Init Git
git init
git add .
git commit -S -m "feat: Initial commit - ytplay v2.0

- Interactive YouTube player for terminal
- Multi-selection with fzf
- Playlist navigation with mpv
- Complete documentation"

# 2. Créer repo sur GitHub
# https://github.com/new
# Nom: ytplay-youtube-terminal
# Public
# Sans README (on a déjà)

# 3. Push
git remote add origin git@github.com:VOTRE_USERNAME/ytplay-youtube-terminal.git
git branch -M main
git push -u origin main

# 4. Configuration repo GitHub
# - Topics: youtube, terminal, cli, mpv, fzf, macos, bash, yt-dlp
# - Description: "Simple and powerful YouTube player for terminal"
# - Website: (si vous avez)
# - Pin to profile ⭐
```

---

## 📈 Phase 7 : Maintenance Continue

### Routine Quotidienne

```bash
# Morning routine
cd ~/Work/Personal/1-Projects/
lg  # LazyGit pour review

# Vérifier issues/PRs
gh issue list
gh pr list

# Update forks
gh repo sync
```

### Routine Hebdomadaire

```bash
# Update dependencies
brew update && brew upgrade

# Git secrets scan
cd ~/Work/Personal/
truffleHog --regex --entropy=True 1-Projects/

# Backup GPG key
gpg --export-secret-keys --armor YOUR_KEY_ID > ~/Backups/gpg-backup.asc
```

### Routine Mensuelle

```bash
# Review forked repos
gh repo list | grep fork

# Update pinned repos
# https://github.com/VOTRE_USERNAME?tab=repositories

# Profile maintenance
# Update bio, stats, projects
```

---

## 🎯 Résumé - Actions Prioritaires

### 1. Sécurité (Aujourd'hui)
```bash
./setup-github-security.sh
```

### 2. LazyGit (Aujourd'hui)
```bash
brew install lazygit
mkdir -p ~/.config/lazygit
# Copier config ci-dessus
```

### 3. Organisation Repos (Cette semaine)
- [ ] Trier forks (garder/archiver/supprimer)
- [ ] Ajouter topics aux repos
- [ ] Pin meilleurs projets

### 4. Profil (Cette semaine)
- [ ] README profil
- [ ] Bio attractive
- [ ] Pinned repos

### 5. ytplay (Aujourd'hui)
- [ ] Publier sur GitHub
- [ ] Partager sur réseaux
- [ ] Ajouter au portfolio

---

## 📚 Ressources

### Documentation
- [GitHub SSH Setup](https://docs.github.com/en/authentication/connecting-to-github-with-ssh)
- [GPG Signature](https://docs.github.com/en/authentication/managing-commit-signature-verification)
- [LazyGit Docs](https://github.com/jesseduffield/lazygit)

### Tools
- **gh CLI** : `brew install gh`
- **git-secrets** : `brew install git-secrets`
- **truffleHog** : `brew install truffleHog`
- **delta** : `brew install git-delta` (meilleur diff)

---

## 💡 Tips Pro

### GitHub Profile Boost
1. **Green graph** - Commits réguliers (qualité > quantité)
2. **Good READMEs** - Première impression cruciale
3. **Topics** - Discoverability
4. **Contributions** - PRs sur projets populaires
5. **Stars** - Star des projets intéressants (visible dans activité)

### LazyGit Pro Tips
- Utiliser custom commands (config)
- Apprendre rebase interactif
- Cherry-pick visuel
- Worktrees support

### Sécurité Continue
- Rotation clés tous les 2 ans
- 2FA activé sur GitHub
- Review access tokens régulièrement
- Backup GPG keys (encrypted)

---

**Version** : 1.0 (6 Octobre 2025)  
**Auteur** : Configuration pour alcki  
**Localisation** : `~/Work/Personal/3-Resources/dotfiles/GITHUB-ORGANIZATION-GUIDE.md`

---

**🎯 Objectif Final** : GitHub professionnel, sécurisé, organisé, et qui "fait savoir" votre expertise !
