## Context

See `proposal.md` § *Why*, and `grill.md`, whose eight settled answers this delta is written on. The
facts the shape turns on, read off this worktree:

- **A row holds its standing and its shift**, and `rhythmInWords` says either one ahead of the plain
  schedule words. A weekly-quota day is never shifted, so a row holds at most one of the two.
- **`DayScreen.mark(on:)` is the precedent**: the screen answers what is drawn beside a row, and the
  row and both row requirements stay as shipped.
- **Row equality carries weight in the shell**: the notice, the open entry and the light tap on a
  kept change all compare rows or day views.
- **`BirthdaySwitch` is the only switch**, an `@Observable` class at a file of its own under
  `ApplicationSupport/DayByDay/`, built once in `ContentView.init`. `UserDefaults` is used nowhere.
- **Seven shipped requirements quote a plain row's words** in their scenarios, through the row.
- **`commitmentLine` composes name, hyphen and rhythm as one `Text`** for the day screen and
  Commitments alike.

## Goals / Non-Goals

**Goals:** every rule drivable through `DayScreen` and the new switch with no simulator; no shipped
scenario and no shipped test changed.

**Non-Goals:** no change to what a row is, holds or says; nothing on Commitments, the change sheet or a
look-back; no change to a one-off's "3 days late", a happening's times or the "Needed today" mark; no
general store for settings.

## Decisions

### The seam

```swift
@MainActor @Observable public final class RhythmSwitch {
    public static var place: URL { get }
    public init(at place: URL = RhythmSwitch.place)
    public private(set) var isOn: Bool
    public func turnOn()
    public func turnOff()
}
public init(startingFrom:asOf:…whileOn:sayingRhythmsWhileOn rhythmSwitch: RhythmSwitch? = nil, copyingTo:)  // DayScreen
public func wordsInRhythmsPlace(of row: DayView.Row) -> String?  // DayScreen
var saysNews: Bool { get }  // DayView.Row, internal
```

### The screen goes quiet, the row does not

`wordsInRhythmsPlace(of:)` answers `row.rhythmInWords` where the switch is on or `row.saysNews`, and
`nil` otherwise; `saysNews` is true exactly where the row holds a standing or a shift. `grill.md`
§ *Facts* expected the sentence "Every other row SHALL say its rhythm" to be reversed. It stands, and
the delta adds one sentence after it saying whose answer the drawing is.
- *Rejected:* a row formed quiet, its words `nil` — turning the switch would make every row a different
  row, losing a refusal told on one, and seven requirements would be carried as MODIFIED.
- *Rejected:* the shell choosing by `rhythmSwitch.isOn` — a rule where no test reads it (ADR-1019).
- *Rejected:* saying a rhythm where two names repeat — ADR-1034 refused reading a row off the rows
  beside it, and the roster refuses a second commitment of one name.

### The switch is read at the ask, not at forming

The birthday switch is read when a day view is formed, because it decides what the calendar is asked.
This one decides only words, so the screen reads `isOn` each time it answers and `@Observable` carries
the redraw. Handed no switch the screen is quiet, so no existing call site opens the real place.
- *Rejected:* re-forming the day view when Settings closes — a second path to one answer.

### A switch of its own, in the birthday switch's shape

`{ "on": true, "version": 1 }` at `rhythm-switch.json`, written whole with `.atomic` and `.sortedKeys`.
Anything unreadable, a later version included, opens off and is left alone until the switch is turned.
A write that fails is held for this run and not said, as `BirthdaySwitch` does.
- *Rejected:* one settings file for both — it would migrate the birthday switch to save one file.
- *Rejected:* `UserDefaults` — the first in the app, and outside the places a test can hand in.

### Migration

None — additive: a new file at a new place. A phone that updates has none there, so it opens quiet.

### The shell

- `ContentView.init` builds one `RhythmSwitch` beside `birthdaySwitch` and hands it to the day screen
  and to `SettingsView`.
- `rowContent` hands `screen.wordsInRhythmsPlace(of: row)` to `commitmentLine`, whose `rhythmInWords`
  becomes optional: `nil` draws the name alone, with no hyphen and no trailing space. Every other
  caller hands words as before. The mark only ever follows a standing, so it never stands alone.
- `SettingsView` gains a `Section` directly after Birthdays: a `Toggle` labelled "Rhythm", tinted as the
  Birthdays one is, and a caption footer "Every commitment's rhythm, on the day screen."

### What the shell draws

Option A for both halves, chosen at the layout round from
https://claude.ai/artifact/F3Q4sECanuk7vP4rG281pR.

```
Day, rhythm off                          Settings
+--------------------------------------+ +--------------------------------------+
|                        [list | gear] | |                               [Done] |
| Wednesday                            | | Settings                             |
| Today, 23 December 2026              | | +----------------------------------+ |
| <  M21 T22 (W23) T24 F25 S26 S27  >  | | | Copy place       Pick a folder > | |
| +----------------------------------+ | | +----------------------------------+ |
| | Creatine                     [x] | | |   Pick a folder to keep a copy there.|
| | Magnesium                    [x] | | | +----------------------------------+ |
| | Gym - 2/5x a week            [x] | | | | Birthdays                  ( o ) | |
| | Yuno - 1/6x a week (!)           | | | +----------------------------------+ |
| | Protein                        > | | |   Birthdays from your phone's        |
| | 37 of 140                        | | |   calendar, on the day they fall.    |
| | Nails - from Mon 21 Dec          | | | +----------------------------------+ |
| | ~Contact Lenses - to Mon 28 Dec~ | | | | Rhythm                     ( o ) | |
| | Weight                         > | | | +----------------------------------+ |
| | Vitamin D                        | | |   Every commitment's rhythm, on the  |
| | Journal                        > | | |   day screen.                        |
| +----------------------------------+ | | Copy                                 |
| ( New one-off                      ) | | [Make a copy / Restore from a copy]  |
+--------------------------------------+ +--------------------------------------+
```

## Risks / Trade-offs

- **The likeliest wrong implementation hides by what the row draws today**, a met quota or a day other
  than today going quiet with the rest. → The quota scenario asks a met week and the days either side.
- **The next likeliest puts the switch in the row.** → The on-and-off scenario holds the day view and a
  told refusal across the turn.
- **Rows that stay equal may not redraw**: a sheet's change once left a list row stale here. The words
  are read inside the row's own view, which `@Observable` tracks. → Walk picture W.3 is taken straight
  after Settings closes; a row still quiet there is a stop.
- **The carried requirement is over its word budget**: it shipped at 246 words. Splitting it would move
  fourteen scenarios for one added sentence, so it is carried whole.

## Open Questions

None. `grill.md` § *Left open* is "None.", and writing the delta raised nothing that is the owner's: a
switch whose place cannot be read or written follows the birthday switch, and when a turn is followed
is not something a person can see through the sheet. No residual round is outstanding.
