## Why

What a person cooks is kept in their head, in a note or in a browser's tabs, and before shopping they have
to think of it again. A page of the meals they know, with a link to the recipe where there is one, lets them
pick the next days' in a few taps and see those on top.

## What Changes

- The menu under Lists gains a last row in its first card, Meals, which opens a page of that name.
- A plus on that page adds a meal: a name, and a link if the person wants one.
- A blank name, a name another meal has and a link that is no web address are each refused in red, the sheet
  left open.
- A tap on a meal selects it: it goes to the end of a group on top, "Selected". The same tap takes it back.
- The selected meals have an order of their own; taken back, a meal stands where it stood.
- A link stands under its meal as it was typed. A tap on it opens the browser and selects nothing.
- Meals are kept in a file of their own, and one the app cannot read is never written over.
- No copy holds the meals yet, and a restore leaves them as they are.

## Capabilities

### New Capabilities

- `meal`: ADDED — what a meal is, its link, adding one, selecting and taking back, the two orders, and the
  place that cannot be read or written.

### Modified Capabilities

None.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — new files for the meal, its store and form, and the Meals screen;
  the rule for a web address moves out of the present idea into a file both use, and changes nothing there.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — new tests; no carried test is edited.
- `src/DayByDay/DayByDay/` — a new file for the page and its sheet, and the menu's row.
- `CONTEXT.md` — *Meal store* and *Meal place* are new; *Meal*, *Selected* and *Lists* are amended.
