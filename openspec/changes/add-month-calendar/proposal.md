## Why

A commitment's page says how many of a month's days were kept and never which. A tick's page is a list
of fractions, and a number's, a total's and a note's say nothing of a day left out. This Story gives
every commitment's page its months as calendars, each day with what it was, so that a Tuesday that keeps
slipping can be seen (`grill.md` § *Settled*).

## What Changes

- A look-back at a commitment of any kind says a month calendar for every month since the day it is kept
  from, newest first.
- Each day the look-back counts is kept, missed, declined or not due, by the same reading its fractions
  count by.
- A today still due has no outcome until it is kept, declined or over.
- A day nothing counts, one before the day kept from, after a stop, in a gap, under days away or still to
  come, is told apart from a day not due.
- Each calendar holds its month's line and the week lines whose first counted day falls in it, so a
  history of months and weeks runs month by month.
- Each day is said in words, for VoiceOver.
- The page draws a month as a line that opens where it is, the newest open on every visit: where the
  lines stood on a tick's and a quota's page, below the graph and its average, and above the notes.
- A page with no number, nothing added or no note yet keeps its words and has its months too.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `look-back`: six ADDED, three MODIFIED.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — `LookBack`, its words, a calendar date's place in its week,
  and a new file for what a day was.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — new look-back tests, and one helper the carried ones read
  their lines through.
- `src/DayByDay/DayByDay/LookBackView.swift` — the lines' section gives way to the months.
- `src/DayByDay/DayByDay/` — a new file for the months and the four marks.
- `CONTEXT.md` — two new entries, *Month calendar* and *Outcome*; *Look-back* and *Gap* amended.
- `docs/adr/` — ADR-1045 amended.
