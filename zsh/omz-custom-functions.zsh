# ========== FUNZIONI UTILI (vaporwave edition 🌴) ==========

# Crea una cartella e ci entra subito
mkcd() {
  mkdir -p -- "$1" && cd -- "$1"
}

# Cerca un file per nome nella directory corrente (ricorsivo)
ff() {
  find . -iname "*$1*" 2>/dev/null
}

# Cerca un testo dentro i file della directory corrente
ftext() {
  grep -rn --color=always "$1" . 2>/dev/null
}

# Meteo da terminale
weather() {
  curl -s "wttr.in/${1:-}"
}

# IP pubblico
myip() {
  curl -s https://ifconfig.me && echo
}

# Trova e killa il processo su una porta, es: killport 3000
killport() {
  local pid
  pid=$(lsof -ti tcp:"$1")
  if [[ -n "$pid" ]]; then
    kill -9 "$pid" && echo "✅ Processo sulla porta $1 (pid $pid) terminato"
  else
    echo "⚠️  Nessun processo trovato sulla porta $1"
  fi
}

# Backup rapido di un file: backup file.txt -> file.txt.bak
backup() {
  cp -- "$1" "$1.bak.$(date +%Y%m%d-%H%M%S)"
}

# Estrae velocemente l'ultima entry della history con quel comando
hgrep() {
  history | grep --color=always -i "$1"
}

# Riepilogo rapido di sistema (usa fastfetch se presente)
sysinfo() {
  command -v fastfetch &>/dev/null && fastfetch || uname -a
}

# ==============================================================
