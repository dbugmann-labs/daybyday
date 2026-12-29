## Why

The day screen shows one day and a look-back shows one commitment. Nothing shows how a whole week went: which
days were kept, across everything a person keeps. The owner wants to see that on one screen, without opening
a page for each commitment. The month calendar already says how each day of one commitment went, so the week
has to say the same of every day, or a person could trust neither.

## What Changes

- A third tab, Week, stands between Day and Lists.
- It shows one week, Monday to Sunday, with a row for each commitment that a day of the week counts for.
- Each day of a row is kept, missed, declined, not due, or empty, exactly as the month calendar says it.
- Rows stand in the day screen's groups and order.
- A commitment on a weekly quota says its figure of that week, as in "4/5".
- A person pages by swiping or by arrows, from the present week back to the week the earliest commitment began.
- It keeps its week while a person is on another tab, and stands on the present week on a later day.
- What another tab changed shows as soon as Week is chosen.
- Where the record or the roster cannot be read, it says what the day screen says and shows no row.
- It writes nothing, and a tap on a day or a name does nothing yet.

## Capabilities

### New Capabilities

- `week`: ten ADDED.

### Modified Capabilities

None.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — a week screen; the look-back gives up its own copies of what the two
  now share, and the roster's grouping serves both screens. No behaviour of either moves, and no form of any
  file.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — new tests; no carried test is edited.
- `src/DayByDay/DayByDay/` — a view of the week, the third tab, and the lines about a place that cannot be read
  shared with the day screen.
- `docs/adr/` — 1045 is amended.
- `CONTEXT.md` — *Week screen*, *Day screen* and *Lists* are amended.
