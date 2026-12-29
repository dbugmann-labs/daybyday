# Grill — add-meal

*One round with the layout, 2026-12-29, on top of the Feature grill of B-096 (2026-12-27) and the grill of `move-to-tabs` (#448)
(one fact agent on #448's branch, one designer).*

## Settled

1. **The menu under Lists gains a last row in its first card, Meals**, symbol `fork.knife`, after Days away. Its page is titled "Meals", with a plus
   at the top right.
2. **A meal is a name and, if the person adds one, a link.** No ingredients, no steps, no date. *Feature grill.*
3. **The page lists them in two groups**: the selected ones under "Selected", then the others with no heading. A selected meal stands in the first
   group only. *Feature grill.*
4. **A row has a circle in front, and a tap anywhere on it but the link selects the meal**: the circle fills with a check, then the row goes
   to its group. The same tap takes it back. *Asked, layout A.*
5. **"Selected" has an order of its own.** A newly picked meal goes to its end; the order of the selected ones never moves a meal in the whole list; taken
   back, a meal stands where it stood in that list. *Asked, against the recommendation of one order for all.* So both orders are kept from the first form
   of the file on, though arranging by hand is `reorder-meals` (#458).
6. **The link stands under the name, plain, as it was typed.** Only its characters open it, in the browser, and never select. Typed without
   "https://" it gets it when opened. *Feature grill.*
7. **The plus opens a sheet, "New meal"**: "Name", "Link (optional)", "Cancel", "Add". A new meal stands at the end of the list, not selected.
8. **Refused, in red under the field, with the sheet left open**: a blank name, "Give it a name."; a name another meal has, whatever its capitals, 'A meal called
   "Lasagne" already exists.'; a link that is none, "That link is not a web address." Spaces at the ends are dropped.
9. With no meal the page says "No meals yet."; with none selected there is no "Selected" heading.

### Assumptions, to be put to the owner at G4

- With both fields wrong, the name is refused first.
- What counts as a web address is what counts for a present idea.
- Where the meals cannot be read, are of a newer version, or cannot be saved, the page says what Happenings says there, with "meals" for "happenings"; a
  meal whose selecting could not be saved stays where it was.
- Changing and deleting a meal come with `change-or-delete-meal` (#457): until then a slip in a name cannot be mended.
- A copy made before `carry-meals-in-a-copy` (#459) holds no meals, and restoring one leaves the meals on the phone as they are.

## Terms landed in CONTEXT.md

None new: **Meal**, **Selected** and **Meals screen** landed at the Feature grill. `spec-author` amends **Selected** with 5, and **Lists** with
its new row, and adds the store under the name `Meal store`.

## Layout

Option A, "Circle in front", chosen on 2026-12-29 from three at https://claude.ai/artifact/9rkgZK1KFqqVkPTNpWsT39.
The wireframe, from the designer; its meals are examples:

```
(<)                    (+)      Lists                           Sheet "New meal"
Meals                           +--------------------------+    (Cancel)   New meal   (Add)
  Selected                      | list.bullet  Commitments>|    +--------------------------+
+--------------------------+    | gift         Birthdays  >|    | Focaccia                 |
| (v) Chili sin Carne      |    | bolt         Happenings >|    | focaccia rezept          |
|     example.com/chili-.. |    | suitcase     Days away  >|    +--------------------------+
| (v) Ofengemüse           |    | fork.knife   Meals      >|      That link is not a web
+--------------------------+    +--------------------------+      address.  (red)
+--------------------------+    +--------------------------+
| ( ) Lasagne              |    | gearshape    Settings    |
| ( ) Risotto              |    +--------------------------+
|     example.com/risotto  |
+--------------------------+
      ( Day | *Lists* )
```

`(v)` and `( )` are `checkmark.circle.fill` and `circle` in the text colour, as in "Commitments to pause"; green stays the sign for done (ADR-1045). The
link is small, in the accent colour, one line cut with "…"; a long name wraps. Where the red words stand in the sheet is as in the present idea's sheet.

**The walk** is on a fresh install, light: the menu; the page empty; the sheet with a refused link; the page with several meals, some with a link; two of
them selected; one taken back. A `phone:` line: a tap on a link opens the browser and selects nothing.

## Facts the answers rest on

Found by a dispatched agent on #448's branch at 0cb4c35, by reading and not by a run, not asked:

- **The nearest precedent** is the present idea: `PresentIdea.swift` judges a link (no blank inside, an optional http or https, two or more parts, the last of two letters
  or more; "https://" added; a port or "user@" refused), and `PresentIdeaStore` keeps one ordered list. A happening has the identity and the rule on
  a name twice, and the words for a place that cannot be read.
- **A lone link in a List row takes every tap in the row** (#408); an `AttributedString` link inside a `Text` takes its characters alone. No shipped row has both such a
  link and a tap of its own: to be proved in a trial before G4.
- **Meals would be the seventh store.** One screen writes it, so ADR-1071 asks for no guard; it is re-read when its page is formed.
- **A row in the menu** takes a `menuRow`, a case of `ListsPage`, its branch in `listsPage` and forming its screen in `move(listsTo:)`.
- **A restore writes only the places it knows**, and leaves an unknown file as it was. When happenings joined the copy (#380), an older copy restored as holding none and
  emptied them: for #459's grill.
- **`NSDataDetector` is not on Linux**, where the kit's tests run; the present idea's rule uses none.

## Left open

None: arranging, changing, deleting and the copy have Stories of their own, and nothing else came up that would change the delta.
