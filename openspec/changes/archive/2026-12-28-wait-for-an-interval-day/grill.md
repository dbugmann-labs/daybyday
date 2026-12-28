# Grill — wait-for-an-interval-day

*Three questions at this Story grill, 2026-12-27, on top of the owner's answers to the "next steps" proposal
and B-092's Feature grill (one fact agent). The layout round is this Story's own.*

The example all through: "Contact Lenses", every 14 days, due on Thu 24 Dec, and today is Sat 26 Dec.

## Settled

1. **A due day of an every-N-days commitment that went by with nothing recorded waits on today.** Its row
   stands on today's page until the day is kept, declined, or the next due day comes. *`CONTEXT.md` §
   *Waiting day*. The owner turned a late row down on 2026-09-14 for a restart, and restart is gone.*
2. **At most one per commitment**, the latest due day before today. Once the next due day comes, the one
   before is let go. *So it never piles up.*
3. **The row says since when: "since Thu 24 Dec"**, where a shifted row says "from" or "to". It is news, so
   it is said whether the rhythm switch is on or off. *The words of the drawing the owner took.*
4. **Keeping it from that row records it on today and moves the due day to today**, in one act, by the
   shift rules that ship: Thu 24 Dec then says "to Sat 26 Dec", and the count runs on from today. The same
   for a number, a note and a total; for a total the first addition does it.
5. **Done on the day and only forgotten: go back and tick it there.** Keeping Thu 24 Dec on its own page ends
   the wait and leaves the count on the 24th. No entry for it in the long-press menu. *Asked. It works
   today, and it is nothing new to learn.*
6. **Unticking puts everything back.** The row waits again, "since Thu 24 Dec", and the due day is where it
   was, as if it had never been tapped. *Asked, because unticking a shifted day leaves its shift in place
   today. One wrong tap must not move the 14 days.* The same where a number, a note or a total's last
   addition is taken away again. A shift a person made by hand still stays when its day is unticked.
7. **Declining it from that row answers it, and the row leaves today.** Thu 24 Dec shows it declined with its
   reason, and it is taken back there. The count does not move. *Asked; the other choice left a skipped row
   standing for up to 13 days.* Taken back, it waits again.

8. **All of that holds on the day a hand shift had left, too.** A due day moved from Tue 8 Sep back to Sat 5 Sep and
   then missed waits on the 8th as it does on the 7th and the 9th: the row can be kept, declined and shifted, keeping
   it says "from Sat 5 Sep", and unticking it leaves the hand shift as it was, waiting again. *Not asked: 1, 4, 6 and
   7 decide it. The review found the first build drawing that row faded and taking no tick, 2026-12-28; told to the
   owner at the second G4. A due day moved one day earlier and missed meets it the very next day.*

9. **No change of rhythm may leave the record unreadable, and a record already left so is read again.** Found by the
   second review, 2026-12-28, and older than this Story: a due day moved onto today by seven days or more, the rhythm
   shortened to every 7 days the same day, and the day then ticked keeps a shift beside the record that the record
   store refuses, and with it every record of every commitment. Keeping a waiting day opens a second way in, with no
   hand shift: kept, shortened, unticked, kept or declined again. *Asked. The owner took the fix into this Story,
   against the recommendation of a Story of its own, and #446 merges with it. Nothing they entered is lost or refused
   for it: the change of rhythm, the tick and the shift all stand.*

10. **Nor may a corrected number.** Found while 9 was written, 2026-12-28, and shipped too: 72 typed under a range of
    40 to 150, the range widened to 40 to 200 the same day, and the 72 corrected to 180 keeps the old range beside the
    new number, and the record store refuses the whole record at the next opening. The corrected number carries the
    range it was typed under, and a file already so is read again. *Not asked: the owner's answer to 9 was that this
    kind of fix comes with #446. Put to them at the third G4, where they can take it out.*

## Taken as read, and told to nobody as a question

- **It stands on today's page only.** Swiped to any other day, a page says what it says now.
- **A weekday set and a weekly quota never wait**, and a day of the month is #447's.
- **A day that holds anything does not wait**, a total short of its target included: "nothing recorded" is
  what the entry says.
- **Its long-press menu offers what the due day's own does**, the days it can be shifted to and a decline.
- **Every N days with N = 1 never waits**, because its next due day is always today.
- **While days away cover today nothing waits**, and coming back starts the count again, as it does now.
- **A stopped commitment has nothing waiting**, and neither has the rhythm a commitment had before a change.
- **There is no start line**: a day that had already slipped when the app is updated waits from the first
  opening.
- **A look-back counts it as it counts any shifted day**: the day it was kept, and not the day it left.

