## Why

A month calendar says which days were kept, missed or declined, and stops there. What a day held, the
weight, the sum, the note, the reason a day was declined or the day a due day was moved to, is read only by
paging the day screen back to it, one day at a time. This Story lets a day be tapped where it stands and
read there (`grill.md` § *Settled*).

## What Changes

- A day the look-back counts can be tapped in its month calendar, and says what it was or held in a bubble
  at the day, its date under it.
- A tick says "kept" or "missed", a number its value, a total its sum of its target, a note its words.
- A declined day says "declined" and its reason; any other day without a mark says "not due", and a today
  still to be kept "due today".
- A moved due day says where it went, and the day it landed on where it came from.
- A day the look-back does not count takes no tap.
- One day at a time on a page, marked by a filled pill; another tap moves the bubble or puts it away, and
  nothing is remembered.
- Read aloud, a tapped day says all its bubble says.
- The calendar's rows grow a little taller, so that a thumb meets the day it means.
- Two shipped rules open for this alone: a look-back said no decline's reason and nothing of a shift.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `look-back`: five ADDED, four MODIFIED.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — the look-back's months and words, a commitment's answer to where
  a due day moved, and the day view, which takes that answer in place of its own.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — a new file of read-out tests; no carried test changes.
- `src/DayByDay/DayByDay/` — the months' view and the look-back page. No other screen changes.
- `CONTEXT.md` — a new entry, *Read-out*; *Month calendar*, *Look-back*, *Shift*, *Declined* and *Week*
  amended.
