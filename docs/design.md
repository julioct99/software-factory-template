# Design guidelines

How every screen looks, behaves and reads. Follow this for any UI change. It's written rules and exact
values, not a library: build them with whatever the project uses. If something isn't covered, copy the closest
existing screen. Don't invent a new pattern.

`/init-project` replaces everything above "This project" with the shared guidelines from the maintainer's
blueprint, if there is one. Without a blueprint, all the rules go under "This project".

## This project

TODO: with exact values, not adjectives, and a good and a bad example where it helps:

- **Look**: colours by name, light and dark, fonts and sizes, spacing, corners.
- **Layout**: page header, menu, widths, what changes on a phone.
- **Patterns**: buttons, forms, lists, dialogs and confirmations, messages after an action.
- **States**: loading, empty, no match and error, for everything that loads data.
- **Usable by everyone**: text contrast of at least 4.5:1, everything reachable by keyboard, touch targets of at
  least 44 px, and no sideways scrolling at 360 px wide.
- **Words**: how buttons, labels and errors are written.

Delete this file if the project has no user interface.
