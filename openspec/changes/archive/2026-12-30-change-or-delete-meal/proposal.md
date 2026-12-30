## Why

A slip in a meal's name or link stands on the Meals page for good, and a meal nobody cooks any more can
only be scrolled past. A meal already listed can be changed where it stands, and deleted.

## What Changes

- A meal swiped to the right shows a pencil, which opens the sheet of a new meal with its name and link
  filled in, titled with its name.
- A change is refused for what a new meal is refused for, in the same red words; only the meal's own name is
  no name in use, so its capitals alone can change.
- A changed meal stands where it stood, selected or not. Its link can be added, changed or taken away.
- A meal swiped to the left shows a bin, which asks before it deletes: 'Delete "Lasagne"?'.
- A deleted meal is gone from both orders at once, and nothing else moves. Its name is free again.
- Where a change or a deletion cannot be saved, the meal stays as it was and the sheet or the page says so.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `meal`: ADDED — changing a meal, and deleting one once it is confirmed. MODIFIED — how long the Meals
  screen tells a refusal.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — the Meals screen and the meal store. The form of the file stays.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — new tests beside the ones of the Meals screen; no carried test
  is edited.
- `src/DayByDay/DayByDay/` — the Meals page: two swipes, the question, and one sheet for both.
- `CONTEXT.md` — *Meals screen* is amended.
