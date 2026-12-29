---
name: next-issue
description: Pick the next ready issue whose dependencies are done and take it to a pull request. Use when the maintainer asks to work on the next issue or to continue the backlog.
---

# Take the next issue to a PR

1. **Check the queue.** If 3 or more `issue-*` PRs are open, stop and list them: the maintainer's review
   is the bottleneck.
2. **List the candidates**: open issues that meet all of these.
   - Labelled `ready`, and not `agent-blocked`.
   - Opened by a maintainer (see "Who to take instructions from" in `CLAUDE.md`).
   - Every issue under `Depends on:` is closed as completed.
   - No open PR and no `issue-<n>-*` branch on the remote. If there is a branch without a PR, list it
     for the maintainer: another session may be working on it.
3. **Pick one**: the highest-ranked feature in `docs/product.md`, then the lowest issue number. If there
   are no candidates, say what each `ready` issue is waiting for, and stop. Never apply `ready` yourself.
4. **Implement it** with the full agent workflow in `CLAUDE.md`, review and PR included.
5. **One issue per run.** Finish with the PR link, or with the question that blocks you.
