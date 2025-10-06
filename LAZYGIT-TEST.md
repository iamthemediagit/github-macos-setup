# 🧪 LazyGit Test Guide

> Quick test to verify LazyGit configuration and workflow

## ✅ Configuration Done

- ✅ LazyGit config copied to `~/.config/lazygit/config.yml`
- ✅ Git user configured (VOTRE_USERNAME)
- ✅ GPG key detected (0BAD17818DB4B7FC)
- ✅ Git repo initialized

## 🚀 Test LazyGit Now

### Step 1: Open LazyGit
```bash
cd ~/Work/Personal/1-Projects/github-macos-setup
lg  # or lazygit
```

### Step 2: In LazyGit Interface

**You should see**:
- Files panel showing untracked files
- Clean TUI interface with green borders
- Status at the top

**Navigation** (Use these keys):
```
↑↓        Navigate files
Space     Stage/Unstage file
a         Stage all files
c         Commit
?         Help
q         Quit
```

### Step 3: Stage Files
1. Press `a` to stage all files
2. Or navigate with ↑↓ and press `Space` on each file

### Step 4: Commit
1. Press `c` to commit
2. Type commit message:
   ```
   feat: Initial commit - GitHub macOS Setup Toolkit
   
   - Automated SSH + GPG configuration
   - LazyGit setup and configuration
   - Security best practices
   - Complete documentation
   ```
3. Press `Enter` to confirm

### Step 5: Verify Commit
- Check commit in LazyGit (panel "Commits")
- Should show "Verified" badge if GPG working
- Press `q` to quit LazyGit

## ✅ Verification Commands

```bash
# Check commit log
git log --show-signature

# Verify GPG signature
git log --show-signature -1

# Check commit details
git log --oneline --decorate

# Check all files tracked
git ls-files
```

## 🎨 LazyGit Shortcuts Reference

### Essential
```
1-5       Switch panels (Status, Files, Branches, Commits, Stash)
↑↓        Navigate
Enter     Select/View
Space     Stage/Unstage
```

### Files
```
a         Stage all
d         Discard changes
i         Ignore file
```

### Commits
```
c         Commit
A         Amend last commit
r         Reword commit
d         Delete commit (interactive rebase)
```

### Branches
```
n         New branch
Space     Checkout branch
m         Merge into current
r         Rebase onto current
```

### Push/Pull
```
p         Pull
P         Push (uppercase!)
f         Fetch
```

### Other
```
?         Help
x         Open command menu
q         Quit
Esc       Cancel/Go back
```

## 🔐 GPG Signing Test

If commit is **verified** (✓):
- ✅ GPG key working
- ✅ Auto-signing enabled
- ✅ GitHub will show "Verified" badge

If **not verified**:
```bash
# Check GPG key
gpg --list-secret-keys

# Configure Git to use GPG
git config --global commit.gpgsign true
git config --global user.signingkey YOUR_KEY_ID
```

## 🎯 Expected Result

After test commit, you should have:
- ✅ All files staged
- ✅ First commit created
- ✅ GPG signature (if configured)
- ✅ Ready to push to GitHub

## 🚀 Next Steps After Test

1. **Push to GitHub**:
   ```bash
   # Create repo on GitHub first
   git remote add origin git@github.com:VOTRE_USERNAME/github-macos-setup.git
   git push -u origin main
   ```

2. **Or continue with LazyGit**:
   - Open `lg`
   - Press `P` (uppercase) to push
   - LazyGit will guide you

---

**🎉 LazyGit configured and ready to use!**
