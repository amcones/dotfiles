# Oh My Zsh.
export ZSH="$HOME/.oh-my-zsh"
export ZSH_CUSTOM="${ZSH_CUSTOM:-$ZSH/custom}"

ZSH_THEME="robbyrussell"

plugins=(
  git
  zsh-autosuggestions
  # must be the last plugin in the list
  zsh-syntax-highlighting
)

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
fi

# Custom configs.
for config_file in \
  "$HOME/.config/zsh/dev.zsh" \
  "$HOME/.config/zsh/tools.zsh" \
  "$HOME/.config/zsh/aliases.zsh" \
  "$HOME/.config/zsh/proxy.zsh" ; do
  [[ -r "$config_file" ]] && source "$config_file"
done
unset config_file

# zoxide
eval "$(zoxide init zsh)"

# mise
eval "$(mise activate zsh)"

# pnpm
export PNPM_HOME="/Users/uli/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac

# user bin
export PATH="$HOME/.local/bin:$PATH"

# user func
fpath=(~/.zfunc $fpath); autoload -Uz compinit && compinit

export PATH=/Users/uli/.local/bin:$PATH
fpath=(~/.zfunc $fpath)
autoload -Uz compinit && compinit

# .NET SDK
export DOTNET_ROOT="$HOME/.dotnet"
export PATH="$DOTNET_ROOT:$DOTNET_ROOT/tools:$PATH"
