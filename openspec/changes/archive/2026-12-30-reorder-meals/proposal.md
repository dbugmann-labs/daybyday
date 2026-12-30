## Why

The meals stand in the order they were typed in, and the selected ones in the order they were tapped. What is
cooked first, or most often, cannot be put on top. Within each group, the order becomes the person's.

## What Changes

- The Meals page has the reorder button of the Commitments page, left of the plus.
- While it is on, every meal shows a handle at its right end, and is dragged to another place in its group.
- A drag stays in its group: let go over the other one, the meal goes back to where it was.
- Moving a selected meal moves nothing in the whole list. A selected meal that others are moved past keeps its
  place there among the ones that were not moved.
- While it is on, a tap neither selects a meal nor opens its link, and the swipes are away.
- Where a new order cannot be saved, the meal goes back and the page says so, in the words it has.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `meal`: ADDED — moving a meal within its group, and the moves that ask for no change. RENAMED and MODIFIED —
  the order of the two groups. MODIFIED — how long the Meals screen tells a refusal.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — the Meals screen and the meal store. The form of the file stays.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — new tests beside the ones of the Meals screen; no carried test
  is edited.
- `src/DayByDay/DayByDay/` — the Meals page. The Commitments page only gives up the two pieces of reorder mode
  the pages share, and looks and works as it does.
- `CONTEXT.md` — *Selected* and *Meals screen* are amended.
- `docs/adr/` — the record on a roster's order is amended: the Meals page follows its rule and is dragged by
  another of the platform's means.
