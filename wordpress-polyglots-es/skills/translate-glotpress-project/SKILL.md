---
name: translate-glotpress-project
description: Translate the untranslated strings of a translate.wordpress.org (GlotPress) project into Spanish (Spain, es_ES), end to end - download, translate with the translate skill of wordpress-translator-es, and hand back the .po to import. Use it when someone gives a translate.wordpress.org URL (plugin, theme, core, Meta) and asks to translate it into Spanish.
---

# Translate a GlotPress project (es_ES)

Needs the `wordpress-translator-es` plugin. You never upload or approve anything: the user does.

First read `production.md` in this skill's folder and follow it: it says how to handle several URLs, stable and dev, odd URLs, the checks after the skill, rejects and the report. Run each round in its own folder, as it says.

1. Run, with `<skill>` this skill's folder:

   ```
   python3 <skill>/scripts/glotpress.py prepare <url> --translate
   ```

   Any form of the project URL works (with filters, with or without `es/default`). If it prints `STOP`, do what it says.
2. With several URLs, follow "Several URLs" in `production.md`: one subagent per project, in parallel. With one URL, if it names one file, start one subagent with the task it prints: it uses the `translate` skill of `wordpress-translator-es` on the file.
3. If it names several parts, do exactly what it prints: one subagent per part, one after another (the parts of one project never in parallel), each using the `translate` skill on its part; then `merge`.

   Every subagent uses the model Haiku (`model: haiku`), whatever the model of this conversation. No file or part is ever done in this conversation, so that each one starts with a clean context. The user asking for this translation is already the request for these subagents: start them without asking for permission.
4. Answer as the `translate` skill says (the merged file and the doubts of all the parts), and add the links that `prepare` printed, in the report format of `production.md`.
