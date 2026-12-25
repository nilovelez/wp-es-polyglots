# Moderator setup: review and translate with the workflow plugin

For a PTE or GTE of es_ES who wants to review waiting strings and translate projects with an AI agent, without cloning this repository. The agent downloads the strings, reviews or translates them with the team's style guide and glossary, and hands back the file to import with its links. You import, approve and reject; the agent never does.

## Setup, once

1. Install [Claude Code](https://docs.claude.com/en/docs/claude-code) and Python 3.
2. Create a working folder (for example `polyglots-es`) and open Claude Code in it.
3. Install the two plugins:

   ```
   /plugin marketplace add nilovelez/wp-es-polyglots
   /plugin install wordpress-translator-es@wp-es-polyglots
   /plugin install wordpress-polyglots-es@wp-es-polyglots
   ```

4. Create a `CLAUDE.md` in the working folder with your wordpress.org username, so the agent can build your approval links:

   ```
   Mi usuario de wordpress.org es <username>.
   ```

   If you skip this, the agent asks for it the first time.

## Every batch

1. Give the agent the URLs, one or several, with one of these sentences:
   - «Revisa las cadenas en espera de <URL>» (a waiting batch to review).
   - «Traduce las cadenas sin traducir de <URL>» (a project to translate).
2. The agent answers with a report in three parts:
   - **Listos para importar:** for each file, the number of changes, the **Importar** link and the **Después** link.
   - **Sin cambios, aprobar directamente.**
   - **Rechazo del lote entero:** batches it proposes to reject, with the reason and the reject link.

   The files are in `rounds/output/` in the working folder.
3. For each file: open **Importar**, upload the file and import it. Then open **Después**, which lists your own waiting strings, and approve them. In a review, the translator's strings that the agent did not change can be approved as they are.
4. For a batch to reject: open the reject link and reject the waiting strings.
5. Answer the agent's doubts, if any, and it updates the file.
6. When everything is imported, tell the agent («todo importado») and it archives the files.

## Updating

The team improves the glossary and the rules often. Update from time to time:

```
/plugin marketplace update wp-es-polyglots
```

Then restart Claude Code.

### If an old version still shows

`/plugin` shows the installed version of each plugin. If it is still an old one after updating:

1. Run `/plugin marketplace list`. If `wp-es-polyglots` comes from a local folder (for example, an unzipped download of this repository), it never updates by itself. Remove it and install the plugins from GitHub, as in "Setup, once".
2. If it already comes from GitHub, the local copy may be stale. Run `/plugin marketplace remove wp-es-polyglots`, close Claude Code and delete these two folders, if they exist:

   ```
   ~/.claude/plugins/marketplaces/wp-es-polyglots
   ~/.claude/plugins/cache/wp-es-polyglots
   ```

   Then open Claude Code and install the plugins again.

Do not use an unzipped copy of this repository as the working folder: its `CLAUDE.md` and `resources/` stay at the version you downloaded, and the agent may follow the old guide.
