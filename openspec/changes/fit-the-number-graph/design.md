## Context

See `proposal.md` § *Why*, and `grill.md`, whose ten settled answers this delta is written on. The facts
it turns on are read off `origin/main` or, where they are Swift Charts' own, off this page built from
the branch and driven on an iOS 27.0 simulator:

- **On `main` the bounds are four stored members of `LookBack.Graph`**, one pair for the whole graph.
  Eight carried tests read them. `Commitment.Range.isShort` is `fileprivate` in `DayView.swift`.
- **`LookBackView.body` walks every day since the day kept from each time it is evaluated.**
- **A scrollable `Chart` says its phase** to `.onScrollPhaseChange`: `interacting` while a finger is
  down, `decelerating` after a fling, then `idle`.
- **The chart does not reliably go where it is told.** Shipped, a change of span comes back to the
  newest days from some places and stays back from others. A left edge written through
  `.chartScrollPosition(x:)` while the graph glides is dropped: Month came to rest on July, with the
  binding and the axis saying December.
- **The chart draws its overlay again at each step of a scroll**, and `LookBackView.body` not once.
  There `proxy.plotFrame` is the whole record, sliding, and the overlay's own width is what is on
  screen. The shipped day labels, three days of the opening window, are kept inside the first alone.
- **A `Chart` does not clip to its values axis**: a trace to a value outside it is drawn over the page.

## Goals / Non-Goals

**Goals:** every rule of the delta under Kit test at the existing seam; the page showing the days it
asks for, saying which they are, and refitting without a jolt.

**Non-Goals:** the average, which is the span's newest days already; the dates under Year and All; the
padding around a graph whose lowest is its highest; a total's axis.

## Decisions

### The seam

```swift
public func bounds(over shown: ClosedRange<Int>) -> Bounds   // LookBack.Graph
public struct Bounds: Hashable, Sendable { public let lowest: Decimal; public let lowestInWords: String; public let highest: Decimal; public let highestInWords: String }   // LookBack.Graph
```

Reached through the existing seam, `CommitmentsScreen.lookBack(at:)`. `shown` holds places in `days`, as
a point's `day` does, and may run past either end. `Graph` loses its four stored bounds, and `isShort`
its `fileprivate`. The delta says **days shown** where `grill.md` says "stretch": that is already the
target rule's word, in `CONTEXT.md` and on `Graph`.

### A method in place of the four members, for both kinds

The page then has one thing to ask and nothing out of date to read; a total answers the same two for
any run. The cost is eight carried tests reading the method, one of them with a new answer.
- *Keep the four and add the method:* rejected — a page still reading them would draw the flat line.
- *`bounds(over: Span, from: Int)`:* rejected — the Kit would learn to scroll, for a length the page
  already reads off `Span.lengthInDays`.

### Days shown with no value take every value the graph has

The first edge the grill left. The trace crossing such days joins two of those values, so it is always
on the plot, and a page opened on a month with nothing in it says true ends.
- *The values either side:* rejected — after the newest value there is only one, said twice.
- *No bounds at all:* rejected — the axis would vanish mid-scroll and come back.

### The trend moves neither bound

The second edge. A trend point is an unrounded average, so as a bound it would be written as up to 38
digits, against settled answer 5, and the axis would jump as the trend is switched on. Only the first
six days shown can hold one outside the bounds; the trend runs off the plot there, as the trace does.
- *Widen the plot and not the labels:* rejected — the labels would no longer be the axis's ends.

### A short range widens by the days shown, not for good

A value outside the newest range, kept under an older one, widens the axis only while it is on
screen. Off screen the range has its own ends back, which is what settled answer 4 keeps it for.
- *Widen for every value the graph has, as shipped:* rejected — one old day would hold it wide for good.

### Settled answers 9 and 10 are not requirements

The Kit already states, under test, all the page needs for them: a span's length, its newest days, each
day in words. What failed was the chart not going where it was told, and labels placed for days off
screen. A scenario would pass with the page still wrong, so W.3, W.4 and W.7 hold both.

### A change of span draws the graph anew

The graph card is a new view for each span, and so opens on the newest days, fitted to them, with no
point picked. It held from every place tried, a glide included.
- *Write the new left edge:* rejected — the chart drops it in a glide (§ *Context*).

### The dates follow the graph on Month and 3 months

The labelled days are the shipped three of the opening window, a third of it apart, carried on at that
distance back to the first day; where none is on the graph, its newest day. Each has a gridline, and a
label placed in the overlay with no state added:
- it stands under its own day, moved in at the two ends of the record as shipped;
- from the newest back, one drawn within 8pt of the last kept is left out, and those kept are the same
  wherever the graph has been scrolled to;
- a kept one is drawn only while all of it is on the plot. Where none is, one is held inside it: of
  those kept whose own day is on the plot, the one whose day is nearest the middle, and with no such
  day the labelled day nearest the middle, left out or not. One wider than the plot ends at its right
  edge.

The day is measured and not the label, which at larger text reaches the plot while its day is off it.
So one is always said, and of a day on the plot. There is always such a day: the labelled ones are a
third of the window apart, up to both ends of the record, and a shorter record is all on the plot.

Opening says the dates it does today, save a middle one drawn that close to the newest.
- *Three dates picked afresh for the days shown:* rejected — they would jump, or be gone mid-scroll.

### The shell (ADR-1019: no rule the Kit does not state)

No layout question (`grill.md`), so no wireframe. For a number and a total, which share the card:
- **The days shown are the scroll's left edge to the nearest whole day, and `Span.lengthInDays` of
  them**, or every day under All, taken on opening and when the phase returns to `idle`, so once the
  graph is still. The new axis is animated in.
- **The scroll's state lives in the card, which is handed the graph**, never in `LookBackView`.
- **A number's plot is clipped, and both kinds have 6pt of range padding**, which keeps the end dots
  whole. A total's is left unclipped on purpose: its axis holds every value it draws, and clipping
  would only shave about 1pt off the ring on its newest dot.
- **The lane of the two labels is as wide as the widest value the graph could put there**, so a scroll
  that changes the labels moves nothing else.

## Risks / Trade-offs

- [Everything about the chart was measured on iOS 27.0 alone, the app's minimum, and on no later one] →
  the walk here runs on 27.0 too, and CI's `ui-smoke`, on 27.2, opens no look-back. W.6 is the only
  check on a later iOS, and a failure there comes back to this design.
- [Not measured: whether a scroll of a long record is smooth on a phone, since the card and its chart
  are evaluated at each step, and whether a change of span flashes] → W.6 judges both.
- [Year says no date once it is scrolled back on a record longer than a year, and All says one month
  where several fit] → shipped, and outside settled answer 10. Known, and not taken here.
- [One value, or values all alike, on the days shown pads the axis by a tenth and writes that value
  at both ends] → shipped for a graph of one value, and now met on any calm month. Left as it is; a
  finding at G7 if the walk reads badly for it.
- [A half-visible day at either edge may count or not] → less than half a day's width, about 5pt at
  Month.

## Open Questions

None. The two edges `grill.md` § *Left open* handed this delta, days with no value and a trend point
outside the values, are decided above, and answers 9 and 10 closed what the first build raised.
