## Why

Groups in which everything is done go on filling the screen, and what is still open is below them. A person
opening the app at noon scrolls past the morning's supplements to reach what is left. A group with nothing
left to do can be one line, with a check that says so and a tap that brings the rows back.

## What Changes

- When the app is opened, each group of today in which nothing is left to do is one line: its name, a green
  check, and a small blue arrow at the very right.
- A tap on that line shows the rows again, and a tap on the heading puts them away.
- While the person is ticking nothing moves: a group finished just now shows its arrow and stays open.
- Nothing is left to do in a row that is kept, declined, moved to another day, or of a weekly goal reached.
- A group with something left to do in it again stands open.
- On another day than today every row shows, as now.
- Rows under no category, birthdays, one-offs and happenings never fold.
- Nothing counts, and what is folded is kept nowhere.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `day-screen`: four ADDED.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — the day screen and the day view. No form of any file moves.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — new tests; no carried one is edited.
- `src/DayByDay/DayByDay/` — a group's heading on the day, the app being left, and the way to the top of the
  day's list. Rows, sheets, the head and the day swipe are as they were.
- `CONTEXT.md` — *Category* and *Day view* are amended.
- `docs/adr/` — 1045 is amended.
