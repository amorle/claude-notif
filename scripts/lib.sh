# Fonctions partagées par les scripts claude-notif
CONF_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/claude-notif"
STATE_DIR="$CONF_DIR/projects"
TOPIC_FILE="$CONF_DIR/topic"
NTFY_SERVER="${NTFY_SERVER:-https://ntfy.sh}"

_hash() { (shasum 2>/dev/null || sha1sum) | cut -c1-12; }

# Clé d'un projet : racine git si possible, sinon le dossier lui-même
project_key() {
  local root
  root=$(git -C "$1" rev-parse --show-toplevel 2>/dev/null || printf %s "$1")
  printf %s "$root" | _hash
}

# Dossier du projet à partir du JSON reçu par un hook
hook_dir() {
  local d="${CLAUDE_PROJECT_DIR:-}"
  [ -z "$d" ] && d=$(printf %s "$1" | jq -r '.cwd // empty' 2>/dev/null)
  printf %s "${d:-$PWD}"
}

topic() { [ -s "$TOPIC_FILE" ] && cat "$TOPIC_FILE"; }
