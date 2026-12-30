---
name: workstream
description: Build several issues in a row without waiting for merges, each on a branch stacked on the previous one, with independent ones side by side. Use when the maintainer asks for a workstream, such as "start a workstream for the next 3 tasks" or "/workstream 4 5 6", and when continuing one.
argument-hint: "[how many issues, or their numbers in order]"
---

# Run a workstream

A workstream is a stack of PRs. The first issue branches from `main`, and each later one from the issue below it, so
the next can start before the previous is merged. Each issue still gets its own branch, PR and review. The agent
workflow in `CLAUDE.md` applies, except where this file differs.

Issues that can run side by side form a **block**, and take one step together. A, B, C1, C2, D becomes
`A → B → (C1 + C2) → D`: C1 and C2 both build on B, and D builds on both of them.

**In a Claude project, every issue gets its own thread**, whatever the number of steps: never one thread for the whole
workstream, or for a step or block (the maintainer may say "level"). All of them are opened at the start, and each one
waits for the step below it if there is one. See "Who does what".

## 1. Agree on the issues

1. **Length**: whatever the maintainer says, each time. There is no default and no maximum. If they gave neither a
   number nor issues, ask.
2. **Check there's room**: with 3 issues in progress ("What can start now" in `.claude/skills/next-issue/SKILL.md`),
   a workstream can't start either. Say so and stop.
3. **Pick them.**
   - Issues they named: keep their order, unless one depends on a later one. Then say so and propose the right order.
   - A number: take the first issue from "What can start now". Then pick again as if it were finished, until you
     have enough. Prefer issues that depend on the ones already picked. If there are fewer than asked, say so and go
     on with those.
   - Each issue may depend only on finished issues and on ones earlier in the workstream. It must be opened by a
     maintainer, not `agent-blocked`, not in progress elsewhere, and share no area with work in progress outside
     the workstream.
4. **Group them into blocks**: neighbours in the order where none depends on another, directly or through others, and
   none share an area under `Touches:`. If you can't tell whether two clash, keep them apart.
5. **Read them all** and collect every question now, while the maintainer is there.
6. **Find the hard blockers**: what an issue needs from an earlier one before it can work, be tried or be merged,
   such as its code, or a database change that has to be live. An issue that is only stacked to keep the order has none.
7. **Show the plan**: the issues in order by number and title, blocks marked, with a line under each hard-blocked
   one: `⛔ Blocked by #4: needs its table to be live`. In a Claude project, also say that each issue gets its own
   thread, with its name, and which ones wait.
8. **Get the approval.** Issues the maintainer named in the request, or that are already `ready`, are approved: start.
   If you picked any that aren't, or have questions, ask once for all of them. Their yes to the list approves
   exactly those issues, in place of `ready`. Don't apply the label. It doesn't approve merging.
9. **Record it** as a comment on every issue, so other sessions leave them alone:
   `Workstream: #4 → #5 → (#6 + #7) → #8. Approved by the maintainer on YYYY-MM-DD.`
   Only a maintainer's comment counts: anyone can write one in a public repo. If the maintainer drops or shortens
   the workstream, comment `Workstream ended` on the issues that leave it.

## 2. Build them, step by step

A step is one issue or one block. For each issue in it:

1. **Branch** `issue-<n>-<slug>` from the latest version of the **branch below**:
   - First step: `origin/main`.
   - After a single issue: that issue's branch. Every issue in a block starts from the same one.
   - After a block: a branch that combines it, because a PR can have only one base. See "After a block".
   - If everything below is already merged: `origin/main`, with a normal PR.
2. **Put hard blockers first in your plan**, the task list or checklist the maintainer sees: `⛔ Blocked by #4: …` as
   its first line. Keep it there until the blocker is gone. Add any you find while building.
3. **Build it, run the checks and get the independent review**, as for any issue. Give the reviewer the branch
   below, so it only judges this issue.
4. **Open the PR** with the branch below as its base.
   - In the first step it's a normal PR into `main`. Later ones are drafts (over REST, `-F draft=true`). If the
     repository doesn't allow drafts, start the title with `[Merge after #<PR below>]`.
   - Start the description of the later ones with a line on where it stands, naming every PR of a block below. Use the
     first form for a hard blocker, and the second when there is none:
     - `> ⛔ **Blocked by #12 and #13**: uses the screen from #12 and needs the table from #13 to be live. Don't merge before that.`
     - `> Stacked on #12 to keep the order. It doesn't need it to work.`
   - Under "How it was tested", say what can't be tried until the blocker is gone.
5. **Get it stable**: CI is green on the latest commit, the review has nothing blocking, and no comment from the
   maintainer is waiting. Fix until it is. If no checks appear, look for a merge conflict with the base branch, and
   check that CI also runs on PRs into branches other than `main`.

**Start building the next step when every issue in this one is stable.** Don't wait for the merge.

**Waiting for CI**: `gh pr checks <n> --watch`. Where `gh`'s GraphQL commands are blocked, as in claude.ai/code, end the
turn if PR events wake you. An event for green checks may never come, so also set a reminder if you can, and read the
result yourself:
`gh api repos/OWNER/REPO/commits/<head sha>/check-runs --jq '.check_runs[] | [.name, .status, .conclusion] | @tsv'`.

