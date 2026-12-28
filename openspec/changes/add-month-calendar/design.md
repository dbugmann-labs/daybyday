## Context

See `proposal.md` § *Why*, and `grill.md`, whose thirteen settled answers this delta is written on. The
facts the shape turns on, read off this worktree or a throwaway build of the change:

- **`LookBack` carries strings, fractions and graphs.** Nothing in it answers for one day.
- **One walk already reads every day against its own era**, days away and shifts applied, and counts
  each into its month or its week. A number's, a total's and a note's page make that walk too, for their
  declines, and throw the months away.
- **A page's `body` forms its look-back each time it is evaluated**, which is once a visit and once for
  each span picked. The number graph is a view of its own so that a scroll evaluates no more than it.
- **A gap day is said in the unit of the era before it**, so a week can have a line and no counted day.
- **A commitment can be kept from as far back as 1583**, which is 5,328 months on one page.

## Goals / Non-Goals

**Goals:** one reading of a day, which the fractions and the calendar are both formed from; every rule
drivable through `CommitmentsScreen.lookBack(at:)` with no simulator; a page as quick as it is now.

**Non-Goals:** nothing for a tapped day (#451) and nothing across commitments (#454) is built; no fraction,
count, whole, graph, average or note changes; no month is remembered as open; a happening's page and the
day screen are untouched.

## Decisions

### The seam

`CommitmentsScreen.lookBack(at:)`, as shipped. What it answers changes so:

```swift
public let months: [LookBack.Month]                          // LookBack, in place of `lines`; `Line` goes
public struct LookBack.Month: Hashable, Sendable
public let inWords: String                                   // Month
public let fraction: String?                                 // Month, nil where it has no month line
public let declinedInWords: String?                          // Month
public let weeks: [LookBack.Week]                            // Month
public var rows: [[LookBack.Day?]] { get }                   // Month
public struct LookBack.Week: Hashable, Sendable              // inWords: String, fraction: String
public struct LookBack.Day: Hashable, Sendable
public var number: Int { get }                               // Day
public let isToday: Bool                                     // Day
public var isCounted: Bool { get }                           // Day
public var outcome: DayOutcome? { get }                      // Day
public var inWords: String { get }                           // Day
public enum DayOutcome: Hashable, Sendable { case kept, missed, declined, notDue }
init(of day: CalendarDate, in era: WeekQuota.Link?, asOf today: CalendarDate, history: History)  // DayReading, internal
```

### One reading of a day, which the fractions count

`DayReading` is `uncounted`, `stillDue` or `outcome(DayOutcome)`. The walk takes one reading for each day
and adds the month's due, kept and declined from it, so a fraction and a calendar cannot disagree: a month
line's due days are those said kept, missed or declined, and a today still due. Days before the day kept
from and after today are never walked, and stay `uncounted`.
- *Rejected:* the calendar asking `isDue`, `isKept` and `decline` itself — a second rule, which differs on
  earlier eras, gaps, days away and stops.
- *Rejected:* a fifth outcome for a day not counted — grill 2 names four, and the shell needs only to fade.

### `lines` goes, and each month holds its own

The page draws no flat order any more, so `lines` would be read by tests alone. A month holds the weeks
whose last counted day it holds, so the running week is in the month that stands open; a week with none,
all in a gap or under days away, stands by the last of its days said in weeks. Every carried test was run
against a build of this: one turns red, *a look-back says nothing between the lines either side of a
boundary*, whose order puts two weeks above their month (box 1.3). The others that read `lines` keep their
assertions, through a test-target helper that reads the months in order.
- *Rejected:* a week by its Monday or first counted day — early in a month the running one would be shut away.
- *Rejected:* a week by its Sunday — the running one could belong to a month with no calendar yet.

### What #454 and #451 take from it

The week screen (#454) asks `DayReading` for seven days of every commitment through `WeekQuota.chain` and
`WeekQuota.link(holding:in:history:)`, which are shared already, and forms no look-back. What a tapped day
holds (#451) hangs on `LookBack.Day`, a value of its own holding its date, and is read out between the
grid and the week lines, where the open card has room. Neither is started here.

### What is computed when

| When | What |
|---|---|
| The page is opened, or a span picked | The one walk, which now stores one small value for each day |
| A month is drawn open | Its `rows`: at most 31 dates, and their words |
| A month is opened or shut, or the page scrolled | No walk and no look-back formed |

In a release build on this Mac the walk takes, shipped and changed: over ten years 1.8 and 1.7 ms for a
tick, 1.6 and 2.2 for a quota and 10 either way for a number; since 1583, 75 and 81, 67 and 96, 119 and
126. The page as a whole opens sooner, because its months stack lazily and its lines do not today: since
1583, 0.25 s against 1.4 on the simulator.
- *Rejected:* forming every month's rows with the look-back — 160,000 dates and their words for a page
  that shows one month.

### Which pages change

| Page | Where the months stand | What they hold |
|---|---|---|
| Tick | where the lines stood | the fraction and the "declined" caption, as today |
| Weekly quota | where the lines stood | its week lines, under the open month's grid |
| Months and weeks | where the lines stood, headed "Months" | both, each month above its own weeks |
| Number, total | below the graph and the average | the name alone |
| Note | above the notes | the name alone |
| Number, total or note, empty | below "No number yet." or "Nothing added yet."; above "No note yet." | the name alone |
| Any, kept from after today | nowhere; a tick's still says "Nothing is counted here yet." | |

An empty page keeps its months: its missed days are what it has to say.

### The shell (ADR-1019: no rule the Kit does not state)

- **`LookBackMonths`, a new file**, takes the months, holds which are open, the first at the start, and
  stacks them lazily.
- **A month line** is one button, all of it the target, at least 44pt high: the name in body, a chevron in
  `Color.accentColor` after it that turns down when open, the fraction trailing in monospaced digits, and
  "1 declined" beneath in caption and secondary. A hairline closes it while shut.
- **An open month** is a card in the page's own (`lookBackCard()`): the letters M T W T F S S in caption2
  and secondary, written in the view as its headings are, then seven equal columns, each day its number in
  body over its mark. Its week lines stand under a hairline, in the padding the lines have today.
- **The four marks are one view taking a size**, 11pt here and growing with body text to 18: kept a filled
  circle in `Color.green`; missed a ring in `Color.secondary`; declined a dash in `Color.secondary`, a
  quarter as thick as it is wide; not due nothing, its place kept. Shape alone tells them apart.
- **Today's number** is in `Color.accentColor`; a day not counted fades to 0.5, today among them.
- **Large text:** numbers and letters stop growing at `accessibility1`, where seven columns still fit.
  From there up a month's fraction stands on a line of its own, so its name never breaks inside a word.
- **VoiceOver:** a month line says its name and caption, then its fraction and "open" or "closed", SwiftUI
  having no modifier for that state. A day says `inWords`. Letters and empty places are hidden.
- **Dark** needs nothing of its own: every colour above is a system one.
- **"No number yet." and its like** move in to the left edge of the heading and the cards' text. Today they
  stand at the page's own edge, 16pt further out, with no heading beside them.

### What the shell draws

Option B, "Lines open", chosen at the layout round from
https://claude.ai/artifact/NvFyzRFsLknFnKnJ6CvzZW.

```
Run                         Weight                        Yuno
Tue, Thu, Sun               every day                     5x a week
[head card]                 [head card]                   [head card]
Months                      [span picker, Trend]          Months
December 2026 v  6/12       [graph]                       December 2026 v
1 declined                  [AVERAGE]                     [ calendar            ]
[ calendar        ]         Months                        [ 28 Dec 2026 – ...   ]
November 2026 >  7/13       December 2026 v               [ 21–27 Dec 2026  4/5 ]
2 declined                  [ calendar ]                  November 2026 >
October 2026 >    5/7       November 2026 >               October 2026 >
                            October 2026 >
                            September 2026 >
```

## Risks / Trade-offs

- **The likeliest wrong implementation asks the newest commitment** what it owes on every day. → 3.3 to
  3.6 and 4.1 to 4.5 each hold a day on which that answer differs.
- **The next likeliest makes the fraction agree with today's bare number.** → 5.1 asks for both.
- **Opening a month could form the look-back again**, if the open months are held by the page. → 7.2.
- **An empty number's page is all rings.** Grill 1 to 3 ask for it; ADR-1045 is amended with its bounds.
- **A waiting row's due day carries a ring until it is kept**, and loses it then, its shift having moved
  the due day to the day it was kept on. → 3.7.

## Open Questions

None. `grill.md` § *Left open* is "None the owner needs to answer.", and the two cases its § *Layout*
left to this delta are settled above: a history of months and weeks, and an empty number's, total's or
note's page. The grill's four assumptions are written into the delta and put to the owner at G4. No
residual round is outstanding.
