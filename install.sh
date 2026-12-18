
#!/usr/bin/env bash

set -euo pipefail

# Resolve the dotfiles repository location
DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

echo "Starting dotfiles setup..."

# Install APT packages listed in packages/apt.txt
install_apt_packages() {
    local manifest="$DOTFILES_DIR/packages/apt.txt"

    if [[ ! -f "$manifest" ]]; then
        echo "Error: APT package manifest not found: $manifest"
        exit 1
    fi

    mapfile -t packages < <(
        grep -Ev '^[[:space:]]*(#|$)' "$manifest"
    )

    if (( ${#packages[@]} == 0 )); then
        echo "No APT packages listed. Skipping."
        return
    fi

    echo "Updating APT package lists..."
    sudo apt-get update

    echo "Installing APT packages..."
    sudo apt-get install -y "${packages[@]}"
}

install_apt_packages

echo "APT package setup complete."
echo "Remember to review existing configs before manually running GNU Stow."
