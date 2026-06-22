#!/usr/bin/env bash
#
# install.sh — symlink dotfiles from this repo into $HOME.
# Idempotent: re-running is safe. Existing real files are backed up to *.bak
# before they are replaced with a symlink. Existing correct symlinks are left
# untouched.
#
# Usage:
#   ./install.sh          link everything
#   ./install.sh --dry    show what would happen, change nothing

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DRY_RUN=false
[ "${1:-}" = "--dry" ] && DRY_RUN=true

# Map of "source-in-repo : destination-in-home"
LINKS=(
  "zsh/.zshrc:$HOME/.zshrc"
  "zsh/.zprofile:$HOME/.zprofile"
  "git/.gitconfig:$HOME/.gitconfig"
  "git/git-ignore-global:$HOME/.config/git/ignore"
)

link_one() {
  local src="$REPO_DIR/$1" dest="$2"

  if [ ! -e "$src" ]; then
    echo "skip   $dest (missing source $1)"
    return
  fi

  # Already the correct symlink? nothing to do.
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "ok     $dest"
    return
  fi

  if $DRY_RUN; then
    echo "would  $dest -> $src"
    return
  fi

  mkdir -p "$(dirname "$dest")"

  # Back up an existing real file or wrong symlink.
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mv "$dest" "$dest.bak"
    echo "backup $dest -> $dest.bak"
  fi

  ln -s "$src" "$dest"
  echo "link   $dest -> $src"
}

echo "Linking dotfiles from $REPO_DIR"
for entry in "${LINKS[@]}"; do
  link_one "${entry%%:*}" "${entry#*:}"
done

echo
echo "Done. Remember: secrets live in ~/.secrets (NOT in this repo)."
echo "Copy the template if you haven't: cp .secrets.example ~/.secrets && chmod 600 ~/.secrets"
