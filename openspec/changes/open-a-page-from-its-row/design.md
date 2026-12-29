## Context

See `proposal.md` § *Why* and `grill.md`, whose eight answers this delta is written on. What the shape turns
on was read off the code, off a scratch copy of the Kit in which all fourteen scenarios passed, and off a
throw-away build on an iOS 27.0 simulator with the Week tab, the Meals page and the new head merged into it:

- **A row does not give back its commitment**, by requirement, so the shell cannot ask any screen about it.
- **Only a commitments screen answers a look-back and changes a commitment**, and it catches up with its
  places before every change (ADR-1071). Several may be open at once.
- **A commitment is its identity alone**, so a day view or a list on which only a name changed compares equal,
  and what has read it is not told. Under Lists the page went on saying "Creatine" after it was renamed.
- **The change sheet puts an old name back.** Handed a commitment read before a rename, a rhythm change writes
  the new era under the old name, and the sheet is titled with it. Today the list always hands a fresh one; an
  open page would not.
- **With a menu on every row** a tap still ticks and unticks, and a long press on a kept row changes nothing.
- **The pushed page keeps the day's place**: scrolled to its end, the list stood at the same point after the
  arrow, the edge swipe, Day tapped again, and a turn through Lists.

## Goals / Non-Goals

**Goals:** whatever the page changes is right everywhere the person looks next; every rule that a test can
catch is the Kit's; the menu and the page as drawn.

**Non-Goals:** no look-back on one-offs, birthdays, happenings or the Week tab; nothing entered on a day from
the page; no stop or delete there; no change to what the sheet allows; no pencil on a happening's page.

## Decisions

### The seam

```swift
public struct LookBackPage { public let screen: CommitmentsScreen; public let commitment: Commitment }  // DayScreen
public func offersLookBack(for row: DayView.Row) -> Bool  // DayScreen
public func lookBackPage(for row: DayView.Row) -> LookBackPage?  // DayScreen
```

`DayScreen.returnedTo(from:)`, `CommitmentsScreen.change(…)` and `CommitmentsScreen.returnedTo()` keep their
signatures. Telling is driven with `withObservationTracking`, as `CommitmentsScreenReturnedToTests.swift` does.

### The day screen opens a commitments screen of its own for the page

As `birthdaysScreen()` does for the Birthdays page: it alone knows the today and all its places. That screen
already looks back, changes and refuses, and nothing new has to be written.
- *Rejected:* `DayScreen` answering the look-back and keeping the change itself — a second copy of every refusal.
- *Rejected:* the commitments screen of Lists, shared — it exists only while a page stands there, its refusals
  would show on both tabs, and #448 settled that no screen or store is shared.

ADR-1071 needs no new guard: from the page only the roster is written, by a screen that already catches up. No
ADR is owed, since this follows 1071 and 1026 and takes nothing back.

### Whether a row offers it is asked of the Kit

A row of a neighbouring day must not open a page, and where the record cannot be read the page would be blank.
`offersLookBack` is asked for every row on every redraw, so it reads the rows and the record's state and nothing
else; `lookBackPage` opens files and is asked on the tap alone.

### Told to read again

Both screens say so through `withMutation(keyPath:)` on what was read, whether or not it compares equal, as
`CommitmentsScreen.returnedTo()` does for look-backs since #448. The day's rows did redraw in the trial, but only
because each row also asks about its menu; the rule holds without that accident.
- *Rejected:* making a row's name part of what it is — *A row is its commitment, its date and what that day holds*
  was settled so on purpose, and a rename would drop a notice told on the row.

### A change starts from the roster's own entry

`change` forms the new era from the entry it has just looked up, not from the commitment it was handed.

### The shell

- **The menu** is attached where `offersLookBack` says so: reason, then shift and decline, then "Look back" in a
  section of its own. The system draws the lines, and none where a section is alone.
- **The Day tab's stack gets a path** that holds at most one page. Opening it first does what choosing another tab
  does: a one-off being typed is committed and the day swipe settled.
- **`LookBackView` gets the pencil**, labelled "Edit" as the swipe's is and absent where no look-back is answered,
  and is handed what to do once its sheet has closed: on Day, `screen.returnedTo()`, so the day is right before the
  edge swipe uncovers it; under Lists, nothing.
- **`CommitmentSheet` loses `private`** and stays in `CommitmentsView.swift` with its helpers: one sheet, opened from
  two places. Its title takes the name its own field starts from.
- `CommitmentsView.body` no longer reads `sheetTarget` to be redrawn; the Kit tells it. The other three stay read.

### When the page goes

| What happens | What the shell does |
|---|---|
| Day tapped again | empties the path; a second tap goes to today, as now |
| Day chosen | tells the day screen, then the page's screen, that it is returned to; empties the path where no look-back is answered |
| Shown on a later day, nothing open | `shown` answers yes: tab to Day, path emptied |
| Shown otherwise | tells the page's screen the day, as Lists' screens are; empties the path where nothing is open and no look-back is answered |

A page on Day is **another page** to `DayScreen.Open`: with a sheet or a bubble open over it, `whatIsOpen()` answers
`overAnotherPage`, so both stand and the day under them moves on to today. `overTheDay` is only for an empty path.

### Migration

None — no form of any file changes, and nothing new is stored.

### What the shell draws

Option B of three, "Look back" last and with symbols by the owner's change, chosen at the layout round from
https://claude.ai/artifact/Q82VJFQjAUNUJKbYhRcssi.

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

Symbols: `calendar` Look back, `arrow.right` Shift to, `minus` Decline, `text.bubble` Reason,
`arrow.uturn.backward` Take back, and the swipe's `pencil`. The reason stays words that take no tap.

## Risks / Trade-offs

- **Where the record cannot be read a row has no menu**, so a long press there is still a tap; the tick is then
  refused and said so, as today.
- **A row can be gone on the way back**, when the new rhythm does not name the day shown. That is what was asked.
- **Three screens can stand over the same places.** The scenarios that change in turn are what holds them together.
- **The Purpose of `look-back`** still says the page is reached from the commitments screen and "enters nothing". Only
  `/opsx:archive` writes that file and a delta cannot change a Purpose. Known gap, as at #448.
- **Not tried on a simulator:** a restore while a page stands on Day (the Kit's part passed), and iOS 27.1.

## Open Questions

None. `grill.md` left one, which screen of the Kit answers the look-back: decided above. Its four assumptions are put
to the owner at G4, with one of this delta's: no "Look back" where the record cannot be read.
