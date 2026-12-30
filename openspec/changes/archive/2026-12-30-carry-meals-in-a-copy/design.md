## Context

See `proposal.md` § *Why* and `grill.md` § *Settled*. Facts read off this worktree:

- **A copy is `Copy`, written as `CopyDocument` at form 4**, with six nested documents, each optional
  since the form that brought it. `read(_:)` checks the nested envelopes first, so a later form
  outranks damage. No value in `Copy` can say "not spoken of": below its form a store reads as empty.
- **`CopyPlace.readStores` is the one reading** behind a refused copy, the take-out offer, the restore
  sheet and the copy place's stop. It never opens the meal place.
- **`RestoreInProgress` snapshots the places a restore writes**, the newer ones in an optional
  `PlaceSnapshot`; its rollback writes an absent snapshot as "nothing stood there", which deletes a file.
- **`MealsScreen` has six asks that keep a change**: `add`, `change`, `confirmDeleting`, `select`,
  `takeBack` and `move`. All six end in the private `kept()`, and an ask for no change returns before it.
- **`MealDocument.formMeals()` holds every rule of a readable meal file**, and answers a tuple.
- **Settings and the Meals page are both opened from Lists**, one at a time, and the Meals page is
  formed afresh on every push, so none is open while a restore is made.

## Goals / Non-Goals

**Goals:** the seventh store carried through the one reading every surface shares; "says nothing about
meals" and "holds no meals" two states of a read copy, told apart from the reading to the sheet.

**Non-Goals:** no word on the sheet of which meals are selected (grill 8); no change to the day screen's
restore line; no change to the form or the rules of the meals' own file.

## Decisions

### The seam

```swift
public struct Meals: Hashable, Sendable { public let all: [Meal]; public let selected: [Meal.Identity]; public init() }
public let meals: Meals?                                                          // Copy
public init(moment: Moment, history: History, roster: Roster, oneOffs: OneOffs, birthdayTicks: BirthdayTicks = BirthdayTicks(), happenings: Happenings = Happenings(), presentIdeas: [String: [PresentIdea]] = [:], meals: Meals? = Meals())   // Copy
public enum Store: Hashable, Sendable, CaseIterable { case record, roster, oneOffs, birthdayTicks, happenings, presentIdeas, meals }   // Copy
public let meals: Int?                                                            // CommitmentsScreen.Counts
init(kept: Int?, stopped: Int?, oneOffs: Int?, happenings: Int? = 0, stoppedHappenings: Int? = 0, presentIdeas: Int? = 0, meals: Int? = 0)   // CommitmentsScreen.Counts, internal
public let mealsStay: Bool                                                        // CommitmentsScreen.AwaitingRestore
public init(asOf today: CalendarDate, keepingRosterAt place: URL = CommitmentsScreen.rosterPlace, keepingRecordAt recordPlace: URL = DayScreen.recordPlace, keepingOneOffsAt oneOffPlace: URL = DayScreen.oneOffPlace, keepingBirthdayTicksAt birthdayPlace: URL? = nil, keepingHappeningsAt happeningPlace: URL? = nil, keepingPresentIdeasAt presentIdeaPlace: URL? = nil, keepingMealsAt mealPlace: URL? = nil, whileOn birthdaySwitch: BirthdaySwitch? = nil, copyingTo copyPlace: CopyPlace? = nil)   // CommitmentsScreen
public init(at place: URL = CopyPlace.place, keepingRecordAt recordPlace: URL = DayScreen.recordPlace, keepingRosterAt rosterPlace: URL = DayScreen.rosterPlace, keepingOneOffsAt oneOffPlace: URL = DayScreen.oneOffPlace, keepingBirthdayTicksAt birthdayPlace: URL? = nil, keepingHappeningsAt happeningPlace: URL? = nil, keepingPresentIdeasAt presentIdeaPlace: URL? = nil, keepingMealsAt mealPlace: URL? = nil, asking momentNow: @escaping @Sendable () -> Moment?)   // CopyPlace
public init(keepingMealsAt mealPlace: URL, copyingTo copyPlace: CopyPlace? = nil)   // MealsScreen
public var saysACopyCanBeRestored: Bool                                           // MealsScreen
nonisolated static func mealPlace(besideRecordAt recordPlace: URL) -> URL         // DayScreen, internal
init(_ held: Meals)                                                               // MealDocument, internal
func formMeals() -> Meals?                                                        // MealDocument, internal
var all: Meals                                                                    // MealStore, internal
static func restore(_ copy: Copy, recordAt recordPlace: URL, rosterAt rosterPlace: URL, oneOffsAt oneOffPlace: URL, birthdayTicksAt birthdayPlace: URL, happeningsAt happeningPlace: URL? = nil, presentIdeasAt presentIdeaPlace: URL? = nil, mealsAt mealPlace: URL? = nil, stoppingAfter writes: Int? = nil) throws   // RestoreInProgress, internal
static func undoTornRestore(recordAt recordPlace: URL, rosterAt rosterPlace: URL, oneOffsAt oneOffPlace: URL, birthdayTicksAt birthdayPlace: URL, happeningsAt happeningPlace: URL? = nil, presentIdeasAt presentIdeaPlace: URL? = nil, mealsAt mealPlace: URL? = nil) -> Bool   // RestoreInProgress, internal
```

