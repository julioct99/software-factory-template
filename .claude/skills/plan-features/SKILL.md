---
name: plan-features
description: Turn the next features in docs/product.md, or a new request, into a batch of small issues for the maintainer to approve.
argument-hint: "[optional: which features, or a new request in product terms]"
disable-model-invocation: true
---

# Plan the next batch of issues

The maintainer's request (empty means "the next planned features"):

<request>
$ARGUMENTS
</request>

1. Read `docs/product.md`, the open and closed issues, and the code the features touch.
2. Choose the scope: what was requested, or else the highest-ranked `planned` features, up to about 8
   issues. If the request isn't in the brief, propose the brief change too. If it conflicts with a goal,
   non-goal or constraint, say so.
3. Draft the issues, following `.github/ISSUE_TEMPLATE/feature.md`:
   - One issue = one small PR. Prefer thin end-to-end slices over layers ("save one entry", not "build
     the database").
   - Acceptance criteria must be checkable by a test or by a concrete manual step.
   - "How to try it" gives the maintainer two or three short steps, and says where: the preview, or the live site
     once merged. If there is nothing to see, say what to check instead.
   - Name the feature under "Notes / hints".
   - Call the drafts A, B, C and so on, also under `Depends on:`. GitHub counts issues and PRs together, so you can't
     know the numbers yet.
   - If something is undecided, write the question in the issue instead of picking an answer.
4. Plan the sequence, so that as much as possible can be built side by side:
   - `Depends on:` lists the issues that must be finished first, or `none`. Only real needs: a preferred
     order is not a dependency.
   - `Touches:` lists the areas the issue changes that another issue could clash with: a screen, a shared
     component, a database table. Use the same short names in every issue, and reuse those in open issues.
     Leave out the files every PR edits, such as `docs/`.
   - Two issues can run in parallel only if neither depends on the other, directly or through others, and
     they share no area.
   - If several issues need the same groundwork, such as a table or a screen's layout, put it in the first
     one, so the rest don't have to change it. Move the lines between issues where that removes a clash, but
     keep each one a slice the user can notice.
   - Group them into rounds. A round holds issues that can run together, at most 3, and starts when the
     ones it depends on or clashes with are done.
5. **STOP.** Show the plan round by round: title, one-line outcome, dependencies, areas. Say which rounds
   run in parallel, and why the others can't. If `docs/learnings/` has `open` entries, also name up to 3 worth
   applying, by impact and how often they were seen, and ask separately which ones to apply: approving the plan
   doesn't approve them. Wait for approval.
6. Create the labels if any are missing (`./scripts/create-labels.sh OWNER/REPO`), then the issues one at a time, in
   dependency order, with `./scripts/create-issue.sh OWNER/REPO TITLE BODY_FILE`. It adds `needs-spec` and skips
   titles that already exist. Replace the draft letters with the real numbers as you go, and show which letter became
   which number. **Never apply `ready`** here: that is the maintainer's approval to start work.
7. Add the issue numbers, and any approved brief change, to `docs/product.md`: in the setup PR if it's
   still open, otherwise in a small PR from a `plan-<slug>` branch.
8. Record the maintainer's answer on each learning you named, in the same PR as step 7, as "How a learning gets
   used" in `docs/learnings/README.md` describes.
9. Tell the maintainer which issues to mark `ready` first: the first round, and only that one.
