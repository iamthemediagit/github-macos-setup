# ✅ TODO Final - Configuration GitHub Complète

**Date** : 6 Octobre 2025  
**Status** : En cours

---

## 🎯 Tâches Restantes

### 1. ✅ Vérifier GPG sur GitHub (FAIT - en attente validation)
- [x] Clé GPG exportée et copiée
- [ ] Ajoutée sur https://github.com/settings/gpg/new
- [ ] Commit badge "Verified" visible

### 2. ✅ GitHub CLI Configuré (FAIT)
- [x] `gh` installé (v2.81.0)
- [x] Authentifié (VOTRE_USERNAME)
- [x] SSH configuré

### 3. ⏳ Publier ytplay-youtube-terminal
```bash
cd ~/Work/Personal/1-Projects/ytplay-youtube-terminal

# Option A : Avec gh (recommandé)
gh repo create ytplay-youtube-terminal --public --source=. --remote=origin --description="Simple and powerful YouTube player for terminal using fzf + mpv + yt-dlp"

# Option B : Manuel
git init
git add .
git commit -S -m "feat: Initial commit - ytplay v2.0"
gh repo create ytplay-youtube-terminal --public --source=. --push
```

### 4. ⏳ Configurer les Repos
```bash
# github-macos-setup
gh repo edit VOTRE_USERNAME/github-macos-setup \
  --add-topic github \
  --add-topic macos \
  --add-topic ssh \
  --add-topic gpg \
  --add-topic lazygit \
  --add-topic security

# ytplay (après création)
gh repo edit VOTRE_USERNAME/ytplay-youtube-terminal \
  --add-topic youtube \
  --add-topic terminal \
  --add-topic cli \
  --add-topic mpv \
  --add-topic fzf \
  --add-topic macos
```

### 5. ⏳ Profil GitHub
- [ ] README profil (repo VOTRE_USERNAME/VOTRE_USERNAME)
- [ ] Bio attractive
- [ ] Pin repos (github-macos-setup, ytplay)
- [ ] Avatar/Photo

### 6. ⏳ Organisation des Forks
```bash
# Lister tous les repos
gh repo list --limit 100

# Pour chaque fork inutile
gh repo archive OWNER/REPO      # Archiver
gh repo delete OWNER/REPO       # Ou supprimer
```

---

## 🚀 Commandes GitHub CLI Utiles

### Création Repo
```bash
# Création + push en 1 commande
gh repo create NOM --public --source=. --push

# Avec description
gh repo create NOM --public --source=. --description="Description" --push
```

### Gestion Repo
```bash
# Ajouter topics
gh repo edit OWNER/REPO --add-topic topic1 --add-topic topic2

# Modifier description
gh repo edit OWNER/REPO --description="Nouvelle description"

# Archiver
gh repo archive OWNER/REPO

# Supprimer
gh repo delete OWNER/REPO --yes
```

### Visualisation
```bash
# Voir ses repos
gh repo list

# Voir un repo spécifique
gh repo view OWNER/REPO

# Ouvrir sur GitHub
gh repo view OWNER/REPO --web
```

---

## 📋 Checklist Complète

### GitHub Setup
- [x] SSH configuré
- [x] GPG configuré localement
- [ ] GPG ajouté sur GitHub
- [x] Email privé configuré
- [x] GitHub CLI installé et authentifié

### Projets
- [x] github-macos-setup créé et publié
- [ ] github-macos-setup topics ajoutés
- [ ] ytplay-youtube-terminal publié
- [ ] ytplay topics ajoutés
- [ ] Les deux repos pinnés

### Profil
- [ ] Bio
- [ ] README profil
- [ ] Repos pinnés
- [ ] Avatar

### Maintenance
- [ ] Forks triés (garder/archiver/supprimer)
- [ ] 2FA activé (si pas déjà fait)

---

## 🎯 Ordre d'Exécution Recommandé

1. **Maintenant** : Ajouter clé GPG sur GitHub (page ouverte)
2. **Ensuite** : Publier ytplay avec `gh`
3. **Puis** : Configurer topics sur les 2 repos
4. **Après** : Profil GitHub
5. **Optionnel** : Trier les forks

---

## 💡 Tips GitHub CLI

### Alias Pratiques
```bash
# Ajouter à ~/.zshrc
alias ghrc='gh repo create'
alias ghrv='gh repo view'
alias ghrl='gh repo list'
alias ghprc='gh pr create'
alias ghprv='gh pr view'
```

### Workflow Rapide
```bash
# Nouveau projet
mkdir nouveau-projet
cd nouveau-projet
git init
echo "# Nouveau Projet" > README.md
git add .
git commit -m "Initial commit"
gh repo create --public --source=. --push

# Topics en 1 ligne
gh repo edit --add-topic topic1 --add-topic topic2 --add-topic topic3
```

---

**Version** : 1.0  
**Dernière mise à jour** : 6 Octobre 2025 15:30
