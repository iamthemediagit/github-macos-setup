# 🚀 GitHub Setup - Actions Immédiates

> Plan simple et progressif pour configurer GitHub et publier ytplay

**Temps estimé** : 30-45 minutes

---

## ✅ Phase 1 : Sécurité (15 min) - PRIORITAIRE

### Action Unique
```bash
cd ~/Work/Personal/1-Projects/ytplay-youtube-terminal
./setup-github-security.sh
```

**Ce script fait TOUT** :
1. ✅ Crée clé SSH Ed25519
2. ✅ Crée clé GPG (signature commits)
3. ✅ Configure Git global
4. ✅ Configure .gitignore global (protection secrets)

**Suivez simplement les instructions à l'écran !**

---

## ✅ Phase 2 : LazyGit (5 min) - RECOMMANDÉ

```bash
# Installation
brew install lazygit

# Alias pratique
echo 'alias lg="lazygit"' >> ~/.zshrc
source ~/.zshrc

# Test
lg
# Appuyez sur 'q' pour quitter
```

**C'est tout !** LazyGit est prêt. Utilisez `lg` dans n'importe quel repo.

---

## ✅ Phase 3 : Publier ytplay (10 min) - AUJOURD'HUI

### Étape 1 : Initialiser Git localement
```bash
cd ~/Work/Personal/1-Projects/ytplay-youtube-terminal

git init
git add .
git commit -S -m "feat: Initial commit - ytplay v2.0

- Interactive YouTube player for terminal
- Multi-selection with fzf
- Playlist navigation with mpv
- Complete documentation"
```

### Étape 2 : Créer repo sur GitHub
1. Ouvrir : https://github.com/new
2. **Repository name** : `ytplay-youtube-terminal`
3. **Description** : `Simple and powerful YouTube player for terminal using fzf + mpv + yt-dlp`
4. **Public**
5. **Ne PAS** cocher "Add README" (on a déjà)
6. Cliquer **Create repository**

### Étape 3 : Push vers GitHub
```bash
# Copier ces commandes (GitHub les affiche aussi)
git remote add origin git@github.com:VOTRE_USERNAME/ytplay-youtube-terminal.git
git branch -M main
git push -u origin main
```

### Étape 4 : Finaliser sur GitHub (5 min)
Sur la page du repo GitHub :

1. **About** (en haut à droite, roue crantée) :
   - Description : "Simple and powerful YouTube player for terminal"
   - Topics : `youtube`, `terminal`, `cli`, `mpv`, `fzf`, `macos`, `bash`, `yt-dlp`
   - ✅ Sauvegarder

2. **Pin to profile** :
   - Aller sur votre profil : https://github.com/VOTRE_USERNAME
   - "Customize your pins"
   - Sélectionner `ytplay-youtube-terminal`

**✅ C'EST FAIT ! Votre projet est en ligne !**

---

## 📊 Résumé Visuel

```
[1] Sécurité ────────────> SSH + GPG + Git config
                          (./setup-github-security.sh)
                          ✅ 15 min

[2] LazyGit ────────────> brew install + alias
                          ✅ 5 min

[3] Publier ytplay ─────> git init + push + config
                          ✅ 10 min

══════════════════════════════════════════════════
Total : ~30 minutes pour setup professionnel !
```

---

## 🎯 Prochaines Étapes (Cette Semaine)

### Organisation Repos (Optionnel)
```bash
# Installer gh CLI si pas fait
brew install gh
gh auth login

# Lister vos repos
gh repo list --limit 100

# Pour chaque fork inutile :
gh repo archive USERNAME/REPO      # Archiver
# ou
gh repo delete USERNAME/REPO       # Supprimer (ATTENTION !)
```

### Profil GitHub (Optionnel)
1. **Bio** : https://github.com/settings/profile
   ```
   Cybersecurity Engineer 🔐 | Building CLI tools 🛠️
   ```

2. **README Profil** : Créer repo `VOTRE_USERNAME/VOTRE_USERNAME`
   - Ajouter README.md stylé
   - Voir exemple dans `GITHUB-ORGANIZATION-GUIDE.md`

---

## ⚠️ Sécurité - Points Critiques

### Avant CHAQUE Commit
```bash
# Vérifier qu'aucun secret n'est présent
git diff --cached | grep -i "api_key\|password\|secret"
```

### .env Files
```bash
# TOUJOURS gitignorer
echo ".env" >> .gitignore
echo ".env.*" >> .gitignore

# Créer template public
cp .env .env.example
# Éditer .env.example et remplacer valeurs par des placeholders
```

### Si Erreur (secret commité)
```bash
# Supprimer du dernier commit
git rm --cached fichier-avec-secret
git commit --amend

# Si déjà pushé - DANGER, demandez de l'aide !
```

---

## 💡 LazyGit - Guide Express

```
Ouvrir :         lg (dans n'importe quel repo)
Naviguer :       ↑ ↓ ← →
Stage :          Space
Commit :         c
Push :           P (majuscule)
Aide :           ?
Quitter :        q
```

**Workflow type** :
1. `lg` dans repo
2. Naviguer fichiers (↑↓)
3. Space pour stage
4. `c` pour commit → écrire message → Enter
5. `P` (majuscule) pour push
6. `q` pour quitter

**C'est VRAIMENT simple et rapide !**

---

## 📚 Documentation Complète

- **Guide Sécurité Complet** : `~/Work/Personal/3-Resources/dotfiles/GITHUB-ORGANIZATION-GUIDE.md`
- **Configuration ytplay** : `FINAL-SUMMARY.md`
- **Warp Rules** : `~/Work/Personal/3-Resources/dotfiles/WARP-AGENT-RULES.md`

---

## ✅ Checklist Finale

Avant de considérer le setup terminé :

- [ ] ✅ SSH configurée (test : `ssh -T git@github.com`)
- [ ] ✅ GPG configurée (commits signés)
- [ ] ✅ .gitignore global en place
- [ ] ✅ LazyGit installé
- [ ] ✅ ytplay publié sur GitHub
- [ ] ✅ Repo configuré (description, topics)
- [ ] ✅ Repo pinned sur profil

---

## 🆘 Besoin d'Aide ?

### Problème SSH
```bash
# Regénérer clé
ssh-keygen -t ed25519 -C "VOTRE_EMAIL@users.noreply.github.com"
cat ~/.ssh/id_ed25519.pub | pbcopy
# Ajouter sur https://github.com/settings/keys
```

### Problème GPG
```bash
# Lister clés
gpg --list-secret-keys --keyid-format=long

# Exporter clé publique
gpg --armor --export KEY_ID | pbcopy
# Ajouter sur https://github.com/settings/gpg/new
```

### Problème Git
```bash
# Réinitialiser config
git config --global user.name "VOTRE_USERNAME"
git config --global user.email "VOTRE_EMAIL@users.noreply.github.com"
git config --global commit.gpgsign true
```

---

**🎉 Vous êtes prêt !** Lancez le script et suivez les étapes. Tout est automatisé et sécurisé.

**Temps total : 30 minutes pour un GitHub professionnel ! 🚀**