**Stop instead of guessing.** If an issue needs an answer, or the same check fails after 3 fixes, follow `CLAUDE.md`
(comment, `agent-blocked`) and don't start the steps above it. The rest of its block goes on. The same goes for an
issue that can't even be built until one below is merged or live. Say which PRs are ready, where it stopped, and
what gets it going again.

### After a block

Before the next step, make the branch it builds on, `workstream-<n>-<n>` with the block's issue numbers:

1. Start from the first issue's branch and merge the others in. If two PRs changed `docs/`, keep both sides and work
   out any totals again.
2. Run the checks. If they fail only here, the issues clash after all: fix it in the PR it belongs to, and merge again.
3. Push it. It gets no PR and no work of its own: it only keeps the next PR's diff down to its own changes. Say so in
   that PR.

### Who does what

- **One session**, only outside a Claude project: do the steps in order, and watch every open PR. Build a block side by
  side if you can run subagents, one per issue, each in its own git worktree. You do their reviews and PRs. Otherwise
  build its issues one after another, each still from the branch below the block.
- **A Claude project**: one thread per issue, so a block runs in several at once. Only the coordinator can start
  threads, so it agrees on the issues, records them, and then opens a thread for every issue, later steps included.
  - Each thread gets: its one issue, the whole list, what it waits for (earlier issues, or a free slot
    in the limit below) or "start now", its hard blockers, and the maintainer's message that approved it, attached,
    with the list they were answering. Ask it to follow this file from "Build them".
  - Start each thread's name with its place in the workstream: the step's number, then a letter for each issue in that
    step, in the order of the list, also when there's only one. For `#4 → (#5 + #6) → #7` that is `1A · <title>`,
    `2A · <title>`, `2B · <title>` and `3A · <title>`. Keep the prefix when the thread is renamed. Don't renumber when
    an issue leaves the workstream.
  - A thread that has to wait reads its issue, shows its plan with what it's waiting for, and ends its turn. It creates
    no branch and writes no code until the coordinator says to start. Then it reads the issue and its comments again.
  - When a PR is stable, its thread messages the coordinator. Once the whole step is stable, the coordinator tells
    the threads of the next one to start, with the branch or branches below and their PRs. If a step gets stuck, it
    tells the waiting threads above why. If an issue leaves the workstream, it tells that issue's thread to stop.
  - After a block, the thread for the next issue makes and updates the combined branch. If the next step is a block
    too, the thread for its first issue does, before the others start.
  - Each thread watches its own PR until it's merged, and updates its own branch. PR events reach only the thread that
    watches that PR. So when your branch changes or your PR is merged, tell the coordinator, which tells the threads
    directly above.
- **At most 3 issues are being built at once**, counting those outside the workstream. Threads that are only waiting
  don't count. In a larger block, start the next one when one becomes stable.

## 3. Keep the stack in step

**A fix goes in the PR it belongs to**, even if you notice it higher up. Then bring it up one step at a time, from the
bottom: `git fetch origin <branch below>`, `git merge origin/<branch below>`, run the checks, push. A combined branch
is a step of its own: merge the block's branches into it first. The same when `main` moves: merge `origin/main` into
the PRs whose base is `main`, then carry it up. Never rebase or force-push.

**Ask the maintainer to merge with a squash or a merge commit**, not "Rebase and merge", which conflicts higher up. PRs
of one block can be merged in any order.

**When everything directly below a PR is merged**, move it onto `main`. After a block, that means the whole block:
until then, keep carrying each change up through the combined branch. Leave the merged branches in place until this is done.

1. Change the PR's base to `main`: `gh pr edit <n> --base main`, or
   `gh api -X PATCH repos/OWNER/REPO/pulls/<n> -f base=main`. Do it before you push, because CI doesn't run again
   when only the base changes.
2. Bring in each merged PR, then `main`. After a squash, Git doesn't know that `main` already has those commits, and
   merging `main` directly reports false conflicts. This works for squashes and merge commits:

   ```bash
   # Once for each merged PR directly below, in the order they were merged.
   # <head> is its head.sha, <merged> its merge_commit_sha.
   git fetch origin main pull/<PR>/head
   git merge <head>               # its final version
   git merge <merged>^            # main just before it: real conflicts show up here
   git merge -s ours <merged>     # the same content as the two above
   # Then, once:
   git merge origin/main
   ```

3. Check that `git diff origin/main...HEAD` shows only this issue's changes. Run the checks and push.
4. Update the first line of the description and your plan. If the blocker also has to go live, such as a database
   change, keep the ⛔ line and the draft until it's live and checked. Going live needs the maintainer's yes, one
   change at a time.
5. When nothing blocks it and CI is green, mark it ready for review and tell the maintainer it's next:
   `gh pr ready <n>`, or in claude.ai/code `gh api -X POST repos/OWNER/REPO/pulls/<n>/ccr/ready_for_review`.
6. Carry the change up through the PRs above, before the next merge. Skipping this makes later merges conflict.

After each merge, check that its issue was closed: GitHub ignores `Closes #<n>` while a PR's base isn't `main`. If it
wasn't, close it as completed.

**If a PR in the stack is closed without merging**, stop and ask what to do with the ones above: they contain its
changes.

## 4. Report

When the last PR is stable, or the workstream stops: the PRs in the order to merge them, one line on each, and
the hard blockers with what clears them. While a workstream runs, don't offer its later issues as what comes next.
