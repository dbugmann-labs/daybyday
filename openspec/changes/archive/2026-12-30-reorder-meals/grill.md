# Grill — reorder-meals

*No round: every answer stands in the Feature grill of B-096 (2026-12-27), in the answers given for `add-meal` (#456), or in how Commitments is put in order today.
What follows from those is put to the owner at G4 as assumptions.*

## Settled

1. **Meals are put in order by hand, within each group**: the selected ones among themselves, the others among themselves. *Feature grill; the order by hand was asked for in October.*
2. **The two orders do not touch each other.** Moving a selected meal never moves one in the whole list; one taken back stands where it stood there. *Asked for #456.*
3. **The page has the reorder button Commitments has**, the same symbol in the same place, left of the plus. Outside reorder mode nothing can be dragged. *Shipped, and confirmed by the
   owner on 2026-12-28: "Keep the handles", "Only in reorder mode".*
4. **In reorder mode every row shows the handle at its right end**, and a press and hold anywhere on the row carries it.
5. **A drag stays in its group.** It neither selects a meal nor takes one back: that is what the tap is for. *The Story's intent: "within each group".*
6. **A new meal, one newly selected and one changed stand where they stand today**: last, last of the selected, and in their place.

### Assumptions, to be put to the owner at G4

- In reorder mode a tap on a row does nothing: it selects no meal and opens no link. The swipes for changing and deleting are away too, if they are on Commitments; otherwise as there.
- Reorder mode ends as the page is left.
- Where the new order cannot be saved, the meal goes back to where it was and the page says so, in the words of #456.
- VoiceOver moves a meal up or down by one place with two actions, as a commitment.
- With fewer than two meals in both groups the button is there and moves nothing, as on Commitments.

## Terms landed in CONTEXT.md

None new. **Meal** and **Meals screen** say already that the order is put by hand; `spec-author` adds what a move is and what it leaves alone.

## Layout

No layout question: the button, the handles and the drag are the Commitments page's (`CommitmentsView.swift`), on the rows `add-meal` shipped. Wireframe:

```
(<)              (up/down) (+)      reorder mode on
Meals                               Meals
  Selected                            Selected
+--------------------------+        +--------------------------+
| (v) Chili sin Carne      |        | (v) Chili sin Carne    = |
|     example.com/chili    |        |     example.com/chili    |
| (v) Risotto              |        | (v) Risotto            = |
+--------------------------+        +--------------------------+
| ( ) Lasagne              |        | ( ) Lasagne            = |
```

**The walk** is on a fresh install, light: reorder mode on with its handles; the page after a move in each group; reorder mode off; one taken back to where it stood. A `phone:` line: a drag with the
thumb in both groups, a drag towards the other group, and a press and hold outside reorder mode.

## Left open

- For `spec-author`: what a drop beside a selected one's hidden place means in the whole list. The roster has the same case, and passes the ones it has stopped.
