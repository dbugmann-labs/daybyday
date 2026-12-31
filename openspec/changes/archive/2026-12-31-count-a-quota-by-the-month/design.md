## Context

See `proposal.md` § *Why*, and `grill.md`, whose eight settled answers this delta is written on. The facts the
shape turns on, read off this worktree and a throwaway build of the change in a copy of the Kit:

- **A look-back walks its days once** and puts each in a month or, where a weekly quota holds it, in a week. A
  week's line is then read off `WeekQuota.standing`, whose other two callers are the day screen's row and the
  week screen's figure.
- **What a week owes is stated in `look-back` alone**, and `day-screen` names that capability for it. The words
  of a week's span are stated there too, and `week` names it for them.
- **`LookBack.Month.fraction` is `nil` in two cases today**: a month a quota holds alone, and every month of a
  number, a total or a note.
- **In the throwaway build 22 carried tests go red**: 21 of scenarios this delta removes, and *a look-back says
  nothing between the lines either side of a boundary*, which it changes. No other capability's test moved.

## Goals / Non-Goals

**Goals:** one way of counting for every tick's look-back; every figure drivable through the shipped seam.

**Non-Goals:** the day screen's row, its slack mark, the week screen's figure and the rhythm in words keep the
weekly rule. The month calendar's marks, its read-outs and the declined count do not change, and neither does
a number's, a total's or a note's page, on a weekly quota or not. No record and no stored form changes.

## Decisions

### The seam

`CommitmentsScreen.lookBack(at:)` and `WeekScreen.week`, both as shipped. What the first answers loses two
members, and one changes what it says:

```swift
public let weeks: [Week]        // LookBack.Month, removed
public struct Week              // LookBack, removed
public let fraction: String?    // LookBack.Month, now nil only on a number's, a total's or a note's month
```

### A month is rounded once, and so is the whole, each from its own days

A month sums the times a week of each day a quota holds, divides by seven once and adds its other due days,
which are whole, so a mixed month needs no second rounding, and neither does a mixed whole. The month's tally
keeps its sevenths unrounded, and the whole adds those up and rounds once: at three times a week from 1 January,
as of 31 March 2026, it says 39 over lines that say 13, 12 and 13.
- *Rejected:* the whole as the sum of the lines, which a person could check by adding, but which owes 258 over
  2026 at five times a week where the days owe 261 (`grill.md` 2, the owner's choice).
- *Rejected:* adding up the weeks that end in the month, and the kept days with no "out of" (`grill.md` 1).

### The walk keeps one tally

A day goes into its month and nowhere else, so the week's tally, its placing in a month and the rule for the
unit of a gap day all go. `WeekQuota.standing` stays as it is, for its two other callers, and the look-back
does not call it. This also settles the split of that walk that `docs/open-questions.md` keeps open.

### Two rules move to `week`, and no screen but this one changes

What a week owes and how a week's span is said are still true, but no longer of a look-back, and no scenario
could reach them through one. `week` takes both, tested on the week screen, and `day-screen` changes one word:
the capability it counts a week by. The rule for a week is stated unchanged.
- *Rejected:* leaving them in `look-back`, whose own requirement says that it says no week.
- *Rejected:* a second Story for the move: between the two, the specs would name a rule that is not there.

### Seven requirements go rather than change

The archive refuses a MODIFIED requirement that drops a scenario, and each of these has one that a look-back can
no longer meet. Where the rule stands, it comes back under a heading that is true of it now. `day-screen`'s one
changed requirement was over the budget as shipped, and is carried whole but for its one word.

### ADRs

No new one. ADR-1061 decided that both screens owe the same number for a week; it is amended, since one of the
two no longer says a week. ADR-1045's fraction "per week" is amended to per month.

### What the shell draws

No layout question was asked (`grill.md` § *Layout*, ADR-1057): the month line takes the form a tick's has.

```
┌──────────────────────────────────────┐
│ December 2026                  19/22 │   ← the month line, as a tick's
│  M   T   W   T   F   S   S           │
│      1●  2●  3●  4●  5   6           │
│  7●  8●  9● 10● 11● 12  13           │   ← the calendar, as shipped
│ 14● 15  16● 17  18● 19  20           │
│ 21● 22● 23● 24● 25  26● 27           │
│ 28● 29● 30  31                       │
│                                      │   ← no week lines
└──────────────────────────────────────┘
```

## Risks / Trade-offs

- **Two shipped figures agree with the old rule by chance**: the wholes of the two scenarios this delta replaces
  stay green under either. → 2.9 and 2.10 use spans where a week's rule gives another number.
- **The lines need not add up to the whole**, and a person who adds them finds another number. The whole does not
  drift: rounded once, it stays within half a day of the quota however long it runs. → The owner's choice, 2.9.
- **Early in a week a month can stand one behind** before there was a chance to keep it. → Told, accepted.
- **#455 (PR #483) is in flight.** It adds one requirement to `week`, clear of these, and an entry to ADR-1045's
  amendment list, where the two branches conflict. → Whichever lands second keeps both entries, newest first; any
  other conflict is a stop.

## Open Questions

None. `grill.md` § *Left open* has none.

One question came up after the first delta and is settled, by the owner at a stop before G4 on 2026-12-31: the whole
is owed for all the quota's days at once and rounded once, not the sum of the rounded months (`grill.md` 2). A chain
that mixes a quota with another rhythm raises nothing further, since the other rhythm's due days are whole.
