# Grill — fit-the-number-graph

*One question at this Story grill, 2026-12-27, and two more once building had begun, on top of the owner's
answers to the "next steps" proposal and B-088's Feature grill (one fact agent).*

## Settled

1. **A typed number's graph takes its lowest and highest from the values on screen, not from the range
   declared.** *At 60 to 90, four weeks between 73.6 and 74.9 draw a flat line.*
2. **On screen means the stretch of days the graph is showing**: the picked span, wherever it has been
   scrolled to. Month fits that month, Year fits that year. *Asked, because the graph scrolls sideways
   and today's lowest and highest are taken once over everything. The owner chose this over one fixed
   axis for the whole record, knowing that the same kilo then looks taller in a calm month than over a
   year.*
3. **After a scroll the top and bottom adjust once the person lets go**, not while the finger moves. *Part
   of the option as it was put to them.*
4. **A range a person picks from keeps its full axis**, like Mood 1 to 10, in every span. *Its ends mean
   something. "Picks from" is the short range the day screen already knows.*
5. **The lowest and highest stay written on the axis, as the values themselves and not rounded out.** *That
   is what a number with no range already does.*
6. **A total's graph is not touched.** It runs from zero to its greatest sum or target.
7. **The walk is four states, light, on a fresh install, with a handful of values typed over about ten
   weeks**: Weight on Month; Weight on Year; Weight on Month scrolled back; Mood on Month, still 1 to 10.
   Weight declares a range wide enough to have flattened it before.
8. **One `phone:` line**: on the owner's phone, Weight's graph is no longer flat, and scrolling back lets the
   top and bottom settle without a jolt. *Their own months of values are the case this Story is for, and
   no simulator holds them.*

### Asked again after the first approval, 2026-12-27

*The first approval rested on a fact that was wrong: that a change of span keeps the graph where it was
scrolled to. Read off a build of `origin/main` at 69fa864, the shipped page goes back to the newest days in
three of the five cases tried and stays back in two, where Month was left nearly empty in one and empty in
the other. Built as `design.md` said, Month was empty after Year and back.*

9. **A change of span always shows the newest days**, whichever span is picked and wherever the graph had
   been scrolled to. *The same days the average is for. The owner chose this over keeping what the page does
   today, knowing they scroll back again for older days.*
10. **The dates under the graph show wherever it is scrolled to**, on Month and on 3 months. *Shipped, a Month
    scrolled past the opening window says no date at all, because its labels are worked out for the days the
    page opens on. The owner wants it fixed in this Story and not later.*

## Terms landed in CONTEXT.md

None.

## Layout

No layout question here (ADR-1057). The graph, its two labels, the span picker and the average card stay
where they are; only which two values the labels say changes.

## Facts the answers rest on

Found by a dispatched agent and by reading `origin/main` at 4f13fb1, not asked:

- *A number commitment's graph says the lowest and the highest its values run between* (`look-back/spec.md:313`)
  is what this Story changes. The scenario at `:374` ("Balance", -10 to 10, says "-10" and "10") declares a
  range of 21 whole numbers, which is not short. Those at `:322` and `:343` declare short ranges.
- A range is short where both bounds are whole and it holds eleven whole numbers or fewer
  (`day-screen/spec.md:4974`; `isShort`, `DayView.swift:685`).
- The graph scrolls horizontally with a visible length of 31, 92 or 366 days, or all of them, and opens at the
  newest end (`LookBackView.swift:349-392, 592`). Lowest and highest are computed once
  (`LookBack.swift:562-580`); only the average is per span, over the **newest** days, whatever is scrolled to.
- One value, or all alike, gives lowest equal to highest, and the shell pads the plot by a tenth
  (`LookBackView.swift:354-364`).
- A stretch scrolled to can hold no value at all, where a commitment went unrecorded for longer than the span.
- A trend point averages the seven days ending on its day, so at the left edge of a stretch it can lie outside
  the values on screen.

## Left open

None the owner needs to answer. Two edges above belong to the delta: a stretch with no value in it, and a
trend point outside the values on screen.
