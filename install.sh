#!/usr/bin/env zsh
set -euo pipefail

DOTFILES_DIR="${0:A:h}"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

ensure_git_clone() {
  local repo_url="$1"
  local target_dir="$2"

  if [[ -d "$target_dir" ]]; then
    print "ok: $target_dir"
    return
  fi

  mkdir -p "${target_dir:h}"
  git clone --depth=1 "$repo_url" "$target_dir"
  print "clone: $target_dir"
}

run_brew_bundle() {
  if ! command -v brew >/dev/null 2>&1; then
    print "skip: brew not found"
    return
  fi

  if [[ -r "$DOTFILES_DIR/Brewfile" ]]; then
    (cd "$DOTFILES_DIR" && brew bundle --file "$DOTFILES_DIR/Brewfile")
    print "bundle: Homebrew packages installed"
  fi
}

link_file() {
  local source_path="$1"
  local target_path="$2"

  mkdir -p "${target_path:h}"

  if [[ -L "$target_path" && "$(readlink "$target_path")" == "$source_path" ]]; then
    print "ok: $target_path"
    return
  fi

  if [[ -e "$target_path" || -L "$target_path" ]]; then
    mkdir -p "$BACKUP_DIR${target_path:h}"
    mv "$target_path" "$BACKUP_DIR$target_path"
    print "backup: $target_path -> $BACKUP_DIR$target_path"
  fi

  ln -s "$source_path" "$target_path"
  print "link: $target_path -> $source_path"
}

link_file "$DOTFILES_DIR/zsh/.zshenv" "$HOME/.zshenv"
link_file "$DOTFILES_DIR/zsh/.zprofile" "$HOME/.zprofile"
link_file "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/zsh/.p10k.zsh" "$HOME/.p10k.zsh"
link_file "$DOTFILES_DIR/zsh/.config/zsh/dev.zsh" "$HOME/.config/zsh/dev.zsh"
link_file "$DOTFILES_DIR/zsh/.config/zsh/tools.zsh" "$HOME/.config/zsh/tools.zsh"
link_file "$DOTFILES_DIR/zsh/.config/zsh/aliases.zsh" "$HOME/.config/zsh/aliases.zsh"
link_file "$DOTFILES_DIR/zsh/.config/zsh/proxy.zsh" "$HOME/.config/zsh/proxy.zsh"
link_file "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
link_file "$DOTFILES_DIR/mise" "$HOME/.config/mise"

ensure_git_clone \
  "https://github.com/zsh-users/zsh-autosuggestions.git" \
  "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions"

ensure_git_clone \
  "https://github.com/zsh-users/zsh-syntax-highlighting.git" \
  "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting"

ensure_git_clone \
  "https://github.com/romkatv/powerlevel10k.git" \
  "$HOME/.oh-my-zsh/custom/themes/powerlevel10k"

run_brew_bundle

mise install

print ""
print "Done. Open a new terminal or run: exec zsh -l"
print "To use Powerlevel10k with Oh My Zsh:"
print "  p10k configure"
