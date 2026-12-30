# Grill — carry-meals-in-a-copy

*2 questions in one round, 2026-12-30; the rest stands in earlier answers. One fact agent.*

## Settled

1. **Meals travel in the copy, the restore and the take-out**: every meal with its name, its link, its place in the whole list, and the selected ones in their order. *Intent of the Story.*
2. **A copy made before this Story leaves the meals on the phone as they are.** *Approved by the owner at G4 of `add-meal` (#456), 2026-12-29.* It is an EXCEPTION: ticks, happenings and present
   ideas are emptied by a copy older than they are (`restore/spec.md`, "holds none", "no … held there before SHALL remain"). So reading a copy must tell "says nothing about meals" from "holds no meals".
   A copy of the new form that holds no meals leaves the phone with none, as every store.
3. **Every kept change on the Meals page writes the copy at the copy place**: adding, changing, deleting, selecting, taking back and, from #458, moving. *As settled for happenings (#380, 5).*
4. **Meals that cannot be read, or are of a later version, stop a copy whole**, and the words name the meals. *#380, 2.*
5. **A copy whose meals contradict each other is a damaged copy.** *#380, 4.*
6. **The take-out carries the meal place**, and a meal place that cannot be read offers one. *#380, 7.*
7. **Where the Meals page cannot read its place it says that a copy can be restored from Settings**, as the other pages do.

8. **The restore sheet counts the meals alone, "5 meals"**, for the copy and for the phone; not which are selected. *Which are selected changes every few days, so it says little when two states are compared.*
   Its number is written as the lines beside it write theirs, "3 present idea(s)".
9. **Of a copy older than this Story the sheet says "No meals in this copy, yours stay."** in place of the count. *The other lists are replaced by a restore, so it says that the meals are not.*

### Facts

- Copy form 4 today, one JSON file, keys in `K/CopyDocument.swift`; form 5 with this Story. An older app refuses it as of a newer version.
- No watcher: each screen calls `copyPlace?.keptAChange()`; `MealsScreen` has no copy place yet and must be given one (`ContentView.swift` forms it).
- Fixed store lists: `K/CopyPlace.swift:237, 382, 491`; restore writes its places in order, all or nothing, `K/RestoreInProgress.swift:121-139`.
- Settings is opened from Lists, and the Meals page is formed afresh on each push: no re-reading is owed.
- To change: CONTEXT.md (*Meal store*, *Copy*, *Restore*, *Take-out*), and `restore/spec.md` where it says "six places" and "other five places".
- #380's delta was 10 ADDED and 7 MODIFIED requirements: this one is of that size, near the budget.

## Terms landed in CONTEXT.md

None new.

## Layout

One more line under each side of the restore sheet, where present ideas and happenings have theirs (`SettingsView.swift`, `restoreCountsText`), and the sentences of Settings with "meals" in them. No layout question beyond the wording above.

**The walk**: the restore sheet with meals on both sides; the Meals page after the restore; the sheet for an older copy; the Meals page after that, unchanged; Settings offering a take-out over a meal place that cannot be read. No `phone:` line.

## Left open

- For `spec-author`: whether the sentence of 9 also stands where the phone holds no meals; recommended: there it says "No meals in this copy." alone. Put to the owner at G4 as an assumption.
