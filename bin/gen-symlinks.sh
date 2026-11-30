#!/bin/bash

set -euo pipefail

# Entry point for the symlink generation script.
#
# - Verifies the presence of expected dotfiles in the repository.
# - For each file, prompts the user to backup, destroy, or ignore an existing
#   target in the home directory (if present), then creates a symlink to the
#   repository copy.
# - At the end, offers to clean up any backups created.
main() {
  files=(
    .bash_aliases
    .bashrc
    .gitattributes
    .gitcompletion
    .gitconfig
    .gitignore
    .gitprompt
    alacritty
    tmux.conf
    .vim
    .vimrc
  )

  for f in "${files[@]}"; do
    check_exists "$f"
  done

  printf "\n"

  cleanup
}

# Get the target path for a given source file/directory.
get_target() {
  if [[ "$1" == "alacritty" ]]; then
    echo "$HOME/.config/alacritty"
  else
    echo "$HOME/$1"
  fi
}

# Check whether a target already exists in the user's home directory.
check_exists() {
  local target=$(get_target "$1")
  printf "\n"

  if [[ -f "$target" || -d "$target" || -L "$target" ]]; then
    echo "    \"$target\" already exists! Backup (b), Destroy (d), or Ignore (i)?"
    read -p "        Enter [b/d/i] : " opt
    printf "\n"
    handle_choice "$opt" "$target"
    create_symlink "$1"
  else
    create_symlink "$1"
  fi
}

# Handle the user's choice for an existing target in the user's home directory.
#
# Parameters:
#   $1 - single-letter choice: "i" (ignore), "b" (backup), "d" (destroy)
#   $2 - full path of the target file/directory
handle_choice() {
  local opt="$1"
  local target="$2"

  if [[ "i" == "$opt" ]]; then
    echo "    Ignoring. Proceed ..."
  elif [[ "b" == "$opt" ]]; then
    create_config_bak
    mv "$target" "$HOME/config.bak"
    echo "    backup created in \"$HOME/config.bak/$(basename "$target")\""
  elif [[ "d" == "$opt" ]]; then
    rm -rf "$target"
    echo "    \"$target\" was destroyed."
  else
    echo "    Doing nothing. Proceed ... \"$target\""
  fi
}

# Create a symlink in the user's home directory (or .config) pointing to the repository copy
# of the given file.
#
# Parameters:
#   $1 - relative path of the file in the repository to link from.
create_symlink() {
  local src_name="$1"
  local target=$(get_target "$src_name")

  mkdir -p "$(dirname "$target")"
  ln -s "$(pwd)/src/$src_name" "$target"
  echo "    \"$target\" symlink created!"
}

# Ensure the backup directory `~/config.bak` exists.
create_config_bak() {
  if [ ! -d ~/config.bak ]; then
    mkdir ~/config.bak
  fi
}

# Offer the option to remove the `~/config.bak` directory created by earlier
# backup actions.
#
# If the user answers "y", the backup directory is removed; otherwise the
# backups are left in place.
cleanup() {
  echo "    Want to remove your backups now?"
  read -p "        Enter [y/n]: " opt

  if [[ "y" == $opt ]]; then
    rm -rf ~/config.bak
  else
    printf "\n"
    echo "    All set! Enjoy your new config files! Your backups are in \"~/config.bak\" if you need them."
  fi
}

# Invoke the script.
main
