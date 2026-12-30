## Context

See `proposal.md` § *Why* and `grill.md`, whose seven answers this delta is written on. What the shape turns on, read
off this worktree at the archived head of `add-meal` (#456), and off a throw-away app on an iPhone 17 simulator with
iOS 27.0:

- **The store writes its whole file from the list and the selected identities it is handed**, and holds them only once
  the place took them. Every rule of the file's form is one the change is judged by before it is written.
- **A name in use is judged against every meal the screen lists.** An unchanged name would be refused as its own.
- **The page draws a copy of the two groups**, taken again as soon as a meal differs, and 250 ms after a tap. A meal
  compares by all it holds, so a new name or link alone draws its row anew.
- **On a row that is one button with a link in it, a swipe either way did neither**, slow or fast, begun on the link or
  on the name, in both groups: no meal was selected, Safari stayed away, and the page was not popped.
- **A bin with the destructive role made the list close up behind the question**: a row went and came back within half
  a second, before anything was confirmed. Red by its tint alone, the row only slid shut.
- **VoiceOver's action for a swipe is named by the symbol**: with the label on the button, as in the app's other
  lists, the bin is "Bin". With the label on the image it is what the label says.

## Goals / Non-Goals

**Goals:** a meal changed and deleted on the Meals page, in either group, every rule driven through `MealsScreen`; the
form of the file as it is.

**Non-Goals:** arranging by hand (#458); a copy, a restore or a take-out (#459); an undo; asking before a changed sheet
is cancelled; the other lists' bins and what VoiceOver calls them.

## Decisions

### The seam

```swift
@discardableResult public func change(_ meal: Meal, name: String, link: String) -> MealRefusal?  // on MealsScreen, as all below but the last two
public private(set) var mealAwaitingDeletion: Meal?
public func askToDelete(_ meal: Meal)
public func cancelDeleting()
@discardableResult public func confirmDeleting() -> MealRefusal?
func change(_ meal: Meal) throws  // on MealStore, internal
func delete(_ meal: Meal.Identity) throws  // on MealStore, internal
```

`MealRefusal` stays as it is.

### A meal is named by its identity, and never by its group

Each member looks the meal up by its identity among all the screen lists. So a meal tapped and still drawn in its old
group is changed or deleted like any other, and `mealAwaitingDeletion` is the meal as it is held, whatever the row
handed in. The likeliest wrong code deletes the entry and leaves its identity among the selected ones: the file then
contradicts itself, and the next opening refuses it whole, every meal with it. Both go in one write.
- *Rejected:* a position, as a present idea has — the page draws the groups a moment late.

### One judgement for a new meal and a changed one

`add` and `change` share the trimming and the three rules in their order; `change` leaves out the meal's own identity
when it looks for the name. *Not kept* comes last in both, so a sheet always tells first what the person can mend.

### A change of nothing, and a change of a meal that is gone

The same name and link write nothing and are not refused, as a second selecting is: the sheet closes. A meal the screen
no longer lists is refused as not kept, as a present idea is, and not passed over, as a second selecting would be: its
sheet would close over words that went nowhere. That needs a file that became unreadable while the sheet stood open.

### The question lives in the Kit

As every question of the app does. A new ask takes its place; a cancel, a confirmation and the app being shown again
end it. Asking and cancelling leave a refusal at the foot of the page alone, since neither tried to keep anything.

### Migration

None — the form stays the first: a change replaces an entry where it stands, a deletion takes one out.

### The shell

`MealsView.swift` alone.
- **The swipes**, on the row in both groups: leading, `pencil`, accent, "Edit"; trailing, `trash`, tinted red, "Delete".
  The labels stand on the images, and the bin has no destructive role (§ *Context*).
- **The sheet**: one view for a new meal and a changed one, and one `.sheet(item:)` whose target is either, as the
  happenings' is. For a change it is titled "Change Lasagne", both fields filled, with Cancel and Save, never disabled.
  The pencil tells `fieldEdited()` and marks the sheet as shown before it opens, as the plus does, so the page's foot
  stays silent until it has slid away.
- **The question**: an alert on the list, `Delete "Lasagne"?`, *Delete* (destructive) and *Cancel*, shown while a meal
  awaits deletion. A refused deletion is told where a refused tap is, under the last card.
- The words are #456's. "No meals yet." stands there once both groups are empty.

### What the shell draws

No layout question: the present ideas page's swipes, sheet and question, on the row `add-meal` shipped.

```
 swiped right                    swiped left                      the sheet
+--------------------------+    +--------------------------+     (Cancel) Change Lasagne (Save)
|[pencil]| ( ) Lasagne     |    | (v) Chili sin C.. |[bin] |    +--------------------------+
+--------------------------+    +--------------------------+     | Lasagne                  |
                                                                 | example.com/lasagne      |
  Delete "Lasagne"?                                              +--------------------------+
  (Cancel) (Delete, red)
```

As it worked on iOS 27.0: the question stood at the very place and size of the present ideas' page's, and kept the
meal's name while it faded; the sheet opened filled each time, went by Cancel, by a pull and by Save, and kept its title
while it slid away; the rows took a new name, new capitals, a new link and a link taken away, in both groups. With the
250 ms stretched to 14 s, a meal changed and one deleted while still drawn in the old group came out right.

## Risks / Trade-offs

- **The bin looks as in the other lists and moves a little differently**: their rows close up behind the question for a
  moment, this one does not. The other lists are left as they are.
- **A deleted meal goes at once, with no movement**, as an idea does.
- **The Purpose of `meal`** names adding, selecting and taking back, and neither changing nor deleting; only
  `/opsx:archive` writes that file, and a delta cannot change a Purpose.
- **Tried on iOS 27.0 alone**, VoiceOver's actions read off the app and not by ear. → The `phone:` line.

## Open Questions

None. `grill.md` § *Left open* is none, with its reason. Writing the delta raised nothing the owner has to answer: what
it added is that a change of nothing closes the sheet and writes nothing, that a change of a meal no longer listed is
told and not passed over, and that the question goes when the app is left and opened again. No residual round is
outstanding.
