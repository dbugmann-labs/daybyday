# Grill — add-happening-month-calendar

*Nine questions over three rounds, the last the layout round, 2026-12-31 and 2027-01-01, on top of the owner's choice on the plan page of
2026-12-31 (B-108: "For happenings, I would like to have a month view just like for commitments (in the look-back
screen)", with the note "same as for other commitments: months should be collapsable, clicking on the day should
show the notes etc."). One fact agent, in two passes, on `origin/main` as #490 left it (ba41596).*

## Settled

1. **A month's line says how often it happened, as today.** "3 times", two on one day counting as two, and the
   count of all of them stays where it stands today, the heading between the months and the list ("19 times"). *Asked because a calendar marks days and the line
   could have counted those instead; the owner kept the count of times, so a line can say more than its calendar
   has marked days.*
2. **The list of occurrences stays, under the months.** Every occurrence newest first, each with its day, its time
   and its note, as the page says them today, with the month calendars above. *A note commitment's page is built
   the same way, its notes listed under its calendars; chosen over calendars alone and over a list inside each
   opened month.*
3. **A day it happened more than once says how many.** Its mark carries the number, so a busy day stands out
   without a tap. *The owner's choice against the recommendation, which was one mark whatever the number. How the
   number is drawn is the layout round's.*
4. **A tap on a day it did not happen on does nothing.** Only a day holding an occurrence can be tapped. *A
   happening is never due, so there is no "not due" to read out, which is what a commitment's empty day says.*
5. **A tap on a day it happened shows that day's occurrences, each with its time and its note, the note cut at two
   lines.** *Two lines is how the list's cards fold a note today, and the whole note is in the list below; chosen
   over six lines, which is a commitment's cut, and over the whole note.*
6. **Within a day they are read through the day, earliest first, and those with no time last.** *The owner's choice
   against the recommendation, which was the list's order. So the day's read-out and the list below run opposite
   ways, knowingly.*
7. **Carried from what is shipped, not asked.** The months run from the earliest occurrence's through the current
   one, newest first, a month with none said all the same ("0 times"). The newest month is the one open when the
   page opens, and which months are open is the shell's to hold, as for a commitment. A happening with nothing
   noted says its name and nothing else. Two occurrences at the same time of day keep the order they were noted
   in. Days away change nothing on a happening's page.
8. **Only the days after today are faded.** The days before the earliest occurrence look like any other day it
   did not happen on. *Asked at the layout round: a commitment's calendar fades the days before it is kept from,
   and a happening is not kept from a day, so the fade keeps its one meaning, not yet.*
9. **The mark is never green.** It is drawn in the text colour. *Green says kept (ADR-1045), and a happening is not
   kept. Told with the layout question and accepted with it.*
10. **An occurrence on a day after today is marked and can be tapped like any other**, so that day is not faded as
    the coming days around it are. *Not asked: the shipped spec allows such an occurrence, and 4 and 5 give it a
    mark and a tap. Raised by the designer.*
11. **The walk.** Three pictures: the page as it opens, the current month open and the list below; an older month
   opened, with a day that says "2" tapped; a happening with nothing noted. One thing on the phone: one of the
   owner's own happenings, its months opened and closed and a day tapped.

## Terms landed in CONTEXT.md

None new. The words are the ones `CONTEXT.md` already has: **happening**, **occurrence**, **look-back**, **month
calendar**. `CONTEXT.md` § *Look-back* says "A happening's page is as it was" in two places, which this Story makes
untrue; `spec-author` amends them.

## Layout

Option A, the counted dot, chosen from three at https://claude.ai/artifact/CP1gnL54FakFDa67jaKEuC, the designer's
recommendation: *it is the commitment's calendar as shipped, a dot under the day, the dark pill on the tapped day
and the bubble at the day, and only two things are new.* The number stands inside the dot, which grows from 11 to
15 pt, the row staying 44 pt high by the shipped metrics. The times stand in a column left of the notes, so a day
of four still reads as a list. What it costs: the bubble covers some days while it is open, as it does on a
commitment's page today. The title, "Since", the month lines, the count and the list are as shipped. `^^` is the
pill of the tapped day. The wireframe follows, verbatim from the designer.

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

## Left open

None. Every question the frontier raised was answered, and what was not asked is under 7 with where it comes from.
One assumption to check while writing, a fact and not a question: the backlog cut this Story on the assumption that
it writes in `happening`'s spec alone (`docs/backlog.md`, B-108). All five of a happening's look-back requirements
live there today and none of `look-back`'s names a happening. If the delta turns out to need `look-back` changed,
that is a stop: #491 also changes that spec and this Story would queue behind it.
