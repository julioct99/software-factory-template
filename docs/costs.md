# Costs

What the agent sessions behind this project cost, to judge the factory and to spot issues that were too big.
Work outside the issues counts too, such as planning, questions and ideas that were dropped.
These are estimates, not a bill: what you pay depends on your plan.

**When to add rows.** A session costs more until it ends, so a PR can't record its own final cost. Each PR
adds the rows its predecessors couldn't: before opening one, find the merged PRs that aren't in the table
and add them.

- One row per session, with every PR it produced. If a session on the table merged another PR, add the PR
  to its row, and read the cost and the credits again.
- Leave out open PRs, PRs whose session is still working, and Dependabot's.
- An issue that took several sessions gets a row for each.
- If two PRs add the same row, keep one.
- **Work without a PR** gets a row too, with `none` under PRs. In a Claude project, each time you edit the
  table:
  - Add the finished threads that have no PR and no row yet, under their title. `list_threads` lists them
    with their session ids (write `session_` instead of `cse_`).
  - Read the project chat again and update its row and date. Its session never ends. It is the
    `parent_session_id` that `get_session` shows for a thread.
  - Outside a Claude project, add the sessions the maintainer tells you about.
- Keep the three totals as the last rows, and update them with the command below every time you edit the
  table.

**Where the figure comes from**

- **claude.ai/code**: the session link at the end of the PR description has the session id. Call the
  `get_session` tool with it and use `usage.cost_usd`. It covers the whole session, follow-up changes
  included, but not other sessions, such as the chat that started it.
- **Claude Code on your computer**: only the maintainer can see it, by running `/usage` before closing the
  session.
- **The PR has a session link, but you don't have that tool**: leave the row out for a later PR.
- **No way to get a figure**: write `unknown`. Never guess one.

**Built with credits?** Once a subscription's included usage runs out, work continues on usage credits, which
cost extra. Write one of these exactly, and amounts without `$`, or the totals come out wrong.

- `no`: all of it was covered by the subscription.
- `yes`: all of it used credits. Also write `yes` for work paid through an API key.
- `partly 1.20`: it switched partway, and about $1.20 of the cost used credits.
- `unknown`: you can't tell, for example for work done on the maintainer's computer. The totals count
  it as covered by the subscription, so the real total may be higher.

In claude.ai/code, call `list_events` for the session with kind `rate_limit_event`, back to its start.
Credits are in use from an event where `isUsingOverage` is true until one where it is false. With no such
event it is `no`. For a switch partway, take `total_cost_usd` from the `result` events around it.

| Work | PRs | Estimated cost (USD) | Built with credits? |
|---|---|---|---|
| **Total cost** | | **0.00** | |
| **Covered by subscription** | | **0.00** | |
| **Real total** | | **0.00** | |

The real total is the part paid with credits, on top of the subscription's own price. This prints all three:

```bash
awk -F'|' '
  $2 ~ /\*\*/ || !($4+0) { next }
  { total += $4 }
  $5 ~ /yes/ { credits += $4 }
  $5 ~ /partly/ { sub(/.*partly/, "", $5); credits += $5 }
  END { printf "Total cost %.2f\nCovered by subscription %.2f\nReal total %.2f\n", total, total - credits, credits }
' docs/costs.md
```
