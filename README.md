# 🐧 Dotfiles

My personal Linux configurations, managed with **Git** and **GNU Stow**.

Currently includes Bash and Vim configurations for my WSL2 Debian environment.

## 📂 Structure

```text
dotfiles/
├── bash/
│   └── .bashrc
└── vim/
    └── .vimrc
```

## ⚙️ How it works

Dotfiles are configuration files (usually hidden files beginning with `.`) that customize applications and the shell.

This repository uses [GNU Stow](https://www.gnu.org/software/stow/) to manage symlinks, keeping configurations version-controlled while placing them in their expected locations. A simple video explaining the usage of stow can be [found here](https://www.youtube.com/watch?v=NoFiYOqnC4o).

## 🚀 Installation

**Prerequisites:** Git and GNU Stow.

```bash
sudo apt update
sudo apt install git stow -y
```

Clone the repository:

```bash
git clone https://github.com/JoydeepMallick/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

Deploy configurations:

```bash
stow bash
stow vim
```

> **Note:** Move or back up existing configuration files before deploying if they conflict with Stow's symlinks.

## 🔄 Updating

After modifying configurations:

```bash
git add .
git commit -m "Update dotfiles"
git push
```

To sync changes on another machine:

```bash
cd ~/dotfiles
git pull
```

---

<p align="center">
  <i>Simple configs. Portable setup. 🐧</i>
</p>
