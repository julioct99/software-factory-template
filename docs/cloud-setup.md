# Cloud setup (claude.ai/code)

1. **Setup script** (environment settings): install the language runtimes your project needs, if the
   image doesn't ship them. Project dependencies are installed by `scripts/setup.sh`: see the table below.
2. **Environment variables**: TODO list names only. Never commit values.
3. **Network access**: start with the default level. TODO list extra hosts and why: the live site, its previews, the
   database, APIs. Allow them all at once. A leading `*.` covers every subdomain, other people's included.
4. **Secrets**: TODO list the network secrets needed, or "none".
5. **Check it works**: in a new session, run `./scripts/check.sh` on a clean `main`.

## What each kind of session uses

| | Reads `CLAUDE.md` and `.claude/skills/` | Uses `.claude/settings.json` (deny rules, SessionStart hook) |
|---|---|---|
| Claude Code on your computer | Yes | Yes, but the hook only installs in cloud sessions |
| Cloud session with only this repository | Yes | Yes |
| Cloud session with several repositories, also when one is added later | Yes | [No](https://code.claude.com/docs/en/settings.md#settings-in-cloud-sessions) |
| Thread in a Claude project | Yes | [No](https://code.claude.com/docs/en/claude-projects#what-threads-pick-up-from-your-repositories) |

Where the hook doesn't run, the agent runs `./scripts/setup.sh` itself. Where the deny rules aren't read, only
`CLAUDE.md` and GitHub's own protection of `main` hold an agent back.
