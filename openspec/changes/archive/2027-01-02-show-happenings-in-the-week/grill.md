# Grill — show-happenings-in-the-week

*Seven questions over two rounds, the second the layout round, 2027-01-01, with Settled 4 changed by the owner at G7
on 2027-01-02, on top of the owner's choice on the plan page
of 2026-12-31 (B-109: "Also, happenings should be shown in the weekly view", with one-offs and birthdays staying
off the week). One fact agent, on `origin/main` as #492 left it (daea856), which holds a happening's month
calendars (#492) and the column that opens its day (#455).*

## Settled

1. **A happening has a line in a week only where it was noted in that week.** A week it did not happen in has no
   line for it, and a week in which none happened has no happenings at all. *Asked because a commitment keeps its
   line in a week where nothing was kept; a happening is not owed, so its absence is not a miss to show. Chosen
   over a line for every happening in every week.*
2. **The happening lines stand in a group of their own at the foot of the week, headed "Happenings".** After every
   commitment group, the one without a category included, and in the order the happenings were made, which is
   the order of the day screen's card and of Lists. *Chosen over the foot without a heading, and over the head of
   the week.*
3. **A tap on a happening's mark opens that day, as every other mark of the week does.** One rule for a column,
   whatever line the finger lands on (#455). *Chosen over a bubble with the day's times and notes, which would
   make one kind of line behave unlike the rest; the day screen's row has the times, and a tap there the notes.*
4. **A happening's line says no total for the week: its name, and its marks.** Nothing after the name, drawn or
   spoken; how often it came on one day is said by that day's mark alone (Settled 6). *Changed by the owner at G7
   on 2027-01-02, having seen the walk: "the '3x' that I decided besides the name is not needed, I want it
   removed." On 2027-01-01 they had chosen "3x" after the name, small and grey, against the recommendation of no
   figure. ADR-1045's sentence of 2026-12-27, that the week screen says no total, therefore holds for a
   happening's line without exception.*
5. **The week pages back to the earlier of the two: the day the earliest commitment is kept from, or the earliest
   occurrence of any happening.** So no noted occurrence is out of the week's reach, and a week before every
   commitment holds the "Happenings" group and nothing else. *Asked because an occurrence can be noted on any
   past day, so one can lie before the week the screen stops at today. Chosen over leaving the stop where it is.*
6. **Carried from what is shipped, not asked.**
   - A stopped happening keeps its line in the weeks it was noted in, as a stopped commitment keeps its own; a
     deleted one has no occurrence left and so no line.
   - A day of the week it did not happen on says nothing of it, and a day it happened on is marked wherever the
     occurrence lies, a day after today included, as its month calendar marks it (#492, Settled 10).
   - The mark is never green: green says kept, and a happening is not kept (ADR-1045, #492). A day it happened
     more than once says how many (#492, Settled 3). How the mark is drawn in the week's narrow column is the
     layout round's.
   - One-offs and birthdays stay off the week (`add-week-screen`, Settled 8, now reversed for happenings alone).
   - Nothing of the commitment lines changes: their groups, their order, their marks, a quota's figure, the
     title, and the column that opens its day.
7. **The walk is three pictures and one step on the phone.**
   - A week in which a happening was noted once on one day and twice on another: its line under "Happenings",
     its marks under those two days, and nothing after its name.
   - A week in which nothing happened: no "Happenings" group at all.
   - The first picture at the largest accessibility text size.
   - `phone:` the owner's own current week shows their own happenings.
   *Chosen over the same with a fourth picture in dark, and over the first two alone. Dark is the reviewer's to
   look at.*

## Terms landed in CONTEXT.md

None by the grill. No new thing was named: the week gains a group of lines for a thing that has its entry
(**Happening**, **Occurrence**). `spec-author` amends § *Week screen* to say the group and its heading.

## Layout

Option A, **Counted dot**, chosen from three at https://claude.ai/artifact/CAv1iTJD6QxJGY7gxkeoW5 — *it is the
sign the owner chose for a happening's own month calendar (#492), so one sign means the same in both places, and
the text colour keeps it clearly apart from the green of a kept day. Chosen over a number alone, which reads like
the dates at the head of the columns, and over a number beside a dot of one size, where "10" reaches into the next
day.* A day it happened once has a dot in the text colour, the 14 pt of the kept and missed marks beside it; a day
it happened more than once has a larger dot, 19 pt, with the number inside, which fits the 34 pt column and the
38 pt line. A day it did not happen has nothing. Accepted with it: two dot sizes stand in one line, and the number
inside stays small at the largest text size, because the week's marks do not grow today.

The wireframe follows, verbatim from the designer (`K` kept, `o` missed, `-` declined, `.` not due; F is today,
its column banded).

```
A. Counted dot
 <       28 Dec 2026 – 3 Jan 2027       >
                  M   T   W   T  |F|  S   S
                 28  29  30  31  |1|  2   3
 ------------------------------------------
 Supplements
 Creatine         K   K   K   K  |K|
 Magnesium        o   K   K   -  |K|
 ------------------------------------------
 Sport
 Gym              K   .   K   .  |K|
 Run              .   K   .   o  |.|
 Yuno 3/5         K   .   K   K  |.|
 ------------------------------------------
 Happenings
 Kopfweh              *      (2) | |          *   = dot in the text colour, once
 Augenmigräne                    |*|          (n) = larger dot, number inside it
   days it did not happen: nothing
   largest text: marks on a line under the name, same size
```

The designer's note for the shell: the existing `TimesMark` (`LookBackMonths.swift`) can draw this, but it draws
its number in the colour of a grouped card (`secondarySystemGroupedBackground`). The week's page is plain
`systemBackground`, so in dark the number would come out dark grey instead of black unless the mark is told the
page it stands on. The mockup uses the page's own background.

## Left open

None of the owner's. Two things are `spec-author`'s to word from facts, not preferences:

- What an early week says that holds happenings and no commitment, and what a week says that holds neither. The
  shell says "No commitments this week." today for a week with no group (`WeekView.swift`), and the `week` spec
  has no sentence for it.
- #491 (`mark-a-moved-day`, PR #499, approved and being rebased) changes `WeekView.swift` and the week's `Mark`
  as well. Its arrow is a mark of a commitment's line and this Story adds lines of another kind, so the two
  should not meet in a requirement; whichever lands second rebases.
