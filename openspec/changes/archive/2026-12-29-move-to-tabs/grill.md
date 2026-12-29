# Grill — move-to-tabs

*A layout round and two rounds of questions, 2026-12-28, on top of the drawing with tabs the owner accepted on
2026-12-24 and B-095's Feature grill (one fact agent on `origin/main` at 73ac694).*

## Settled

1. **Two tabs stand at the foot, Day and Lists, and the icons at the top of the day screen go.** Week joins them
   between the two with #454. Nothing on the bar counts or nags: no badge. *B-095.*
2. **Lists opens on a menu**, titled "Lists": Commitments, Birthdays, Happenings, Days away, and in a card of its
   own Settings. *Asked, layout B, "at once, as drawn", over a first step that left the last two on Commitments.*
3. **Happenings and Days away leave the foot of Commitments and get a page each**, whole: every act, word,
   question and refusal they have today goes with them.
4. **On those two pages a new entry is made by a plus at the top right**, as on Commitments; the rows
   "New happening" and "New days away" go. *Asked, against the recommendation: all lists look alike.*
5. **Each tab keeps its place.** Back on Lists, the page left there still stands, with fresh data; tapping Lists
   while in it goes to the menu. *Asked.*
6. **Nothing entered on one tab is lost or undone by the other.** A tick, a number, a shift, a decline, a noted
   happening or a one-off made on Day, and a change made under Lists, each hold whatever is then done on the other
   tab, and each shows what the other changed as soon as it is chosen. *Not a preference: today only one of the two
   screens can be used at a time, and each writes whole files from what it read when it opened.*
7. **The Day tab returns to the day that was open.** Tapped again while on Day it goes to today, as the `Today`
   button does; on today it scrolls the list to its top. *Asked.*
8. **Opened again on a later day, the app stands on Day, on today**, whichever tab and day it was left on; on the
   same day it stands where it was. *Asked. Today a commitments page left open stays, and so does a past day.*
9. **"New one-off" stays on Day alone, above the bar**, with its bolt; the bar stays while a list scrolls, and
   sheets and the keyboard cover it. Pushed pages keep the bar.
10. **Settings stays a sheet**, opened from its row, and holds what it holds.
11. **Swiping between days, the week strip, the head and every row stay as they are.** The head's size and the
    `Today` button are the next chore's (`shrink-the-head`), not this Story's.

### Assumptions, to be put to the owner at G4

- The Birthdays row is absent while birthdays are off, as the gift icon is. Present ideas stay behind Birthdays.
- A sheet still open on a later day stays open, and so does the page under it: 8 throws away nothing typed.
- Leaving Commitments by the bar ends its reorder mode, as leaving it does today.
- Text standing in "New one-off" when Lists is tapped becomes a one-off, as when the field is left today.
- An empty Days away page says "No days away yet.", as Happenings says "No happenings yet."
- VoiceOver says the system's own words for a tab.

## Terms landed in CONTEXT.md

**Lists** — the tab, and the menu it opens on, from which every screen but the day screen is reached.
`spec-author` lands it and amends what is no longer so: *Settings* and *Birthdays screen*, each "reached from the
day screen", and *Happening* and its look-back, "on the commitments screen".

## Layout

Option B, "Menu of lists", chosen on 2026-12-28 from three at https://claude.ai/artifact/Ft3jhMzE8JnQx8fSVLejsp.
The wireframe, from the designer; the last two pages follow answer 4 and were not drawn there:

```
Day                 Lists               Birthdays            Happenings / Days away
                                        (<)                  (<)              (+)
Monday              Lists               Birthdays            Happenings
Today, 28 Dec...    | Commitments  >|   Kate Bell...   >     | Haircut         >|
< M T W T F S S >   | Birthdays    >|   ...                  ...
groups...           | Happenings   >|   (Search)
(New one-off)(bolt) | Days away    >|
  [Day|Lists]       | Settings      |     [Day|Lists]          [Day|Lists]
                      [Day|Lists]
```

Tabs: `checkmark` "Day", `list.bullet` "Lists"; the system's own bar. The menu's rows carry a symbol in the accent
colour: `list.bullet`, `gift`, `bolt`, `suitcase`, and `gearshape` for Settings, whose row has no chevron because
it opens a sheet. Scrolled, nothing moves.

**The walk** is on a fresh install, light: Day on today with the bar; the menu; Commitments with the bar and
nothing below its lists; Happenings and Days away, each empty and with one entry; typing a one-off, the keyboard
up; a tick made on Day seen on the page left open under Lists. `phone:` lines: swiping between days and between
tabs, the Birthdays row and its page, and opening the app on the next morning after leaving it on Lists.

## Facts the answers rest on

Found by a dispatched agent on `origin/main` at 73ac694, not asked, by reading and not by a run:

- **6 is where data can go.** `CommitmentsScreen` and `DayScreen` each hold their stores in memory and write whole
  files (`RosterStore.swift:178-187`, `RecordStore.swift:282-294`, `HappeningStore.swift:166-174`). A page alive
  under Lists while Day is ticked would write the tick away with its next change, and the other way round.
- **"Returned to" fires today when Commitments is popped or Settings is dismissed** (`ContentView.swift:999-1013`),
  and a tab switch does neither. It reads the roster, the birthday switch and the happenings, the record only if it
  was already kept, and all places after a restore; `hasRestoredACopy` lives on the Settings instance, dropped on
  dismissal. Requirements: `day-screen` 3518, 5456, 6118, 8350; `restore` 530.
- **What must not change on a return:** row notices (`day-screen` 3117), a refused name (4761), one-offs (7598).
- **`shown(asOf:)` is no plain re-read:** it ends refusals and pending questions (`CommitmentsScreen.swift:
  2537-2562`), which `commitment` 3094 and 8238 let stand until the app is shown. There is no other re-read.
- **Every living screen must be told of a new day**, which reaches four today (`ContentView.swift:984-992`).
- **One `CommitmentsScreen` serves all three lists**, and saying days away reads and rebuilds the kept and stopped
  lists. The page's sheets, alerts and refusals are per section (`CommitmentsView.swift:570-722, 788-876`).
- **The Birthdays row's condition** is formed with a day view (`DayScreen.swift:244`), so it is stale until one is.
- **False once this is built:** `happening` Purpose; `CONTEXT.md` 1807, 2083, 2265, 2364, 2678. To judge by their
  wording: `birthday` 572, 617 ("a day screen offers the way…") and 717 (a search held "until the screen is left").
- **Paging** is a three-list `HStack` moved by a `GeometryEffect`, `PageSlide` (`ContentView.swift:156, 1727-1767`),
  which works round a system fault on iOS 27.1 and later and has to stay. No code measures the bottom safe area.
- **No scroll to the top exists**, and "Day" is already the spoken label of the date line (`:1236`).
- The one UI test taps neither icon and needs no edit.
- Not tried on a simulator: the day swipe and the foot field inside a tab view.

## Left open

None the owner needs to answer. The six assumptions above are said to them at G4, where each can be taken back.
