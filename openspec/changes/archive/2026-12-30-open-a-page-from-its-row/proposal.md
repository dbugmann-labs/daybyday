## Why

A commitment's page is reached only from Lists, three taps away from the row a person is looking at, and a
name or a rhythm is changed only by a swipe there. On the day, a long press on a row offers what can be done
with its day and nothing about the commitment itself, and on a kept row or a weekly quota's it offers nothing
at all and changes the tick instead.

## What Changes

- A long press on any commitment's row on Day offers "Look back", in every state and on every day.
- It is the last entry, under a line; every entry of that menu gets a symbol.
- It opens the commitment's page on the Day tab, as of today; the back arrow leads to the day where it stood.
- The page gets a pencil at the top right that opens the known sheet, from Day and from Lists alike.
- A change saved there shows at once on the page, on the day, and under Lists.
- Day tapped again leads from the page back to the day. On a later day the app stands on Day, on today.
- A commitment deleted under Lists, or missing from a restored copy, takes its open page with it.
- A long press on a kept row or a weekly quota's no longer ticks or unticks it.
- A second change made on an open page keeps the name the first one gave.
- One-offs, birthdays and happenings keep the menus they have.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `day-screen`: three ADDED.
- `commitment`: two ADDED.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — the day screen and the commitments screen. No form of any file moves.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — new tests; no carried one is edited.
- `src/DayByDay/DayByDay/` — the row's menu, the Day tab's navigation, the page's pencil, and the change sheet
  opened from two places.
- `CONTEXT.md` — *Look-back*, *Row* and *Shown* are amended.
