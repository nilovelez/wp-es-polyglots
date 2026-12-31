# Production rounds: how to work with the moderator

The moderator (PTE or GTE of es_ES) gives you translate.wordpress.org URLs, one or several at a time, with a sentence such as «Revisa las cadenas en espera de <URL>» or «Traduce las cadenas sin traducir de <URL>». A review URL that filters by `status=fuzzy` is a batch like any other: `prepare` downloads the fuzzy strings and its reject link points at them. Your job is to hand back, for each URL, the file to import and the links to import it and approve it. The moderator uploads, imports, approves and rejects; you never do. Answer in Spanish.

## Username

The links need the moderator's wordpress.org username. `prepare` prints them with it already filled in; use them as they are. Only if a link it prints shows `<USERNAME>`, take the username from the folder's `CLAUDE.md`, or ask once and suggest writing it there (for example, «Mi usuario de wordpress.org es …») so you do not have to ask again.

## Before running

- **Folders:** number the rounds in order (001, 002…) and give each one its own folder, `rounds/NNN-<project>/`, so that the files of different projects never mix. Run `prepare` and `merge` inside it.
- **Subagents:** they do all the reviewing and translating, always with the model Haiku (`model: haiku`), whatever the model of this conversation. This conversation only prepares, merges, checks and reports.
- **Several URLs:** different projects are done in parallel; the parts of one project never are.
  1. Run `prepare` for every URL, each in its own folder. The ones that print `STOP` go straight to the report.
  2. Start one subagent per project, all in the same message, at most 8 at a time; when one finishes, start the next project. Give each one the task that `prepare` printed for it.
  3. For a project with several parts, start only its first part. Start each next part when the previous one finishes, without waiting for the other projects, and run `merge` after the last one.
  4. When all the projects are done, check the results and give one report.
- **Stable and dev of the same plugin:** they share translations; what is done in one appears in the other. If both are given, or the URL is one of them, count the strings of both and do only the one with more. Say so in the report.
- **A URL unlike the rest** (the locale page of a project, no status filter, the project root): count the waiting or untranslated strings of each sub-project with the export URL (`…/<sub-project>/es/default/export-translations/?filters%5Bstatus%5D=waiting&format=po`, the number of `msgid` lines minus one). If only one sub-project has strings, do it and say so. If there are several, ask which ones. For translations, do the plugin (stable) and leave the readme out unless the moderator asks for it.

## Checking the result

The file goes to the moderator exactly as the subagents leave it. Do not read their changes one by one, and do not drop, reword, add or unify any, not even to improve them or to make projects consistent: the moderator does the review. Only two things are checked:

- **Translator's localized URLs:** if the review changed a URL the translator had localized (an `/es/` page, another domain), fetch both with `curl -sI`. If the translator's page is a real Spanish page, keep it. If it redirects to the original one, the change is right. Putting back a real Spanish page is the only edit you ever make to a file.
- **Doubts:** do not look anything up. Work with the strings, the guide and the glossary you have; never download the project's translations or the plugin's code. Ask only the doubts that are really the moderator's.

## Rejecting the whole batch

Propose rejecting the batch whole, instead of reviewing it, when:

- it uses usted throughout, or mixes usted and tú;
- it uses voseo, or Latin American Spanish throughout («ingresar», «agregar», «cupos», «checkout», «celular»…);
- the source is not all English, or the translation copies the source;
- more than half of the strings need changes, even if the changes are "only glossary";
- glossary errors are massive and there are other problems as well (careless machine translation).

The `prepare` step stops by itself on some of these. When you propose a reject, give the numbers and the reject link. If you already have the reviewed file, offer both: rejecting it, or importing it already corrected.

## The report

In Spanish, with this structure. One block per file, with the number of changed strings out of the total:

```
## Listos para importar

**NNN Proyecto, subproyecto** (N cambios de M)
- **Importar:** <import URL>
- **Después:** <the user's waiting strings URL>

## Sin cambios, aprobar directamente

- **NNN Proyecto, subproyecto**: <the user's waiting strings URL>

---

## Rechazo del lote entero

**NNN Proyecto, subproyecto**: reason, with numbers.
- **Rechazo:** <reject URL>
```

Leave out the sections that are empty. Add nothing that is not in this structure, except the doubts that are really the moderator's: no summary of the changes, no comments on their quality, no list of what you checked. The same goes for the messages while the subagents work: at most, which projects are finished, and any question you need answered. Quote strings by their source text, never by entry numbers (they differ in Poedit and GlotPress). Put every final file in `rounds/output/`, named after its round (`NNN-<project>-corrected.po` for a review, `NNN-<project>-es_ES.po` for a translation), and say that it is there.

## After the import

When the moderator says everything is imported, move the files of `rounds/output/` to `rounds/output/archive/`. Remove the files of rejected batches.
