## Context

`proposal.md` § *Why*, and `grill.md`, whose ten settled answers and layout this delta is written on. Read off
`origin/main` at 3f7c1b9:

- **`Commitment.isDue(on:)` is the one dueness answer** and reads no record (ADR-1066). It asks first whether a
  shift left the date, so a day one shift reaches and another leaves is already not due.
- **A tick on a day that is not due does not form**, so the due day must move before the record is made.
- **The shift rules bound a landing by the day it came from**, and the record store refuses a record beside an
  every-N-days shift that spans the interval or more.
- **Nothing on disk tells one shift from another.** The roster form is 12, the record's 10; a copy nests both.
- **Commitments compare by identity alone**, so a row must hold whatever makes it a different row, and an equal
  key replaced in a dictionary keeps the older commitment.
- **Of the shipped tests, only those naming the roster's form 12 or 13 fail**, and the two under *Questions*.
- **The shell draws one glyph for a mark**, fixed in `commitmentLine`, and composes no words.

## Goals / Non-Goals

**Goals:** every rule drivable through `DayScreen` and the two stores with no simulator, and the walk.

**Non-Goals:** a waiting day of a day-of-the-month commitment (#447); any change to what a hand shift may do;
any change to how a look-back counts, whose requirement is only made exact; any notice at midnight.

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
init CommitmentRecord.init(_ commitment: Commitment, recordedOn date: CalendarDate)
func CommitmentRecord.commitment(recordedOn date: CalendarDate) -> Commitment?
init Number.init?(_ number: Decimal, readBackFor commitment: Commitment, on date: CalendarDate)
```

`isWaiting` is the one new public member; the other public ones keep their signatures and answer more. The
`record` scenarios also go through `CommitmentsScreen.change`, `History.add` and `RecordStore.init(at:)`.

### A keeping makes a shift of its own, marked — ADR-1070

`keepings` holds the days the marked shifts left. Where a hand shift put the waiting day there, the keeping
adds a second from that day. `grill.md` § *Facts* says that day can always be shifted to today; it cannot where
today is N days or more past the day it first came from. Settled 1 wins over the shift rules there, 4 elsewhere.
- *Rejected:* one shift from the first day to today; telling a keeping by its day's record — ADR-1070.

### What two shifts in a row answer

Keeping on the day a hand shift left (settled 8) makes two shifts, each leading to the other's day. The later
day is then due, whoever made either: the second of the two is always a keeping's, which only moves forward.
`isDue(on:)` and `tookDueDay(from:)` read the one rule; all else follows (ADR-1070).

Days away begin a count again, which a shift leaving a day before them did not enter: a hand shift to before them
and a keeping after them counted from their end, not from the today. A shift now counts, too, where the day another
shift had brought its due day from is of the count. Only a keeping leaves such a day, so no hand shift changes.

### What ends a wait besides a keeping, a decline and the next due day

Nothing waits while a later shift, era or record stands, because moving the due day would move what stands on
it; the shift rules refuse the same. So a due day shifted ahead by hand stops the one before it waiting, and so
does a change of range or target made after the slip. Unticking under something later leaves the shift and drops
its mark, against settled 6's "puts everything back", which then has nothing whole to put back. Nor does a day
wait N days or more: it would stand past the day its next due day would have been.

### A record is read whatever its commitment was changed to — ADR-1066

One principle covers settled 9 and 10: **a bound that a later change can move is judged where a record is made
and never where it is read.** There are two, a shift's span and a number's range. Every other rule a record is
read by holds of the commitment it was made against, whatever that becomes.
- *Written:* a record beside a shift of N days or more is written with no shift and its schedule starting on
  the day the shift landed. A number entered over another replaces its commitment too; a tick, note, addition
  or decline may keep the older one, which is old words and no rule broken.
- *Read:* both bounds go, and a shift's record counts from the landing, as one kept after days away needs. No
  leniency tells a file the app broke from one it could not have written: 180 beside 40 to 150 is either.
- *Rejected:* asking the roster for the range; dropping the one record — ADR-1066.

### Two places, whole or not at all

Keeping writes the roster and then the record, taking back the record and then the roster, and a refused second
write puts the first back. A stop between the two leaves a marked shift onto a day with no record, which each
reading of the places — opening, `shown(asOf:)`, being returned to — takes back before forming the day, latest
first, or the earlier of two would find the later standing on it and stay as a person's. One copy is asked for,
after both. A screen without its record takes nothing back. *Rejected:* a `SaveInProgress` — ADR-1070.

### The row's day is today and its due day is not

A waiting row's `date` is the today, and its commitment already carries the keeping's shift, so what it offers
forms with no case of its own in `tick`, `enter`, `choose` and `add`. `shiftDays`, `shift` and `decline` ask
for `waitsSince` where it holds one, with the commitment as the roster reads it on that day, days away laid
over it. `offersDecline` asks the row alone: a waiting row always offers its tick or entry and its today holds
nothing, as its due day's own row answers. The day view of the today alone is handed which commitments wait.

### The shell

`commitmentLine` takes the symbol beside the mark: `clock` where the row is waiting, `exclamationmark.circle`
otherwise, in the same size and colour, read aloud as the mark. Nothing else in `src/DayByDay/DayByDay/` changes.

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

The roster form moves from 12 to 13: each shift says whether a keeping made it. A form-12 roster reads with
every shift a person's and is rewritten at the next kept change, never at opening. The record form stays 10 and
the copy form 4; a copy made before reads as it did. A record store the shipped app left unreadable is read,
and written and copied again at the next kept change. A due day that slipped before the update waits from the
first opening. An older app refuses form 13 as a later form.

## Risks / Trade-offs

- [Days away may not be said over a keeping's two days, as over a hand shift's] → accepted; the day was kept.
- [A chain of shifts read by code that expects one] → each kind has scenarios, and nothing walks one.
- [Undoing at every reading writes at a place nobody touched] → only where a mark has no record.
- [A record store that reads as empty by mistake would undo every keeping] → a store that cannot be read is
  refused, never emptied, and a screen without its record undoes none.
- [A file edited to hold 300 in a range of 40 to 150 opens and shows 300] → accepted; an entry still refuses
  it, and a range narrowed later leaves such numbers standing already.
- [Carried requirements were over the prose budget on `main`] → `check:budgets` warnings are expected.

## Questions for you

1. **Two shipped scenarios refuse files the app could have broken itself. Read them instead?** *A store holding
   a number its commitment would refuse is refused* has 300 in a range of 40 to 150; *a store holding a record
   beside an every-N-days shift that could not be one is refused* has a shift of five days on every 4.
   - *Recommended:* yes, both. The delta takes that one case out of each and leaves their others.
   - *If you say no:* both return word for word, and of the two new "is read rather than refused" scenarios one
     goes and one loses "Nails". A phone with such a file keeps no record. What is written, and the count, stay.

## Open Questions

None but the question above. What `grill.md` § *Left open* leaves to this delta is decided here, and each edge
it did not reach follows from a settled answer or from what the stores can hold.
