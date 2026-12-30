# Grill — change-or-delete-meal

*No round: every answer stands in the Feature grill of B-096 (2026-12-27), in `add-meal` (#456) as shipped, or in how the app's other lists
already do it. What follows from those is put to the owner at G4 as assumptions.*

## Settled

1. **A meal already listed can be changed and deleted**, in either group. *Feature grill.*
2. **Swiped to the right a row shows the pencil, swiped to the left the bin**, as on Commitments, Happenings and present ideas. *Shipped.*
3. **The pencil opens the sheet of a new meal, filled**, titled "Change Lasagne" as a commitment's is, with "Cancel" and "Save". The rules and
   the red words are those of a new meal; its own name is no name another meal has, so only its capitals may change.
4. **A changed meal stands where it stood**: in its group, in both orders. The link can be added, changed or taken away.
5. **The bin asks first**: 'Delete "Lasagne"?', "Delete" in red and "Cancel". Nothing changes until it is confirmed.
6. **A deleted meal is gone from both orders at once**, its name is free again, and nothing else moves.
7. The page says "No meals yet." once the last one is deleted.

### Assumptions, to be put to the owner at G4

- The name is not typed back, as a commitment's is: a meal holds no history.
- Where a change or a deletion cannot be saved, the meal stays as it was and the page or the sheet says so, in the words #456 has.
- Nothing asks when a changed sheet is cancelled or swiped away, as with a new meal.

## Terms landed in CONTEXT.md

None new. `spec-author` amends **Meals screen** (a meal is changed and deleted there), and **Meal** where it says that it cannot be.

## Layout

No layout question: the two swipes, their symbols, colours and order, the filled sheet and the question are the present ideas page's
(`PresentIdeasView.swift`), on the row and in the sheet that `add-meal` shipped. Wireframe:

```
 swiped right                    swiped left                      the sheet
+--------------------------+    +--------------------------+     (Cancel) Change Lasagne (Save)
|[pencil]| ( ) Lasagne     |    | (v) Chili sin C.. |[bin] |    +--------------------------+
+--------------------------+    +--------------------------+     | Lasagne                  |
                                                                 | example.com/lasagne      |
  Delete "Lasagne"?                                              +--------------------------+
  (Cancel) (Delete, red)
```

**The walk** is on a fresh install, light: the pencil shown; the sheet filled; the page after a change of a selected meal; the bin shown; the question; the page after it.
A `phone:` line: a swipe on a row with a link neither opens it nor selects the meal.

## Left open

None: nothing came up that is a preference and would change the delta.
