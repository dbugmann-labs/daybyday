## Why

The week shows how every commitment went and nothing of what came to a person in those days: a headache on
Tuesday and the two days missed after it stand on two different screens. The owner wants to see them together
(B-109; `grill.md` § *Settled*).

## What Changes

- The foot of a week has the heading "Happenings", with a line for each happening that came in that week.
- A happening that did not come in the week has no line, and a week in which none came has no heading.
- A day it came has a dot, and a day it came more than once has a larger dot with the number in it.
- After the name stands how often it came that week, "3x".
- A tap on any of its days opens that day, as in every other line of the week.
- The week pages back to the earliest time a happening came, where that is before every commitment began.
- A stopped happening keeps its line in the weeks it came in.
- Where the happenings cannot be read the week says so and still shows the commitments, and the other way round.
- The lines of commitments, one-offs and birthdays stay as they are.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `week`: three ADDED, four MODIFIED, one of them RENAMED.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — the week screen reads the happenings too; one new word in the look-back's
  words; the day screen's way of opening the happening place is shared.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — a new file of tests; no carried one is edited.
- `src/DayByDay/DayByDay/` — the week's page; the happening's mark is told the page it stands on; the two sentences
  for happenings that cannot be read are drawn from one place by both screens.
- `CONTEXT.md` — *Week screen* amended.
- `docs/adr/` — ADR-1045 amended.
