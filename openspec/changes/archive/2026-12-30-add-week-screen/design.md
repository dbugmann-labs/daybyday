## Context

See `proposal.md` § *Why* and `grill.md`, whose ten answers this delta is written on. What the shape turns on,
read off this worktree, a throw-away Kit and a throw-away build of option B on an iOS 27.0 simulator:

- **A look-back walks every day since a commitment began**, and there is one for each commitment. It reads each
  day through `DayReading`, from a chain of eras and the one of them that holds the day.
- **That chain and that lookup exist twice**: `WeekQuota.chain` and `WeekQuota.link(holding:in:history:)`, and
  private copies of both in `LookBack`. They say the same today.
- **`DayReading` answers a due day to come as still due.** The look-back never asks past today.
- **`Roster.groups(on:)` leaves out a commitment stopped before that day**, or away on it, and a commitment may have
  had a row earlier in the same week.
- **The opening of a day screen writes**: it takes on the day-one roster, moves an earlier form up and undoes a
  save or a restore left unfinished. The app always opens it first.
- **All thirteen rows of the drawing fit** on an iPhone 17 without scrolling, at the size the app has by default,
  and seven columns of 34 pt stand beside a two-line name. At the largest text the name stands above them.

## Goals / Non-Goals

**Goals:** the week cannot come to disagree with the month calendar, by one path and not by care; every rule is
driven at the Kit with no simulator; option B as drawn.

