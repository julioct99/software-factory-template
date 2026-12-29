# Cloud setup (claude.ai/code)

1. **Setup script** (environment settings): install the language runtimes your project needs, if the
   image doesn't ship them. Project dependencies are installed per session by `scripts/setup.sh`
   through the SessionStart hook in `.claude/settings.json`.
2. **Environment variables**: TODO list names only. Never commit values.
3. **Network access**: start with the default level. TODO list extra hosts and why.
4. **Secrets**: TODO list the network secrets needed, or "none".
5. **Check it works**: in a new session, run `./scripts/check.sh` on a clean `main`.
