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
   - Fill in `Depends on:` with issue numbers, or `none`. Name the feature under "Notes / hints".
   - If something is undecided, write the question in the issue instead of picking an answer.
4. **STOP.** Show the ordered list: title, one-line outcome, dependencies. Wait for approval.
5. Create the labels if any are missing (`./scripts/create-labels.sh OWNER/REPO`), then the issues in
   dependency order, all labelled `needs-spec`. Check existing titles first, so a second run creates no
   duplicates. **Never apply `ready`**: that is the maintainer's approval to start work.
6. Add the issue numbers, and any approved brief change, to `docs/product.md`: in the setup PR if it's
   still open, otherwise in a small PR from a `plan-<slug>` branch.
7. Tell the maintainer which issues to mark `ready` first.
