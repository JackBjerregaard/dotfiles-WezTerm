#!/usr/bin/env bash
# Set up this machine with the playbook, from a fresh Debian/Ubuntu install.
#
#   curl -fsSL https://raw.githubusercontent.com/JackBjerregaard/dotfiles-WezTerm/main/ansible/bootstrap.sh | bash
#   curl -fsSL .../bootstrap.sh | bash -s -- --desktop     # also WezTerm, fonts, .NET
#
# Any other arguments go to ansible-playbook (e.g. --tags neovim, --check).
set -euo pipefail

REPO="https://github.com/JackBjerregaard/dotfiles-WezTerm.git"
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/.dotfiles}"

extra=()
args=()
for a in "$@"; do
  case "$a" in
    --desktop) extra=(-e '{"desktop": true, "toolchain_dotnet": true}') ;;
    *) args+=("$a") ;;
  esac
done

if ! command -v ansible-playbook >/dev/null 2>&1 || ! command -v git >/dev/null 2>&1; then
  echo "Installing ansible and git (needs sudo)..."
  sudo apt-get update -q
  sudo apt-get install -y ansible-core git
fi

if [[ ! -d "$DOTFILES_DIR/.git" ]]; then
  git clone "$REPO" "$DOTFILES_DIR"
fi

cd "$DOTFILES_DIR/ansible"
exec ansible-playbook site.yml -i localhost, -c local --ask-become-pass "${extra[@]}" "${args[@]}"