**Non-Goals:** no tap on a day or a name (#455); no total, percentage or run; no one-off, happening or birthday;
no explanation of the marks; nothing watches for midnight while the app stays in front.

## Decisions

### The seam

```swift
@MainActor @Observable public final class WeekScreen
public init(asOf today: CalendarDate, keepingRecordAt recordPlace: URL = DayScreen.recordPlace, keepingRosterAt rosterPlace: URL = DayScreen.rosterPlace)
public private(set) var week: Week
public private(set) var previousWeek: Week?
public private(set) var nextWeek: Week?
public private(set) var recordState: DayScreen.RecordState
public private(set) var rosterState: RosterState
public var saysACopyCanBeRestored: Bool { get }
public func showPreviousWeek()
public func showNextWeek()
public func showPresentWeek()
public func returnedTo()
public func shown(asOf today: CalendarDate)
public struct Week: Hashable, Sendable { let inWords: String; let days: [Day]; let groups: [Group] }  // WeekScreen
public struct Day: Hashable, Sendable { let letter: String; let date: CalendarDate?; let isToday: Bool }  // WeekScreen
public struct Group: Hashable, Sendable { let category: String?; let rows: [Row] }  // WeekScreen
public struct Row: Hashable, Sendable { let name: String; let quotaInWords: String?; let marks: [Mark] }  // WeekScreen
public struct Mark: Hashable, Sendable { let outcome: DayOutcome?; let inWords: String? }  // WeekScreen
static func form(for commitment: Commitment, keptUntil: CalendarDate?, in roster: Roster, today: CalendarDate, history: History) -> LookBack  // LookBack, internal
func entryGroups(on date: CalendarDate, takingIn others: Set<Int>, recordedIn history: History?) -> [(category: String?, places: [Int])]  // Roster, internal
```
Every member of the five structs is public. `days` and `marks` hold seven each, in one order, for #455.

### One path for what a day was

`LookBack` gives up its private `chain` and `era(holding:)` for `WeekQuota`'s, and the week takes the same three
steps, asking for no day after today: `WeekQuota.chain`, `WeekQuota.link(holding:in:history:)`, `DayReading`. A day's
spoken words come from one function both use. Compared over 1,169 random rosters and 211,515 days, the two differ on
none, and on hundreds once the week was made to forget what a day away holds.
- *Rejected:* seven days read out of every look-back — it walks years for a week: 250 ms where the week takes 42.
- *Rejected:* leaving the two copies — a later Story mends one, and the screens part without a word.

### The day screen's groups, with the week's other rows taken in

A row stands under the category of the era that holds its last counted day. The order is `Roster.entryGroups`' on
the week's last day, or today, and the day screen's `groups(on:)` is formed from it. A commitment with a row and not
on that day is taken in at its roster place, and can so bring its group forward.

### A week's own reading, and no write

The screen opens both stores itself, which writes nothing; the day screen's hold what that screen last read
(ADR-1071). It undoes no unfinished save or restore, and says beside one what a day screen says that fails to.

### Both neighbours whole, and what that costs

`previousWeek` and `nextWeek` are formed with the week shown, rows and all, so a swipe never uncovers an empty
list; a `nil` is an arrow that leads nowhere. Paging moves two of the three along and forms the third.
A release build on a Mac, fifteen commitments, five years of record (20,000 entries): choosing the tab takes 126 ms,
nearly all of it reading the two files, as coming back to Day does; with one year, 25. Paging takes 0.1 ms. Where
days away cover the weeks, forming three takes 42 ms and a page at most 28. Not measured on a phone.

### The shell

- `Tab("Week", systemImage: "calendar")` between the two. The screen is formed when the tab is first chosen and
  kept; coming back to it calls `returnedTo()`, the app shown again `shown(asOf:)`. Tapped again, it calls
  `showPresentWeek()` where there is a week after, and scrolls to the top where there is none.
- `WeekView.swift` draws the week's words between "Week before" and "Week after", which stand still, and under them
  three pages, each its letters and numbers over a scrolling table, slid by `PageSlide` as the day's lists are. A page
  opens at its top, and VoiceOver reaches the shown one alone.
- `OutcomeMark` draws the marks at 14 pt; a day not due is a dot of 4 pt here (ADR-1045, amended). Today's band
  runs from the letter down the table, in the accent colour at about 12 %.
- At the accessibility sizes the name stands above its marks. The week's words are capped at the first of those
  sizes, the letters and numbers at `xxLarge`, where seven columns still stand.
- A week with no row says "No commitments this week.", only while both places can be read. The day screen's lines
  about the two places and the copy become one view both screens draw.

### Migration

None — nothing new is stored, and no form of any file changes.

### What the shell draws

Option B, "One table", chosen at the layout round from https://claude.ai/artifact/7cMzKrFb2kJhy9BESfCGW2.

```
 ‹         21–27 Dec 2026          ›
               M  T  W  T  F  S  S     stays
              21 22 23 24 25 26 27     stays
 ────────────────────────────────────
 Supplements
 Creatine      ●  ●  ●  ●  ●  ○  ●
 Magnesium     ●  ●  ●  –  ●  ●  ●
 Protein       ●  ●  ○  ●  ●  ●  ●
 ────────────────────────────────────
 Sport
 Gym           ●  ·  ●  ·  –  ·  ·
 Run           ·  ●  ·  ○  ·  ·  ●
 Public pool   ·  ·  ·  ·  ·  ●  ·
 Yuno 4/5      ●  ●  ·  ●  ●  ·  ·
 ────────────────────────────────────
 Care
 Nails         ·  ·  ·  ·  ·  ·  ○
 Contact lenses·  ·  ·  ·  ·  ●  ·
        ( Day | [Week] | Lists )
```

## Risks / Trade-offs

- **Choosing Week reads both files whole**, a noticeable wait on an old phone after years. → It is what choosing Day
  costs already; the `phone:` line looks at it.
- **Days away are looked up by going through the record**, which is all of the 42 ms. → Left as it is: the look-back
  pays it too, and mending it belongs to the record.
- **`read-a-day-in-the-calendar` (#451) is open beside this one** and touches `LookBack.swift`, `LookBackMonth.swift` and
  *Month calendar* in `CONTEXT.md`. → Neither rests on the other, and the Kit files were merged in a trial without a
  conflict. Whichever comes second rebases; in `CONTEXT.md` both texts stay.
- **`add-meal` (#456) adds a page under Lists** in the same `ContentView.swift`. → The third tab touches the tabs alone.
- **A phone whose clock was set back** can hold a quota that begins after today in a week a gap opens: the look-back
  then says that week as "0/1" and the row says no figure. Accepted.
- **At midnight the screen goes on marking yesterday** until the app is shown again, as the day screen does.

## Open Questions

None. `grill.md` left one, how far the week reads ahead for the swipe: one whole week on either side, §
*Both neighbours whole*. Its six assumptions are said to the owner at G4. No residual round is outstanding.
