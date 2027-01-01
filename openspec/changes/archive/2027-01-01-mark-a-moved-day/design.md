## Context

See `proposal.md` § *Why*, and `grill.md`, whose eight settled answers this delta is written on. The facts the shape
turns on, read off this worktree and a throwaway build of the change in a copy of the Kit:

- **The commitment already knows both ends of a shift.** `Commitment.dueDayMove(on:)` says "to" or "from" for the day
  screen's row and for the read-out, with the two cases that are easy to get wrong settled in it: a day left again by a
  keeping says "to", and the later of two days that lead to each other does not.
- **A day a shift left is never due**, so its outcome is "not due", or none where it is still to come. The sign never
  stands where another mark would.
- **A month calendar's day is read off the look-back's eras when asked**, a day after today too. The week screen builds
  its marks itself, from the same eras, and stops at today.
- **A look-back says no month after today's**, and the week screen offers no week after the present one. So a shift
  planned in a later month shows once that month has begun, but for a day that the present week reaches.
- **Equality already takes in a shift** in a look-back and in its months. A week's mark is compared by its parts, so
  the new part changes what makes two weeks the same, which is what has the week drawn again.
- **No shipped scenario or test says that a shifted day has no mark.** Those with such a day say "not due", which stays.

## Goals / Non-Goals

**Goals:** every day that carries a sign, and its direction, drivable through the two shipped seams with no simulator.

**Non-Goals:** no sign on the day a due day landed on, none on the day screen, in a graph or in a count. No new
outcome, word, read-out or tap. No month or week after the present one.

## Decisions

### The seam

`CommitmentsScreen.lookBack(at:)` and `WeekScreen.week`, both as shipped. What they answer gains:

```swift
public enum ShiftDirection: Hashable, Sendable { case earlier, later }
public var dueDayWent: ShiftDirection? { get }                       // LookBack.Day
public let dueDayWent: ShiftDirection?                               // WeekScreen.Mark
func dueDayWent(on date: CalendarDate) -> ShiftDirection?            // Commitment, internal
```

### The rule lives in `look-back`, and the week says it by that rule

The week is specified as saying of each day what the month calendar says, so the sign is stated once, in `look-back`,
and `week` names it in one sentence. That sentence has to go further than the calendar does: in the last days of a
month the present week holds days of a month that has no calendar yet, and a sign on one is said by the rule, not read
off a calendar. Nothing moves between the two specs.

Settled 7 is where the two screens differ, and it is drawing alone. In both a coming day is one with no outcome, and
its sign is faded; the calendar fades the whole cell, as it does today, and the week the arrow only. What a tap does is
unchanged on each. No spec of this repo says a fade, so this is § *The shell* and ADR-1045.
- *Rejected:* the rule in `week` as well, in full: two statements of it could part.
- *Rejected:* a third member saying "still to come": no outcome beside a sign already says it.

### A direction beside the outcome, not a fifth outcome

The day stays "not due" in its words, in the counts and aloud, as Settled 5 has it. A fifth outcome would reach all
three.
- *Rejected:* the day it went to, in place of the direction: no screen would say it before the tap.

### Only a day an era holds says it

A shift is kept on every era of a commitment and outlives a stop and a new day kept from. So the sign is asked of the
commitment as the era holding that day has it, as the read-out is, and a day no era holds has none.

### The shell (ADR-1019: no rule the Kit does not state)

- **One mark view draws the arrow for both screens**, in the slot and at the size of the other marks, 11 pt and 14 pt,
  stroked as the missed ring is and in its colour. It points right for later and left for earlier. In the week it
  stands where the faint dot did.
- **The calendar** fades a coming day's arrow with its cell. On a tapped day's pill it takes the opposite appearance,
  as every mark does.
- **The week** draws it at half strength where the mark has no outcome. The column keeps its tap and its shade.
- **VoiceOver** hears what it hears today.

### What is shared with #492

`add-happening-month-calendar` (PR #498) makes `LookBackMonths.swift` draw a happening's page too and moves the layout
of `LookBack.Month.rows` out of `LookBackMonth.swift`. This Story adds one member to `LookBack.Day` and one case to the
mark a commitment's page draws; a happening's mark is not touched. Both add an entry at the head of ADR-1045's dated
list. Whichever lands second rebases its code and keeps both entries, newest first. No spec is shared, and `CONTEXT.md`
is amended under entries that Story leaves alone.

### Migration

None — additive. No persisted type and no encoding changes.

### What the shell draws

Option A, the arrow, chosen at the layout round from https://claude.ai/artifact/XaCrNa1LD2PmFUbwAeXX9o.

```
Month calendar (11 pt)               Week (14 pt)
 M   T   W   T   F   S   S                        M  T  W  T |F| S  S
 7   8   9  10  11  12  13                       14 15 16 17 |18|19 20
 o                                   Gym          ●  ·  –  · |·| →
14  15  16  17 [18] 19  20           Public Pool  →  ·  →  · |●|
 →       →       ●                   Run          o  ·  ·  ● |·|
21  22  23  24  25  26  27                          19's → is faded
                 ←   (faded; went to Thu 24 Dec)

14 tapped:  ( to Wed 16 Dec    )
            ( 14 December 2026 )
            [14/→]  filled pill, arrow in the opposite appearance
```

## Risks / Trade-offs

- **The likeliest wrong implementation compares day numbers**, which reads 31 August to 1 September as earlier. → 2.1
  and 2.2 cross a month end each way.
- **The second asks the newest era of every day**, so a stopped commitment shows a sign after its stop. → 2.6 and 3.3.
- **The third looks the week's sign up in the look-back's calendars**, which have none for next month. → 3.2.
- **Two arrows in a row read as a path, and only the last leads to a mark.** That is Settled 4, and W.4 shows it.

## Open Questions

None. `grill.md` § *Left open* has none, and its two facts are written in: the sentence on a shift in `look-back` is
changed, and ADR-1045 is amended.
