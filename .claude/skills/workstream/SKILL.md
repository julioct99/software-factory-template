---
name: workstream
description: Build several issues in a row without waiting for merges, each on a branch stacked on the previous one. Use when the maintainer asks for a workstream, such as "start a workstream for the next 3 tasks" or "/workstream 4 5 6", and when continuing one.
argument-hint: "[how many issues, or their numbers in order]"
---

# Run a workstream

A workstream is a stack of PRs. The first issue branches from `main`, and each later one from the issue below it, so
the next can start before the previous is merged. Each issue still gets its own branch, PR and review. The agent
workflow in `CLAUDE.md` applies, except where this file differs.

## 1. Agree on the issues

1. **Length**: whatever the maintainer says, each time. There is no default and no maximum. If they gave neither a
   number nor issues, ask.
2. **Pick them.**
   - Issues they named: keep their order, unless one depends on a later one. Then say so and propose the right order.
   - A number: take the first issue from "What can start now" in `.claude/skills/next-issue/SKILL.md`. Then pick
     again as if it were finished, until you have enough. Prefer issues that depend on the ones already picked. If
     there are fewer than asked, say so and go on with those.
   - Each issue may depend only on finished issues and on ones earlier in the workstream. It must be opened by a
     maintainer, not `agent-blocked`, not in progress elsewhere, and share no area with work in progress outside
     the workstream.
3. **Read them all** and collect every question now, while the maintainer is there.
4. **Find the hard blockers**: what an issue needs from an earlier one before it can work, be tried or be merged,
   such as its code, or a database change that has to be live. An issue that is only stacked to keep the order has none.
5. **Show the plan**: the issues in order by number and title, with a line under each hard-blocked one:
   `⛔ Blocked by #4: needs its table to be live`.
6. **Get the approval.** Issues the maintainer named in the request, or that are already `ready`, are approved: start.
   If you picked any that aren't, or have questions, ask once for all of them. Their yes to the list approves
   exactly those issues, in place of `ready`. Don't apply the label. It doesn't approve merging.
7. **Record it** as a comment on every issue, so other sessions leave them alone:
   `Workstream: #4 → #5 → #6. Approved by the maintainer on YYYY-MM-DD.`
   Only a maintainer's comment counts: anyone can write one in a public repo. If the maintainer drops or shortens
   the workstream, comment `Workstream ended` on the issues that leave it.

## 2. Build them, one at a time

For each issue, in order:

1. **Branch** `issue-<n>-<slug>`. The first starts from `origin/main`, the others from the latest
   `origin/<branch below>`.
2. **Put hard blockers first in your plan**, the task list or checklist the maintainer sees: `⛔ Blocked by #4: …` as
   its first line. Keep it there until the blocker is gone. Add any you find while building.
3. **Build it, run the checks and get the independent review**, as for any issue. Give the reviewer the branch
   below, so it only judges this issue.
4. **Open the PR**.
   - The first is a normal PR into `main`.
   - The others are drafts with the branch below as their base. If the repository doesn't allow drafts, start the
     title with `[Merge after #<PR below>]`.
   - Start the description of the others with a line on where it stands. Use the first form for a hard blocker, and
     the second when there is none:
     - `> ⛔ **Blocked by #12**: needs its table to be live. Don't merge before that.`
     - `> Stacked on #12 to keep the order. It doesn't need it to work.`
   - Under "How it was tested", say what can't be tried until the blocker is gone.
5. **Get it stable**: CI is green on the latest commit, the review has nothing blocking, and no comment from the
   maintainer is waiting. Fix until it is. If no checks appear, look for a merge conflict with the base branch, and
   check that CI also runs on PRs into branches other than `main`.
6. **Start the next issue.** Don't wait for the merge.

**Stop instead of guessing.** If an issue needs an answer, or the same check fails after 3 fixes, follow `CLAUDE.md`
(comment, `agent-blocked`) and don't start the ones above it. The same goes for an issue that can't even be built
until the one below is merged or live. Say which PRs are ready, where it stopped, and what gets it going again.

### Who starts the next issue

- **One session**: do them all, one after another, and watch every open PR. While you wait for CI, end the turn if
  PR events wake you. Otherwise use `gh pr checks <n> --watch`.
- **A Claude project**: one thread per issue. Only the coordinator can start threads, so it agrees on the issues
  and starts the first. When a PR is stable, its thread messages the coordinator, which starts the next
  one. The message has: the issue to start, the branch to stack on, the PR below, the whole list, its hard blockers,
  and the maintainer's message that approved it, attached. Ask that the new thread follow this file from "Build them".
  - Each thread watches its own PR until it's merged, and updates its own branch.
  - PR events reach only the thread that watches that PR. So when your branch changes or your PR is merged, message
    the thread above. It does the same after updating.

## 3. Keep the stack in step

**A fix goes in the PR it belongs to**, even if you notice it higher up. Then bring it up one PR at a time, from the
bottom: `git merge origin/<branch below>`, run the checks, push. The same when `main` moves: merge `origin/main` into
the lowest open PR only, then carry it up. Never rebase or force-push.

**When the lowest PR is merged**, move the next one onto `main`. Leave the merged branch in place until this is done.

1. Make sure your branch has everything from the merged one (`<merged head>` is that PR's `head.sha`):
   `git fetch origin main pull/<merged PR>/head`, then `git merge <merged head>`.
2. Change the PR's base to `main`: `gh pr edit <n> --base main`, or
   `gh api -X PATCH repos/OWNER/REPO/pulls/<n> -f base=main`. Do it before you push, because CI doesn't run again
   when only the base changes.
3. Bring in `main`. After a merge commit, `git merge origin/main` is enough. After a squash or a rebase, Git doesn't
   know that `main` already has those commits and reports false conflicts, so do this instead:

   ```bash
   # <last>: the PR's merge_commit_sha. <before>: the last commit on main before it.
   # After a squash that is <last>^. After a rebase, go back past all of the PR's commits.
   git merge <before>          # real conflicts show up here
   git merge -s ours <last>    # same content as the branch below, which you already have
   git merge origin/main       # anything merged since
   ```

4. Check that `git diff origin/main...HEAD` shows only this issue's changes. Run the checks and push.
5. Update the first line of the description and your plan. If the blocker also has to go live, such as a database
   change, keep the ⛔ line and the draft until it's live and checked. Going live needs the maintainer's yes, one
   change at a time.
6. When nothing blocks it and CI is green, mark it ready for review (`gh pr ready <n>`, or your session's own way),
   and tell the maintainer it's next.
7. Carry the change up through the PRs above.

After each merge, check that its issue was closed: GitHub ignores `Closes #<n>` while a PR's base isn't `main`. If it
wasn't, close it as completed.

**If a PR in the stack is closed without merging**, stop and ask what to do with the ones above: they contain its
changes.

## 4. Report

When the last PR is stable, or the workstream stops: the PRs in the order to merge them, one line on each, and
the hard blockers with what clears them. While a workstream runs, don't offer its later issues as what comes next.
