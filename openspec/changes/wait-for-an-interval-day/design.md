## Context

See `proposal.md` § *Why*, and `grill.md`, whose eight settled answers and layout this delta is written on.
The facts it turns on, read off `origin/main` at 3f7c1b9:

- **`Commitment.isDue(on:)` is the one dueness answer** and reads no record (ADR-1066). It asks first
  whether a shift left the date, so a day one shift reaches and another leaves is already not due.
- **A tick on a day that is not due does not form**, so the due day must move before the record is made.
- **The shift rules bound a landing by the day it came from**, and the record store refuses a store
  holding a record beside an every-N-days shift that spans the interval or more.
- **Nothing on disk tells one shift from another.** The roster form is 12, the record form 10; a copy
  nests both as written.
- **Commitments compare by identity alone**, so a row must hold whatever makes it a different row.
- **No shipped assertion meets a waiting row**: with a throwaway probe of this delta, kept out of the
  repository, only the shipped tests that name the roster's form 12 or 13 fail.
- **The shell draws one glyph for a mark**, fixed in `commitmentLine`, and composes no words.

## Goals / Non-Goals

**Goals:** the delta, every rule drivable through `DayScreen` and the two stores with no simulator, and
the walk.

**Non-Goals:** a waiting day of a day-of-the-month commitment (#447); any change to what a hand shift may
do; any change to how a look-back counts, whose requirement is only made exact; any notice at midnight.

## Decisions

### The seam

```swift
public var DayView.Row.isWaiting: Bool { get }
public func DayScreen.mark(on row: DayView.Row) -> String?
public func DayScreen.wordsInRhythmsPlace(of row: DayView.Row) -> String?
public func DayScreen.tick(_ row: DayView.Row) throws
public func DayScreen.enter(_ text: String, on row: DayView.Row) throws
public func DayScreen.choose(_ value: Decimal?, on row: DayView.Row) throws
public func DayScreen.add(_ usualAmount: DayView.UsualAmount, on row: DayView.Row) throws
public func DayScreen.takeBackLast(on row: DayView.Row) throws
public func DayScreen.shiftDays(for row: DayView.Row) -> [DayScreen.ShiftDay]
public func DayScreen.shift(_ row: DayView.Row, to date: CalendarDate) throws
public func DayScreen.decline(_ row: DayView.Row, reason text: String) throws
let DayView.Row.waitsSince: CalendarDate?
let Commitment.keepings: Set<CalendarDate>
func Roster.waitingDay(of commitment: Commitment, on today: CalendarDate, recordedIn history: History) -> CalendarDate?
mutating func Roster.keepWaitingDay(of commitment: Commitment, on today: CalendarDate, recordedIn history: History) -> Bool
mutating func Roster.takeBackKeeping(of commitment: Commitment, on day: CalendarDate, recordedIn history: History) -> Bool
func RosterStore.keepWaitingDay(of commitment: Commitment, on today: CalendarDate, recordedIn history: History) throws -> Bool
func RosterStore.takeBackKeeping(of commitment: Commitment, on day: CalendarDate, recordedIn history: History) throws -> Bool
```

`isWaiting` is the one new public member; the other public ones keep their signatures and answer more.

### A keeping makes a shift of its own, marked — ADR-1070

`keepings` holds the days the marked shifts left. Where a hand shift put the waiting day there, the
keeping adds a second shift from that day. `grill.md` § *Facts* says the latest due day before today can
always be shifted to today; it cannot where a hand shift put it there and today is N days or more past
the day it first came from. Settled 1 wins over the shift rules there, and settled 4 holds otherwise.
- *Rejected:* one shift from the first day to today — it can span the interval, and the store refuses it.
- *Rejected:* telling a keeping by its day holding a record — settled 6's hand shift would go on unticking.

### A due day that comes back to the day it had left

Keeping on the day a hand shift left (settled 8) makes two shifts, each leading to the other's day. The
later day is then due, whoever made either: the second of the two is always a keeping's, which only
moves forward. `isDue(on:)` and `tookDueDay(from:)` read the one rule; all else follows (ADR-1070).

### What ends a wait besides a keeping, a decline and the next due day

Nothing waits while a later shift, a later era or a later record stands, because moving the due day under
one would move what it stands on; the shift rules refuse the same. So a due day shifted ahead by hand
stops the one before it waiting, and so does a change of range or target made after the slip. Unticking
under something later leaves the shift and drops its mark, against settled 6's "puts everything back",
which then has nothing whole to put back. Nor does a day wait N days or more, as one shifted to before
days away could: the record store refuses a shift that long, and the whole record with it.

### Two places, whole or not at all

Keeping writes the roster and then the record, and puts the shift back if the record is refused. Taking
back writes the record and then the roster, and puts the record back if the roster is refused. A stop
between the two leaves a marked shift onto a day with no record, which each reading of the places —
opening, `shown(asOf:)`, being returned to — takes back before forming the day, latest first: oldest
first, the earlier of two would find the later standing on it and stay as a person's. One copy is asked
for, after both. A screen without its record takes nothing back.
- *Rejected:* `SaveInProgress` — it names two commitments, and three capabilities read it.

### The row's day is today and its due day is not

A waiting row's `date` is the today, and its commitment already carries the keeping's shift, so what it
offers forms with no case of its own in `tick`, `enter`, `choose` and `add`. `shiftDays`, `shift` and
`decline` ask for `waitsSince` where it holds one, with the commitment as the roster reads it on that
day, days away laid over it. `offersDecline` asks the row alone: a waiting row always offers its tick or
entry and its today holds nothing, which is what its due day's own row answers. The day screen works out
which commitments wait and hands that to the day view of its today alone, swiped back onto or shown.

### The shell

`commitmentLine` takes the symbol beside the mark: `clock` where the row is waiting,
`exclamationmark.circle` otherwise, in the same size and colour, read aloud as the mark. Nothing else in
`src/DayByDay/DayByDay/` changes: the words, the taps, the entries and the menu follow the Kit.

### What the shell draws

Option C, the words and a clock, from https://claude.ai/artifact/HNLuZUP4Cw3aLmTxxfhx95.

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

### Migration

The roster form moves from 12 to 13: each shift says whether a keeping made it. A form-12 roster on a
phone reads with every shift a person's and is rewritten at the next kept change, never at opening. The
record form stays 10 and the copy form 4; a copy made before reads as it did. A due day that slipped
before the update waits from the first opening. An older app refuses form 13 as a later form.

## Risks / Trade-offs

- [A keeping's shift binds as a hand one does: days away may not be said over its two days] → accepted;
  the day was kept, and the refusal names the commitment as it does now.
- [A chain of shifts read by code that expects one] → each kind has scenarios, and nothing walks one.
- [Undoing at every reading writes at a place nobody touched] → only where a mark has no record, which a
  finished keeping never leaves.
- [A record store that reads as empty by mistake would undo every keeping] → a store that cannot be read
  is refused, never emptied, and a screen without its record undoes none.
- [Carried requirements were already over the prose budget on `main`] → `check:budgets` warnings on them
  are expected.

## Open Questions

None. What `grill.md` § *Left open* leaves to this delta is decided above. Each edge the grill did not
reach follows from a settled answer or from what the stores can hold, and G4 can overturn it.