Acceptance tests attach at members that exist: `CommitmentsScreen`'s `makeACopy`, `askToRestore`,
`confirmRestoring`, `takeOut` and `storesNotRead`; `MealsScreen`'s six asks and `shown`; `CopyPlace`.

### A copy that says nothing of meals holds `nil`, and only reading one makes it

`Copy.meals` is `nil` for a file below form 5 and a value, empty or not, in every other copy. At form 5 a
missing or unformable one is damaged, and its envelope joins the later-version check. `Copy.init` defaults
to `Meals()`, because `nil` written at form 5 would read back as damaged.
- *Rejected:* a flag beside an empty value — two members that can disagree.

### A restore of such a copy has nothing to do with the meal place

It neither writes that place nor snapshots it, so neither its rollback nor a later undo can reach it, and a
meal place that cannot be written refuses nothing. The rollback puts a meals entry back only where there is
one. A restore in progress of the version before has no entry either and is undone the same way. ADR-1056 and
ADR-1071 are amended by a line each; no new record.
- *Rejected:* a snapshot put back unchanged — it would undo a meal added after the app was cut off.

### Seventh and last, and read beside an undo that fails

Meals are written after the present ideas (`stoppingAfter: 7`) and named after them everywhere. Where a save or
a restore in progress cannot be undone they are read on their own merits, as the three stores before them.

### The meal place stands beside the record place, and a day screen gains no parameter

The new parameters default to `meals.json` beside the record place, which in the app is
`MealsScreen.mealPlace`. A day screen undoes a torn restore there and reads nothing else of meals.

### The Meals screen writes the copy in `kept()`, and undoes nothing

One line there serves all six asks. It is reached through a commitments screen, which opens the places first.

### The sheet's two states

`Counts.meals` is `nil` for a copy that says nothing of meals and for a phone whose meals cannot be read;
`mealsStay` is true for such a copy unless the phone's meals read and are none (grill 9 and *Left open*).

### Shipped sentences settled in place

Seven requirements change where an older copy or a seventh place would make them false or short, one of them
renamed. The birthday ticks' and the happenings' name the places they had and stay true; they are left.

### What the shell draws

No layout question (`grill.md` § *Layout*): one line more in slots that exist, and no wireframe.
`SettingsView.swift`: the last line of each side of the restore sheet is *N meal(s)*. On the copy's side it is
*No meals in this copy, yours stay.* where they stay and *No meals in this copy.* where the phone has none; on
the phone's, *Your meals could not be read.* for either cause. Wherever a store is named, after the present
ideas': *Your meals could not be read.*, *Your meals were written by a newer version of DayByDay.*, *The meals
could not be taken out.*, and the stop's lower-case pair. `MealsView.swift`: *A copy can be restored from
Settings*, caption and secondary grey, under *The meals could not be read or could not be written.*

### Migration

A copy at forms 1 to 4 leaves the meals; an older app refuses one at form 5 as of a newer version. The meals'
file keeps its form. The copy at the copy place holds the meals from the next kept change on. Its state file
may now name `meals`, which an older build reads back as the record's stop.

## Risks / Trade-offs

- **The rollback's absent entry deletes the meals of a phone that refused an older copy** → the last AND of the
  refused restore, and the undo scenario, each go red on it; both were seen red in a trial.
- **`Counts.meals` defaulting to 0 hides a forgotten count** → the counts scenario asserts three against four.
- **An older copy does not mend an unreadable meal file**: copies stay refused until a newer copy is restored →
  the take-out is still offered, which a scenario pins.
- **A phone whose newest copy predates this Story keeps no meals in it** → the next kept change writes one.

## Open Questions

- **Whether "yours stay" is said where the phone has no meals** — taken as recommended: there the sheet says
  *No meals in this copy.* alone. Where the phone's meals cannot be read it is said, since the file stays.

No question is left that needs an answer before the delta can be read: the order of naming, the default place and
the undo follow the three stores carried before, and the rest is settled in `grill.md`.
