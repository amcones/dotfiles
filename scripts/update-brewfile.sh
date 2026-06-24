#!/usr/bin/env zsh
set -euo pipefail

DOTFILES_DIR="${0:A:h:h}"
BREWFILE="$DOTFILES_DIR/Brewfile"

if ! command -v brew >/dev/null 2>&1; then
  print -u2 "brew not found"
  exit 1
fi

{
  local -a taps formulas casks
  taps=("${(@f)$(brew tap | sort)}")
  taps=("${(@)taps:#}")
  formulas=("${(@f)$(brew leaves | sort)}")
  formulas=("${(@)formulas:#}")
  casks=("${(@f)$(brew list --cask | sort)}")
  casks=("${(@)casks:#}")

  if (( ${#taps} )); then
    for tap in "${taps[@]}"; do
      print "tap \"${tap}\""
    done
    print ""
  fi

  for formula in "${formulas[@]}"; do
    print "brew \"${formula}\""
  done

  if (( ${#casks} )); then
    print ""
    for cask in "${casks[@]}"; do
      print "cask \"${cask}\""
    done
  fi
} > "$BREWFILE"

print "updated: $BREWFILE"
