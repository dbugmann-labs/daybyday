# Grill — fold-a-finished-group

*One round with the layout, 2026-12-29, on top of the card the owner accepted on 2026-12-24 and the Feature grill of 2026-12-27 (one fact agent on
`main`, one designer).*

## Settled

1. **The next time the app is opened, a group in which nothing is left to do is one line**: its heading, a check, and a small arrow. Nothing moves while the
   person is ticking. *Accepted card.*
2. **Nothing is left to do** when each row is kept, declined, moved to another day, or of a weekly goal already reached. A total short of its target, a number
   or note not entered, a waiting row and an open tick are left to do. *Feature grill.*
3. **A tap on the line unfolds it, a tap on the heading folds it again.** Unfolded by hand it stays so until the app is opened the next time.
4. **With something left to do in it again** (a tick taken back, a commitment put into it under Lists) a group stands open.
5. **Groups are the commitments' categories.** Rows with no category have no heading and never fold; nor do one-offs, birthdays and happenings.
6. **The folded line is the grey heading alone, with no card**: the check after the name, the blue arrow **at the very right edge**, where a number's and a total's
   row has its own, and of that look. *Asked: layout A, the arrow's place the owner's own change.* Open, a group that can be folded shows the arrow in the same place,
   pointing down, and no check.
7. **The check is green**, also where a row was declined or moved. *Asked, against the recommendation of grey.*
8. **No count, no fraction and no word of praise.** *Accepted card.*

### Assumptions, to be put to the owner at G4

- Today alone folds; a past day and one to come show every row, as now.
- "Opened" is launched, or come back to after the app was really left; the Control Centre or a glance at a notification is not. Nothing folds while a sheet, a
  question or an entry is open.
- A group finished just now shows its arrow at once and can be folded by hand; until then nothing moves.
- A look at another day or another tab and back leaves every group as it was.
- What is folded is not kept: after a launch every finished group of today is folded, one unfolded by hand before it too.

## Terms landed in CONTEXT.md

`spec-author` adds what this Story needs under **Category** or **Day screen**: a **finished** group and a **folded** one, with 2, 4 and the first two assumptions; and
amends ADR-1045 with 7: green, there the sign of a kept row alone, is here also the sign of a group with nothing left to do.

## Layout

Option A of three at https://claude.ai/artifact/HPxFCn7MFVuPgJpZ66q7w6, "Heading line", chosen on 2026-12-29 with the owner's change: "I want the small blue arrow to sit at the
very right if possible, as it does for number / total commitments".

```
folded                          open, nothing left to do         something left to do
 Supplements (v)          >      Supplements              ⌄       Sport
                                [ Creatine (struck)    v  ]      [ Gym (struck)        v  ]
 Sport                          [ Magnesium (struck)   v  ]      [ Yuno - 3/5x a week     ]
[ Gym (struck)        v  ]
```

`(v)` is a green check in the heading's size. A folded group of three rows saves 152 pt. Rows without a heading under a folded line get 24 pt of air. A tap slides
the rows, at once under Reduce Motion; on opening nothing is seen to move. The whole line takes the tap.

**The walk** is on a fresh install, light, whose day-one commitments have no category: it puts some into two first. Then: the day with one group finished, still open, its arrow
there; the day after the app was left and opened, that group folded; unfolded by a tap; the largest text. A `phone:` line: leaving and coming back by the home gesture, by the lock button and through the Control
Centre.

## Facts the answers rest on

Found by a dispatched agent on `main` at c54ccf5, by reading, not asked:

- **Nothing in the Kit says "finished".** `isKept` and `isDeclined` are public on a row, moved away and the quota's standing are internal. A reached quota's unticked row says
  "3/3x a week" and still offers its entry; a row moved away stays, saying "to Thu 17 Dec".
- **The day view is formed anew after every change**, so what was finished at the opening has to be held beside it.
- **`.active` also fires after the Control Centre** (`ContentView.swift`, where `shown` is told): "really left" is the background phase.
- **The two days beside the shown one are drawn during a swipe** by views of their own: today, seen beside yesterday, has to be drawn folded as it will land.

## Left open

- For `spec-author`, in `design.md`: where the Kit holds what is folded, so that the rules above are tested at the seam and the shell only draws.
