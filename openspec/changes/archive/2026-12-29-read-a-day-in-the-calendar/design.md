## Context

See `proposal.md` § *Why*, and `grill.md`, whose eleven settled answers this delta is written on. The facts
the shape turns on, read off this worktree or a throwaway build of the change on iOS 27.0:

- **`LookBack.Day` holds a date, a reading and whether it is today.** The record and the eras it was read
  off are let go once the look-back is formed.
- **Two commitments are equal by identity alone**, so eras with different targets or shifts compare equal.
- **The day screen's row says a shift both ways already**, from a rule private to the day view.
- **No name on the page is short but a week's**, and a moved day's words carry no year.
- **A day in the grid is 44.4 pt wide on a 375 pt phone and 39 pt high.**
- **The record is a value that shares its storage**, so a look-back can keep it at no cost.
- **#448, still open, has an open page read its look-back again** when a person comes back to it.

## Goals / Non-Goals

**Goals:** every word of the bubble drivable through `CommitmentsScreen.lookBack(at:)` with no simulator;
a page that opens, scrolls and takes a tap as quickly as now.

**Non-Goals:** nothing is entered on the page and nothing on it leads to the day (#455 is the week screen's
way). `DayReading` and the marks stay as the week screen (#454) needs them. No fraction, count, graph,
average or note changes, and a happening's page is untouched.

## Decisions

### The seam

`CommitmentsScreen.lookBack(at:)`, as shipped. What it answers gains:

```swift
public var readOut: LookBack.ReadOut? { get }              // Day, nil on a day not counted
public var readAloud: String { get }                       // Day
public struct LookBack.ReadOut: Hashable, Sendable
public let headline: String?                               // ReadOut, nil where a note stands in its place
public let reason: String?                                 // ReadOut
public let note: String?                                   // ReadOut
public let cameFrom: String?                               // ReadOut
public let dayInWords: String                              // ReadOut
struct LookBack.Source: Hashable, Sendable                 // internal; the eras and the History, held by Month and Day
enum Commitment.DueDayMove: Hashable, Sendable { case cameFrom(CalendarDate), wentTo(CalendarDate) }  // internal
func dueDayMove(on date: CalendarDate) -> DueDayMove?      // Commitment, internal; DayView.Row asks it too
```

### A read-out is formed for the day tapped, and for no other

A day keeps the look-back's source, two references, and reads the record when `readOut` is asked for. On a
page reaching back to 1583, opened, set to "All" and scrolled, the trial formed none.
- *Rejected:* every day's words formed with its month, or a day asked of the screen, a second reading.

### What each case says

| The day | Its read-out |
|---|---|
| A total short of its target, on a quota or today too | its sum, "50 of 120"; with nothing added, the word |
| In an older era, or outside a range changed since | that era's target; the number as it is |
| Moved away from | "to Wed 16 Dec" for "not due", and nothing held: the store keeps no record there |
| Landed on, and left again | "to …" alone, as its row on the day screen |
| Landed on, or come back to, whether or not the rhythm names it | what it held, then "from …" |
| Declined while it waited | the due day says it, with the reason; the day it was said on is "not due" |
| Declined, under a weekly quota since | "not due", no reason (grill 6) |
| Its other day in another year, away, after a stop or to come | that day all the same, without its year |

### Two look-backs that would read a day out differently differ

SwiftUI leaves alone a view whose values compare equal, so a changed reason would stay on a page read again.
`Source` compares the record and, era by era, identity, dates, schedule, kind and shifts, and not the days
away: their effect is in the readings, and a carried test asks that some to come change nothing.

### The bubble (ADR-1019: no rule the Kit does not state)

- **The tapped day, a month's name and a number, is held in one observable object** that no view forming
  anything reads: a tap evaluates neither `LookBackView.body` nor a month's card.
- **One bubble is drawn over all the months**, from the tapped cell's anchor: no card clips it, and it stands
  over the next month's line and the notes' heading. It is at most 270 pt wide and keeps 4 pt inside the
  cards' edges, so in the outer columns it is not centred on its day.
- **Above or under is settled at the tap**, and kept while the page scrolls: above where it fits under both
  its card's top and the navigation bar, else under; and where that would pass the end of page and screen,
  as a very long reason does in the oldest month, above after all, over the month lines.
- **It is the graph's bubble**: headline in footnote semibold; reason, note and "from …" in footnote, the
  note left-aligned and cut at six lines, all else centred; the date in caption2 and secondary.

### The taps

| A tap on | Does |
|---|---|
| a day read out | puts the bubble there; on the same day, puts it away |
| the bubble | puts it away, so a day or a month line under it takes a second tap |
| a faded day, any place that takes no tap, the page below its content | puts it away |
| the line of the bubble's month | shuts the month and puts it away |
| another month's line, the graph, its picker and "Trend", a note card | does what it did, and leaves the bubble |

### The tapped day, its row, and what is read aloud

The pill is filled around number and mark, 32 pt wide and growing with the number, in the label's own colour
or, today, the accent colour; number and mark are drawn on it in the opposite appearance. The three marks
were told apart on it, light and dark. A row is at least 44 pt high, which makes a month of six about 30 pt
taller and moves nothing else. The tapped day says `readAloud` and is said to be selected; the bubble is
hidden from VoiceOver.

### What the shell draws

Option C, "Bubble", chosen at the layout round from https://claude.ai/artifact/SPDMh4nqBDb4nRQrUd1NXQ.

```
Run, 15 December tapped       Journal, 16 December tapped
December 2026 v      6/12     December 2026 v
1 declined
[ M  T  W  T  F  S  S   ]     [ M  T  W  T  F  S  S     ]
[ +----------------+ 6  ]     [ +------------------+ 6  ]
[ |    declined    | 13 ]     [ |note, four lines, | 13 ]
[ |   Sore knee    |    ]     [ |over the first two|    ]
[ |15 December 2026|    ]     [ |weeks             |    ]
[ +----------------+    ]     [ |16 December 2026  |    ]
[14 (15)16 17 18 19 20  ]     [ +------------------+    ]
[21 22 23 24 25 26 27   ]     [14 15 (16)17 18 19 20    ]
[28 29 30 31            ]     [21 22 23 24 25 26 27     ]
November 2026 >      7/13     November 2026 >
                              10 notes
                              [note cards]
```

## Risks / Trade-offs

- **The likeliest wrong implementation reads the newest era**, or the tapped day's own text off the outcome
  alone. → 2.2, 2.3 and 3.2 each hold a day on which that differs.
- **A stale bubble shows only once #448 lands.** → 6.1 holds the rule in the Kit whichever lands first.
- **At the largest text size a very long reason is taller than the screen**, on either side of its day. It
  is whole, and is read aloud whole; the page scrolls under it.
- **A page tap could take a tap from what lies under it.** The graph, its picker and a note card kept theirs
  in the trial; "Trend" was not tapped. → 7.3.

## Open Questions

None. `grill.md` § *Left open* has none for the owner. Its five assumptions, and those this delta adds, are
settled above and put to the owner at G4. No residual round is outstanding.
