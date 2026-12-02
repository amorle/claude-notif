# claude-notif

Notification sur le téléphone (app **ntfy**) quand Claude Code :
- termine une tâche ✅
- demande une permission ⚠️ ou pose une question ❓
- attend ta réponse ⏳

**Rien de confidentiel n'est envoyé** : uniquement un titre fixe et le nom que tu choisis pour le projet. Ni code, ni message de Claude, ni chemin, ni branche.

## Installation

Prérequis : `jq` (`brew install jq`).

```
/plugin marketplace add amorle/claude-notif
/plugin install claude-notif@amorle-plugins
```

Rien n'est installé hors du dossier du plugin, à part la config dans `~/.config/claude-notif/`.

## Configuration

**Dans ton terminal** (pas via Claude, pour que le topic reste hors de la conversation) :

```bash
mkdir -p ~/.config/claude-notif && chmod 700 ~/.config/claude-notif
(umask 077; openssl rand -hex 32 > ~/.config/claude-notif/topic)
cat ~/.config/claude-notif/topic
```

Abonne-toi à ce topic dans l'app ntfy (Android : Play Store ou F-Droid, serveur `ntfy.sh`), puis `/notif test` dans Claude Code.

## Utilisation

Au démarrage d'une session, Claude te propose d'activer les notifications et te demande un nom (désactivées par défaut, réglage mémorisé par projet / dépôt git).

À tout moment :

```
/notif on Projet A   # active avec ce nom
/notif off           # désactive
/notif status        # état
/notif test          # notification de test
```

La première fois, Claude Code demandera la permission d'exécuter le script : choisis « ne plus demander ».

## Confidentialité

- Topic : 256 bits aléatoires, stocké en `600` dans `~/.config/claude-notif/`, jamais dans le dépôt.
- Serveur par défaut `ntfy.sh` ; il voit l'heure, ton IP, le titre et le nom choisi. Pour un serveur à toi : `export NTFY_SERVER=https://...`.
- Choisis des noms de projet neutres (pas de nom de client).
