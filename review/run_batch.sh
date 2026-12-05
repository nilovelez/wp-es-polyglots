#!/bin/zsh
# A production batch: up to 8 rounds in parallel, each in its own sandbox, with the workflow
# plugin and the moderator's username, as review/run_round.sh runs them.
# Usage: review/run_batch.sh <list-file>
#   Each line of <list-file>: <NNN-slug> <message>, for example
#     741-akismet-stable Revisa las cadenas en espera de https://translate.wordpress.org/projects/wp-plugins/akismet/stable/es/default/?filters%5Btranslated%5D=yes&filters%5Bstatus%5D=waiting
#   Empty lines and lines starting with # are skipped.
# Reads wporg_user and scratch from user.md at the repository root. Sandboxes are
# <scratch>/haiku-temp, haiku-temp-2 … haiku-temp-8; each round's output goes to <scratch>/tools/<NNN-slug>.out.
set -e
REPO=${0:A:h:h}
setting() { sed -n "s/^$1: *//p" "$REPO/user.md" 2>/dev/null | head -1; }
USER_WP=$(setting wporg_user); SCRATCH=$(setting scratch)
[ -n "$USER_WP" ] && [ -n "$SCRATCH" ] || { echo "user.md needs wporg_user and scratch (see CLAUDE.md)." >&2; exit 1; }
mkdir -p "$SCRATCH/tools"
i=0
while IFS= read -r line; do
  [[ -z "$line" || "$line" == \#* ]] && continue
  i=$((i + 1))
  (( i > 8 )) && { echo "More than 8 rounds: split the list." >&2; break; }
  name=${line%% *}; msg=${line#* }
  sb=$SCRATCH/haiku-temp$([ $i -gt 1 ] && echo -$i)
  (( i > 1 )) && sleep 30
  (WPORG_USER=$USER_WP WORKFLOW=1 KEEP_SESSION=1 "$REPO/review/run_round.sh" "$sb" "$name" "$msg" \
    > "$SCRATCH/tools/$name.out" 2>&1; echo "=== $name done") &
done < "$1"
wait
