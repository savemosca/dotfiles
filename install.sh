#!/usr/bin/env zsh
# Ripristino su un Mac nuovo: ./install.sh
set -e
DOT="${0:A:h}"

# 1. Homebrew + pacchetti
if ! command -v brew &>/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
brew bundle --file="$DOT/Brewfile"

# 2. Oh My Zsh + fzf-tab
[[ -d ~/.oh-my-zsh ]] || RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
[[ -d ~/.oh-my-zsh/custom/plugins/fzf-tab ]] || git clone https://github.com/Aloxaf/fzf-tab ~/.oh-my-zsh/custom/plugins/fzf-tab

# 3. Symlink dei file (backup di quelli esistenti)
link() { [[ -e "$2" && ! -L "$2" ]] && mv "$2" "$2.bak.$(date +%s)"; ln -sfn "$1" "$2"; }
link "$DOT/zsh/.zshrc" ~/.zshrc
link "$DOT/zsh/.zprofile" ~/.zprofile
link "$DOT/zsh/.p10k.zsh" ~/.p10k.zsh
link "$DOT/zsh/.zsh_functions" ~/.zsh_functions
link "$DOT/zsh/.iterm2_shell_integration.zsh" ~/.iterm2_shell_integration.zsh
link "$DOT/zsh/omz-custom-functions.zsh" ~/.oh-my-zsh/custom/functions.zsh
mkdir -p ~/.config && link "$DOT/config/fastfetch" ~/.config/fastfetch

# 4. Preferenze iTerm2 (chiudere iTerm2 prima, poi riaprirlo)
defaults import com.googlecode.iterm2 "$DOT/iterm2/com.googlecode.iterm2.plist"

echo "Fatto. Apri un nuovo terminale. Ricorda di reinserire i segreti nel Keychain (es. GEMINI_API_KEY):"
echo "  security add-generic-password -a \"\$USER\" -s GEMINI_API_KEY -w"
