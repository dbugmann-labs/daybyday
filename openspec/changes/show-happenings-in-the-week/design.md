## Context

See `proposal.md` § *Why*, and `grill.md`, whose seven settled answers this delta is written on. The facts the shape
turns on, read off this worktree:

- **The week screen reads two places and keeps what it read**; paging reads nothing. The app opens it on its default
  places, and the happening place has a shipped default beside the record place, which the day screen uses too.
- **The day screen reads its happenings on their own**: a record or roster it cannot read, and a restore it cannot undo,
  leave its happening rows standing. The commitments screen does the same.
- **A happening's month calendar already words a day with its count**, "8 October 2026, 2 times", and counts an
  occurrence on a day after today like any other.
- **`TimesMark` draws the chosen mark**, 19 pt beside a dot of 14, with its number in the colour of a grouped card.
- **The week is drawn again where its value differs**, so a happening's lines have to be part of that value.
- **"No commitments this week."** is the shell's, for a week with no group. No requirement says it.

## Goals / Non-Goals

**Goals:** every line, count, figure and word, and every week offered, drivable through `WeekScreen` with no simulator.

**Non-Goals:** one-offs and birthdays stay off the week. No time and no note is shown on it, nothing is entered on it,
and no line of a commitment changes. No total beyond one happening's own week.

## Decisions

### The seam

`WeekScreen`, as shipped. It gains:

```swift
public init(asOf:keepingRecordAt:keepingRosterAt:keepingHappeningsAt happeningPlace: URL? = nil)  // WeekScreen
public private(set) var happeningState: RosterState                          // WeekScreen
public let happenings: HappeningGroup?                                       // WeekScreen.Week, nil where none came
public struct HappeningGroup: Hashable, Sendable { heading: String, lines: [HappeningLine] }
public struct HappeningLine: Hashable, Sendable { name, timesInWords, timesReadAloud: String, marks: [HappeningMark] }
public struct HappeningMark: Hashable, Sendable { times: Int, inWords: String? }
static func LookBackWords.timesShort(_ count: Int) -> String                 // internal, "3x"
```

The three shipped parameters and their defaults stay as they are. `DayScreen`'s private opening of the happening place
becomes internal, and both screens use it.

### A line of its own, and not a `Row`

A happening line stands beside `groups`, in a member of its own, as the day view has its birthdays and one-offs.
- *Rejected:* one more field on `Row` and a group with a flag. Every shipped rule about rows (outcomes, the figure, the
  day screen's order) would need "but not a happening's".
- *Rejected:* a case beside the outcomes on `Mark`, which #491 changes too.

What makes two `Row`s equal does not change. Two happening lines are equal where their name, figure and seven marks are:
the synthesised equality, with no identity in it, so a happening deleted and made again under its name, with the same
marks, is the same line. Nothing on a line leads to its happening, so nothing is lost by that. Two weeks are equal only
where their `happenings` are too, and that is what has the page drawn again.

### The count is stated in `week`, not read off a look-back

The week has days of months a happening's look-back has no calendar for: those before its earliest month. So the line
counts the occurrences itself, and borrows only the words, which one shipped function forms for both.

### The figure is "3x", and is read aloud as "3 times"

The owner's own wording for the eye (Settled 4). VoiceOver would say "three x", so the Kit hands the count in the
look-back's words beside it. A quota's figure has no such second wording and keeps what it has.

### The two halves of the week are read apart

Happenings that cannot be read take away the happening lines alone; a record or roster that cannot be read takes the
rows alone. It is what the day screen does. So the weeks offered go by whatever can be read.
- *Rejected:* one unreadable place empties the week. The headaches would vanish because of a broken roster.

That a copy can be restored is then said for the happenings too, as the day screen says it.

### The shell (ADR-1019: no rule the Kit does not state)

- **The heading and the lines** are drawn as a category's: the heading in its style after a divider, which a week with no
  group before it does not have; then a line each, with hairlines between. The name has `timesInWords` after it in a
  quota figure's place and style. Columns, press, today's band and large text are those of a commitment's line.
- **The lines are keyed by position**, in a `ForEach` of their own after the groups', as commitment rows are. Two
  happenings cannot share a name, but a key by name would make a renamed line a new one, and a line holds no state that
  a key would have to carry along.
- **The mark** is `TimesMark` at 14, told the colour its number is drawn in: the plain page here, the card where it
  stands today. A day with none draws nothing, not the faint dot. Nothing is faded, a day to come included.
- **VoiceOver** hears the name with `timesReadAloud`, and each day its words with the action that opens it, as in a
  commitment's line.
- **"No commitments this week."** stands where the week holds neither a row nor a happening line and both the record and
  the roster were read: its words as they are, for they are true of both such weeks. A week with happening lines alone
  has its heading and them, and no sentence.
- **Happenings that cannot be read** are said in the card over the table, in the day screen's two sentences, moved out
  of `ContentView.swift` into `StoreLines.swift` so that both screens say one text. The card is drawn where the record,
  the roster or the happenings are anything but kept, or a copy can be restored. Today's condition does not ask after the
  happenings, and those a later version wrote, alone, meet no other part of it: the week would lack them and not say why.

### What is shared with #491

`mark-a-moved-day` (PR #499) amends the requirement *A week screen says of each day what the month calendar says of
it*. This delta leaves that one alone, so the two archive in either order with no delta refreshed. They meet in code and
in prose: `WeekScreen.swift` and `WeekView.swift`'s cell, `LookBackMonths.swift`, the end of `CONTEXT.md` § *Week
screen*, and the head of ADR-1045's dated list. Whichever lands second rebases: it keeps both texts, newest first in the
ADR, and gives a commitment's cell its arrow and a happening's cell none.

### Migration

None — additive. No persisted type and no encoding changes.

### What the shell draws

Option A, "Counted dot", chosen at the layout round from https://claude.ai/artifact/CAv1iTJD6QxJGY7gxkeoW5.

```
A. Counted dot
 <       28 Dec 2026 – 3 Jan 2027       >
                  M   T   W   T  |F|  S   S
                 28  29  30  31  |1|  2   3
 ------------------------------------------
 Supplements
 Creatine         K   K   K   K  |K|
 Magnesium        o   K   K   -  |K|
 ------------------------------------------
 Sport
 Gym              K   .   K   .  |K|
 Run              .   K   .   o  |.|
 Yuno 3/5         K   .   K   K  |.|
 ------------------------------------------
 Happenings
 Kopfweh 3x           *      (2) | |          *   = dot in the text colour, once
 Augenmigräne 1x                 |*|          (n) = larger dot, number inside it
   days it did not happen: nothing
   largest text: marks on a line under the name, same size
```

## Risks / Trade-offs

- **The likeliest wrong implementation reads the day screen's list**, which leaves stopped happenings out. → 2.2, 4.1.
- **The second stops the counts at today**, as a commitment's outcomes stop. → 3.1.
- **The third looks a day up in the look-back's calendars**, which have none before the earliest month. → 3.2.
- **The fourth returns early on an unreadable record** and loses the happenings with it. → 5.2.
- **The number inside a dot stays small at the largest text**, because the week's marks do not grow. Accepted by the
  owner at the layout round; VoiceOver says it.
- **`week`'s Purpose still says "every commitment"** once this is archived. No delta heading reaches a Purpose, as
  `docs/open-questions.md` has it of two others; the requirements are right.

## Open Questions

None. `grill.md` § *Left open* had two things for the writing: what an early or an empty week says, settled in § *The
shell*, and the meeting with #491, settled above. No residual round is outstanding.
