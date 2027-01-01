## Why

The week screen shows which days went well and which did not, and a person who sees an empty ring on Thursday
wants to go to that Thursday: to read what was due, or to tick what was forgotten. Today they have to choose
Day and find the week and the day again there.

## What Changes

- A tap on a day's letter and number on the Week tab opens that day on the Day tab.
- So does a tap on any commitment's mark, which opens the day the mark stands under.
- All seven days open, today and a day to come among them.
- The day opens from the top of its list; nothing scrolls to the commitment tapped on, and nothing is marked.
- Week keeps the week it shows, and a tap on Week is the way back.
- The column under a resting finger is shaded; a swipe, a scroll or a touch that stops a coasting list opens nothing.
- A name, a heading and the empty part of the table do nothing, as before.
- With VoiceOver, each day's head is a button that says the day and opens it, and a mark opens its day too.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `week`: one ADDED.

## Impact

- `src/DayByDayKit/Tests/DayByDayKitTests/` — two new tests; no carried one is edited. The Kit's sources do not
  change, and no form of any file moves.
- `src/DayByDay/DayByDay/` — the week's view takes a tap, and the tabs open a day from it.
- `CONTEXT.md` — *Week screen* is amended.
- `docs/adr/` — 1045 is amended.
