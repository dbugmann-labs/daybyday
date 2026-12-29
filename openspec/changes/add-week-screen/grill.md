# Grill — add-week-screen

*One round with the layout, 2026-12-29, on top of the drawing the owner accepted on 2026-12-24, the Feature grill of B-093 and
the grills of `add-month-calendar` (#450) and `move-to-tabs` (#448) (one fact agent on #448's branch, one designer).*

## Settled

1. **A third tab, Week, stands between Day and Lists**, symbol `calendar`. *Accepted drawing.*
2. **It shows every commitment against one week, Monday to Sunday**: a row each, with its name and seven marks, under the group
   headings of the day screen and in its order; those with no category last, with no heading. *Accepted drawing.*
3. **A day says there what the month calendar says of it, always**: kept a filled green dot, missed a hollow ring, declined a
   dash, told apart by shape. A day not due is a small faint dot here, since no number stands in the cell. Nothing stands on a day
   nothing counts: before the commitment began, in a gap, after its last day, away, and every day later than today. Today, due
   and not yet kept, has no mark either. *Accepted drawing, and #450.*
4. **A weekly quota says its figure of the shown week, "4/5", small after its name**; its unkept days are not due. *Accepted drawing.*
5. **The head says the week in the app's words, "21–27 Dec 2026"**, and under it the letters M T W T F S S over the day numbers.
   They stay while the list scrolls. Today's letter and number are in the accent colour, and a light band runs from them down today's
   column. *Layout B.*
6. **It is paged a week at a time**, by swiping and by an arrow at either side of the week's words. The present week is the last, the
   week the earliest commitment began in is the first; an arrow that leads nowhere is faded.
7. **It opens on the present week and keeps its week while the person is on another tab.** Week tapped again goes to the present
   week, and on it to the top of the list, as Day does. Opened on a later day, it stands on the present week.
8. **Nothing is entered on it.** It says no total, no percentage, no run and no word of praise or blame (ADR-1045). One-offs,
   happenings and birthdays are not on it.
9. **A tap on a day or a name does nothing yet**: the way to a day is `open-a-day-from-the-week` (#455). Each cell is laid out so that
   it can take a tap then, about 34 by 38 pt.
10. What changed on another tab shows as soon as Week is chosen, as #448 has it for the other two.

### Assumptions, to be put to the owner at G4

- A commitment has a row only in a week in which at least one day, today at the latest, counts for it. Wholly before it began, after it
  stopped, or away: no row. A commitment deleted has none anywhere.
- One stopped, or given another rhythm, within the week stands in it once. It has its present name, and the group the day screen shows it
  in on the last day of that week it was kept on, so that the two screens never disagree.
- A week with no row says "No commitments this week."
- Marks are explained nowhere on the screen, as on the month calendar.
- Where the text is so large that name and marks no longer fit on a line, the name stands above its seven marks.
- Where the roster or the record cannot be read, the screen says what the day screen says there, and shows no row.

## Terms landed in CONTEXT.md

None new: **Week screen** landed at the Feature grill. `spec-author` amends it with 3, 6 and 7, and **Day screen** or **Lists** where they count
the tabs.

## Layout

Option B, "One table", chosen on 2026-12-29 from three at https://claude.ai/artifact/7cMzKrFb2kJhy9BESfCGW2.
The wireframe, from the designer; its marks are examples:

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

No cards; a hairline between rows from the name on, and one across the screen above each group. The week's words at 17 pt semibold, the
heading small and grey. A long name takes two lines. On a page to another week the days and the list slide together, while the week's words
and the arrows stand still. The week's words and the day numbers are capped in size, as the month calendar's numbers are.

**The walk** is on a fresh install, light: the present week with marks of several kinds, a week before it reached by the arrow, the
first week with its faded arrow, a weekly quota's figure, and the largest text. A `phone:` line: swiping from week to week, slowly and fast,
and going between the three tabs.

## Facts the answers rest on

Found by a dispatched agent on #448's branch at 0cb4c35, by reading and not by a run, not asked:

- **A week can be read without a look-back**: `WeekQuota.chain(of:in:)`, `.link(holding:)` and `.standing` with `DayReading`, all internal to the
  Kit. A look-back walks every day since the commitment began, one per commitment, so it is the dear way.
- **`DayReading` answers `.stillDue` for a due day in the future**; the look-back never asks past today. The week must cut off there itself.
- **A change of rhythm** makes a new era under one identity: a week that spans it joins them by identity. A rename rewrites every era. A
  category is kept per era, and moving a commitment between groups overwrites the newest alone.
- **Days away with no record are uncounted**, not "not due".
- **The week's words**: `LookBackWords.week(from:through:)`, "30 Mar – 5 Apr 2026", "29 Dec 2025 – 4 Jan 2026"; no screen says a week without its year.
- **`OutcomeMark`** draws the three marks at any size and nothing for a day not due. `PageSlide` pages the day screen's three lists.
- **The tab bar** tells a screen it was chosen in `choose(_:)`, tapped again in `chooseAgain`; a later day comes through `scenePhase`. A screen that
  writes nothing needs no guard of ADR-1071, and should not make the day screen's opening writes.
- **Widths**: beside seven marks 111 pt (on 375 pt) or 129 (on 393) are left for a name in a card, a little more without one. "Contact Lenses" is the
  longest shipped name.

## Left open

- For `spec-author`, in `design.md`: how far the week reads ahead for the swipe, so that a page to another week never shows an empty list first.
