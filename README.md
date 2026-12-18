# Dotfiles

Personal shell configuration for macOS.

## What is included

- `~/.zshenv`: intentionally minimal, safe for scripts.
- `~/.zprofile`: login environment for Homebrew and Rust.
- `~/.zshrc`: Oh My Zsh and custom zsh modules.
- `~/.config/zsh/dev.zsh`: development-specific shell config.
- `~/.config/zsh/tools.zsh`: tool-specific shell config.
- `~/.config/zsh/aliases.zsh`: personal aliases.
- `Brewfile`: Homebrew formulae and casks.
- `~/.config/nvim`: Neovim config.
- `~/.config/mise`: mise based dev env management.
- `scripts/update-brewfile.sh`: regenerate `Brewfile` from installed top-level Homebrew packages.

## Env Management Philosophy

1. Python env management:
   1. System Python
   2. Homebrew runtime dependencies Python 
   3. mise global Python (main)

## First-time setup on a new Mac

1. Install Xcode command line tools:

   ```sh
   xcode-select --install
   ```

2. Install Homebrew:

   ```sh
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

3. Install Oh My Zsh:

   ```sh
   sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
   ```

4. Clone this repository:

   ```sh
   git clone <your-repo-url> "$HOME/.dotfiles"
   ```

5. Link the files:

   ```sh
   "$HOME/.dotfiles/install.sh"
   ```

6. Restore Homebrew packages:

   ```sh
   cd "$HOME/.dotfiles"
   brew bundle --file Brewfile
   ```

7. Neovim config is linked automatically to `~/.config/nvim` by `install.sh`.

8. mise config is linked automatically to `~/.config/mise` by `install.sh`.

## Updating Brewfile

After installing a new top-level Homebrew formula or cask, run:

```sh
brewfile-sync
```

That rewrites `Brewfile` from your currently installed top-level Homebrew packages.

## Saving changes

Edit files inside `~/.dotfiles`, then commit and push:

```sh
cd "$HOME/.dotfiles"
git status
git add .
git commit -m "Update dotfiles"
git push
```

