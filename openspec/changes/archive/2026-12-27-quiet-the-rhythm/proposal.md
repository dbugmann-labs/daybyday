## Why

A day row repeats its commitment's rhythm on a screen where everything is due anyway: on the owner's
sample day six rows of ten said "Every day". The words that do tell something, a quota's standing and
where a shifted day came from or went, are lost among them. The owner wants the quiet row, and a way
back.

## What Changes

- A day screen says nothing in the rhythm's place of a row on a weekday set, an interval or a day of
  the month.
- It still says a weekly quota's standing, and where a shifted row's due day came from or went.
- This holds on every day the screen can show, whatever the row's kind and whatever its day holds.
- A rhythm switch brings every row's rhythm back, in the words every row says today.
- The switch is off until a person turns it on, on a phone that updates as on a new one.
- It is kept across the app being closed, at a place of its own; it is in no copy, and a restore
  leaves it as it was.
- Turning it is followed at once, and changes no row and nothing the app keeps.
- Settings draws the switch in a card of its own after Birthdays.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `day-screen`: ADDED — what a day screen says in the rhythm's place with its rhythm switch off and
  on, the place the switch is kept at, and its standing outside a copy. MODIFIED — *A row gives back
  what a screen draws and what a tap makes*, one sentence.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — one new file, the switch; the day screen answers what it
  says in a row's rhythm's place, and a row says whether its words are news.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — two new test files.
- `src/DayByDay/DayByDay/` — the day screen's rows, the Settings screen's new card, the line both
  lists draw a name with, and the view that builds the switch.
- `docs/adr/1034-a-schedule-says-its-rhythm-in-words.md`, `CONTEXT.md` — amended with this change.
