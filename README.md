# 🐧 Dotfiles

My personal Linux configurations, managed with **Git** and **GNU Stow**.

Currently includes Bash, Tmux, and Vim configurations for my WSL2 Debian environment.

## 📂 Structure

```text
dotfiles/
├── bash/
│   └── .bashrc
├── packages/
│   └── apt.txt
├── tmux/
│   └── .tmux.conf
└── vim/
    └── .vimrc
```

## ⚙️ How it works

Dotfiles are configuration files (usually hidden files beginning with `.`) that customize applications and the shell.

This repository uses [GNU Stow](https://www.gnu.org/software/stow/) to manage symlinks, keeping configurations version-controlled while placing them in their expected locations. A simple video explaining the usage of stow can be [found here](https://www.youtube.com/watch?v=NoFiYOqnC4o).

<details>
<summary>Expand to see Oh-my-bash setup</summary>
    
### Prerequisites
- curl or wget
- git

### Setup
- Installation guide can be found [here](https://github.com/ohmybash/oh-my-bash).
- It backs up old `.bashrc` with a different name (`~/.bashrc.omb-TIMESTAMP`) and creates a new one, so just copy the necessary details, delete the new file, and rename/use your old one.
    
</details>

<details>
<summary>Expand Vim setup instructions</summary>

### Prerequisites

- Vim
- Node.js (required by coc.nvim)
- clangd (C/C++ language server)
- `ripgrep` & `bat` (for `fzf.vim` search and syntax-highlighted previews)
- Nerd Font (JetBrainsMono Nerd Font Mono NFM) 

### Setup

1. Install Vim and CLI search tools (`ripgrep`, `bat`) using APT.
2. Install `fnm` and Node.js LTS.
3. Install `vim-plug`.
4. Ensure `~/.vimrc` is symlinked via Stow, then open Vim and run `:PlugInstall`.
5. Run `:CocInstall coc-clangd` (or ensure `clangd` is installed and available in `PATH`).

### Dependencies

| Component | Purpose |
|---|---|
| fnm | Node.js version management |
| Node.js | Runtime required by coc.nvim |
| clangd | C/C++ language server |
| ripgrep / bat | Fast fuzzy finding and previews |
| vim-plug | Vim plugin manager |
| coc.nvim | Language-server integration |

</details>

<details>
<summary>Expand Tmux setup instructions</summary>

### Prerequisites

- `tmux`
- `git`
- Nerd Font (for status bar icons and separators)

### Setup

1. Install tmux via APT:
   ```bash
   sudo apt update && sudo apt install tmux -y
   ```
2. Install **TPM** (Tmux Plugin Manager):
   ```bash
   git clone https://github.com ~/.tmux/plugins/tpm
   ```
3. Symlink `.tmux.conf` from the `~/dotfiles` root directory (`stow tmux`).
4. Start a tmux session (`tmux`) and press `Prefix` + `I` (capital `i`) to fetch and install plugins.

### Notes & Troubleshooting

- **Theme / Plugin Refresh:** If themes or plugins fail to update properly, remove the `~/.tmux` directory (`rm -rf ~/.tmux`), reinstall TPM, and reload your config (`tmux source ~/.tmux.conf`).
- **Stow Directory:** Always run `stow tmux` from inside `~/dotfiles`, not from inside `~/dotfiles/tmux`.

</details>

<details>
<summary>Expand Bash setup instructions</summary>

### Prerequisites

- Bash
- curl
- tar
- xz-utils

### ble.sh Installation

[ble.sh](https://github.com/akinomyoga/ble.sh) provides interactive shell features such as syntax highlighting, autosuggestions and enhanced completion.

Install the prebuilt nightly release:

```bash
curl -L https://github.com/akinomyoga/ble.sh/releases/download/nightly/ble-nightly.tar.xz | tar xJf -

bash ble-nightly/ble.sh --install ~/.local/share
```

### Bash Configuration

The `.bashrc` configuration loads ble.sh and attaches it to the interactive shell.

```bash
source -- "\$HOME/.local/share/blesh/ble.sh" --attach=none

# Keep this at the very end of .bashrc
[[ ! \${BLE_VERSION-} ]] || ble-attach
```

### Notes

- ble.sh is installed under `~/.local/share/blesh`.
- Its loading and appearance settings are maintained in `.bashrc`.
- The nightly release may change over time.
- Refer to the [official ble.sh documentation](https://github.com/akinomyoga/ble.sh) for updates.

</details>

## 🚀 Installation

**Prerequisites:** Git and GNU Stow.

```bash
sudo apt update
sudo apt install git stow -y
```

Clone the repository and navigate into the root folder:

```bash
git clone https://github.com/JoydeepMallick/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

<details>
<summary>Optional: Install listed APT packages</summary>
    
The repository includes an `install.sh` script that installs the packages listed in `packages/apt.txt`.

```bash
./install.sh
```

</details>

Deploy configurations (**must be run from inside `~/dotfiles`**):

```bash
cd ~/dotfiles
stow bash
stow tmux
stow vim
```

> **Note:** Move, back up, or remove existing configuration files (such as `~/.bashrc`, `~/.tmux.conf`, or `~/.vimrc`) before deploying if they conflict with Stow's symlinks.

## 🔄 Updating

After modifying configurations:

```bash
cd ~/dotfiles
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

