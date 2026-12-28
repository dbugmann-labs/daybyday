## Why

A bill due on the 25th and not paid by the 26th is gone from the day screen for a month: the row stands
only on the 25th. A slipped due day of an every-N-days commitment already **waits** on today until it is
kept, declined or its next due day comes (`CONTEXT.md` § *Waiting day*). One of a commitment on a day of
the month now does the same, with the same row, words and clock.

## What Changes

- Today holds a row for the latest slipped due day of each day-of-the-month commitment too.
- It waits until the next due day comes, into the next month, the 31st in a shorter month included.
- A due day that days away hid never came: the one before it waits on past it, until one does come.
- Shifting the next due day does not end the wait; the day it left, or the day it was put on, does.
- Keeping it moves that one due day to today and no other: the next is still on the day the month names.
- Unticking puts it back whatever is kept or shifted after it; only a later rhythm or range leaves it.
- Its long-press menu offers every free day of its due day, also where a shift had moved that day.
- A weekday set and a weekly quota still never wait, and nothing changes for every N days.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `day-screen`: one RENAMED, five MODIFIED.
- `commitment`: one MODIFIED.
- `look-back`: one MODIFIED.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — the roster's reading of which day waits, and the days a day
  screen offers to shift to. No form of any file moves.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — new tests, and one carried test whose fixture changes.
- `src/DayByDay/` — nothing. The walk is driven and thrown away.
- `docs/adr/` — 1070 is amended.
- `CONTEXT.md` — *Waiting day* and *Shift* are amended.
