## Why

The meals are kept in a seventh store that nothing protecting the other six reaches: a copy leaves
them behind, a take-out does not hand their file out, and a change on the Meals page writes no copy
at the copy place. A new phone restored from a copy has no meals. This Story carries them as the
other six are carried, with one exception: a copy made before it leaves the phone's meals alone.

## What Changes

- A copy holds every meal with its link and its place in the list, and the selected ones in their order.
- Meals that cannot be read, or are of a later version, refuse a copy whole, named last.
- A copy made before copies held meals says nothing of them, told apart from a copy that holds none.
- Restoring a copy that says nothing of meals leaves the phone's; restoring one that holds none leaves none.
- The restore sheet counts the meals on each side, or says that the copy has none and yours stay.
- A copy whose meals contradict each other is a damaged copy.
- A restore cut off partway is undone for the meals too, wherever it had to do with them.
- Every change kept on the Meals page writes the copy at the copy place.
- A take-out hands out the meals' file, is offered while they cannot be read, and names them.
- A Meals page that cannot read its meals says a copy can be restored from Settings.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `restore`: ADDED — a copy's meals, where they are read, reading them from a copy, what a restore says of
  them, a restore of them, a torn restore at the meal place, a meal change's copy, the Meals page's restore
  line. RENAMED and MODIFIED — what a take-out is. MODIFIED — the take-out's offer, its answer and its
  refusal; reading a copy whole; the present ideas' restore and its undo.

## Impact

- `src/DayByDayKit/Sources/DayByDayKit/` — the copy and its written form, the copy place, the restore in
  progress, the meal store, the commitments screen, the day screen and the Meals screen.
- `src/DayByDayKit/Tests/DayByDayKitTests/` — a new file; two helpers and two expectations of carried tests.
- `src/DayByDay/DayByDay/SettingsView.swift` — the meals' line wherever a store is named, and on the
  restore sheet.
- `src/DayByDay/DayByDay/MealsView.swift` — the restore line under the sentence that is there.
- `src/DayByDay/DayByDay/ContentView.swift` — the copy place handed to the Meals screen.
- `CONTEXT.md` — *Meal place*, *Copy*, *Restore*, *Take-out*, *Meal store*.
- `docs/adr/` — two records amended: a restore whole or nothing, and a store that writes over nothing unread.
