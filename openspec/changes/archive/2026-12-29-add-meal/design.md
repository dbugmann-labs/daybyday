## Context

See `proposal.md` § *Why*, and `grill.md`, whose nine answers and layout this delta is written on. What the shape
turns on, read off this worktree and off a throw-away app on an iPhone 17 simulator with iOS 27.0:

- **Six stores each keep one file of a numbered form**, read through the value's own rules. All six refuse a file
  that contradicts itself as not such a store; the roster alone mends one thing, eras that hold no day.
- **The present idea's rule for a web address** is two private functions of `PresentIdea`: one judges, one puts
  "https://" in front.
- **A screen formed as its page is pushed** and dropped as Lists goes back to the menu is what `ContentView` does
  for the pages there. A restore writes the six places it names and no other.
- **In a `List` row that is one plain `Button`**, an `AttributedString` link inside its label took the taps on its
  characters, first and last alike, and the row did not act. Every other point acted: the circle, the name, beside
  the link and the blank end. With no handler in the way, Safari came to the front.
- **A `List` moves a row between sections with an animation, but not with a delayed one**: with
  `withAnimation(.snappy.delay(0.25))` the row jumped from one frame to the next, its circle not filled first.

## Goals / Non-Goals

**Goals:** every rule driven through one Kit screen, with no simulator; a form of the file that #457, #458 and #459
use as it is; the present ideas unchanged.

**Non-Goals:** changing or deleting a meal (#457), arranging by hand (#458), meals in a copy, a restore or a take-out
(#459); a search; a sign of how many are selected.

## Decisions

### The seam

```swift
public struct Meal: Hashable, Sendable
public struct Identity: Hashable, Sendable  // in Meal
public let identity: Identity  // on Meal
public let name: String  // on Meal
public let link: String?  // on Meal
public var opens: URL? { get }  // on Meal, nil exactly where link is
public enum MealRefusal: Error, Equatable, Sendable { case namesNothing, nameAlreadyInUse(String), linkIsNotAWebAddress, notKept }
@MainActor @Observable public final class MealsScreen
public static var mealPlace: URL { get }  // on MealsScreen, as all below
public init(keepingMealsAt mealPlace: URL)
public private(set) var selected: [Meal]
public private(set) var others: [Meal]
public private(set) var mealState: RosterState
public private(set) var refusal: MealRefusal?
@discardableResult public func add(name: String, link: String) -> MealRefusal?
@discardableResult public func select(_ meal: Meal) -> MealRefusal?
@discardableResult public func takeBack(_ meal: Meal) -> MealRefusal?
public func fieldEdited()
public func sheetClosed()
public func shown()
```

`MealStore`, `MealDocument` and `WebAddress` are internal: the tests drive the screen and read its file. The place is
a required argument, so no test reaches the real one. `shown()` takes no day, since a meal has none.

### Two orders, in one file, from its first form

`meals.json` beside the other six: `{ "version": 1, "meals": [ { "identity": "<UUID>", "name": "Risotto", "link":
"example.com/risotto" } ], "selected": [ "<UUID>" ] }`. `meals` is the whole list in its order, `selected` the
identities of the selected ones in theirs; a missing link is left out. What comes next needs no second form: **#457**
changes an entry where it stands, under its identity, so both orders hold, and deletes the entry and its identity among
`selected` in one write; **#458** moves entries in `meals` for the others and identities in `selected` for the selected
ones; **#459** puts the document whole into the copy under a key of its own, as the six before it.
- *Rejected:* a flag or a number on each meal — one says no order, the other can say one twice.
- *Rejected:* two lists of whole meals — a meal could stand in both, or be lost between them.
- *Rejected:* mending a file that contradicts itself — dropping an unknown selected meal would write the guess over the
  file with the next tap. It is refused whole, as by the other stores; nothing this app writes can come to that.

### Smaller choices

- **`select` and `takeBack`, not a toggle.** A row is still drawn in its old group while its circle fills, so a second
  tap there asks for the same again and cannot undo the first.
- **A meal compares by all it holds**, so one renamed by #457 is drawn anew; the page keys its rows by `identity`, which
  tells a `List` that a row has moved. A name in use is judged by `Blank.trimmed(_:).lowercased()`, as a happening's.
- **`WebAddress` holds the present idea's two functions**, moved as they are, and both call it. A present idea keeps
  "https://" in front; a meal keeps what was typed and adds it on opening.
- **No guard against a second writer**: one screen writes this place, so ADR-1071 asks for none. #459's restore will be
  the second, made from the menu, where no Meals page stands.

### Migration

None — additive: a new file, and no other form moves.

### The shell

- `ContentView`: a last `menuRow` in the first card, "Meals", `fork.knife`; a page, whose `MealsScreen` is formed as it
  is pushed, dropped with the path and told `shown()` when the app is shown. Choosing Lists again tells it nothing.
- `MealsView.swift`, new: title "Meals"; the plus, "New meal" to VoiceOver, absent while the meals are not kept; a
  section "Selected" only while it holds a meal, then one with no header; "No meals yet." where there is none at all.
- The sheet, "New meal": "Name" and "Link (optional)", the link's field as in the present idea's sheet, Cancel and Add,
  never disabled. A kept add closes it. A refusal is one red caption under both fields, the last row of their card, as
  there. The plus tells `fieldEdited()` first, as "New idea" does; a refused tap is told under the last card of the page.
- Words: "Give it a name." · `A meal called "Lasagne" already exists.` · "That link is not a web address." · "The meals
  could not be read or could not be written.", also in the list's place · there too, "The meals were written by a newer
  version of DayByDay and must not be deleted."

### What the shell draws

Option A, "Circle in front", chosen at the layout round from https://claude.ai/artifact/9rkgZK1KFqqVkPTNpWsT39.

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

The row, as it worked on iOS 27.0:
- **Two taps:** one `Button` in `.buttonStyle(.plain)`; in its label the circle, in the text colour, then the name,
  wrapping, over the link as `Text(AttributedString)` whose `.link` is `opens`, small, tinted, one line cut at its end;
  a `Spacer`, and `.contentShape(Rectangle())`. A lone `Link` or `Button` for the link takes the whole row (#408).
- **VoiceOver:** one element a row, labelled with the name, `.isSelected` while selected, its activation the tap, and an
  action "Open link" where there is one, by `openURL`.
- **The move:** a tap asks the Kit at once and the circle reads its answer; the two groups are drawn from a copy the page
  holds, taken afresh from the Kit 250 ms after a tap, in `withAnimation(.snappy)`, and at once after anything else. A
  tap selects or takes back by the group its row is drawn in.

## Risks / Trade-offs

- **A slip in a name cannot be mended until #457**, nor the meal taken away; a copy holds no meals until #459, and
  restoring one leaves them as they are.
- **Far down a long list, a selected meal leaves upwards out of sight**: the rows below close up and the list keeps its
  place. Tried with over thirty meals; layout A as chosen, and nothing says where it went.
- **Meals that cannot be read offer no take-out** until #459; the file is left as it was and the page says so.
- **Tried on iOS 27.0 alone**, and VoiceOver's element, activation and action in the app, not by ear. → The two
  `phone:` lines.

## Open Questions

None. `grill.md` § *Left open* is none, with its reason. Writing the delta raised nothing the owner has to answer: what
it added is that names are compared with every meal, selected or not, that a refused tap is told at the page's foot, and
that contradicting meals are refused. No residual round is outstanding.
