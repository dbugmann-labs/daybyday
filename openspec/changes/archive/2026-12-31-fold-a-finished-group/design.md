## Context

See `proposal.md` § *Why* and `grill.md`, whose eight answers this delta is written on. What the shape turns on
was read off the code, off a scratch copy of the Kit in which all eighteen scenarios and every carried test
passed, and off a throw-away build on an iOS 27.0 simulator with the Week tab, the Meals page and the new head
merged into it:

- **Folding as the app is shown is seen.** The app is told it is active about a quarter of a second into the
  opening animation, and the rows were filmed going away in it. Folded as the app is left, the lines stand
  folded from the first picture of the opening.
- **Left** is the `background` phase. The Control Centre and a notification give `inactive` alone, by `grill.md`.
- **The day view is formed anew after every change** and is what it holds, so it cannot remember an opening.
- **The day view of the today is drawn in two places**: as the one shown, and beside the day before or after it
  during a swipe.
- **A category is a word on each commitment**, with one group for each word, and nothing else identifies a group.
- **The list keeps its place**: what stands above a turned heading does not move, and when groups fold while the
  app is away the topmost row on the screen stays where it is, as far as the list is still long enough for it.

## Goals / Non-Goals

**Goals:** every rule about when a group folds and what a finished one is can be driven at the seam; the shell
says that the app was left and that a heading was tapped, and draws; nothing is seen to move on opening.

**Non-Goals:** no folding on another day, on the Week tab or under Lists; no setting for it; nothing written to
any place; no count.

## Decisions

### The seam

```swift
public enum Folding: Hashable, Sendable { case notOffered, open, folded }  // DayScreen
public func folding(of group: DayView.Group) -> Folding  // DayScreen
public func toggleFold(of group: DayView.Group)  // DayScreen
public func left(with open: Open = .nothing)  // DayScreen
```

`shown(asOf:with:)`, `returnedTo(from:)`, `Open` and `DayView.Group` keep their signatures. "Turned" in a scenario
is `toggleFold`, "left" is `left(with:)`, and folding is "offered" where `folding(of:)` is not `.notOffered`.

### The day screen holds the folded categories, beside the day view and in memory

Beside the day view, so that forming it again forgets nothing; in the day screen, because it alone knows the
today, the day shown and when either moves. A set of words is enough: every folded one is finished, so whenever a
day view is formed the set loses what is finished no longer. No carried test reads it.
- *Rejected:* the shell's own state — the rules would be tested by no one, and a swipe draws a group twice.
- *Rejected:* a mark on the group or its rows — a day view would no longer be only what it holds.
- *Rejected:* the commitments of a finished group as the key — a word is what a heading says, and one commitment
  more or fewer would make it another group.
- *Rejected:* a file — the grill settled that a launch folds everything finished.

### Folded as the app is left, not as it is shown

The person cannot tell the two apart, but for the jump the first one spares them. `shown` therefore folds nothing
on the same day, which is also what the Control Centre needs. Only on another day than the one it held does it
fold, for a day that had not begun when the app was left; there the whole list is another one anyway.

### What finished means, row by row

| Row | Left to do |
|---|---|
| Tick, number with or without a range, note | until kept |
| Total | until its target is reached; at or above it is kept |
| Weekly quota | until kept that day, or until the week has what it owes; a week that owes nothing has it |
| Declined, or its due day moved away | nothing |
| Due day moved here | until kept or declined |
| Waiting | until its waiting day is done |
| Hidden by days away | it is no row; with a record it is one, and counts as any other |
| Record that cannot be read | as no record: what needs one is left to do |

One row makes a group as well as five, and a group whose every row was declined is finished: nothing is left.

### A day view beside the shown one answers for itself

`folding(of:)` reads the group's own date against the today, so the today drawn beside yesterday looks as it
lands. `toggleFold` acts on the shown day view alone, as every act on a row does.

### No shipped requirement moves

*A row says whether it offers anything at all* says a row's offer must not hide it. That compares a row with
another; a fold puts away a whole group alike, for having nothing left. Every other rule about rows is about the
day view, which holds them all as before.

### The shell

Each of these was tried on the simulator and works, but for what *Risks* names; none needs searching for again.
- **The app left**: `.onChange(of: scenePhase)` tells `screen.left(with: whatIsOpen())` at `.background`, after the
  one-off field and the day swipe have been settled as now. A page standing on the Day tab with nothing over it
  is nothing open; with its sheet open it is `overAnotherPage`, and so is a sheet under Lists.
- **The heading** stays a `Section` header. Where folding is offered it is a plain-style `Button` over an `HStack`:
  name, `checkmark` in green where folded, `Spacer`, then `chevron.right` in `.caption` and `.tint.secondary` as a
  number's row has it, turned 90° where open, and `contentShape(Rectangle())`. Where not, it is the `Text` of today.
- **The rows** are drawn unless folded. A `Section` without rows draws its header and nothing else.
- **The slide**: `toggleFold` inside `withAnimation(reduceMotion ? nil : .default)`. Leaving is not animated.
- **The air**: the heading's bottom inset is 18 instead of 6 where the group is folded and the next one has no
  category; that is 24 pt from line to card. `listSectionSpacing` on one section does not do it: the list
  takes the mean of two neighbours', so the heading above moves too.
- **To the top**: `scrollToTop` aims at a row, and a folded group has none. It takes the first one-off where every
  group is folded, not only where there are none. An id on a heading does not work: the list does not move.
- **VoiceOver**: the name as label, a heading and a button, with the value "Nothing left to do, collapsed" or
  "Expanded". Read off the accessibility tree, not heard.

### Migration

None — no form of any file changes, and nothing new is stored.

### What the shell draws

Option A of three, "Heading line", with the arrow at the very right by the owner's change, chosen at the layout
round from https://claude.ai/artifact/HPxFCn7MFVuPgJpZ66q7w6.

```
folded                          open, nothing left to do         something left to do
 Supplements (v)          >      Supplements              ⌄       Sport
                                [ Creatine (struck)    v  ]      [ Gym (struck)        v  ]
 Sport                          [ Magnesium (struck)   v  ]      [ Yuno - 3/5x a week     ]
[ Gym (struck)        v  ]
```

## Risks / Trade-offs

- **A group finished under an open sheet stays open** once the sheet is closed, until the app is next left. The
  other way round something would move under the person's hand.
- **A renamed category stands open** where its old word was folded: it is another group to everything that reads it.
- **With no row at all on the day**, every group folded and no one-off or happening, Day tapped again cannot scroll.
  It matters only where the lines alone are longer than the screen, about twelve groups at the usual size.
- **Green says one thing more.** ADR-1045 kept it for a kept row, and is amended with the owner's choice.
- **Not tried:** a real phone and its iOS 27.1, the lock button, the Control Centre, Reduce Motion, and #452's page
  standing on Day. `tasks.md` has a `phone:` line or a box for each.

## Open Questions

None. `grill.md` left one, where the Kit holds what is folded: decided above. Its five assumptions are put to the owner
at G4, with three of this delta's: a renamed category stands open, a group finished under an open sheet stays open
until the app is next left, and a weekly goal that owes nothing this week has nothing left to do.
