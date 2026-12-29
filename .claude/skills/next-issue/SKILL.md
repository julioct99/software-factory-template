---
name: next-issue
description: Work out which issues can start now, alone or side by side, and take one to a pull request. Use when the maintainer asks to work on the next issue or to continue the backlog, and when offering them what to build next.
argument-hint: "[optional: issue number]"
---

# Take the next issue to a PR

If you only need to tell the maintainer what comes next, do "What can start now" and "Offer it", then stop.

## What can start now

1. **Find the issues in progress**: open issues, `agent-blocked` ones included, with an open PR or an
   `issue-<n>-*` branch on the remote. If there is a branch without a PR, list it for the maintainer: another
   session may be working on it. If 3 are in progress, nothing new can start: list them and stop, unless
   the maintainer named one of them to continue.
   A workstream counts as the issues it is building now (a branch, but no PR with green checks yet), and as at least
   one. Its issues carry a maintainer's `Workstream:` comment, and stay taken until they are closed or a later one
   says `Workstream ended`, even without a branch.
2. **List the candidates**: the other open issues that meet all of these.
   - Opened by a maintainer (see "Who to take instructions from" in `CLAUDE.md`), and not `agent-blocked`.
   - Not part of a workstream that is still going.
   - Every issue under `Depends on:` is closed as completed.
   - No area under `Touches:` is shared with an issue in progress, or with any open issue of such a workstream.

   If either line is missing or not filled in, work it out from the issue and the code. If you can't tell
   whether two issues clash, assume they do.
3. **Order them**: `ready` ones first, then the highest-ranked feature in `docs/product.md`, then the lowest
   issue number. Issues without a feature go last.
4. **Go down that list and pick the ones that fit together**, skipping any that shares an area with one already
   picked. Stop at 3, counting the ones in progress: the maintainer reviews each one, and running them
   together uses up usage limits faster.

## Offer it

- **One issue**: offer only that one. Don't list the later ones.
- **Two or three**: a crossroads. Offer them together, say which issue has to wait and for what, and ask
  whether to start them all. For example: "#8 and #9 can run together. #10 should wait: it changes the same
  screen as #8. Start both?"
- **None**: say what each open issue is waiting for: another issue, a review or an answer.

Say which ones still need `ready`, or an answer to a question written in them. Apply `ready` only when the
maintainer asks (see `CLAUDE.md`).
Each issue runs in its own session, with its own branch and PR.

## Take one

1. **Choose it.** It must be `ready`.
   - The maintainer named one (`$ARGUMENTS`): take it if it's a candidate, picked or not. If it has a branch but
     no PR, continue on that branch, unless another session is working on it: if you can't tell, ask. Otherwise say
     why it can't start, and stop.
   - No name: take the first one picked. If none is `ready`, make the offer above and stop.
2. **Say what else could run alongside it**, in one line, if anything can: the maintainer can start it in
   another session with `/next-issue <n>`. Don't wait for an answer.
3. **Check that it's still true.** Compare it with the current docs and code, and with what was merged since it was
   written: names, places, links, and features it says are missing. If only the description is out of date, say what
   changed in a comment on the issue and go on. If what to build or the acceptance criteria would change, ask first.
4. **Claim it** once you've read the whole issue and have no questions. Check again that the remote has no
   `issue-<n>-*` branch, then create it and push it before you write any code, so other sessions leave it alone.
   If one has appeared, another session took it: go back to "What can start now".
5. **Implement it** with the full agent workflow in `CLAUDE.md`, review and PR included.
6. **One issue per run.** Finish with the PR link, or with the question that blocks you.
