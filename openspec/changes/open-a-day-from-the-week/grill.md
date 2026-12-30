# Grill — open-a-day-from-the-week

*One question, 2026-12-29, on top of the Feature grill of B-093 (2026-12-27) and the grill of `add-week-screen` (#454), which laid the cells out for it.*

## Settled

1. **A day on the week screen is a way to that day**: a tap opens it on the Day tab. *Feature grill.*
2. **Anywhere in a day's column takes the tap**: its letter and number, and any commitment's mark in it. The column is one day and some 34 pt wide; which row was hit does not matter.
3. **The day opens as one chosen in the week strip does, from the top of its list.** Tapped on a commitment's mark too: nothing scrolls to that commitment and nothing is highlighted.
   *Asked, as recommended.*
4. **Every one of the seven days opens**, today and one to come among them.
5. **Week keeps the week it shows**, and a tap on Week is the way back. Nothing is entered there.
6. **A name, a heading and the empty part of the table do nothing**: the way to a commitment's page is its row on Day (#452) and Commitments.

### Assumptions, to be put to the owner at G4

- What stands on the Day tab goes as with any other day chosen there: a one-off being typed is kept first, and a commitment's page (#452) is closed, so that the day is seen.
- A swipe or a scroll begun on a mark is no tap. No sign says that a day can be tapped, as none does in the month calendar; the column is shaded while a finger rests on it.
- To VoiceOver each day's head is a button that says the day and opens it; a mark says what it says today, and opens the day as well.
- A day the day screen could not be moved to with its own controls does nothing here either.

## Terms landed in CONTEXT.md

None new. `spec-author` amends **Week screen**, which says that a day becomes a way to that day with this Story and that until then nothing on it takes a tap.

## Layout

No layout question: nothing is drawn that #454 did not draw, but the shading of a pressed column, in the tint and shape of today's band, fainter. The wireframe is
`add-week-screen`'s, option B, "One table".

**The walk** is on a fresh install, light: the week before the present one; the day opened from a mark in it, on the Day tab; Week again, the same week; the day opened from its
head for a day to come. A `phone:` line: swipes and scrolls begun on marks open nothing, and a tap with the thumb lands on the day meant.

## Left open

- For `spec-author`: what the Kit answers and what is the shell's alone. The week's `days` and `marks` hold seven each in one order for this, and the day screen already moves to a day chosen in
  the strip and the picker: if those members suffice, say which requirement this Story adds and at which seam it is tested, and do not invent one for its own sake.
