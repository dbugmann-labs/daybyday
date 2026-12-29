## Context

See `proposal.md` § *Why* and `grill.md`, whose eleven answers this delta is written on. What the shape
turns on, read off this worktree and off a throw-away build of option B on an iOS 27.0 simulator:

- **Every store reads its file once and writes it whole from memory.** `DayScreen` and
  `CommitmentsScreen` each hold their own, and only one of the two could be used at a time.
- **The record, the roster and the happenings have two writers**, the day screen and the commitments
  screen. One-offs and birthday ticks have the day screen alone, present ideas the Birthdays page alone,
  and a restore writes all six.
- **The loss is real.** With tabs over today's Kit, an occurrence noted on Day was gone from the file and
  from the day once a second happening was made on the page left open under Lists.
- **SwiftUI hands the chosen tab to the selection's setter again** when it is tapped a second time, and
  does nothing itself: neither pops the stack nor scrolls.
- **The keyboard, a sheet and an alert each cover the bar**, so no text and no question can stand open
  when a tab is chosen, but for a one-off typed on a hardware keyboard.
- **The head stands where it stood**, on today and off it, with the toolbar empty; "New one-off" keeps
  above the bar, scrolled and at the largest text; the day swipe moves as in the shipped app, on iOS 27.0
  and 27.1.

## Goals / Non-Goals

**Goals:** losing a change between the tabs is impossible and not only unlikely; every rule is driven at
the Kit with no simulator; option B as drawn.

**Non-Goals:** no change to a row, a sheet, the head, the week strip or the day swipe; no Week tab (#454);
nothing watches for midnight while the app stays in front; no store shared between screens.

## Decisions

### The seam

```swift
public enum Open: Hashable, Sendable { case nothing, overTheDay, overAnotherPage }  // DayScreen
@discardableResult public func shown(asOf today: CalendarDate, with open: Open = .nothing) -> Bool  // DayScreen
public func returnedTo()  // CommitmentsScreen
func caughtUp() throws -> History  // RecordStore, internal
func caughtUp() throws -> Roster  // RosterStore, internal
func caughtUp() throws -> Happenings  // HappeningStore, internal
```

### No store writes over what it has not read

Each of the three stores keeps the bytes it last read or wrote. Every change starts from `caughtUp()`,
which reads the place and takes on what stands there where the bytes differ, and the one function that
writes refuses where they still differ. All of it runs on the main actor in one call, so nothing comes
between the reading and the writing. ADR-1071.
- *Rejected:* one store shared by both screens — each opens its places afresh when shown, and may be
  keeping one the other cannot read; every shipped sentence about either would move.
- *Rejected:* forming the open page anew when Lists is chosen, or reading again only then — the shell
  forgetting one call would lose a change without a word.

### A commitments screen's changes start from its places too

Each act that keeps something judges first — days away over a recorded day, a stop on a day already
ticked — so each has the three stores catch up before it looks. What cannot be read is left as held, and
the store then refuses the write. A deletion rolled back puts back the record as it was when asked.

### Returned to, under tabs

Choosing Day tells the day screen it is returned to; choosing Lists tells the page standing there, if it is
Commitments, Happenings or Days away. Popping a page tells nobody. Settings, opened from the menu where no
page stands, still hands the day screen the screen that may have restored. The Birthdays page is told
nothing: only it writes ideas, and what was typed in its search stays. A switch ends no refusal and no
question; both keep to the shipped rule, which ends them when the app is shown.

A look-back now is of the roster's own commitment and not of the value handed in, which was read before a
shift made on Day. Without it an open look-back went on counting the day shifted away.

### A later day starts on Day, on today

This takes back a half of ADR-1026, which kept a day moved to into the next day too, and amends it. The Kit
says both halves: which day is shown, and whether the app is to stand on Day. The shell hands in what it
alone can see, whether something is open and over which tab. Something open is a sheet, an alert or a
popover; a sheet over Day keeps the day under it, since what is typed there is kept on that day, and the
date line and `Today` say it is no longer today. Under Lists the page stays and only Day moves on.
- *Rejected:* the shell comparing dates — a rule no test reads (ADR-1019).
- *Rejected:* keeping yesterday as the today until the sheet closes — "Today" would name the wrong day.

### The shell

- `TabView` of two `Tab`s with a selection of its own setter: another tab commits a one-off being typed, then
  switches, then tells the tab chosen; the same tab empties Lists' path, or calls `showToday()` where the
  day screen offers it and scrolls the list up where it does not. `.tabBarMinimizeBehavior(.never)`.
- Scrolling up is `ScrollViewReader`, to the list's first row; `ScrollPosition` does nothing on a `List`.
- Lists is a `NavigationStack` over a path; each page's screen is formed as the page is pushed and dropped as
  the path empties. A look-back stays a destination of its row.
- What is open is read off the windows' presented view controllers, before any screen is told it is shown,
  because being shown closes a question.
- `CommitmentsView` draws one of three pages. The roster's own line stands on Commitments and on Days away,
  "Some records belong to no commitment." on Commitments, and each alert, sheet and footer on the page whose
  act it answers. The plus on Happenings is absent while that place cannot be read, as its row was; the one on
  Days away always stands. "No days away yet." is said only while the roster is kept and nothing is listed.
- Reorder mode ends as the page disappears. VoiceOver calls the two pluses "New happening" and "New days away".

### Migration

None — no form of any file changes, and nothing new is stored.

### What the shell draws

Option B, "Menu of lists", chosen at the layout round from https://claude.ai/artifact/Ft3jhMzE8JnQx8fSVLejsp.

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

## Risks / Trade-offs

- **An act that skips the catch-up judges on stale lists.** → Its write is still refused or made on what the
  place holds, so it may answer wrongly and cannot lose. § 4's scenarios take one act of each store.
- **Choosing a tab reads whole files.** Five years of twelve ticks a day take about 0.2 s in a debug build on a
  Mac, what coming back from Commitments costs today. Not measured on a phone.
- **A row that waits stands on today only**, so a number typed on one and left open over the night is dropped, as
  every such entry is in the shipped app. Known gap: closing it would let a day gone by hold waiting rows.
- **A person reading an old day at midnight** lands on today once the app has been out of sight for a moment. That
  is answer 8 as given.
- **The Purposes of `happening` and `look-back`** still name the commitments screen; only `/opsx:archive` writes
  those files, and a delta cannot change a Purpose.
- **Over budget:** *A day screen re-reads its day…* was so as shipped, and splitting it would move sixteen
  scenarios for two sentences.

## Open Questions

None. `grill.md` § *Left open* is none the owner needs to answer; its six assumptions are said to them at G4,
with the waiting row above. No residual round is outstanding.
