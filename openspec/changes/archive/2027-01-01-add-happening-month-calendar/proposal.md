## Why

A happening's page says how often it came in each month and lists every time it came. Which days those were,
and whether they stand close together, is read only by going down the list. A commitment's page shows the same
thing at a glance, on a calendar, and the owner asked for that here too (B-108; `grill.md` § *Settled*).

## What Changes

- Each month on a happening's page is a line that opens to its calendar, the newest open when the page opens.
- A day it happened has a mark, and a day it happened more than once says how many times in the mark.
- A tap on such a day shows its occurrences there, earliest first, each with its time and its note.
- A day it did not happen on takes no tap. Only the days after today are faded.
- Read aloud, a day says how many times it happened, and a tapped one says its times and its notes.
- The month lines' counts, the count of all of them and the list under the months stay as they are.
- A happening with nothing noted still says its name and that nothing is noted, with no calendar.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `happening`: six ADDED, one MODIFIED.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — a happening's look-back and the screen that forms it, the look-back's
  words, and two shipped rules shared instead of written again: a month's rows, and a day's order.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — a new file of tests; three carried tests compare a month by what it
  says.
- `src/DayByDay/DayByDay/` — the happening's page, and the months' view, which draws both kinds of page. A
  commitment's page looks and behaves as it did.
- `CONTEXT.md` — *Look-back*, *Month calendar* and *Read-out* amended.
- `docs/adr/` — ADR-1045 amended.
