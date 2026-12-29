# Grill — open-a-page-from-its-row

*One round with the layout, 2026-12-29, on top of the card the owner accepted on 2026-12-24 and the grill of `move-to-tabs`
(#448) (one fact agent on `main` at c54ccf5 and on #451's branch, one designer).*

## Settled

1. **A long press on a commitment's row on Day offers "Look back"**, on every such row and in every state: open, kept, declined, moved
   to another day, a weekly quota's, waiting, on a past day and on one to come. *Accepted card.* One-offs, birthdays and happenings do not have it.
2. **It is the last entry, under a line, and every entry of that menu gets a symbol.** Where it is the only one it stands without the line.
   *Asked: layout B, with "Look back" last instead of first, the owner's own change.*
3. **It opens the commitment's page on the Day tab**, the page reached from Commitments; its back arrow leads to the day, where it stood.
4. **The page says what it says from Commitments**, as of the real today, whichever day's row it was opened from, and for a commitment
   changed or stopped since.
5. **The page gets a pencil at the top right**, which opens the sheet already known, "Change Gym", from both ways in. The swipe on Commitments stays.
   *Accepted card; the pencil asked with 2.* For a stopped commitment the sheet allows what it allows today.
6. **Saved, the page says the new name, rhythm and facts at once, and so does the day** on the way back, and Commitments under Lists.
7. **Day tapped again with the page open leads back to the day**, as Lists tapped again leads back to its menu. On a later day the app stands on Day, on
   today, and the page is gone, unless a sheet or a question is open. *#448's rules, carried on.*
8. Nothing is entered on a day from the page, and nothing on it leads to a day (#451).

### Assumptions, to be put to the owner at G4

- A page may stand open on Day and another under Lists at once; each shows what the other changed when its tab is chosen.
- Deleted under Lists while its page stands on Day, a commitment takes the page with it: Day shows the day.
- A long press on a row that had no menu (a kept one, a weekly quota's) no longer ticks or unticks it, since it now has one.
- The menu of a one-off, "Remove", stays as it is.

## Terms landed in CONTEXT.md

None new. `spec-author` amends **Look-back** ("reached from a commitment on the commitments screen … that shows and enters nothing": it is reached from the
day too, and a commitment can be changed from it, though nothing is entered on a day), and **Day screen** or **Row** where they name what a long press offers.

## Layout

Option B of three at https://claude.ai/artifact/Q82VJFQjAUNUJKbYhRcssi, chosen on 2026-12-29 with one change by the owner: "Last, with symbols (instead of first)".

```
 Sport
[ Run                 ]      Kept, quota:   [cal] Look back
   .------------------.
   | [->] Shift to  > |      Declined:      Sore knee
   | [-]  Decline     |                     ---------------
   |------------------|                     [bubble] Reason
   | [cal] Look back  |                     [undo] Take back (red)
   '------------------'                     ---------------
                                            [cal] Look back
The page, on Day:
 (<)                    (pencil)
 Run
 ...
 ( Day* | Week | Lists )
```

Symbols: `calendar` Look back, `arrow.right` Shift to, `minus` Decline, `text.bubble` Reason, `arrow.uturn.backward` Take back; the pencil is the one the swipe
on Commitments shows. The reason stands as today, as words that take no tap.

**The walk** is on a fresh install, light: the menu on an open row, on a kept one, on a weekly quota's and on a declined one with a reason; the page on the Day tab with its
pencil; the sheet; the page and then the day after a rename. A `phone:` line: long presses with the thumb on kept and open rows, and the way back by a swipe from the edge.

## Facts the answers rest on

Found by a dispatched agent by reading, not by a run, not asked:

- **What the shell knows of a row**: `DayView.Row` holds its commitment and date, both internal to the Kit. `DayScreen` has no look-back; only
  `CommitmentsScreen.lookBack(at:)` does, which finds the newest entry by identity and reads as of the day that screen was opened or shown with.
- **Day's navigation stack has no path** and is never pushed today. Day tapped again pops nothing. What is open is asked of sheets and questions alone
  (`whatIsOpen()`), not of pages: today a later day would move under a pushed page.
- **The sheet** is private to `CommitmentsView.swift` and takes a commitments screen; it asks no question after saving, it only refuses, and stays open. A kind never
  changes. Closing it does not draw the page under it again by itself (measured), so the page needs a trigger of its own.
- **The day's rows** follow a change on the roster only through `DayScreen.returnedTo()`. Two rows compare equal where their commitments have one identity, so
  a rename can stay unseen on the screen (#303 met this).
- **Two screens over one roster** read again before they write (ADR-1071).
- **A long press on a row without a menu ticks it** when the finger lifts (`docs/open-questions.md`): this Story ends that for commitments.
- **The two days beside the shown one** are drawn during a swipe and carry no menu.
- **Shipped words that turn false**: the Purpose of `look-back` and `CONTEXT.md` *Look-back* say it is reached from the commitments screen and "enters nothing".

## Left open

- For `spec-author`, in `design.md`: which screen of the Kit answers the look-back and holds the change on the Day tab, so that ADR-1071 holds with one more
  screen alive over the roster and the record.
