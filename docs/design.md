# Design guidelines

How every screen looks, behaves and reads. Follow this for any UI change. It's written rules and exact
values, not a library: build them with whatever the project uses.

- **"This project"**, at the end, holds this project's choices and wins where it differs.
- **Everything above it** is the same in every project and comes from
  [software-factory-template](https://github.com/julioct99/software-factory-template/blob/main/docs/design.md).
  Change it only when the maintainer wants the change in all their projects. A project gets later changes when
  someone copies the shared part over again, so do that when the maintainer asks.
- If something isn't covered, copy the closest existing screen. Don't invent a new pattern.

## Principles

1. **Phone first.** Design at 360 px wide, then add room. The page never scrolls sideways.
2. **Quiet surfaces, one accent.** Colour marks what matters: the main action, the current place, a state.
3. **Nothing typed is ever lost.** A failed save keeps the input. Closing a changed form asks first.
4. **Always say what happened.** Every action ends in a visible result, and every failure offers a way on.
5. **Usable by everyone.** Text contrast of at least 4.5:1, everything reachable by keyboard and touch.

## Colour

Dark is [Dracula](https://draculatheme.com), light is its variant Alucard, with a few values changed or added
for contrast. Define these once and use only the names. Never write a colour value in a component.

```css
:root,
[data-theme='dark'] {
  color-scheme: dark;
  --page: #21222c;
  --bar: #191a21; /* top bar and sidebar */
  --card: #282a36; /* also dialogs and menus */
  --hover: #343746;
  --field: #191a21;
  --line: #44475a; /* decorative borders and dividers */
  --control-line: #7280b0; /* borders of fields, checkboxes and outlined buttons */
  --text: #f8f8f2;
  --muted: #9aa5ce;
  --on-accent: #191a21; /* text on --accent and on --danger */
  --purple: #bd93f9;
  --cyan: #8be9fd;
  --green: #50fa7b;
  --pink: #ff79c6;
  --teal: #5fe3c8;
  --blue: #82aaff;
  --orange: #ffb86c;
  --yellow: #f1fa8c;
  --red: #ff7a7a;
  --tint: 12%;
  --shadow: 0 8px 24px -4px rgb(0 0 0 / 0.55);
}

[data-theme='light'] {
  color-scheme: light;
  --page: #f5f0da;
  --bar: #efe9d1;
  --card: #fffbeb;
  --hover: #f3eed6;
  --field: #f3eed6;
  --line: #cfcfde;
  --control-line: #8a8468;
  --text: #1f1f1f;
  --muted: #6c664b;
  --on-accent: #fffbeb;
  --purple: #644ac9;
  --cyan: #036a96;
  --green: #14710a;
  --pink: #a3144d;
  --teal: #0b7563;
  --blue: #2a54c2;
  --orange: #a34d14;
  --yellow: #75610f;
  --red: #b83224;
  --tint: 8%;
  --shadow: 0 8px 24px -4px rgb(31 31 31 / 0.18);
}

:root {
  --accent: var(--purple);
  --link: var(--cyan);
  --focus: var(--pink);
  --success: var(--green);
  --warning: var(--orange);
  --danger: var(--red);
}
```

- **Both themes, always.** The first visit follows the system setting. A button in the top bar switches, and
  the choice is remembered. Set the theme before the first paint, so it doesn't flash.
- **Accent**: purple by default. In an app with several sections, give each one its own accent, used for its
  menu item, page and dialogs. Pick in the order listed above. Leave orange, yellow and red for last,
  because they also mean warning and error.
- **Accent goes on** the main button, the current menu item, card titles, selected items and progress. Body
  text and large areas stay neutral.
- **Tint**, for badges, icon tiles and the current menu item: the colour mixed into `--card`, never into
  transparent, so its text stays readable on any surface:
  `color-mix(in srgb, var(--accent) var(--tint), var(--card))`.
- **Never by colour alone**: add a word or an icon.

## Type

| Use | Font | Size / line | Weight | Extra |
|---|---|---|---|---|
| Page title (`h1`) | Fraunces | 30 / 36 px | 600 | letter-spacing -0.025em |
| Dialog or section title | Fraunces | 20 / 28 px | 600 | |
| Headline number | Fraunces | 24 / 32 px | 600 | |
| Body, buttons, lists | Inter | 14 / 20 px | 400, 500 for names and buttons | |
| Text in fields | Inter | 16 / 24 px | 400 | smaller makes iPhones zoom in |
| Label (small caps style) | IBM Plex Mono | 12 / 16 px | 500 | uppercase, letter-spacing 0.12em |
| Numbers in tables, IDs, details | IBM Plex Mono | 12 to 14 px | 400 | `tabular-nums`, right-aligned in columns |

Fallbacks: `ui-serif, serif`, `system-ui, sans-serif` and `ui-monospace, monospace`. Nothing is smaller than
12 px. Use the label style for short tags only, never for a sentence.

## Space, shape and motion

- **Spacing**: steps of 4 px. 8 between an icon and its text, 12 between list items, 16 between fields, 24
  between blocks, 48 between page sections.
- **Page padding**: 16 px on phones, 24 from 640, 80 from 768. Top: 24, then 64 from 768.
- **Widths**: sign-in 384 px, a single form 576 px, running text 65 characters. Lists and tables use the
  whole width.
- **Corners**: 4 px for badges, 6 px for buttons, fields and menu items, 8 px for cards and dialogs. Fully
  round only for avatars, switches and progress bars.
- **Depth**: cards have a 1 px `--line` border and no shadow. Only what floats (menus, dialogs, toasts) gets
  `--shadow`, also with the border.
- **Touch targets**: at least 44 × 44 px. An icon may look smaller if the area around it responds.
- **Motion**: 200 ms, on colour and small movements only. None with `prefers-reduced-motion`.
- **Icons**: one outlined set ([Lucide](https://lucide.dev)). 16 px in buttons and rows, 20 px alone. An icon
  without text needs an accessible name, and a tooltip on desktop.

## Layout

- **Top bar**: 64 px high, `--bar`, bottom border. App name in Fraunces 24 px on the left. Theme and
  account on the right.
- **Menu**: from 768 px, a fixed 240 px sidebar. Below that, a drawer opened from the top bar. Items use the
  label style. The current one gets accent text, a tint and a 2 px accent line on its left. An app with one
  section has no menu.
- **Page header**: a muted label, the title below it, and the page's main action on the right. On a phone the
  action goes below, full width.
- **Cards** group related content: `--card`, 1 px border, 16 px padding (20 from 640), an accent label as
  title. Don't put a card inside a card.
- **Grids** of cards: one column, two from 1024, three from 1280.
- **Long flows**: numbered steps at the top, and an action bar that stays at the bottom: Back on the left, the
  next step on the right. Going back loses nothing.

## Patterns

### Buttons

| Kind | Looks | Use |
|---|---|---|
| Main | `--accent` background, `--on-accent` text | The one thing the screen is for. One per view |
| Secondary | `--control-line` border, no background | Everything else worth a button |
| Quiet | No border, `--muted` text | Cancel, and icon buttons in rows |
| Destructive | `--danger` background, `--on-accent` text | Only the final step of deleting something |

All are 44 px high, with 16 px of padding at the sides. Hover: mix 15% of `--text` into main and
destructive, and give the rest `--hover`. Disabled: 50% opacity. While working: disabled, with a spinner before the same text. Focus: a
2 px `--focus` ring, 2 px away, on every control.

- ✅ "Save changes" as the main button and "Cancel" as a quiet one.
- ❌ Two accent buttons side by side, or a button that says "OK" or "Submit".

### Forms

- One column. Label above the field, always visible. Help or error below it, 12 px.
- Fields: 44 px high, `--field` background, `--control-line` border. With an error the border is `--danger`.
- Show an error after the person leaves the field or tries to submit, not while they type. It says how to fix it.
- Submit stays disabled until the form is valid. If it has a single field, keep submit enabled and show the
  error when it's pressed.
- Numbers: `inputmode="decimal"`, the unit inside the field, no up and down arrows.
- Fill in anything you can guess, and let the person change it.

- ✅ Label "Distance", unit "km" in the field, error "Enter more than 0 km."
- ❌ The label only as a placeholder, or an error that says "Invalid value".

### Lists and tables

- Use a list for things, and a table only to compare numbers across rows.
- A row has the name in 500 weight, one muted line of details joined with " · ", and its actions on the right.
  Separate rows with a `--line` divider. Long names are cut with "…", with the full name available.
- If the whole row can be pressed, it gets `--hover` and a chevron.
- Row actions are quiet icon buttons. Delete turns `--danger` on hover, and is not red before that.
- A table that doesn't fit scrolls inside its card. The page doesn't.
- From about 10 items add search, sorting, and the count ("12 of 48 projects").
- When several can be selected, show "3 selected" and a way to clear it.

- ✅ **Garden plan** / 12 tasks · edited yesterday / ✎ 🗑
- ❌ Five coloured text buttons on every row, or a phone that has to scroll sideways to reach "Delete".

### Dialogs and confirmations

- Use one for a short task or a decision. Anything longer gets its own page.
- Title at the top, actions at the bottom right: Cancel, then the action. 384 px wide to confirm, 512 for a
  form, and never closer than 16 px to the screen's edge.
- It stays open while saving and if saving fails, and closes on success. Escape and a press outside close it,
  except while saving. If something changed, ask "Discard unsaved changes?" first.
- Ask before anything that can't be undone. Say what is lost and how much. The keyboard starts on Cancel. If it
  can be undone cheaply, skip the question and offer Undo.

- ✅ "Delete Garden plan?" / "Its 12 tasks will be deleted too. You can't undo this." / Cancel, **Delete project**
- ❌ "Are you sure?" / No, Yes

### Loading, empty and error states

Every list or screen that loads data needs all of these.

- **Loading**: grey shapes where the content will be. For work on many items, "Moved 3 of 10" with a bar and
  Cancel. Never a blank page.
- **Empty**: one muted sentence and the button that fixes it.
- **No match**: different from empty. Say so, and offer "Clear filters".
- **Error**: what failed, in place, with "Try again". Keep what did load on screen.
- **Partly failed**: say what was done, what wasn't, and offer to retry only the rest.

- ✅ "No projects yet." and a button "Add your first project"
- ❌ An empty table with only its headers, or "Error 500"

### Messages and badges

- **Toast** whenever an action the person started finishes after a wait: saving, creating, deleting, importing,
  sending. Show one for success and one for failure, even if the screen also changes.
  - Bottom right, or along the bottom at full width on phones. It never covers the button just pressed.
  - Success names the thing and goes away after 5 seconds, or 8 if it offers Undo.
  - Failure says why, and stays until dismissed.
  - One toast per action. For many items, one with the total: "12 tasks moved".
- **No toast** for loading a page or a list, for what happens at once (opening, sorting, switching theme), or for
  errors in a field.
- **Also in place** when the person must act on it or read it again, such as a form that didn't save. A toast alone
  isn't enough there.
- **Badges**: label style, 4 px corners, tint background, one or two words. Green is good, orange needs a
  look, red is wrong, muted is off.
- Announce results to screen readers (`role="status"`), and errors with `role="alert"`.

- ✅ "Garden plan deleted" / "Couldn't save. You're offline. Your changes are still here."
- ❌ "Success!" / "Something went wrong"

## Words

- Sentence case everywhere, titles and buttons included. Labels are only styled as uppercase, not typed so.
- Buttons start with a verb and name the thing: "Add project", "Delete task".
- The same action has the same name in the button, the dialog and the message.
- Plain and short. No blame, no "please", no "successfully", no exclamation marks, no internal terms or codes.
- Real plurals: "1 task", "2 tasks", never "task(s)".

## Check a UI change

- [ ] 360 px and 1280 px wide, in dark and in light
- [ ] Loading, empty, no match and error states
- [ ] A toast when each action that waits finishes, for success and for failure
- [ ] By keyboard only: focus is always visible, and returns somewhere sensible when a dialog closes
- [ ] No colour, size or font that isn't in this file or an existing screen
- [ ] One main button per view, and it says what it does

## This project

TODO: name, accents, and anything this project does differently, with exact values. Delete this file if the
project has no user interface.