## The walk

Four states, light, on a fresh install, whose own roster holds every-N-days commitments with slipped days:
today with a waiting row; the same day after it is kept; the day it came from after that; today after a
second one is declined, its row gone. No `phone:` line.

## Terms landed in CONTEXT.md

None. *Waiting day* landed at the Feature grill, and its entry says what is settled here except for
answers 5 to 7, which are for this Story's delta to add.

## Facts the answers rest on

Found by a dispatched agent on `origin/main` at 5d9f5ba, not asked:

- A due day of every N days may be shifted to a free day fewer than N days either side
  (`commitment/spec.md:7767-7775`, `Roster.swift:990-1037`), and the count runs on from the day it lands on
  (`commitment/spec.md:7530`, `Commitment.swift:137-170`). The latest due day before today with nothing
  recorded can therefore reach today, unless days away cover today or the commitment is stopped.
- A tick never moves the count, because `isDue` reads no record (`Commitment.swift:151-170`). A past day can be
  kept or declined on its own page today (`DayView.swift:155-160, 192-355`).
- Unticking removes the record alone and leaves the shift (`DayScreen.swift:1101-1102`). No shipped action
  shifts and records in one act, and a shift has no way back when a later write fails. The shift has to
  come first, since a tick on a day that is not due is refused (`record/spec.md:1074`). Two-place writes that
  put themselves back exist: a deletion (`commitment/spec.md:2436`) and `SaveInProgress.swift`.
- A tick keeps in one tap; a number, a note and a total open an entry (`ContentView.swift:2110-2125`).
- No function answers "the latest due day before today"; `isDue(on:)` and `Roster.groups(on:recordedIn:)`
  are the pieces.
- **What a waiting row meets.** `day-screen/spec.md`: 6646-6648 (one row for each commitment due on that date
  "and none for any other"), 6692, 6943, 7753, 7767 (fixtures with an unkept every-N day before today), 1769
  and 1772 (every change is made on the day shown, a shift the one that reaches another), 2410 (a row offers
  the tick of its commitment on its day view's date), 1843 (what makes a row), 2043 (what it says), 4867,
  6871, 6952. `record/spec.md`: 1074. `schedule/spec.md`: 372. `look-back/spec.md`: 1005, 1140. The week
  strip reads neither the record nor the rows (`day-screen/spec.md:5712`).
- A new today is noticed when the app comes to the front (`ContentView.swift:973-986`, `day-screen/spec.md:2746`),
  and nothing watches for midnight.

## Layout

Option C, chosen on 2026-12-27 from three at https://claude.ai/artifact/HNLuZUP4Cw3aLmTxxfhx95, in one round of
one question and against the recommendation, which was A, the words alone. **The waiting row stands in its
commitment's usual place, says "since Thu 24 Dec" in the small grey words a shifted row uses, and carries a
small clock after them**, in the name's colour, where the shipped "!" follows a weekly count. The same with the
rhythm switch on. *The owner wants it to stand out, with the switch on as well; the drawing they first took had
the words in bold.*

**Read aloud, the clock says "Waiting"**, as the "!" says "Needed today". *Taken as read from this file's own
term and told to the owner, not asked.* A row never carries both, since a weekly quota does not wait.

Where the row stands was no choice: rows keep the order handed over (`day-screen/spec.md:2531`, ADR-1037), and
the words' place after the name was #445's layout round.

The wireframe, from the designer. `(clock)` is the new mark and `(!)` the shipped one, `~ ~` a kept, struck
name, `[x]` the green check, `>` the chevron. The bolt beside the one-off bar is left out of the drawing.

```
+--------------------------------------+
|                        [list | gear] |
| Saturday                             |
| Today, 26 December 2026              |
| <  M21 T22 W23 T24 F25 (S26) S27  >  |
| +----------------------------------+ |
| | ~Creatine~                   [x] | |
| | Magnesium                        | |
| | Nails - from Fri 25 Dec          | |
| | Contact Lenses - since Thu 24 Dec (clock)
| | ~Gym~ - 4/5x a week          [x] | |
| | Yuno - 3/5x a week (!)           | |
| | Weight                         > | |
| | Protein                        > | |
| | 37 of 140                        | |
| +----------------------------------+ |
| ( New one-off                      ) |
+--------------------------------------+
```

Rhythm on adds "- Every day" to Creatine, Magnesium, Weight and Protein, and changes nothing else.

## Left open

None. The three answers and the layout settle what a person sees. How the shift and the record become one act
that is wholly kept or wholly not, and how unticking knows that the move was the tick's and not a person's, are
the delta's and `design.md`'s to decide.
