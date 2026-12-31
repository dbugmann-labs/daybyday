## Why

A weekly quota's look-back counts by the week, some fifty lines a year, while every other tick's counts by
the month. The two pages cannot be read alike, and the months of a quota say nothing at all beside their
names. The owner asked for months, "how it is e.g. for Gym" (B-106; `grill.md` § *Settled*).

## What Changes

- A weekly quota's month line says a fraction, as any other tick's does: the days kept in that calendar
  month out of the quota in proportion to the month's days.
- The month in progress owes up to and including today.
- A month holding a quota and another rhythm says one count of both.
- The whole is taken from all of a quota's days at once and rounded once. It can differ from the sum of the month
  lines, and from what the weeks gave, though not for every quota.
- The week lines go, from every month and from the page.
- What a week owes, and the words of a week's span, are now said by the week screen and the day screen's rows
  alone. Both rules move from `look-back` to `week`, and nothing on either screen changes.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `look-back`: four ADDED, three MODIFIED, seven REMOVED.
- `week`: two ADDED, one MODIFIED.
- `day-screen`: one MODIFIED, the name of the capability it counts a week by.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — how a look-back counts its months, and its month without week lines.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — the tests of the scenarios that go, and those that replace them.
- `src/DayByDay/DayByDay/` — the month's card loses its week rows. No other screen changes.
- `CONTEXT.md` — *Look-back*, *Month calendar*, *Graph*, *Week* and *Part week* amended.
- `docs/adr/` — ADR-1061 and ADR-1045 amended.
