# Grill — add-month-calendar

*One round of three questions, 2026-12-28, on top of the drawing the owner accepted on 2026-12-24 and
B-094's Feature grill (one fact agent, one layout round).*

## Settled

1. **Every commitment's page shows its months as a calendar**, whatever its kind: each day of the month with
   what it was. *From the accepted drawing, "Green, as in the mockups".*
2. **Four things a day can be, told apart by shape and not by colour alone:** kept is a filled green dot,
   missed a hollow ring, declined a dash, and a day that was not due carries no mark. *From the same drawing.*
3. **Missed is a due day that is over and was neither kept nor declined**, on every kind. So a total that fell
   short of its target is missed, and so is a due day of a number or a note that holds nothing.
4. **An unkept day of a weekly quota is a day not due.** *A quota owes no single day, so none can be missed.*
5. **Today, due and not yet kept or declined, carries no mark until the day is over.** *A "missed" ring at eight
   in the morning is false. Asked, because the fraction beside it already counts today, so for that day it
   says one more than the marks do; the owner chose it knowing that.* Its number is in the accent colour, as
   on the week strip, on every calendar that holds today.
6. **The newest month stands open and every other month is a line that opens where it is** (layout B). Several
   can stand open. The newest is the present month, or the last month counted of a stopped commitment. Nothing
   is remembered between visits.
7. **The months run unbroken from the newest back to the month the commitment is kept from**, across all its
   eras, with no line past either end.
8. **Where a page has a graph, the calendar stands below the graph and its Average**; on a note's page it stands
   above the notes; on a tick's and a quota's page it is where the lines are today. *The first was asked: the
   graph stays the first thing a number's page shows.*
9. **A quota's week lines move inside their month.** A week two months share stands in the month its **last**
   counted day falls in, and is said once. *So the running week always stands in the newest month, which is the one
   open: on Friday 1 January the week 28 Dec – 3 Jan is January's, where the first draft had it under December, shut.
   Not asked: the accepted drawing, as of 28 December, is the same under both. Told to the owner at G4.*
10. **The calendar and the fractions agree on every day**, but for today in 5. Whatever a month line counts as
    kept, declined or due shows as that, whatever moves the count: an earlier era's rhythm, a stop, days away, a
    shift, an old target.
11. **Nothing is added up that the page does not say already**: no streak, no percentage, no total of a
    calendar. *ADR-1045.*
12. **Nothing in the calendar is tapped but a month line.** Reading a day is #451.
13. **The walk is on a fresh install, light**, and shows a tick's page with an earlier month opened, a quota's
    page, and a number's page scrolled to below its graph. One picture holds all four things a day can be.

### Assumptions, to be put to the owner at G4

- A month of a number, a total or a note says its name alone and no fraction, since those pages say none today.
- A day that waits (#446) shows as missed on its due day until it is kept. The mark is then on the day it was
  kept, as the counts say it.
- Days before the kept-from day, after a stop, in a gap, away, or later than today carry no mark, and their
  numbers are faded.
- A day read aloud says its date and what it was, "15 December 2026, declined", with "today" on today, and only
  the date where nothing counts it.

## Terms landed in CONTEXT.md

**Month calendar**: a month of one commitment on its look-back, each day with what it was. `spec-author` lands
it, with the four words for a day, and says what sets it apart from the **day picker**, which reaches a day and
marks none (CONTEXT.md § *Day picker*, amended 2026-09-28), and from the **week strip**.

## Layout

Option B, "Lines open", chosen on 2026-12-28 from three at https://claude.ai/artifact/NvFyzRFsLknFnKnJ6CvzZW.
*It says each fraction once, stays as short as today's page, lets two months stand open side by side, and leaves
room inside the open month for the day #451 will read.* The wireframe, from the designer; its figures are
examples, `v` marks an open month and `>` one that opens.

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

The calendar is a card, Monday first, under the letters M T W T F S S of the week strip. In large text the day
numbers stop growing where seven columns no longer fit, and a month line may wrap.

Not in the drawing, and `spec-author`'s to settle: a page whose history mixes months and weeks; an empty page of
a number, a total or a note, whose words stay.

## Facts the answers rest on

Found by a dispatched agent on `origin/main`, 2026-12-28, not asked:

- **No answer per day exists today.** `LookBack` carries strings, fractions and graphs, so the calendar needs one
  new answer of the Kit. #454's week screen will ask the same of every commitment, and needs the marks as one
  shared view that takes a size, with a faint dot for a day not due, since its grid has no day numbers.
- **How a month line counts** (`look-back/spec.md:62-70`, `LookBack.swift:326-390`): each day from the kept-from
  day through today, or the day kept until, against its own era; a quota era's days not at all.
- **A calendar reading the newest commitment alone would differ from it** on earlier eras, quota days in a mixed
  month, records in a gap or after a stop, days away and the count that restarts after them, both days of a
  shift, an old target, and every day after today.
- `Commitment.isDue`, `History.isKept` and `History.decline(for:on:)` answer for one day but know no stop, gap or
  days away (`Commitment.swift:151`, `History.swift:44, :84`).
- **Shipped rules it touches:** no day of a gap counted (`look-back/spec.md:771`), nothing said of a shift itself
  (`:1061`), no decline's reason (`:1198`), no line or mark where one era gives way to the next (`:383-385`).
- **Cost:** a look-back walks every day since the kept-from day at each redraw, twice for a number or a total,
  and a commitment can be kept from as far back as 1583. One open month asks 31 days at most.
- Kept is `Color.green` with a check and declined a grey `minus` on the day screen (`ContentView.swift:2043,
  2256, 2435`). The green on white is about 2.2 to 1, so shape carries the difference.
- ADR-1045 allows this calendar by name and rules out a wall of squares.

The other line numbers were read before #449 merged and may have moved.

## Left open

None the owner needs to answer. The four assumptions above are said to them at G4, where each can be taken back.
