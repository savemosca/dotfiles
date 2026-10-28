# ========== CLEAN TERMINAL ON STARTUP ==========
# Runs before the p10k instant prompt, which must not be preceded by console input/output
# Clear iTerm2 buffer and run fastfetch
clear
printf '\e]1337;ClearScrollback\a'
fastfetch
# ===============================================

# Enable Powerlevel10k instant prompt. Must stay close to the top of ~/.zshrc.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

typeset -U path  # no duplicates in PATH

# Docker CLI completions (before oh-my-zsh, which runs compinit)
fpath=(/Users/moscardini.s/.docker/completions $fpath)

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME=""

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git brew macos extract colored-man-pages fzf zoxide fzf-tab zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# ========== POWERLEVEL10K PROMPT ==========
source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
# ============================================

# ========== VAPORWAVE 🌴🌸 ==========
# Suggestion color (zsh-autosuggestions) - pastel purple
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=141"

# Syntax highlighting with vaporwave palette (cyan/magenta/purple)
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[default]='fg=15'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=201,bold'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=213'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=51'
ZSH_HIGHLIGHT_STYLES[command]='fg=51,bold'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=51,italic'
ZSH_HIGHLIGHT_STYLES[function]='fg=86'
ZSH_HIGHLIGHT_STYLES[alias]='fg=86'
ZSH_HIGHLIGHT_STYLES[path]='fg=213,underline'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=141'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=225'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=225'
ZSH_HIGHLIGHT_STYLES[comment]='fg=60,italic'
# =====================================

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.

# ========== USEFUL ALIASES ==========
alias reload='exec zsh'
alias rl='exec zsh'
alias ai='gemini'

# ls with colored icons (eza)
if command -v eza &>/dev/null; then
  alias ls='eza --icons --group-directories-first'
  alias ll='eza -la --icons --group-directories-first --git'
  alias la='eza -a --icons --group-directories-first'
  alias l='eza --icons --group-directories-first'
  alias lt='eza --tree --icons --level=2 --group-directories-first'
  alias lta='eza --tree --icons --level=2 --group-directories-first -a'
else
  alias ll='ls -la'
  alias la='ls -A'
  alias l='ls -CF'
fi

# bat with syntax highlighting (plain `cat` is left untouched)
if command -v bat &>/dev/null; then
  alias b='bat --paging=never --style=plain'
  alias bn='bat --paging=never'
fi
# ===================================

# atuin: searchable shell history (Ctrl-R)
command -v atuin &>/dev/null && eval "$(atuin init zsh --disable-up-arrow)"

# ========== ENVIRONMENT VARIABLES ==========
# Personal functions (mkcd, fkill, port, with-secret, ...)
[[ -f ~/.zsh_functions ]] && source ~/.zsh_functions

# Key is read from the Keychain only when needed, not exported globally
gemini() { with-secret GEMINI_API_KEY gemini "$@"; }

export EDITOR='nvim'
command -v nvim &>/dev/null || export EDITOR='vim'

export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'

HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE SHARE_HISTORY
# ==========================================
export HOMEBREW_AUTO_UPDATE_SECS="86400"
export PATH="/opt/homebrew/opt/python@3.13/libexec/bin:$PATH"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/moscardini.s/.lmstudio/bin"
# End of LM Studio CLI section

export PATH="$PATH:/Applications/010 Editor.app/Contents/CmdLine" #ADDED BY 010 EDITOR
export PATH="$HOME/.local/bin:$PATH"

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"
