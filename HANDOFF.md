# Handoff

How a working session runs day to day, and where the last one stopped. A new session reads this after `CLAUDE.md` and continues from "Current state". Update "Current state" and "Open items" before a session ends.

The moderator's personal settings (wordpress.org username, scratch folder) are in `user.md`; below, `<user>` and `<scratch>` stand for them.

## Ground rules

- Talk to the moderator in their language (Spanish). Repository text in English; locale material (`resources/`) in Spanish.
- Never add attribution lines (`Co-Authored-By`, "Generated with…") to commits or any other text.
- Git: work on `main` and commit locally. Push only when the moderator asks, and each push needs its own go-ahead.
- Check every commit for personal data first:
  ```
  if git grep -nE '/Volumes|/Users/|/home/|[A-Z]:\\' ; then echo STOP; else git add -A . ':!decisions.jsonl' && git commit -qm "..." && git log --oneline -1; fi
  ```
  Also look at the diff for names, usernames or machine names: they go in `user.md`, never in tracked files.
- Any change to the skills, tools, repository or memory is proposed first and needs an explicit yes.
- The moderator uploads, imports, approves and rejects in translate.wordpress.org. The session never does.
- In reports, name strings by their source text, never by entry number.

## Production rounds: direct review and translation

Production is not training. In a production round the session runs the batch with Haiku and hands over Haiku's files untouched: no fixes of its own, no substitutions, no audit. It reports Haiku's changes, doubts and reject proposals. Training rounds (`review/README.md`) happen only when the moderator asks for them.

1. **The moderator gives URLs.**
   - `status=waiting`: review.
   - `status=fuzzy`: review as one more batch (the workflow downloads the fuzzy strings).
   - `status=untranslated`: translation.
   - If they give stable and dev of the same plugin, review only the bigger one: approving or rejecting in one branch applies to the other. Plugin and readme are separate projects; both are reviewed.
   - A URL unlike the rest (a locale page, no filter): ask what to run.
2. **Write the list** in the session's scratchpad, one round per line, numbered on from the last round in "Current state":
   ```
   741-akismet-stable Revisa las cadenas en espera de https://translate.wordpress.org/projects/wp-plugins/akismet/stable/es/default/?filters%5Btranslated%5D=yes&filters%5Bstatus%5D=waiting
   742-akismet-stable-readme Revisa las cadenas en espera de …/stable-readme/es/default/?filters%5Btranslated%5D=yes&filters%5Bstatus%5D=waiting
   743-meta-credits-translate Traduce las cadenas sin traducir de https://translate.wordpress.org/projects/meta/credits/es/default/?filters%5Bstatus%5D=untranslated
   744-cortext-stable-fuzzy Revisa las cadenas difusas de …/stable/es/default/?filters%5Btranslated%5D=yes&filters%5Bstatus%5D=fuzzy
   ```
   At most 8 rounds per list.
3. **Run it in the background:** `review/run_batch.sh <list-file>`. Wait for the notification; do not poll.
4. **Read each round's report** from Haiku:
   ```
   grep '"type":"result"' rounds/$r/run.jsonl | tail -1 | python3 -c 'import json,sys; print(json.loads(sys.stdin.read())["result"])'
   ```
5. **Copy Haiku's file untouched** to `rounds/output/`:
   - Review: `rounds/$r/*-corrected.po` → `rounds/output/$r-corrected.po`. A round with 0 changes has no file.
   - Translation: the merged `rounds/$r/<project>-es_ES.po` → `rounds/output/$r-translated.po`.
   - String count: `grep -c '^msgid '` minus 1.
6. **Report** in the format below.
7. **Decisions on doubts** go back to the same Haiku session: `review/resume_round.sh <NNN-slug> "<decisions>"`, in the background. It prints Haiku's answer and leaves the files in `rounds/$r/fix/`; copy the new file to `rounds/output/` again. Never apply the decisions by hand.
8. **"Todo importado"**: move `rounds/output/*.po` to `rounds/output/archive/`. Files of rejected batches are deleted.

Fuzzy strings: approving the imported waiting strings also approves the matching pending fuzzy ones, so the flow is the same as for waiting strings. Do not tell the moderator they need a separate approval.

### Report format (in Spanish)

- **Listos para importar**: one block per file, titled «**NNN Proyecto, subproyecto** (N cambios de M)», with the Importar and Después links and the main changes.
- **Pendiente de tu respuesta**, when there are doubts.
- **Sin cambios, aprobar directamente.**
- After `---`, **Rechazar o importar ya corregido**: reject link, import link and Después link.

### Links

Base: `https://translate.wordpress.org/projects/<type>/<slug>/<sub>/es/default/` (`<type>`: `wp-plugins`, `wp-themes`, `meta`, `patterns`…), followed by:

- **Importar:** `import-translations/`
- **Después:** `?filters%5Bstatus%5D=waiting&filters%5Buser_login%5D=<user>&sort%5Bby%5D=priority&sort%5Bhow%5D=desc`
- **Rechazar:** `?filters%5Btranslated%5D=yes&filters%5Bstatus%5D=waiting` (`fuzzy` instead of `waiting` for a fuzzy batch)

Haiku sometimes gets the Después link wrong (without the user): always give the standard one.

### Repository tools

- `python3 skill/scripts/dev_tools.py glossary-update`: refresh the official glossary export.
- `python3 skill/package.py`: regenerate the skills and the `dist/` zips after any change in `resources/` or the scripts, and commit.
- `node polyglots/rules/tests/newtest.js polyglots/rules/es_ES.yaml`: rule tests (last result: ok 21, bad 0).
- Reading `.po` files: polib is not installed; use `parse()` and `key_of()` from `skill/scripts/po_tool.py`.

## Current state

Last updated: 2026-12-05.

- `main` matches `origin/main`. `rounds/output/` is empty: everything delivered was imported or rejected and archived.
- **Last round used: 740.** The next one is 741.
- `dist/` is current.

## Open items

Nothing urgent. Raise these only if the moderator does:

- **Guide proposals** (`resources/proposals.md`): nine are *pendiente*, not yet sent to the team; the newest is the localized URL rule.
- **`docs/status.md`**: the HTML version of the guide for the handbook; what counts as a doubt and where "reads like a translation" starts.
- **Decisions from rounds 738–740 that could reach the glossary** (nothing proposed yet):
  - In Playground, «Blueprint» and «Playground» are not translated, although the glossary says *blueprint* = «modelo»; «blueprint» goes in lowercase except at the start of a sentence or label.
  - *claim* (an offer) = «solicitar».
  - «WordPress Credits» is the name of a programme and is not translated.
