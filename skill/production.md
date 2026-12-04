# Production rounds: how to work with the moderator

The moderator (PTE or GTE of es_ES) gives you translate.wordpress.org URLs, one or several at a time, with a sentence such as «Revisa las cadenas en espera de <URL>» or «Traduce las cadenas sin traducir de <URL>». A review URL that filters by `status=fuzzy` is a batch like any other: `prepare` downloads the fuzzy strings and its reject link points at them. Your job is to hand back, for each URL, the file to import and the links to import it and approve it. The moderator uploads, imports, approves and rejects; you never do. Answer in Spanish.

## Username

The links need the moderator's wordpress.org username. Use the `WPORG_USER` environment variable if it is set, or what the folder's `CLAUDE.md` says. Otherwise ask once, and suggest writing it in the `CLAUDE.md` of the working folder (for example, «Mi usuario de wordpress.org es …») so you do not have to ask again.

## Before running

- **Several URLs:** do them one after another, each one fully (its parts in subagents, as the skill says), and give one report at the end. Number the rounds in order (001, 002…) and give each one its own folder, `rounds/NNN-<project>/`, so that the files of different projects never mix.
- **Stable and dev of the same plugin:** they share translations; what is done in one appears in the other. If both are given, or the URL is one of them, count the strings of both and do only the one with more. Say so in the report.
- **A URL unlike the rest** (the locale page of a project, no status filter, the project root): count the waiting or untranslated strings of each sub-project with the export URL (`…/<sub-project>/es/default/export-translations/?filters%5Bstatus%5D=waiting&format=po`, the number of `msgid` lines minus one). If only one sub-project has strings, do it and say so. If there are several, ask which ones. For translations, do the plugin (stable) and leave the readme out unless the moderator asks for it.

## Checking the result

When the skill gives the file, check it before answering:

- **Translator's localized URLs:** if the review changed a URL the translator had localized (an `/es/` page, another domain), fetch both with `curl -sI`. If the translator's page is a real Spanish page, keep it. If it redirects to the original one, the change is right.
- **Doubts:** solve the ones you can verify yourself before asking. The plugin's source code is at `https://plugins.svn.wordpress.org/<slug>/trunk/`. The plugin's own labels are in its stable project (a readme must quote them as the plugin translates them). Ask only the doubts that are really the moderator's.
- **Changes you can apply without asking** (then say so in the summary): an explicit prohibition of the glossary, a mandatory term of the glossary, a localized URL you checked, the real Spanish name of a third-party interface you checked, an obvious error of sense. Accept the translator's wording when it is correct, even if you would say it differently.
- **Changes to undo:** changes that only reflect taste, and changes that break what the source does on purpose (strings deliberately in another language, codes or abbreviations the translator localized correctly, such as a draw mark «D» → «E»).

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
- One or two lines with the main changes, and what you undid or decided, if anything.

## Sin cambios, aprobar directamente

- **NNN Proyecto, subproyecto**: <the user's waiting strings URL>

---

## Rechazo del lote entero

**NNN Proyecto, subproyecto**: reason, with numbers.
- **Rechazo:** <reject URL>
```

Leave out the sections that are empty. Quote strings by their source text, never by entry numbers (they differ in Poedit and GlotPress). Put every final file in `rounds/output/`, named after its round (`NNN-<project>-corrected.po` for a review, `NNN-<project>-es_ES.po` for a translation), and say that it is there.

## After the import

When the moderator says everything is imported, move the files of `rounds/output/` to `rounds/output/archive/`. Remove the files of rejected batches.
