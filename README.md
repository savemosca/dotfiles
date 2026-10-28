# dotfiles
Config zsh (Oh My Zsh + Powerlevel10k) e iTerm2.

Nuovo Mac:
```
gh auth login   # o git clone via https
git clone https://github.com/savemosca/dotfiles ~/dotfiles && ~/dotfiles/install.sh
```
Per aggiornare dopo modifiche a iTerm2: `defaults export com.googlecode.iterm2 iterm2/com.googlecode.iterm2.plist`
(i file zsh sono symlink: si modificano direttamente da `~`, poi commit).
