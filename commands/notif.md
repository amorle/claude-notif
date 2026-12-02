---
description: Notifications téléphone (ntfy) pour ce projet — on <nom> | off | status | test
argument-hint: on <nom> | off | status | test
---
Exécute avec l'outil Bash le script `notif` du plugin claude-notif, avec ces arguments : `$ARGUMENTS`

Chemin du script : `${CLAUDE_PLUGIN_ROOT}/scripts/notif`. Si cette variable n'apparaît pas remplacée ci-dessus, utilise le chemin indiqué par le plugin au démarrage de la session.

Rapporte la sortie en une ligne. N'exécute jamais `notif setup` : le topic doit être créé par l'utilisateur dans son terminal, hors de la conversation.
