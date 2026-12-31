# WordPress translation workbench: es_ES

Workbench of the es_ES Polyglots team to translate and review WordPress strings into Spanish (Spain) with AI help, and to train the installable skill in `wordpress-translator-es/`. The person running it is a reviewer (PTE or GTE) of the locale. Answer in the language they write in; be short and exact (if they ask for a field or a command, give only that).

The repository works wherever it is cloned: never write local paths, machine names or personal names into tracked files.

## Session start

1. Read `user.md` at the repository root: the user's personal settings (`wporg_user`, their wordpress.org username; `scratch`, the folder for temporary files and sandboxes, outside the repository). It is ignored by git. If it does not exist, ask the user for their wordpress.org username and the folder they want for temporary files, and create it:
   ```
   # Local user settings

   wporg_user: <username>
   scratch: <absolute path>
   ```
2. Read [HANDOFF.md](HANDOFF.md): how a working session runs and where the last one stopped. Continue from there.

Also read: [README.md](README.md) (subprojects and layout), [docs/status.md](docs/status.md) (current milestone, open questions) and [docs/workflow.md](docs/workflow.md) (how we work).

## Languages

- English: file and folder names, code, comments, project docs (`README.md`, `docs/`, subproject READMEs), commit messages. This repo must be clonable by other locale teams.
- Spanish: everything specific to the locale (`resources/`, round notes, translations).

## Before translating or reviewing

Read `resources/translation-guidelines.md`, `resources/guide-exceptions.md`, `resources/agent-appendix.md`, `resources/glossary.csv` and `resources/glossary-overrides.csv` (glossary notes, such as "No usar…", are mandatory; the overrides win). Priority on conflict: the reviewer's instructions → glossary → translation guidelines. `resources/general-rules.md` holds the team rules for human translators (published in the handbook with the guidelines); the skills do not include it.

## Rules

- Review rounds follow [review/README.md](review/README.md).
- One occurrence of a mistake is a candidate; it becomes a rule when it repeats or when the guide or glossary state it. Rules must be generic, never specific to one plugin.
- The tools never upload or approve anything; the reviewer does.
- Keep `docs/status.md` up to date when a milestone or an open question changes.

## Local setup

- Needs `python3`.
- Working material stays inside the repository in folders ignored by git: `rounds/` (one folder per review round) and `dist/` (the skill's zip). Nothing in them is committed.
