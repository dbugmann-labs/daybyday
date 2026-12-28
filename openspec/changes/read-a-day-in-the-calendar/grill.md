# Grill — read-a-day-in-the-calendar

*One round of three questions with the layout, 2026-12-28, on top of the drawing the owner accepted on 2026-12-24
and the grill of `add-month-calendar` (#450) (one fact agent on that Story's branch at ad6e01d, one designer).*

## Settled

1. **A day tapped in a month calendar says what it holds, in a bubble at the day itself**, as a tapped point of a
   graph does today: what the day was or held, and its date under it. *Asked, layout C, against the
   recommendation of words under the days: nothing on the page moves.*
2. **What it says, by kind.** A tick: "kept" or "missed". A number: its value. A total: its sum of its target as the
   day screen says it, "150 of 120", short or not. A note: its words. A declined day: "declined", and its reason
   under it where it has one. *From the accepted drawing and the day screen's own words.*
3. **A due day that was moved says where it went, "to Thu 17 Dec", and the day it landed on says "from Tue 15 Dec"**,
   beside what that day holds, in the day screen's words; so does a day that waited and was kept later. *Asked. It
   takes back, for a tapped day alone, "A look-back SHALL say nothing of a shift itself"; no line, count or graph says
   one.*
4. **Any other day without a mark says "not due"**, a weekly quota's unkept day among them.
5. **Days the page does not count cannot be tapped**: later than today, before the kept-from day, after a stop, in a
   gap, away. They stay faded. *Asked with 3; naming the days away was offered and not taken.*
6. **The words never contradict the mark.** What the calendar shows as not due is never said to be missed or declined.
7. **One day at a time on a page.** Another day tapped takes the bubble over, in the same month or another open one.
   The same day tapped again, a tap on an empty place of the page, or shutting its month puts it away. No day is
   tapped when the page opens; nothing is remembered between visits. A graph's own bubble is not touched by it.
8. **Nothing is entered on the page and nothing on it leads to the day.** *Asked: "only read". The week screen's way
   to a day is #455.*
9. **The tapped day is marked in the grid** by a filled pill around its number and its mark, in the accent colour on
   today, as drawn.
10. **The bubble stands above the day, and under it where there is no room above**, inside the card's width, and covers
    what it must. It never makes the page scroll.
11. The month lines, week lines, graph, Average and note cards say and do what they did.

### Assumptions, to be put to the owner at G4

- Today, due and not yet kept or declined, says "due today", and a total on such a day its sum so far.
- A note longer than six lines is cut in the bubble with "…"; its card below the calendar has it whole. A reason is
  never cut, since nothing else on the page says it.
- A total says its sum alone, never the single amounts, as everywhere in the app.
- Each row of the calendar grows to 44 pt so that a thumb meets the day it means, about 5 pt a row.
- Read aloud, a tapped day says the bubble's words after its own; the bubble is not a thing of its own.

## Terms landed in CONTEXT.md

None new. `spec-author` amends **Month calendar** ("Nothing in one takes a tap but its month's line") and, where it
says so, **Look-back** and **Shift**.

## Layout

Option C, "Bubble", chosen on 2026-12-28 from three at https://claude.ai/artifact/SPDMh4nqBDb4nRQrUd1NXQ.
The wireframe, from the designer; its figures are examples:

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

What the day was or held is said in semibold, its reason or a note in plain text, the date small and grey under it, on
the page's own background colour with a hairline border: the graph's bubble. Dates are "15 December 2026", as
everywhere on the page.

**The walk** is on a fresh install, light: a day declined with a reason, tapped; a day moved and the day it landed on,
one after the other; a total's short day; a number; a note of several lines; a day in the calendar's first row, whose
bubble stands under it. A `phone:` line: tapping quickly from day to day with the thumb, and scrolling with a bubble open.

## Facts the answers rest on

Found by a dispatched agent on the branch of #450 at ad6e01d, by reading and not by a run, not asked:

- **What stands behind a day.** `LookBack.Day` carries a date, a `DayReading` and `isToday`; the content has to be added.
  #450's design left the words a place between the grid and the week lines, which the bubble does not need.
- **A shift is known both ways** (`Commitment.swift:57`); a second one overwrites the first. A late keeping writes one too,
  marked in `keepings`, with the same words (`DayView.swift:182-187`). A decline made while waiting is held on the
  original due day.
- **A decline re-read under a later weekly quota** shows "not due" and is not counted, while the day screen still shows
  it declined. Rare, found by #450's reviewer; 6 decides it for the bubble.
- **A record in a gap, after a stop or before the kept-from day** is said nowhere, and no path in the app makes one.
- **A reason** is typed in a one-line field and trimmed; the record allows any length and line breaks. **A note** has any
  length and line breaks. **A number** can stand outside a range changed later.
- **The graph's bubble** (`LookBackView.swift:696-708, 914-945`): value over date, a tap within 22 pt, gone on the same point
  or empty space.
- **Sizes:** a cell is 44.4 pt wide on a 375 pt phone, 47 on 393, and about 39 pt high per row on the walk's pictures.
- **Shipped sentences that change or must be checked,** `look-back/spec.md`: "a look-back SHALL say no decline's reason"
  (about 1226); "A look-back SHALL say nothing of a shift itself, in no line and no word" (about 1061); "nothing at all
  wherever one era of its chain gives way to the next" (421); and #450's requirement on what a calendar day says in words.
- **What is computed when:** #450 forms a month's rows on being read. What a day holds need only be formed for the day
  tapped.

## Left open

None the owner needs to answer. The five assumptions above are said to them at G4, where each can be taken back.
