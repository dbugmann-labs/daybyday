# 1004. The rule engine speaks calendar dates, not instants

- Status: accepted
- Date: 2026-08-30
- Deciders: Diego Bugmann
- Amended: 2026-12-28 — `CalendarDate` counts with integers and no longer asks Foundation's
  `Calendar`, which was most of the cost of the slowest tests in the suite. The supported range and
  both its bounds stand: 1583 is still the first year that is Gregorian throughout. The hybrid
  calendar and `DateComponents` named below are why the bounds were drawn, not what the engine
  runs on now; the edges still convert through Foundation.
- Amended: 2026-09-11 — a formed calendar date gives its three numbers back and none of them can be
  assigned, and why; and a four-digit year is past the horizon of any commitment.
  `add-commitments-screen` (#104) added the first rule with its argument in `schedule`'s requirement
  prose, the second sat in that capability's year-range requirement, and `condense-schedule-spec`
  (#208) deletes both.

## Context

ADR 1001 put the rule engine — *is this commitment due on this date* — in a Swift Package with no
UI dependency, and made its exported entry point the seam acceptance tests attach to. It said
nothing about what that entry point takes as an argument, because there was no requirement in
hand to force the answer.

`add-weekday-set-schedule` (#8) is that requirement, and it is the first of four rule shapes:
a set of weekdays, a day of the month, every N days, and N times within a week. Whatever the
first one takes, the other three take, and every screen that draws a day will pass it. Choosing
it once, before any of the four is written, is cheap; changing it after all four exist means
touching every signature and every acceptance test in the capability.

Three facts from the product's own definition point the same way. `CONTEXT.md` records that a
**day** is the unit DayByDay is organised around, that every record is keyed to a date rather
than to the time it was entered, and — most pointedly — that *whether a commitment is due is a
question asked of a date, not of the present moment*. The past is writable: a day other than
today can be ticked, and it must answer the same way tomorrow as it does now.

Foundation offers a `Date`, which is not a date. It is an instant — a point on a timeline, a
`TimeInterval` from a reference epoch. Turning an instant into "which day is this?" requires a
calendar and a time zone, and the answer changes with the time zone: the same instant is Sunday
in Zurich and Saturday in Los Angeles.

## Decision

**The rule engine's public surface is expressed in calendar dates: a year, a month of that year,
and a day of that month, with no clock, no time zone and no locale.** The seam for the schedule
capability is `Schedule.isDue(on: CalendarDate) -> Bool`, exported from `DayByDayKit`.

Three consequences are part of the decision rather than incidental to it:

- **A calendar date that names no day cannot be formed.** The initializer is failable and refuses
  30 February rather than adjusting it. Foundation does the opposite: `Calendar.date(from:)`
  returns 2 March 2026 when asked for 30 February 2026, and 1 January 2027 when asked for month
  13 of 2026, without reporting anything. That silent rolling is the specific behaviour this
  decision exists to keep out of the engine.
- **A calendar date carries a supported year range: 1583 through 9999.** This is a consequence of
  the point above rather than a separate policy. `Calendar(identifier: .gregorian)` is a hybrid
  that applies the Julian calendar before the reform of 15 October 1582, so a date earlier than
  that day is placed on a weekday the Gregorian calendar does not give it — a type promising
  Gregorian weekdays must decline it rather than answer wrongly. The bound is drawn at a whole
  year, at 1583, the first year that is Gregorian throughout. That refuses the seventy-eight days
  of 1582 that follow the reform as well, and those would have been answered correctly; the trade
  is deliberate, because a year comparison is one comparison and the autumn of 1582 is worth
  nothing to this product. The upper bound is the other half of the same guard: it keeps the year
  inside a range the engine judges itself, so no year can reach `DateComponents` large enough to be
  read back as unspecified, and a four-digit year is well past the horizon of any commitment a person
  keeps. Recorded here
  because it is part of what a calendar date *is* in this system, and #9, #10 and #11 inherit it.
- **Conversion between an instant and a calendar date happens at the edges** — where "what day is
  it today?" is asked of the device, and where a tick is written to or read from storage. The
  engine never performs it, so no rule is ever a function of where the phone is.
- **A weekday is a named case, not an integer.** Foundation numbers weekdays from 1 for Sunday
  and ISO 8601 from 1 for Monday; a public integer picks a fight between two correct conventions.

**A formed calendar date gives back its year, its month and its day, and none of the three can be
assigned.** Conversion at the edges runs in both directions: an instant becomes a calendar date by
asking a calendar for its components, and a calendar date becomes an instant again only if those
three numbers can be read, so the read-back is the half of that conversion this type has to make
possible. Each number is given back exactly as it was offered, and a date formed again from the three
is equal to the first. None is writable, because a calendar date changed one component at a time
could be walked, between two dates that both exist, through a combination that names none — 31
January with its month set to February — and the refusal above would then govern how a date is first
made rather than every calendar date that exists. The only way to a different calendar date is to
form a new one, which is judged exactly as the first was.

## Consequences

- **Every acceptance test in the schedule capability is a pure function call over literal values,
  and gives the same answer on every machine in every time zone.** No test sets a global time
  zone, and none is quarantined for being flaky in CI. This is the main dividend.
- **DayByDay carries a small date type of its own.** It is a struct of three integers with a
  validating initializer, not a date library: no formatting, no parsing, no arithmetic beyond
  what a rule shape needs. If it ever starts growing convenience API, that is the signal that
  something belonging at the edge has leaked into the engine.
- **Something has to do the conversion, and this ADR does not say what.** The screen that asks
  for today's date and the store that reads back a tick both need it. That code is at the edge
  and will arrive with the Feature that needs it; the engine's contract is unaffected either way.
- **Any future rule shape that genuinely needs a time of day cannot use this seam.** None of the
  four shapes does. A commitment due "at 07:00" would be a notification concern, not a due-ness
  concern, and would be a new decision rather than a violation of this one.
- **Reversing this is expensive and gets more so with each rule shape**, which is why it is an
  ADR taken at the first Story rather than a line in a design document that gets archived.

## Alternatives considered

**`Foundation.Date` plus a `Calendar` and a `TimeZone` parameter** — the conventional Apple-
platform answer, and the one a Swift developer would reach for first. Rejected because it makes
every rule a function of three things instead of two, and because the extra two are ambient
state that acceptance tests would then have to pin. It also invites the exact bug the product
cannot afford: a commitment that reads as due on the wrong day because the device moved.

**`Foundation.Date` with a UTC calendar fixed inside the engine** — the same shape with the
ambient state hidden. Rejected because it is worse than the first: it looks like an instant, so
callers will pass instants derived in local time, and midnight-adjacent dates will silently shift
by a day. Hiding the time zone does not remove it.

**`DateComponents`** — Foundation's own year/month/day carrier, so nothing new to write.
Rejected because every field is optional and the type can hold combinations that are not dates at
all, which pushes validation into every caller and every rule shape instead of into one
initializer. It is a bag of components, not a date.

**A day number — days elapsed since a fixed epoch.** Compact, and it makes "every N days"
trivial arithmetic. Rejected because it is unreadable in a test and in a debugger, which is where
this engine's correctness is actually established: `20_326` says nothing, `29 February 2028` says
everything. Nothing stops the implementation from using such a number internally.
