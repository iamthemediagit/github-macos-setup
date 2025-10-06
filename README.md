# 🔐 GitHub macOS Setup

> Complete and secure GitHub configuration toolkit for macOS developers

[![Platform](https://img.shields.io/badge/platform-macOS-lightgrey)](https://www.apple.com/macos/)
[![Shell](https://img.shields.io/badge/shell-bash%20%7C%20zsh-green)](https://www.gnu.org/software/bash/)
[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

Professional GitHub setup with SSH + GPG signing, LazyGit configuration, and security best practices for macOS (Apple Silicon & Intel).

## ✨ Features

- 🔑 **Automated SSH Key Setup** - Ed25519 keys (modern & secure)
- ✍️ **GPG Commit Signing** - Verify your commits authenticity
- 🚀 **LazyGit Configuration** - Productivity-focused TUI for Git
- 🔒 **Security First** - Global .gitignore, secrets protection, pre-commit hooks
- 📚 **Complete Documentation** - Step-by-step guides and best practices
- ⚡ **Quick Setup** - 30 minutes to professional GitHub workflow

## 🎯 Quick Start

### One-Command Setup

```bash
# Clone this repository
git clone https://github.com/YOUR_USERNAME/github-macos-setup.git
cd github-macos-setup

# Run the automated setup
./scripts/setup-github-security.sh
```

**That's it!** The script will:
1. ✅ Create SSH Ed25519 key
2. ✅ Create GPG key for commit signing
3. ✅ Configure Git globally
4. ✅ Setup global .gitignore (secrets protection)
5. ✅ Guide you through GitHub configuration

## 📋 What's Included

### Scripts

- **`scripts/setup-github-security.sh`** - Main automated setup script
  - SSH key generation (Ed25519)
  - GPG key generation & configuration
  - Git global config (user, signing, colors)
  - Global .gitignore (API keys, secrets protection)

### Documentation

- **`docs/GITHUB-QUICKSTART.md`** - Fast-track setup guide (30 min)
- **`docs/GITHUB-ORGANIZATION-GUIDE.md`** - Complete reference
  - Repository organization strategies
  - LazyGit configuration & usage
  - Security best practices
  - Profile optimization
  - Maintenance routines

### Templates

- **`templates/.gitignore-global`** - Comprehensive ignore patterns
- **`templates/lazygit-config.yml`** - LazyGit configuration
- **`templates/.env.example`** - Environment variables template

### Examples

- **`examples/pre-commit-hook`** - Secret detection hook
- **`examples/commit-msg-hook`** - Commit message validation

## 🚀 Installation

### Prerequisites

- macOS (Apple Silicon or Intel)
- Homebrew installed
- Terminal (Warp, iTerm2, or default)
- Git installed

### Step-by-Step

#### 1. Clone Repository
```bash
git clone https://github.com/YOUR_USERNAME/github-macos-setup.git
cd github-macos-setup
```

#### 2. Run Setup Script
```bash
./scripts/setup-github-security.sh
```

Follow the interactive prompts:
- Generate SSH key (or use existing)
- Generate GPG key (enter strong passphrase)
- Add keys to GitHub (script will copy to clipboard)

#### 3. Install LazyGit (Optional but Recommended)
```bash
brew install lazygit

# Copy configuration
mkdir -p ~/.config/lazygit
cp templates/lazygit-config.yml ~/.config/lazygit/config.yml

# Add alias
echo 'alias lg="lazygit"' >> ~/.zshrc
source ~/.zshrc
```

#### 4. Verify Installation
```bash
# Test SSH
ssh -T git@github.com

# Check Git config
git config --global --list | grep -E "(user|signing|gpg)"

# Test LazyGit
lg  # Press 'q' to quit
```

## 📚 Documentation

### Quick References

- **[Quick Start Guide](docs/GITHUB-QUICKSTART.md)** - Get up and running in 30 minutes
- **[Complete Guide](docs/GITHUB-ORGANIZATION-GUIDE.md)** - In-depth documentation

### Topics Covered

- ✅ SSH & GPG configuration
- ✅ Git global settings
- ✅ Repository organization strategies
- ✅ LazyGit workflow
- ✅ Security best practices
- ✅ Secrets management
- ✅ Profile optimization
- ✅ Maintenance routines

## 🔐 Security Features

### Built-in Protection

1. **Global .gitignore** - Prevents accidental commits of:
   - `.env` files
   - API keys (`*API_KEY*`, `*api_key*`)
   - Credentials (`*.key`, `*.pem`)
   - Secrets directories
   - macOS system files

2. **GPG Commit Signing** - All commits automatically signed
   - Verify commit authenticity
   - Required for some organizations

3. **Pre-commit Hooks** (optional) - Scan for secrets before commit

4. **SSH Ed25519** - Modern, secure key algorithm

### Additional Tools (Recommended)

```bash
# Git secrets scanner
brew install git-secrets

# Secrets detection in history
brew install truffleHog
```

## ⚡ LazyGit

### Why LazyGit?

- ✅ **Fast** - TUI interface, keyboard-driven
- ✅ **Visual** - See changes, branches, commits clearly
- ✅ **Productive** - Stage, commit, push in seconds
- ✅ **Professional** - Used by senior developers

### Basic Usage

```bash
# Open LazyGit in any repo
lg

# Essential shortcuts:
# ↑↓       - Navigate
# Space    - Stage/Unstage
# c        - Commit
# P        - Push
# ?        - Help
# q        - Quit
```

## 🆚 Why This Toolkit?

| Feature | This Setup | Manual Config |
|---------|------------|---------------|
| Setup Time | 30 min | 2-3 hours |
| SSH + GPG | ✅ Automated | ❌ Manual steps |
| Security | ✅ Built-in | ⚠️ DIY |
| Documentation | ✅ Complete | ❌ Scattered |
| LazyGit | ✅ Pre-configured | ❌ Trial & error |
| Updates | ✅ Git pull | ❌ Manual tracking |

## 📁 Project Structure

```
github-macos-setup/
├── README.md                              # This file
├── LICENSE                                # MIT License
├── scripts/
│   └── setup-github-security.sh          # Main setup script
├── docs/
│   ├── GITHUB-QUICKSTART.md              # Quick start guide
│   └── GITHUB-ORGANIZATION-GUIDE.md      # Complete guide
├── templates/
│   ├── .gitignore-global                 # Global ignore template
│   ├── lazygit-config.yml                # LazyGit config
│   └── .env.example                      # Environment template
└── examples/
    ├── pre-commit-hook                   # Secret detection
    └── commit-msg-hook                   # Message validation
```

## 🔧 Configuration Files

### Git Global Config (Applied by Script)

```bash
user.name = "your-username"
user.email = "your-email@example.com"
user.signingkey = GPG_KEY_ID
commit.gpgsign = true
init.defaultBranch = main
core.excludesfile = ~/.gitignore_global
```

### LazyGit Config Highlights

- Auto GPG signing
- Custom keybindings
- Better diff viewer (delta)
- Clean theme

## 🤝 Contributing

Contributions welcome! Please feel free to:
- Open issues for bugs/features
- Submit pull requests
- Improve documentation
- Share your setup variations

## 📄 License

MIT License - see [LICENSE](LICENSE) file for details

## 🙏 Credits

Created for developers who value:
- **Security** - SSH + GPG by default
- **Productivity** - LazyGit workflow
- **Quality** - Signed commits, clean repos
- **Simplicity** - Automated setup

## ⭐ Related Projects

- [ytplay-youtube-terminal](https://github.com/YOUR_USERNAME/ytplay-youtube-terminal) - YouTube player for terminal
- Your other projects...

## 📞 Support

- 📖 **Documentation**: See `docs/` directory
- 🐛 **Issues**: GitHub Issues
- 💬 **Discussions**: GitHub Discussions

---

**Made with ❤️ for macOS developers**

*Setup your GitHub workflow in 30 minutes, secured and professional.*
