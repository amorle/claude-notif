#!/bin/bash
# Hook Notification / Stop : n'envoie que des textes fixes + le nom choisi par l'utilisateur
. "$(dirname "$0")/lib.sh"
input=$(cat)
t=$(topic) || exit 0
f="$STATE_DIR/$(project_key "$(hook_dir "$input")")"
[ -f "$f" ] || exit 0
nom=$(cat "$f")

case "$1" in
  stop)
    titre="Tâche terminée"; tags="white_check_mark"; prio=3 ;;
  notify)
    case "$(printf %s "$input" | jq -r '.notification_type // empty')" in
      permission_prompt)  titre="Permission demandée";   tags="warning";   prio=4 ;;
      elicitation_dialog) titre="Question posée";        tags="question";  prio=4 ;;
      idle_prompt)        titre="En attente de réponse"; tags="hourglass"; prio=3 ;;
      *) exit 0 ;;
    esac ;;
  *) exit 0 ;;
esac

# Publication en JSON (UTF-8 sûr pour les accents du titre)
jq -nc --arg topic "$t" --arg title "$titre" --arg msg "$nom" --arg tag "$tags" --argjson p "$prio" \
  '{topic:$topic, title:$title, message:$msg, tags:[$tag], priority:$p}' \
  | curl -s -m 5 -d @- "$NTFY_SERVER" > /dev/null
exit 0
