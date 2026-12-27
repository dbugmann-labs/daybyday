# Grill — quiet-the-rhythm

*Settled on the owner's answers of 2026-12-27 to the "next steps" proposal, at B-089's Feature grill
(one round, one fact agent). The layout round, two questions, is this Story's own.*

## Settled

1. **A quiet row says no rhythm.** Every day, a weekday set, every N days and a day of the month all go
   unsaid on the day screen. *On the sample day 6 of 10 rows said "Every day", on a screen where
   everything is due anyway.*
2. **Two things are still said, because they are news**: a weekly quota's standing ("2/5x a week"), and
   where a shifted row came from or went ("from Mon 21 Dec", "to Tue 1 Sep"). *The card the owner took
   named exactly these.*
3. **A switch in Settings brings the rhythm back, as every row says it today.** *The owner's condition:
   "I like this, but it should in my opinion be configurable, so it can be turned on if I want it added
   again."*
4. **It is off until a person turns it on, on a phone that updates as on a new one.** *"Turned on if I
   want it added again" puts the quiet row first.*
5. **It reaches the day screen and nothing else**, on every day that screen can show. Commitments, the
   change sheet and a look-back keep saying the rhythm. *The card says so of Commitments; the other two
   were never in question.*
6. **The switch is not in a copy**, so a restored phone starts quiet. *The birthday switch is the only
   precedent and `birthday/spec.md:250` keeps it out. Settled by that precedent and not asked.*
7. **A total's "37 of 140" is not a rhythm** and is said either way.
8. **The walk is four states, light, on a fresh install**: a day with the rhythm quiet, holding a quota
   row, a total and a shifted row; Settings with the switch; the same day with it on; Commitments, still
   saying every rhythm. **No `phone:` line**: nothing here needs a phone to prove.

## Terms landed in CONTEXT.md

None. *Rhythm* and *row* are there already.

## Facts the answers rest on

Found by a dispatched agent on `origin/main` at 4f13fb1, not asked:

- *A row gives back what a screen draws and what a tap makes* (`day-screen/spec.md:2043`) says "Every other
  row SHALL say its rhythm, kept or not". That sentence is what this Story changes.
- What makes two rows equal is a requirement of its own (`day-screen/spec.md:1843`), so a row that says
  less may change which rows are equal.
- The "from" and "to" words replace the rhythm in the same place (`DayView.swift:167-175`). A total says
  "X of Y" on a line of its own, and a declined row's reason stands under the name.
- Settings holds one switch today, Birthdays, kept in `birthday-switch.json` (`BirthdaySwitch.swift:30-36,
  138-150`). There is no general store for preferences and no `UserDefaults` anywhere.
- Settings is a sheet over the day screen, and the day screen reads its roster again when it closes
  (`ContentView.swift:982-989`).

## Layout

Option A for both halves, chosen on 2026-12-27 from three at https://claude.ai/artifact/F3Q4sECanuk7vP4rG281pR,
in one round of two questions. **On the row** the words that survive stay after the name, where the shipped
row draws them — *turning the switch on adds words to the other rows and moves nothing.* **In Settings** the
switch has a card of its own after Birthdays — *each switch keeps its own footer directly below it.* The
switch says "Rhythm" and its footer "Every commitment's rhythm, on the day screen."; both were in front of
the owner and neither was changed.

The wireframe, from the designer. The head, the week strip and the foot are the shipped ones and no part of
the choice; the bolt beside the one-off bar is left out of the drawing, not out of the app. `[x]` is the green
check, `(!)` the shipped no-slack mark, `>` the chevron and `~ ~` a faded row.

```
Day, rhythm off                          Settings
+--------------------------------------+ +--------------------------------------+
|                        [list | gear] | |                               [Done] |
| Wednesday                            | | Settings                             |
| Today, 23 December 2026              | | +----------------------------------+ |
| <  M21 T22 (W23) T24 F25 S26 S27  >  | | | Copy place       Pick a folder > | |
| +----------------------------------+ | | +----------------------------------+ |
| | Creatine                     [x] | | |   Pick a folder to keep a copy there.|
| | Magnesium                    [x] | | | +----------------------------------+ |
| | Gym - 2/5x a week            [x] | | | | Birthdays                  ( o ) | |
| | Yuno - 1/6x a week (!)           | | | +----------------------------------+ |
| | Protein                        > | | |   Birthdays from your phone's        |
| | 37 of 140                        | | |   calendar, on the day they fall.    |
| | Nails - from Mon 21 Dec          | | | +----------------------------------+ |
| | ~Contact Lenses - to Mon 28 Dec~ | | | | Rhythm                     ( o ) | |
| | Weight                         > | | | +----------------------------------+ |
| | Vitamin D                        | | |   Every commitment's rhythm, on the  |
| | Journal                        > | | |   day screen.                        |
| +----------------------------------+ | | Copy                                 |
| ( New one-off                      ) | | [Make a copy / Restore from a copy]  |
+--------------------------------------+ +--------------------------------------+
```

## Left open

None. Every question the frontier raised was answered, the layout last.
