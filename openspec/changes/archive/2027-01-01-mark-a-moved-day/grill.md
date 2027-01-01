# Grill — mark-a-moved-day

*Seven questions over two rounds, the second the layout round, 2027-01-01, on top of the owner's choice on the plan page of 2026-12-31 (B-107:
"Month calendar: i like the fact that it shows "to …" and "from …" - but can you please think about whether
another indication should be made so the shift is clear with icons? (e.g. some icon on the original day, where
"to …" is shown upon clicking)?", decided as a sign on the original day only). One fact agent on `origin/main`
at 97b6f01.*

## Settled

1. **The sign stands on the day a due day was shifted away from, and on that day only.** The day it landed on
   gets nothing new: it keeps its mark and its "from …" on a tap. *The owner's choice on the plan page, between
   the original day alone and both days.*
2. **The Week screen shows it too.** What the month calendar says of a day the week says as well, as the `week`
   spec has it, so the faint dot the week draws on such a day today gives way to the sign. *Asked because the
   week's columns are narrow and the rule could have been cut back to the calendar; the owner kept one rule for
   both screens.*
3. **A shifted day still to come carries the sign too.** A day after today that a due day was shifted away from
   shows the sign, and stays faded and untappable like the coming days around it. *Asked because a coming day
   says nothing today and has no read-out; the owner wants a move planned ahead to be visible before its day
   comes. So the sign is said of more days than a tap says "to …" of.*
4. **Where two days in a row each say "to …", both carry the sign.** A person's shift from Monday to Wednesday
   and then a keeping's from Wednesday to Friday leaves Monday and Wednesday both reading "to …", and both show
   the sign. *One rule, every day a tap says "to …" of, over marking only where the due day first stood.*
5. **Carried from what is shipped, not asked.** A shift taken back leaves no shift and so no sign. Where a
   person shifts a shifted day on, the first day stays the one it left and the day between says nothing, so it
   has no sign. A weekly quota has no due day to shift. A number's, a total's and a note's calendar show the
   sign as a tick's does. The read-outs keep their words, "to Wed 16 Dec" and "from Tue 15 Dec", and what is
   read aloud is unchanged. The look-back's lines, counts, outcomes and graphs still say no shift.
6. **The sign says which way the due day went.** It points later for a day shifted to a later day and earlier
   for one shifted to an earlier day. *Asked at the layout round, once an arrow was chosen: an arrow that always
   pointed one way would be wrong on a day shifted earlier, which the shipped spec has scenarios for.*
7. **On the Week screen a coming day's sign is faded, as in the calendar.** The week fades nothing else and its
   column keeps its tap. *Asked at the layout round: 3 said "faded and untappable like the coming days around
   it", which describes the calendar and not the week, where a coming day is an empty cell today.*
8. **The walk.** Four pictures: a month with a shifted day showing the sign; the same day tapped, "to …" in its
   bubble; the Week screen with that day; and the case of 4, a due day shifted from a Monday to the Wednesday
   and then kept on the Friday, with both days showing the sign. One thing on the phone: the owner shifts one of
   their own due days and finds it in the calendar. *The fourth picture is the owner's own addition to the
   recommended three.*

## Terms landed in CONTEXT.md

None new. **Shift**, **read-out**, **month calendar** and **a keeping's shift** are there. `CONTEXT.md` § *Shift*
says, as amended on 2026-12-28, that a look-back says a shift in one place, the two days' read-outs; this Story
makes that untrue of the day it left, and `spec-author` amends it.

## Layout

Option A, the arrow, chosen from three at https://claude.ai/artifact/XaCrNa1LD2PmFUbwAeXX9o, the designer's
recommendation: *a plain grey arrow in the slot every mark already uses, drawn with the missed ring's stroke. No
other mark on either screen looks like it, so it is told apart by shape alone, as ADR-1045 has marks, and two in a
row read as a path: arrow, arrow, green.* The sign is in the secondary grey, never the accent, which says today or
a target. It replaces nothing but an empty slot or the week's faint dot, because a day a shift left is always not
due. 11 pt on the calendar, 14 pt in the week. The wireframe follows, verbatim from the designer.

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

## Left open

None. Two facts for the writing, not questions: the shipped requirement "A look-back counts a
shifted due day where it landed, and the day it came from not at all" holds the sentence "A look-back SHALL say
a shift itself in its two days' read-outs alone", which this Story reverses for the day it left; and ADR-1045
says, on 2026-12-28, that "a day that is merely not due carries no mark and does not fade", which a shifted day
is no longer covered by. #492 (`add-happening-month-calendar`, PR #498) changes the same two source files,
`LookBackMonths.swift` and `LookBackMonth.swift`, and no spec this Story changes; whichever lands second rebases.
