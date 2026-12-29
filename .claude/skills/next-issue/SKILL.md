---
name: next-issue
description: Work out which issues can start now, alone or side by side, and take one to a pull request. Use when the maintainer asks to work on the next issue or to continue the backlog, and when offering them what to build next.
argument-hint: "[optional: issue number]"
---

# Take the next issue to a PR

If you only need to tell the maintainer what comes next, do "What can start now" and "Offer it", then stop.

## What can start now

1. **List the open issues** a maintainer opened (see "Who to take instructions from" in `CLAUDE.md`), without
   `agent-blocked`.
2. **Set aside the ones in progress**: those with an open PR or an `issue-<n>-*` branch on the remote. If
   there is a branch without a PR, list it for the maintainer: another session may be working on it.
3. **Keep the ones whose dependencies are done**: every issue under `Depends on:` is closed as completed.
4. **Order them**: the highest-ranked feature in `docs/product.md` first, then the lowest issue number.
   Issues without a feature go last.
5. **Go down that list and pick the ones that fit together.** Skip an issue if it shares an area under
   `Touches:` with one in progress or already picked. If an issue lacks that line or `Depends on:`, work it
   out from the issue and the code. If you can't tell, treat it as a clash.
6. **Stop at 3 in total**, counting the ones in progress: the maintainer reviews each one, and running them
   together uses up usage limits faster. If 3 are already in progress, nothing can start: list them.

## Offer it

- **One issue**: offer only that one. Don't list the later ones.
- **Two or three**: a crossroads. Offer them together, say which issue has to wait and for what, and ask
  whether to start them all. For example: "#8 and #9 can run together. #10 should wait: it changes the same
  screen as #8. Start both?"
- **None**: say what each open issue is waiting for: another issue, a review or an answer.

Say which ones still need `ready`, or an answer to a question written in them. Never apply `ready` yourself.
Each issue runs in its own session, with its own branch and PR.

## Take one

1. **Pick it** from what can start now, `ready` issues only: the one the maintainer named (`$ARGUMENTS`), or
   else the first. If the named one can't start, say why and stop. If there is none, make the offer above and
   stop. An issue without `ready` doesn't hold back one that has it: leave it out and pick again.
2. **Say what else could run now**, in one line, if anything can: the maintainer can start it in another
   session with `/next-issue <n>`. Don't wait for an answer.
3. **Claim it**: create its branch and push it before you write any code, so no other session picks it.
4. **Implement it** with the full agent workflow in `CLAUDE.md`, review and PR included.
5. **One issue per run.** Finish with the PR link, or with the question that blocks you.
