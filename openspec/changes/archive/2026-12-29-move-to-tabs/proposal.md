## Why

Every place but the day is reached through small icons at the top of the day screen, and a person who goes
to one leaves the day behind. The happenings and the days away stand at the foot of Commitments, where
they are hard to find. Two tabs at the foot, **Day** and **Lists**, put each place one or two taps away and
keep both where they were left. Two places kept open at once can also write over each other's changes,
which the app has never had to rule out.

## What Changes

- A bar at the foot holds two tabs, Day and Lists, and the icons at the top of the day screen go.
- Lists opens on a menu: Commitments, Birthdays while they are on, Happenings, Days away, and Settings.
- Happenings and Days away leave the foot of Commitments for a page each, whole, with a plus at the top.
- Each tab keeps its place, and shows what the other changed as soon as it is chosen.
- Nothing kept on one tab is lost or undone by a change on the other, in whatever order they are made.
- A place holding what the app cannot read is never written over, also when that happens while it is open.
- Day tapped again goes to today, and on today to the top of the list; Lists tapped again goes to the menu.
- Opened again on a later day, the app stands on Day, on today, unless a sheet or a question is open.
- "New one-off" stays on Day alone, above the bar.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `day-screen`: two ADDED, two MODIFIED, one REMOVED and added back under a new name.
- `commitment`: three ADDED, one MODIFIED.
- `record`: one ADDED.
- `happening`: one ADDED.
- `look-back`: one MODIFIED.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — the record, roster and happening stores, the commitments screen
  and the day screen. No form of any file moves.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — new tests, and four carried ones edited.
- `src/DayByDay/DayByDay/` — the tabs, the menu, and the commitments page split in three. Rows, sheets,
  the head and the day swipe are as they were.
- `docs/adr/` — 1071 is new, 1026 is amended.
- `CONTEXT.md` — *Lists* is new; seven entries are amended.
