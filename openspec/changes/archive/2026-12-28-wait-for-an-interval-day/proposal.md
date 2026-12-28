## Why

Contact lenses due every 14 days on Tuesday and changed on Thursday are gone from the day screen on
Wednesday: the row stands only on the day it was due, so the slip is out of sight until the next one
two weeks on. A due day of an every-N-days commitment that went by with nothing recorded now **waits**
on today until it is kept, declined or its next due day comes (`CONTEXT.md` § *Waiting day*).

A rhythm shortened on the day a due day was moved to, or a range widened and that day's number corrected,
could also leave the whole record unreadable, in the app as it ships. That is put right here.

## What Changes

- Today holds a row for the latest slipped due day of each every-N-days commitment, in its usual place.
- It says "since Tue 8 Sep" in the rhythm's place, switch on or off, and carries a small clock, "Waiting".
- It never piles up: at most one per commitment, let go when the next due day comes.
- Keeping it records today and moves the due day there in one act; the count runs on from today.
- A tick, a number, a note and a total's first addition all do it. Either both places hold it or neither.
- Taking the day's last record back puts the due day back, and the row waits; a hand shift stays.
- Declining it declines the day it waits since; the row leaves today and the count does not move.
- Its long-press menu offers the due day's own. All this holds on the day a hand shift had left, too.
- Nothing waits for a whole interval, while days away cover today, or while something later stands.
- The roster says of each shift whether a keeping made it, in a new form; older rosters read as before.
- One copy is written for each keeping and for each taking back.
- No change of rhythm or range leaves the record unreadable, and a record already left so is read again.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `day-screen`: six ADDED, fifteen MODIFIED.
- `commitment`: two ADDED, two MODIFIED.
- `restore`: one ADDED, one MODIFIED.
- `look-back`: one MODIFIED.
- `record`: four MODIFIED.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — the commitment and its coding, which both stores write and
  read, the roster, its document and its store, the day view and the day screen.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — new tests; the carried lines that name the roster's form
  as the current or a later one.
- `src/DayByDay/DayByDay/` — the clock after a waiting row's words, in the commitment line and the row.
- `src/DayByDay/DayByDayUITests/` — the walk.
- `docs/adr/` — 1070 is new; 1049 and 1066 are amended.
- `CONTEXT.md` — *Waiting day*, *Shift* and *Row* are amended.
