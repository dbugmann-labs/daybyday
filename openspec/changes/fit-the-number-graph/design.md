## Context

See `proposal.md` § *Why*, and `grill.md`, whose eight settled answers this delta is written on. The
facts it turns on, read off `origin/main` or measured in a throwaway app on an iOS 27.0 simulator:

- **The bounds are four stored members of `LookBack.Graph`**, worked out once when it is formed, for
  a number and a total alike. Eight carried tests read them, all in `LookBackTests.swift`.
- **`Commitment.Range.isShort` is the day screen's rule** and is `fileprivate` in `DayView.swift`.
- **`LookBackView.body` asks the screen for the whole look-back every time it is evaluated**, a walk
  of every day since the day kept from.
- **A scrollable `Chart` reports its scroll phases** to `.onScrollPhaseChange`: `interacting` for as
  long as a finger is down, held still included, then `idle`, or `decelerating` and `idle` after a
  fling. `.chartScrollPosition(x:)` says the left edge, over a hundred times in one fling.
- **That binding goes stale on a change of span**: the chart keeps its left edge, or slides it only as
  far as the longer window needs, and does not write the slide back.
- **A `Chart` does not clip to its values axis.** A trace joined to a value outside it was drawn over
  the text above the chart. `.chartPlotStyle { $0.clipped() }` cut it at the plot, and with the
  total's 6pt of range padding every dot at the lowest and the highest stayed whole.

## Goals / Non-Goals

**Goals:** every rule of the delta under Kit test at the existing seam; the page showing the days it
asks for, and refitting without a jolt.

**Non-Goals:** the average, which stays the span's newest days; where a change of span leaves the
graph, which stays as shipped; the padding around a graph whose lowest is its highest; anything a
total draws.

## Decisions

### The seam

```swift
public func bounds(over shown: ClosedRange<Int>) -> Bounds   // LookBack.Graph
public struct Bounds: Hashable, Sendable { public let lowest: Decimal; public let lowestInWords: String; public let highest: Decimal; public let highestInWords: String }   // LookBack.Graph
```

It is reached through the existing seam, `CommitmentsScreen.lookBack(at:)`. `shown` holds places in
`days`, as a point's `day` does, and may run past either end. `Graph` loses its stored `lowest`,
`lowestInWords`, `highest` and `highestInWords`, and `isShort` drops its `fileprivate`.

### A method in place of the four members, for both kinds

The page then has one thing to ask, and nothing left to read that is out of date; for a total it
answers the same two for any run, so the page need not know which kind it draws. The cost is eight
carried tests reading the bounds through the method, one of them with a new answer.
- *Keep the four, meaning every day, and add the method:* rejected — a page still reading them would
  compile and draw the flat line.
- *`bounds(over: Span, from: Int)`:* rejected — the Kit would learn to scroll, for a length the page
  already reads off `Span.lengthInDays`.

### "Days shown", not "stretch"

`grill.md` says "the stretch of days the graph is showing". **Stretch** is already the target rule's
word, in `CONTEXT.md` and on `Graph`, so the delta says **days shown**, landed in `CONTEXT.md`.

### Days shown with no value take every value the graph has

This is the first edge the grill left to the delta. The trace crossing such days joins two of those
values, so it is always on the plot, and a page opened on a month with nothing in it says true ends.
- *The values either side:* rejected — after the newest value there is only one, said twice.
- *No bounds at all:* rejected — the axis would vanish mid-scroll and come back.

### The trend moves neither bound

This is the second edge. A trend point is an unrounded average, so as a bound it would be written as
up to 38 digits, against settled answer 5, and the axis would jump as the trend is switched on. Only
the first six days shown can hold one outside the bounds; the trend runs off the plot there, as the
trace does towards a value off screen.
- *Widen the plot and not the labels:* rejected — the labels would no longer be the axis's ends.

### A short range widens by the days shown, not for good

A value outside the newest range, kept under an older one, widens the axis only while it is on
screen. Off screen the range has its own ends back, which is what settled answer 4 keeps it for.
- *Widen for every value the graph has, as shipped:* rejected — a mood of 1 to 5 would run to 8
  for as long as it is kept, over one old day.

### The shell (ADR-1019: no rule the Kit does not state)

No layout question (`grill.md` § *Layout*), so there is no option and no wireframe. In
`LookBackView.swift`:

- **The days shown are the scroll's left edge to the nearest whole day, and as many as
  `Span.lengthInDays`**, or every day under All.
- **They are taken when the scroll phase returns to `idle`**, never from the position as it moves.
  "Once the person lets go" is read as once the graph is still, a fling running on after the finger.
  The new axis is animated in.
- **The scroll's state lives in a view of its own that is handed the graph**, so a scroll never
  evaluates the `body` that asks the screen for the look-back.
- **A change of span writes the left edge itself**: where it was, moved only as far as the new window
  needs to stay within the graph, which is what the chart does unasked. The axis refits at once.
- **The plot is clipped, with the total's 6pt of range padding on a number's graph too.**
- **The lane of the two labels is as wide as the widest value any day of the graph could put there**,
  so the plot does not change width, and the days under it do not move, when the labels change.

## Risks / Trade-offs

- [The scroll phases were measured on iOS 27.0 alone, and the project's target is 26.0] → no 26
  runtime is installed here. The `phone:` line proves it on the phone the app is for.
- [One value, or values all alike, on the days shown pads the axis by a tenth and writes that value
  at both ends] → shipped for a graph of one value, and now met on any calm month. Left as it is; a
  finding at G7 if W.1 to W.3 read badly for it.
- [A half-visible day at either edge may count or not] → less than half a day's width, about 5pt at
  Month.
- [`quiet-the-rhythm` (#445) is in flight in `DayView.swift`] → this Story changes one access word
  there. A conflict in `src/` is the implementer's; one in this folder is a stop.

## Open Questions

None. `grill.md` § *Left open* handed this delta two edges, days with no value and a trend point
outside the values, and both are decided above. Writing it raised no question whose answer would
move a requirement.
