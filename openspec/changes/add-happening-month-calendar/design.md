## Context

See `proposal.md` § *Why*, and `grill.md`, whose eleven settled answers this delta is written on. The facts
the shape turns on, read off this worktree:

- **Nothing in `look-back`'s spec changes.** Its month calendar requirements speak of a commitment's look-back,
  and a happening's look-back has its requirements in `happening`. So this Story does not wait for #491.
- **`HappeningLookBack.Month` is a name and a count**, two strings. Two months are the same where those are.
- **A commitment's calendar is drawn by `LookBackMonths.swift`**: month lines, card, day cell, pill, bubble, and
  the observed `TappedDay` that no view forming anything reads. All of it takes `LookBack.Month` and `LookBack.Day`.
- **The day screen already orders a day as grill 6 wants it**, in `Happenings.occurrences(of:on:)`: timed ones
  earliest first, then those with none, ties in the order noted.
- **`LookBack.Month.rows` lays a month out Monday first**, off the 1st's weekday.
- **An occurrence can stand on a day after today** only where the clock was moved back: noting refuses such a day.

## Goals / Non-Goals

**Goals:** every word and every state of a day drivable through `CommitmentsScreen.lookBack(at:)` with no
simulator; one calendar in the shell for both kinds of page.

**Non-Goals:** nothing is entered on the page and nothing on it leads to the day. The list, its order and its
folding, the counts and "Since" stay. A commitment's page does not change, in look or in behaviour.

## Decisions

### The seam

`CommitmentsScreen.lookBack(at:)` for a happening, as shipped. What it answers gains:

```swift
public var rows: [[HappeningLookBack.Day?]] { get }         // HappeningLookBack.Month, as LookBack.Month has it
public struct HappeningLookBack.Day: Hashable, Sendable
public var number: Int { get }                              // Day
public let isToday: Bool                                    // Day
public let isToCome: Bool                                   // Day, after today and with no occurrence
public let occurrences: [HappeningLookBack.SaidOccurrence]  // Day, its read-out in order; empty where it has none
public var dayInWords: String { get }                       // Day
public var inWords: String { get }                          // Day
public var readAloud: String { get }                        // Day
static func Happenings.inRowOrder(_ occurrences: [Occurrence]) -> [Occurrence]  // internal; out of occurrences(of:on:)
static func LookBackWords.day(_ date: CalendarDate, isToday: Bool, times: Int) -> String  // internal
```

The layout in rows of seven moves out of `LookBack.Month.rows` into one internal function that both months call.

### A day of its own, and not `LookBack.Day`

A happening's day has a count and occurrences, and no outcome, reason, sum or moved due day.
- *Rejected:* `LookBack.Day` with a case for a happening: its source is eras and a record, a happening has neither,
  and every change would be one to `look-back`, which #491 holds.
- *Rejected:* `DayReading`: days away and a stop would reach a page they say nothing about.

### What makes two months the same

`Month` gains its days, so its equality now takes in every day's occurrences, today and what is to come. SwiftUI
leaves a view alone where the values it is handed compare equal: by its two strings, "2 times" on 3 and 5 October
would stay drawn once the 5th became the 6th, or the note under a tapped day once it was changed. With the days
in it, such a month's card is drawn again. Equality is synthesised over the days' own values; what a month stores
is the implementer's, but a cheaper `==` over the line is the defect 6.1 catches.

Two look-backs differ for one new reason only, a different today: the list already told every other difference
apart. An open page is therefore drawn again once its screen is shown on a new day, which moves today and the fade.

### The words of a day

"8 October 2026, 2 times", with "today" before the count as an outcome has it, and no word for a day with none or
one to come: the same words stand for a commitment's uncounted day. Nothing new is said but the count.

### The shell (ADR-1019: no rule the Kit does not state)

- **`LookBackMonths` draws both pages.** Its lines, cards, cells, pill, taps and the bubble's place are one code;
  a page hands in only what differs: the line's trailing words, a day's mark, and the bubble's content. The
  happening's page names the page's coordinate space, holds a `TappedDay`, and stands its months over the list, as
  `LookBackView` does. The table it drew its months in goes, `LookBackGridLine` with it.
- **The taps are a commitment's**: the day again, the bubble, a faded or markless day and the page's empty places
  put the bubble away; another month's line and a card of the list, one with nothing to unfold or no note included,
  leave it. It goes too where nothing is noted any more.

| A day | Its mark |
|---|---|
| no occurrence | none; the number at full strength, faded where `isToCome` |
| one | a dot of 11 pt, filled in the label's colour |
| two or more | a dot of 15 pt in that colour, the number in the card's colour in it; from ten it widens |

- **Every mark stands in a place 15 pt high**, so that the numbers of a row keep one line; 44 pt still holds the
  row. Marks grow with the text as the shipped mark does. On the pill, number and mark take the opposite appearance,
  the dot's own number too. Today's number is in the accent colour and its pill too, as shipped.
- **The bubble** has one line for each occurrence: the time in footnote, monospaced digits, in a column left of the
  note, which is left-aligned and cut at two lines; a time with no note stands alone. The date is under them, centred,
  in caption2 and secondary. At an accessibility text size a note stands under its time. It is at most 270 pt wide.

### Migration

None — additive. No persisted type and no encoding changes.

### What the shell draws

Option A, "Counted dot", chosen at the layout round from https://claude.ai/artifact/CP1gnL54FakFDa67jaKEuC.

```
A. Counted dot
 (<)
 Kopfweh
 [ SINCE                 14 July 2026 ]
   Months
   October 2026 v            10 times
 [  M    T    W    T    F    S    S   ]
 [                 1    2    3    4   ]
 [                      *             ]   * = dot, happened once
 [  5    6    7   ^8^   9    10   11  ]
 [  *             (2)        (3)      ]   (n) = number inside the dot
 [  12 +---------------------------+  ]
 [     | 07:15  Woke up with it.…  |  ]   time left, note right, two lines
 [  19 | 18:40  Behind the left eye| 25
 [  *  |        then both          | (2)
 [     |      8 October 2026       |  ]
 [  26 +---------------------------+  ]
   September 2026 >           0 times
   August 2026 >              8 times
   July 2026 >                 1 time
   19 times
 [ 25 October 2026              08:30 ]
 [ 25 October 2026            no time ]
   days it did not happen: full strength; days after today: faded
```

## Risks / Trade-offs

- **The likeliest wrong implementation reads a day out in the list's order**, or reverses it, which puts a day
  with no time first and turns ties round. → 5.1 holds five on one day and says both orders.
- **The second fades every day after today**, or those before the earliest. → 4.1 and 4.2.
- **A commitment's page can move** when its months' view is shared. → 7.2 compares the two by pictures.
- **#491 changes `LookBackMonths.swift`, `LookBackMonth.swift`, `CONTEXT.md` and ADR-1045 too**, and both Stories add to
  that ADR's dated list at its head. Whichever lands second rebases its code and keeps both entries, newest first; no
  spec is shared.
- **A day of very many occurrences has a bubble taller than the room on either side of it.** It is whole, and the page
  scrolls under it, as with a very long reason on a commitment's page.

## Open Questions

None. `grill.md` § *Left open* has none, and its one assumption is checked: the delta writes in `happening` alone.
No residual round is outstanding.
