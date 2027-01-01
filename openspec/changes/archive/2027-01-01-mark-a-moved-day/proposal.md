## Why

A due day that was shifted leaves nothing behind in the month calendar: the day it left looks like any day that was
not due, and where it went is said only once that day is tapped. The owner wants to see the shift without the tap
(B-107; `grill.md` § *Settled*).

## What Changes

- A month calendar shows a sign on each day a due day was shifted away from: an arrow that points later or earlier,
  the way the due day went.
- The week screen shows the same sign, in place of the faint dot it draws on such a day today.
- A day still to come shows it too, faded, and in the calendar it still takes no tap.
- Where a due day was shifted and then kept later still, both days it left show the sign.
- The day a due day landed on gets nothing new. The read-outs, the words, what is read aloud, the counts and the
  graphs stay as they are.
- A shift planned beyond the present month stays out of sight in the calendar until that month comes, and one beyond
  the present week in the week screen until that week does, because neither screen goes further.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `look-back`: one ADDED, one MODIFIED.
- `week`: one MODIFIED.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — a day of a month calendar and a mark of the week say which way a due day went.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — new tests; no carried one is edited.
- `src/DayByDay/DayByDay/` — `LookBackMonths.swift` and `WeekView.swift` draw the arrow.
- `CONTEXT.md` — *Shift*, *Outcome* and *Week screen* amended.
- `docs/adr/` — ADR-1045 amended.
