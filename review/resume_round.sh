#!/bin/zsh
# Sends the moderator's decisions to a finished round's translator session (same session,
# same skills), so the translator applies them itself.
# Usage: review/resume_round.sh <NNN-slug> "<message>"
# Puts the round's files back in a sandbox (the latest fix/ version if there is one), resumes
# the session saved by KEEP_SESSION=1 and copies the resulting .po files to rounds/<NNN-slug>/fix/.
# Each call logs to rounds/<NNN-slug>/resume-<n>.jsonl. Reads wporg_user and scratch from user.md.
set -e
REPO=${0:A:h:h}
setting() { sed -n "s/^$1: *//p" "$REPO/user.md" 2>/dev/null | head -1; }
USER_WP=$(setting wporg_user); SCRATCH=$(setting scratch)
[ -n "$USER_WP" ] && [ -n "$SCRATCH" ] || { echo "user.md needs wporg_user and scratch (see CLAUDE.md)." >&2; exit 1; }
R=$REPO/rounds/$1; MSG=$2
SID=$(grep -m1 -o '"session_id":"[^"]*"' "$R/run.jsonl" | cut -d'"' -f4)
[ -n "$SID" ] || { echo "No session id in $R/run.jsonl." >&2; exit 1; }
# The session is stored under the folder it ran in: find that sandbox in the round's first output.
SB=$(grep -m1 -o '"cwd":"[^"]*"' "$R/run.jsonl" | cut -d'"' -f4)
[ -n "$SB" ] || { echo "No working folder in $R/run.jsonl." >&2; exit 1; }
n=1; while [ -e "$R/resume-$n.jsonl" ]; do n=$((n + 1)); done
PLUGIN=$(mktemp -d)
trap 'rm -rf "$PLUGIN"' EXIT
unzip -q "$REPO/dist/wordpress-translator-es.zip" -d "$PLUGIN"
unzip -q "$REPO/dist/wordpress-polyglots-es.zip" -d "$PLUGIN"
rm -rf "$SB"; mkdir -p "$SB"
(cd "$R" && for f in *(N); do case "$f" in run.jsonl|resume-*.jsonl|rounds|fix) ;; *) cp -R "$f" "$SB/" ;; esac; done)
[ -d "$R/fix" ] && cp "$R"/fix/*.po "$SB/"
cd "$SB"
WPORG_USER=$USER_WP claude -p --resume "$SID" "$MSG" --model "${MODEL:-haiku}" \
  --plugin-dir "$PLUGIN/wordpress-translator-es" --plugin-dir "$PLUGIN/wordpress-polyglots-es" \
  --settings '{"autoMemoryEnabled": false}' \
  --allowedTools Read Write Edit Glob Grep Skill "Bash(python3 *)" "Bash(mkdir *)" "Bash(ls *)" \
    "Bash(msgfmt *)" "Bash(cp *)" "Bash(mv *)" "Bash(wc *)" "Bash(head *)" "Bash(curl *)" \
  --output-format stream-json --verbose > "$R/resume-$n.jsonl" 2>&1 < /dev/null
mkdir -p "$R/fix"; cp "$SB"/*.po "$R/fix/"
rm -rf ${SB:?}/*(N)
grep '"type":"result"' "$R/resume-$n.jsonl" | tail -1 | python3 -c 'import json,sys; print(json.loads(sys.stdin.read())["result"])'
