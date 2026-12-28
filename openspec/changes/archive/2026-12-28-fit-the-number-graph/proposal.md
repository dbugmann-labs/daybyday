## Why

A typed number's graph runs its values axis between the ends of the range its commitment declares,
so four weeks of a weight between 73.6 and 74.9 on a range of 60 to 90 draw a flat line. This Story
fits the axis to the values on screen, and leaves a range a person picks from whole. The page also
loses its place: a change of span can leave it on an empty month, and a Month scrolled back says no
date (`grill.md` § *Settled*).

## What Changes

- A number's graph says its lowest and its highest for the days shown, whichever run of its days
  that is, and takes them from the values on those days, never from a range too wide to pick from.
- A short range, one a number entry is chosen from, keeps both its ends on whatever days are shown,
  and widens only while a value outside it is on them.
- Where no day shown holds a value, the two are those of every value the graph has.
- Neither is ever taken from the trend.
- A total's graph says the same two as before, whichever of its days are shown.
- The page refits the axis once a scroll has come to rest.
- A change of span always shows the newest days, fitted to them, wherever the graph was scrolled to.
- The dates under the graph on Month and 3 months follow it, so that one is said wherever it stands.
- The page draws nothing outside the plot where the trace runs to a value off screen.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `look-back`: one ADDED, three MODIFIED.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — `LookBack`, and the short-range rule in `DayView`, read
  by both.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — new look-back tests, and the carried ones that read a
  graph's lowest and highest.
- `src/DayByDay/DayByDay/LookBackView.swift` — the graph card.
- `CONTEXT.md` — *Graph* amended, and a new entry, *Days shown*.
