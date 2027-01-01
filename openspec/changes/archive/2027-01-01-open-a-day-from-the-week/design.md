## Context

See `proposal.md` § *Why* and `grill.md`, whose six answers this delta is written on. What the shape turns on,
read off this worktree and off two throw-away copies, of the Kit and of the app:

- **The day screen refuses no day.** `showDay(_:)` is what the week strip and the day picker both call, and it goes
  to any date the calendar has. So the grill's "a day the day screen could not be moved to" is only the undated day
  of a week at either end of the calendar.
- **The week already hands out what is needed**: seven days, each with its date or none, and seven marks in the same
  order. Both scenarios pass against the Kit as it is.
- **Leaving Day for Week already keeps a one-off being typed** and lands a day still sliding, as every change of tab
  does. Nothing is left to keep when a day is opened.
- **The ordinary ways to take a tap do not stand beside this table's swipe and scroll**; § *One touch for a whole
  column* has the trial.
- **Three neighbours are built first** and change the same file: `open-a-page-from-its-row` (#452) puts a commitment's
  page on Day, `fold-a-finished-group` (#453) folds groups on today, and `chore/shrink-the-head` (PR #477) lets the
  day's head follow its list. This is written for `main` with all three, and asks nothing of them they do not have.

## Goals / Non-Goals

**Goals:** the day under the finger, or none; no swipe or scroll lost; Day stands on the day at once; the Kit untouched.

**Non-Goals:** no scroll to the commitment tapped on, and no highlight; no way from a name or a heading; no sign at
rest that a day can be tapped; nothing entered on Week; no change to the week kept, which #454 settled.

## Decisions

### The seam

```swift
public func showDay(_ day: CalendarDate)  // DayScreen, as it is
public func returnedTo()  // DayScreen and WeekScreen, as they are
public private(set) var week: Week  // WeekScreen, as it is: `days` and `marks`, seven of each in one order
```
No member is new and none changes.

### One requirement the Kit already meets

What the shell rests on is a rule nobody has written: that no day of a week is refused, an early one and one to come
among them, that a mark's place is its day's, and that Day says what the places hold by then. A later Story could
break each without a red test. So it is one requirement, and two scenarios across both screens. Both tests are green
when first written; each is shown red with the wrong implementation its box names, as a trial did.
- *Rejected:* a Kit member that opens a day from a week. It would pass one call on.
- *Rejected:* no requirement, the shell alone. Then nothing holds the two screens to it.

### One touch for a whole column

A press recognizer of the system's own, through `UIGestureRecognizerRepresentable`: `minimumPressDuration` 0,
`cancelsTouchesInView` false, and recognised beside every other gesture. One lies on the heads and one on each row of
seven marks, on the page shown alone; the place is where the finger came down, by columns. It opens on lifting, and is
given up once the finger has moved 10 pt. It takes none while a page slides or the list still moves, so a touch that
stops a coasting list opens nothing. A row's whole height is the target, a name of two lines among them; the
heading's line and the hairlines are none.

| Tried, in drags of 12 to 220 pt begun on a mark | sideways, opened a day | up or down, opened a day |
|---|---|---|
| `Button` | 25 of 30 | 4 of 30 |
| `TapGesture` with a long press | 8 of 12 | 0 of 12 |
| `DragGesture(minimumDistance: 0)` | 0 of 12 | 0 of 12, but the list no longer scrolls |
| the press recognizer | 0 of 12 | 0 of 12, and the list scrolls and the page slides |

### The column under a finger

Today's band's own rectangle, from the letter down the table, in the accent colour at about 8 %; on today it lies over the
band's 12 %. It comes 0.1 s after the finger, so that a scroll or a swipe shows none, and goes at once when the finger
lifts or moves away. ADR-1045 is amended: it acknowledges a press, and never says that a day can be tapped.

### Opening the day

In this order, in one update of the screen:

1. Nothing at all where Week is no longer the tab chosen, so that of two quick taps the first one's day stands.
2. Day's path emptied, which closes a commitment's page (#452), in a transaction with `disablesAnimations`. Without it
   the page was seen sliding off the day for some 0.3 s.
3. `showDay(_:)`, then `returnedTo()`; the head whole by #477's `openWhole()`, not its animated jump.
4. The three lists drawn afresh, by a count in their identity: the day Day already shows starts at its top too.
5. The tick a day's turn gives, where the day changed; and Day chosen.

Filmed so at 60 frames a second, the first frame that is not Week is the day, whole, whatever stood on Day before.

**Day takes no touch for 0.4 s after it was opened so.** Without that, the second of two quick taps landed on Day and
ticked the row that had come to stand under the finger, ten times out of ten; with it, never. The day's drawing counted in,
Day took a tap again some 0.6 s after the one that opened it.

### VoiceOver

Each head of the page shown is a button that says its day in full as the week strip's do, "31 August 2026", with
", today" after it on today; its action opens the day. The heads beside carry no label at all: hiding their page was not
enough, and fourteen were read. A mark keeps its words, is not called a button, and its action opens its day. A
day with no date is not read at all, neither its letter nor its marks.

### Migration

None — nothing new is stored, and no form of any file changes.

### What the shell draws

Nothing at rest that `add-week-screen` did not draw, its option B, "One table", chosen at that Story's layout round
from https://claude.ai/artifact/7cMzKrFb2kJhy9BESfCGW2.

```
 ‹         21–27 Dec 2026          ›
               M  T  W  T  F  S  S     stays
              21 22 23 24 25 26 27     stays
 ────────────────────────────────────
 Supplements
 Creatine      ●  ●  ●  ●  ●  ○  ●
 Magnesium     ●  ●  ●  –  ●  ●  ●
 Protein       ●  ●  ○  ●  ●  ●  ●
 ────────────────────────────────────
 Sport
 Gym           ●  ·  ●  ·  –  ·  ·
 Run           ·  ●  ·  ○  ·  ·  ●
 Public pool   ·  ·  ·  ·  ·  ●  ·
 Yuno 4/5      ●  ●  ·  ●  ●  ·  ·
 ────────────────────────────────────
 Care
 Nails         ·  ·  ·  ·  ·  ·  ○
 Contact lenses·  ·  ·  ·  ·  ●  ·
        ( Day | [Week] | Lists )
```

## Risks / Trade-offs

- **Fingers were played by a program, on a simulator of iOS 27.0.** A thumb is broad and rolls, and the owner's phone
  has a later iOS. → The `phone:` line asks for the swipes, the scrolls and the tap.
- **VoiceOver was not heard.** Its elements were counted, and a head's and a mark's action performed, by a program.
- **A tap on Day in its first half second is lost.** → Shorter than a person needs to read the day; accepted.
- **An arrow tapped and then a day at once**: while the week still slides the tap opens nothing, and afterwards the day
  of the week that landed. Never one of the week before.
- **The neighbours' names may move until they merge**, and the page in the trial was a stand-in for #452's. → What binds is
  what each step does, not the names; a rule of theirs that contradicts it is a stop.

## Open Questions

None. `grill.md` left one, what the Kit answers and what is the shell's: the Kit's members suffice, and one
requirement holds them to it, § *One requirement the Kit already meets*. Its four assumptions go to the owner at G4,
with those added here: a touch that stops a coasting list opens nothing, of two quick taps the first counts, a day
already shown on Day starts at its top again, and VoiceOver does not call a mark a button. No residual round is outstanding.
