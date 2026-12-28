## Context

`proposal.md` § *Why*, and `grill.md`, whose four settled answers and three assumptions this delta is written
on. #446's own decisions are ADR-1070 and hold. Read off `origin/main` at ff8a95b:

- **Two things hold waiting to every N days**, both in `Roster.waitingDay`: a guard on the schedule, and a
  search that goes back fewer than N days.
- **Everything else that keeps, takes back, undoes, declines, says and draws a waiting row names no
  schedule**, and neither does the rule for two shifts that lead to each other.
- **No store refuses a month's keeping.** Form 13 of the roster marks a shift whatever its commitment's
  rhythm, and the record form 10 bounds no month's shift. No form moves, and a file is read as before.
- **A hand shift of a month's due day** lands between its schedule's due days either side or in its week,
  up to 30 days from the day it came from; a due day waiting where a shift put it is judged from there.
- **One shipped test meets a month's waiting day**, *a commitment on any other schedule, one due every day
  and one stopped have no day waiting*, found by running the whole suite against the rule.

## Goals / Non-Goals

**Goals:** a month's due day that waits as an every-N-days one does, told apart only where a month has no
count and no interval; every rule drivable through `DayScreen` and the two stores.

**Non-Goals:** a waiting weekday set or weekly quota; any change to what every N days does, to what a hand
shift may do, or to how a look-back counts; anything new drawn.

## Decisions

### The seam

No new member and no changed signature but the last, which is internal. These answer more than they did:

```swift
public var DayView.Row.isWaiting: Bool { get }
public func DayScreen.wordsInRhythmsPlace(of row: DayView.Row) -> String?
public func DayScreen.tick(_ row: DayView.Row) throws
public func DayScreen.shiftDays(for row: DayView.Row) -> [DayScreen.ShiftDay]
public func CommitmentsScreen.lookBack(at commitment: Commitment) -> LookBack?
func Roster.waitingDay(of commitment: Commitment, on today: CalendarDate, recordedIn history: History) -> CalendarDate?
func RosterStore.keepWaitingDay(of commitment: Commitment, on today: CalendarDate, recordedIn history: History) throws -> Bool
func RosterStore.takeBackKeeping(of commitment: Commitment, on day: CalendarDate, recordedIn history: History) throws -> Bool
func Roster.standsAfter(_ day: CalendarDate, through last: CalendarDate, of commitment: Commitment, recordedIn history: History) -> Bool
```

### The next due day alone ends a month's wait

The search goes back a day at a time from yesterday and stops at the first day that is due as days away leave
it. That day waits or, holding a record, nothing does. A day away is stepped over, which is settled 3, and so
is a missed day that days away cover: the one of the month before it then waits.
- It goes back past no due day but a hidden one, so it ends within about two months, or at the day the
  commitment is kept from. For one kept for ten years it took 0.05 ms, and 2.9 ms where the last whole year
  is under days away, in a release build on this Mac; one of every 14 days takes 0.1 ms as it ships.
- *Rejected:* a limit of a month's length, which would drop the row settled 3 asks for; one rule for both
  rhythms, since every N days would then stand past the day its next due day would have been (ADR-1070).

### A due day shifted away has come on the day it left

A month's due day shifted on from the 25th to the 27th ends the wait of the one before it on the 25th, not on
the 27th: that day says "to Wed 27 Jan", the 26th holds no row, and the 27th is due. Shifted to an earlier
day, it ends the wait on that day. Until the first of the two, the wait goes on.
- The roster does not hold when a shift was made. One made the week before the 25th, which the grill's second
  assumption lets the wait go on through, is written as one made the day after it, which must not bring back
  the due day before.
- It also keeps a keeping off the one day it could not be made on: a day a shift took a due day from to
  another is not due, though a second shift puts one on it (ADR-1066).
- *Rejected:* letting the wait go on to the 27th; making the 25th due a second time for the keeping.

### Only a later era stands after a month's due day

On every N days a later shift or record stops a day waiting and stops an unticking from putting it back, for
the count they stand on would move. A month counts from nothing, so there neither does, and an unticking puts
the due day back even once the next one is kept. A later era still does both, as it does on every N days: a
day of an earlier rhythm never waits, and a shift onto the day it began on may be all that makes that day due.

### The menu is judged from the day the due day first came from

`shiftDays` looked for a waiting row's days around the day it waits since, where the roster judges them from
the day a shift had brought it from. As many as 29 of the 59 would be missing. It now looks around that first day for a
waiting row, as it does for every other. The today is not always among them: after days away that hid the next
due day it lies past the last free day, and the row is still kept there by its tap.

### The walk is taken though the diff owes none

The row's shape, words, clock and menu are #446's and drawn from the Kit's answers, so this diff reaches
`src/DayByDayKit/` alone and no file under `src/DayByDay/`; ADR-1053 asks a walk only of one that does.
Settled 4 asks for four pictures all the same, and it wins: a month's row has never been on the screen.
There is no `### What the shell draws`: `grill.md` § *Layout* has no wireframe of its own and names #446's.

## Risks / Trade-offs

- [On the 25th and the 26th above, a missed due day is in no row] → accepted; it is one the person moved, and
  its page still takes a tick.
- [Days away said over a missed due day bring back the one before it, if that was missed too] → accepted; it
  is settled 3 read on, and a scenario holds it.
- [A roster file can hold one shift fewer after a keeping is taken back] → only where a due day came back to a
  day it had left, was unticked under a later era, and waits there again; every page and count stays as it was.
- [*A day view holds…* was over the prose budget on `main`] → it changes by the name of the renamed
  requirement alone, so its `check:budgets` warning is expected.

## Open Questions

None. `grill.md` § *Left open* leaves none, and each edge it did not reach follows from a settled answer, from
#446 or from a shipped rule. Its three assumptions are said to the owner at G4.
