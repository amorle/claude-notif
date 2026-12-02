#!/bin/bash
# Hook SessionStart : indique à Claude l'état des notifications et le chemin du script.
# N'écrit rien hors de ~/.config/claude-notif.
here="$(cd "$(dirname "$0")" && pwd)"
. "$here/lib.sh"
input=$(cat)
NOTIF="$here/notif"
source=$(printf %s "$input" | jq -r '.source // "startup"' 2>/dev/null)

echo "Plugin claude-notif : pour gérer les notifications téléphone, exécute \
\"$NOTIF\" on <nom> | off | status | test (jamais 'setup')."

if ! command -v jq > /dev/null; then
  echo "jq est absent : signale-le en une ligne (brew install jq)."; exit 0
fi
if ! topic > /dev/null; then
  [ "$source" = "startup" ] && echo "Aucun topic ntfy configuré : indique en une ligne \
à l'utilisateur de suivre l'étape 'Configuration' du README du plugin, dans son propre \
terminal (pas via toi, pour que le topic reste hors de la conversation)."
  exit 0
fi

[ "$source" = "startup" ] || exit 0
f="$STATE_DIR/$(project_key "$(hook_dir "$input")")"
if [ -f "$f" ]; then
  echo "Notifications ACTIVÉES pour ce projet (nom : $(cat "$f")). Signale-le en une \
ligne dans ta première réponse ; /notif off pour couper."
else
  echo "Notifications DÉSACTIVÉES pour ce projet. Avant de commencer la première tâche, \
demande à l'utilisateur (outil AskUserQuestion si disponible) s'il veut les activer et \
sous quel nom ; le nom doit être neutre, sans nom de client ni info confidentielle. \
S'il accepte, exécute : \"$NOTIF\" on <nom>. Ne redemande pas ensuite."
fi
