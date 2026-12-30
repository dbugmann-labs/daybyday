## Context

See `proposal.md` § *Why* and `grill.md`, whose six answers this delta is written on. What the shape turns on, read
off this worktree at the archived head of `change-or-delete-meal` (#457), and off a throw-away app on iPhone 17 and
iPhone SE simulators with iOS 27.0:

- **The file holds two orders already**: the whole list, selected meals in it, and the identities of the selected ones.
- **A list whose rows iOS 27's reorder container moves, as Commitments does, cannot refuse a drop.** Let go in the
  other group and changing nothing, the row stayed drawn there, and the next change of the list ended the app. With a
  container for each group, nothing could be moved at all.
- **`.onMove` on each group's rows keeps a drag in its group by itself**: the other group opened no gap, the row slid
  back when let go there, and nothing was asked of the app. It draws the handle Commitments draws by hand.
- **The container hands over no drop of a row whose outermost view is an `if`/`else`.** That of `ReorderingRowElement`
  stands in a stack for it, since `chore/keep-a-dragged-row`. A `.onMove` row is not affected.
- **In reorder mode both swipes are away by themselves**, on both pages; a tap still selected a meal, until the row
  took no touches.
- **A refused move stayed drawn in the dropped place** where nothing the list reads had changed.

## Goals / Non-Goals

**Goals:** the order within each group put by hand, every rule driven through `MealsScreen` with no simulator; the form
of the file as it is.

**Non-Goals:** a copy, a restore or a take-out (#459); a drag that selects or takes back; sorting by name or by use; a
change to how Commitments is dragged or what its Kit answers; a second meal carried in one drag.

## Decisions

### The seam

```swift
@discardableResult public func move(_ meal: Meal, before next: Meal?) -> MealRefusal?  // on MealsScreen; nil: to the end of its group
func move(_ meal: Meal.Identity, before next: Meal.Identity?) throws  // on MealStore, internal
```

`MealRefusal` stays as it is.

### A place is the meal that follows, and not a number

The page draws the groups a moment late, so a number counted on the page can be another place in the Kit. A named meal
is still in the group or it is not, and there is no number out of range to refuse.
- *Rejected:* an offset, as a commitment's move takes — right there, where the page draws what the Kit holds.

### The whole list is moved in as the roster is

A selected meal stands unseen in the whole list, as a stopped commitment does in the roster, and a move passes it
(ADR-1037): the moved meal goes directly before the one it is given, or directly after the last that is not selected,
and every other meal keeps its place among the rest. Over 400 random runs of adding, selecting, taking back and moving,
the whole list always read as a roster's does when the selected meals are stopped commitments.
In plain words: with Risotto selected and standing between Lasagne and Ofengemüse, Pizza put before Ofengemüse
leaves Lasagne, Risotto, Pizza, Ofengemüse once Risotto is taken back.
- *The price:* a meal moved past a hidden one and back again may stand on its other side.
- *Rejected:* each hidden meal held at its number in the list — it would then change neighbours that nobody moved.

### What asks for no change is neither written nor refused

A meal's own place, a meal that is gone, and a neighbour of the other group. Nothing typed is lost by any of them,
unlike a change of a meal that is gone, which is told. "Own place" is judged in the meal's group and not in the whole
list, or a drop where the meal was picked up would move it past a hidden one.

### One kept change

A move is one write of the file and ends where the five other asks end, so what #459 does after a kept change is done
after a move too, once for each drop.

### Migration

None — the form stays the first: it holds both orders, and a move writes them in another sequence.

### The shell

- **Two pieces of `CommitmentsView.swift` are shared from where they stand**, as its refusal words are: the reorder
  toggle becomes a view of its own, and `ReorderingRowElement` is no longer private. The Commitments page stays as it is.
- **The toggle** stands left of the plus and, like it, is absent while the meals are not kept. Reorder mode ends as the
  page is left, by the way back or by another tab. It outlasts the sheet, and the app being left and reopened.
- **The rows** of each group carry `.onMove`, and `nil` in its place outside reorder mode: nothing can be dragged then.
  In reorder mode a row takes no touches of its own, so a tap does nothing and the link stays shut. The rows keep
  their colours, where those of Commitments go grey.
- **A drop** hands over the meal and the one that stood where it was dropped, as drawn, then draws the groups at once
  and counts itself: the list reads that count, which is what draws a refused meal back.
- **VoiceOver** has "Move up" and "Move down" on a row in reorder mode, each only where there is a place to go, and
  still "Edit" and "Delete", as on Commitments, but no "Open link". A selected row still says so.
- A refused move is told where a refused tap is, under the last card, in #456's words.
- *Rejected:* the reorder container, as on Commitments (§ *Context*).

### What the shell draws

No layout question: the button, the handles and the drag of the Commitments page, on the rows `add-meal` shipped.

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

As it worked on iOS 27.0: at the largest text on both phones, the handle kept its size at the right end and the names
wrapped before it. With the 250 ms after a tap stretched to 6 s, a move made while a meal was still drawn in its old
group came out right.

## Risks / Trade-offs

- **The handle answers sooner than on Commitments**: pulled, it moves the meal at once, where a pull there scrolls. A
  press and hold elsewhere on the row carries it on both pages.
- **`ReorderingRowElement` serves both pages**: a change to it for Meals could lose Commitments its drags. → W.7.
- **The Purpose of `meal`** does not name the order by hand; a delta cannot change a Purpose.
- **Not tried**: a real phone, and VoiceOver by ear. → The `phone:` line.

## Open Questions

None. The one that `grill.md` § *Left open* carries, what a drop beside a selected meal's hidden place means in the whole
list, is answered as the roster answers it (§ *The whole list is moved in as the roster is*). `grill.md`'s five
assumptions hold as written. Writing the delta added that rows keep their colours in reorder mode, that a pull on the
handle moves the meal at once, and that VoiceOver keeps "Edit" and "Delete" there. No residual round is outstanding.
