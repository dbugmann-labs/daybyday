# 1045. A row that is a target is marked, and a row that offers nothing recedes

- Status: accepted — the owner's decisions at the Story grill of `add-offered-row-target` (#175) on
  2026-09-09, where that Story dissolved; this record is written by `chore/mark-the-offered-row`,
  which that grill named in its place
- Date: 2026-09-09
- Amended: 2027-01-01 — **the week says what happened too, and how often in that week.** At the foot of the week screen
  each happening that came in the week has a line, its days marked as its month calendar marks them: in the text's
  colour, never green, with the number where it came more than once. After its name stands "3x", how often it came that
  week. The amendment of 2026-12-27 below says that the week screen says no total; this is the one exception, beside a
  weekly quota's figure, chosen by the owner with no figure recommended. It counts what was written and nothing that was
  owed, it is one happening's own week, and nothing adds the lines up. A happening that did not come has no line, so its
  absence is never shown as a miss. Written by `show-happenings-in-the-week` (#493).
- Amended: 2027-01-01 — **a day a due day was shifted away from has an arrow.** The amendments of 2026-12-28 and
  2026-12-29 below give a day not due no mark in the month calendar and a faint dot in the week; such a day now has a
  grey arrow in both, pointing right where the due day went later and left where it went earlier. It is told by its
  shape, as every mark is, in the secondary colour and never the accent, which says today or a target. A day after
  today has it too, at decision 5's opacity: in the calendar with its whole cell, which takes no tap, and in the week
  the arrow alone, whose column still opens that day. Nothing counts the arrows. Written by `mark-a-moved-day` (#491).
- Amended: 2027-01-01 — **a day something happened is marked in the text's colour, and says how many.** A
  happening's page has a month calendar too, and its dot is never green: green says kept, and a happening is not
  kept. A day it came more than once has that number in its dot, the owner's choice against one mark whatever the
  number. It counts what was written and nothing that was owed, as the count over a note's page does, and a day it
  did not come has no mark. Decision 5's opacity falls only on a day still to come, and never on the days before the
  first. Written by `add-happening-month-calendar` (#492).
- Amended: 2027-01-01 — **the day screen's head has no *Today* button, and starts under the status bar.**
  A second tap on the **Day** tab is the way back to today, so the leading slot the 2026-09-28 amendment
  below left to the button is empty on every day, and the weekday takes the room the empty bar held at
  rest. Decision 13 is added and says where everything stands; decisions 6 and 12 lose the button. The
  owner's decision of 2026-12-31, the second half against the recommendation to wait. Written by
  `chore/lift-the-day-head`.
- Amended: 2026-12-31 — **a weekly quota's look-back counts per month.** The amendments of 2026-09-15 and
  2026-09-16 below put its fraction per week, "2/3", on the record's side of the line; it is per calendar
  month now, "19/22", as a weekday set's is, and the whole is owed for all the quota's days at once, rounded
  once, and can differ from the sum of the month lines. What makes it a count of days and not a run is unchanged. Written by `count-a-quota-by-the-month` (#490).
- Amended: 2026-12-30 — **a week's column is shaded while a finger rests on it.** Each day of the week screen
  opens that day, and the column under the finger takes the accent at about 8 %, under the 12 % of today's band and
  in its shape. It acknowledges a press and is gone with it: at rest nothing says that a day can be tapped, as
  nothing does on the month calendar, and today's band goes on saying today and no more. Written by
  `open-a-day-from-the-week` (#455).
- Amended: 2026-12-29 — **a finished group has a green check of its own.** A category in which nothing is
  left to do is one line on the day screen once the app is opened, and its check is green: until now the
  sign of a kept row alone, green is there also the sign of a group with nothing left to do, one with a
  declined or a moved row among them. This record said that its defence of green stops where a second green
  thing adds the first one up, so that paragraph was put to the owner, with grey recommended, and the owner
  chose green. What still holds is that nothing is counted: the line has no number, no fraction and no word
  of praise, it stands for one group of one day and never for the day or for several, and opened again it
  has no check, its rows having theirs. The line and the heading of a finished group are targets, marked as
  a number's row is by the small arrow in the accent at the very right. Written by
  `fold-a-finished-group` (#453).
- Amended: 2026-12-29 — **a day not due has a mark where no number stands.** On the week screen a day
  is a cell with nothing in it but its mark, so a day not due is a small faint dot there, and an empty cell
  says that nothing counts the day or that it is not over. The month calendar has a number in every place
  and draws none. A light band of the accent runs down today's column: it says today, as the accent on a
  number does, and never that something can be tapped. Written by `add-week-screen` (#454).
- Amended: 2026-12-28 — **a missed day is marked, and a day nothing counts fades.** The month calendar
  (B-094) is the first thing to draw a day missed: a hollow ring in the secondary colour, beside the
  green circle of a kept day and the secondary dash of a declined one. It is a shape and never a
  good-or-bad colour, a today still due carries none until the day is over, and nothing counts the rings.
  Decision 5's opacity reaches the number of a day the look-back does not count, a day after today or
  under days away among them, where the slot is no target on any day; a day that is merely not due
  carries no mark and does not fade. The accent on a number says today, as on the week strip. Written by
  `add-month-calendar` (#450).
- Amended: 2026-12-27 — **many days' marks may stand side by side, in green, on two screens a person
  opens to look.** The week screen (B-093) shows every commitment against one week, and a commitment's
  page (B-094) shows a month calendar; both draw a kept day as a green dot. This record defended green
  on the ground that no screen puts two days' marks next to each other, and said the next want of that
  shape is judged against that paragraph. It was: the paragraph was put to the owner at the Feature
  grill, with neutral marks recommended, and the owner chose green. What still holds is that nothing is
  added up. The week screen says no total, percentage or run, and shows one week at a time, and neither
  screen is the day screen.
- Amended: 2026-10-13 — the week strip no longer fades a day for being early. The 2026-09-28
  amendment's fade on a strip day earlier than the reach is withdrawn with the reach itself: every
  strip day that holds a date takes a tap and full opacity, except the day being shown, which is
  marked by its capsule and takes no tap. On the strip, decision 5's opacity now falls only on a
  slot past an end of the calendar, which holds no date (decision 6). The earliest day kept from is
  a mark of its own, not a fade, and ADR-1048 holds it. Written by `reach-any-past-day` (#419).
- Amended: 2026-09-29 — the *Resume* swipe on a stopped row of the commitments screen gives up
  green for the accent: resuming is an act on the roster, like *Edit* beside it, and not a mark of a
  day done. Green is now the checkmark's alone across both screens — the kept row's and the
  toolbar's. Written by `chore/resume-in-the-accent`.
- Amended: 2026-09-28 — the phone now says by touch what the trailing slot says by colour: one
  light impact for every change the screen keeps, and a selection tick when a day turns, never
  the success haptic, since the phone's triple tap is its own way of congratulating and nothing
  here congratulates you. The check draws on when a row becomes kept and off when the tick is
  taken back, with the name's kept look arriving in the same transaction. Reduce Motion removes the
  drawing and keeps the touch. This is decision 8's colour trail extended by one sense, not a
  standing affordance, so decision 4's reversal stands. Written by `chore/feel-a-kept-change`.
- Amended: 2026-09-28 — decision 5's fade reaches past rows for the first time: a **week strip**
  day earlier than the reach takes the same opacity and no tap, so a week holding the earliest day
  still draws seven days and the four before it recede rather than vanish. Decision 6's "the fade
  belongs to rows" becomes "to rows and to a strip day that offers nothing"; the day being shown is
  marked by its capsule and does not fade. Decision 6's chevrons are gone. At the grill of
  `add-week-strip` (#346)
- Amended: 2026-09-28 — the green *Today* pill #312 put in the toolbar's leading slot on today
  leaves it, and that slot is empty on today again. "Today" is said in words on the date row under
  the title instead — "Today, 25 September 2026" — and the *Today* button still takes the slot off
  today, so the word shows once in either state. Green goes back to meaning a checkmark — the kept
  row's, *this day is done* (decision 8), and the toolbar's while a one-off name field is open —
  and never a place on the calendar. Written by `chore/day-as-title`.
- Amended: 2026-09-23 — a note commitment's look-back lists its notes under a **count**, "38
  notes", which is the first figure a look-back says beside something other than a fraction. It was
  the owner's call at the grill, against the recommendation that the list's length already says it,
  and a count out of the due days was offered and not chosen. What keeps it on the record's side of
  the line is that it counts what was written and nothing that was owed: it is never a fraction,
  never out of the due days and never a percentage, a day with no note is nothing on the page, due
  or not, and the day screen shows none of it. A note cut at two lines is tappable and one that
  fits is not, so what is a target on the page is exactly what looks like one — the ellipsis is its
  only mark — and nothing on it fades. Written by `look-back-at-a-note` (#276).
- Amended: 2026-09-23 — a total commitment's look-back draws a **graph** of its day sums with a
  **target rule** across, and its points are marked **kept** where a sum reached the target its day
  was owed. That goes past the amendment below, which says a graph "marks no day kept", so it was
  the owner's call at the grill, against the recommendation that the rule already says which days
  reached it. What keeps it on the record's side of the line is what kept the number's graph there:
  a point not kept carries no mark, a day with nothing added is no point at all and the trace joins
  across it, so nothing marks a day missed; a kept point is ringed and drawn in the label colour
  where one not kept stays in secondary, which is emphasis and never a good-or-bad colour — no
  green, no red — so it reads as neither good-and-bad nor a score, as the owner chose at #275's G7
  on 2026-09-23; no figure stands beside the graph; and the day screen shows none of it. The rule
  steps where the target changed, which is the target itself and not a mark of the era boundary. Written by `look-back-at-a-total` (#275).
- Amended: 2026-09-17 — a number commitment's look-back draws a **graph** of its numbers, and that
  is on the record's side of the line this record draws. What the Decision forbids is the *run* — a
  chain that snaps back to zero, a percentage that punishes the first gap. A graph charts the values
  a person entered, not a run of days: it marks no day kept and no day missed, it joins across a gap
  rather than breaking at one, it says no figure of any kind beside itself, and it is on a page
  visited deliberately that the day screen shows none of. The gap is the point — nothing tells a
  missed due day from a day the rhythm never named, so a trace that broke at each one would be the
  wall of squares this record's principle exists to refuse. Written by `look-back-at-a-number`
  (#274).
- Amended: 2026-09-16 — a look-back says a **whole** for a weekly quota too, and the closing sentence
  of the amendment below — that it says nothing at all where any era of the chain runs on a weekly
  quota — is replaced rather than narrowed. A quota era's page counts per **week** against its
  quota, "2/3", which the second amendment below already put on the record's side of this line, so
  the whole is the sum of what its lines say: a month line's due days and a week line's quota,
  counted alike. What makes it a count of days and not a run is unchanged again — it is counted by
  the rule its lines are counted by, it is never rendered as a percentage, it is on a page visited
  deliberately, and the day screen shows none of it. Written by `look-back-at-a-quota` (#273).
- Amended: 2026-09-15 — a look-back also says a **whole**: one fraction across everything since the
  day the commitment was kept from, "120/140", beside the per-month ones. The amendment below says
  the fraction stands "per month or per week", and this goes further than that wording allowed, so
  it was put to the owner twice — once as the objection that a whole is the run the principle
  forbids, and once again with that sentence quoted back — and reaffirmed both times. What makes it
  a count of days and not a run is unchanged from below: it is counted by the same rule a month is,
  it is never rendered as a percentage, it is on a page visited deliberately, and the day screen
  shows none of it. It says nothing at all where any era of the chain runs on a weekly quota, whose
  right answer is the week's and not the day's. Written by `look-back-at-a-tick` (#272).
- Amended: 2026-09-15 — the **look-back** page (B-007, grilled at the ninth grooming pass) shows a
  tick commitment's kept days out of due days per month, "11/12", and a weekly quota's per week,
  "2/3". The Decision's line that the principle forbids "a percentage" is kept and narrowed: what it
  forbids is the *run* — a chain that snaps back to zero, a percentage that punishes the first gap
  drawn where a daily visit sees it. A fraction of kept to due, per month or per week, on a page
  visited deliberately and never shown on the day screen, is a count of days and stands on the
  record's side of the line. The objection was put to the owner in those words and the fraction
  was reaffirmed; it is never rendered as a percentage, and the day screen shows none of it.
- Amended: 2026-09-10 — decision 12 is added: whether a control is offered is the screen's own
  answer, because the screen gives out neither of the two days it would be worked out from. That
  reasoning had no home and lived in `day-screen`'s requirement prose, which
  `condense-day-screen-spec` (#201) deletes.
- Amended: 2026-09-09 — the merged branch was used for a day and the owner asked for the circle to
  go: *"I really don't like the blue circle that is drawn next to a commitment when it is due."*
  **Decision 4 is reversed** — an unkept tick row draws no mark at all — and with it the accent
  leaves the trailing slot, so decision 8 is now the green checkmark alone. Decision 3's "mark the
  target" half is withdrawn and its fade half stands: what tells a row that offers nothing from one
  that does is decision 5's opacity and nothing else. Reversed by `chore/unmark-the-offered-row`,
  the same route that built it.
- Amended: 2026-09-09 — the branch went back onto the phone with the grey checkmark on it and the
  owner asked for green. Decision 8 moves a third time: a kept row's checkmark takes the system
  green, the circle keeps the accent, and a kept name stays dimmed and struck through. All three
  positions that decision has held were settled by building it and looking. This is also the closest
  the app has come to `CONTEXT.md` § *Nothing congratulates you* — the objection was put to the owner
  in those words and overruled, and decision 8 now carries both sides of it.
- Amended: 2026-09-09 — the branch was built onto the owner's phone and two things came back. The
  checkmark gives up the accent and takes the grey of the name beside it, which is the conductor's
  recommendation at decision 8 — rejected when it was argued and taken when it was seen — and a
  kept row's name is now struck through as well (decision 11). The circle keeps the accent, and
  everything this record says about a day that has not arrived stands untouched.
- Deciders: Diego Bugmann

## Context

`add-offered-today-control` (#174, merged as `4b19e71`) landed the requirement *A row says whether it
offers anything at all* in `openspec/specs/day-screen/spec.md`, and with it
`DayView.Row.offersAnything(asOf:)`. The shell branches on it: `ContentView.swift:202` wraps the row's
label in a `Button` where the row offers something and draws the same label bare where it does not.
Every day the calendar holds, and everything each of those days answers, is a requirement already.

**#175 was cut to make a row for a day that has not arrived stop being a target, and #174 had already
done it** — at the requirement level and at the shell level both. What was left when the grill reached
it was only how the two states are *drawn*, and drawing carries no requirement here: `colour`,
`color`, `dimmed`, `opacity` and `tint` appear nowhere in `openspec/specs/`, #174's own `design.md`
§ *Goals / Non-Goals* says "**Nothing about what a control looks like** … the shell's job; the delta
says only what is offered", and its § *Risks / Trade-offs* books this exact outcome in advance — "a
person on a future day now has rows they cannot tap and no message saying why … if it turns out to be
wrong it is a new want, not a defect in this delta". It turned out to be wrong within the day. The
precedent for what to do about it is `chore/draw-kept` (`docs/backlog.md` § *Decided*, 2026-09-03):
"`Row.isKept` is already public and drawing it carries no requirement, so there is nothing for a Story
to specify."

The owner, on #175 before the grill: *"It's already kind of delivered, but I'm not really happy with
the styling — to me, it is not yet really clear that it's not clickable, only because the text is
white."*

**What the shell does today**, read off `ContentView.swift` on `5c91ec7` rather than remembered. A
single `label` — one `HStack` — is built once at `:170`–`:198` and is then either wrapped as
`Button { … } label: { label }` at `:202` or drawn bare at `:219`. **No modifier distinguishes the two
branches.** The label is byte for byte the same in both. The name carries
`.foregroundStyle(row.isKept ? .secondary : .primary)` at `:174`, through
`commitmentLine(_:rhythmInWords:)` in `CommitmentLine.swift`, and both of those are *hierarchical*
styles: inside a `Button` they resolve against the button's accent tint, outside one against the
label colour. That is the whole of "the text is white" — the single visible difference between a row
that is a target and a row that is not is that one name is blue and the other is not, and on a day
that has not arrived there is no blue row anywhere on the screen to read it against.

The trailing slot at `:187`–`:197` says the rest. A kept row draws `Image(systemName: "checkmark")`
with **no explicit style at all**, so it inherits the accent inside a `Button` and the label colour
outside one — nothing chose either. A row with a number, note or total entry draws
`Image(systemName: "chevron.right")` at `.font(.caption).foregroundStyle(.secondary)`, and since all
three entries are `nil` on a day that has not arrived, the chevron is simply absent there. **A tick
row has never had a trailing mark at all while it is unkept**, which is why blue-versus-white is
carrying the whole signal on the one kind that has the most rows. Category headings are `Section`
headers at `:222` and after, outside the per-row branch entirely.

**Why this is a record and not just a diff.** Two of the decisions below spend things that were
already spent. One draws on a kept row, which `chore/draw-kept` settled by name: its mark's colour
stops being inherited and its name gains a strikethrough. The other settles what marks a row's two
states for every kind of commitment added after today, in a place — the trailing slot — that holds
exactly one thing at a time. Neither is visible from the requirement, because the requirement
deliberately says nothing about looks; a later grill asking why a kept checkmark is green while the
circle above it is blue would otherwise find only a shell commit.

## Decision

**1. This is a chore, not a Story, and #175 closes as met.** The intent #175 carried — a row for a day
that has not arrived is drawn but is not a target, for every kind — is already a requirement with its
own scenarios, and `offersAnything(asOf:)` is already public and already wired. Nothing below could be
wrong in a way a test would catch, which is ADR-1019's test, so this takes a `chore/` branch, no
change folder and no G4.

**2. No message, and that decision stands.** Nothing is written on a row, under the day title, or
anywhere else to say the day has not arrived. This was decided at the Feature grill that reopened
`FEAT: day-screen` (#27) on 2026-09-08, against B-035's own words, and the grill of #175 reaffirmed it
rather than reopening it. What follows is drawing and only drawing.

**3. Both sides carry the signal: mark what is a target, *and* make what is not recede.**
*Taken against the conductor's recommendation*, which was to mark the target only and leave the
inert row alone — on the ground that one change is cheaper to judge on the phone and that a mark
appearing is already a difference. The owner's answer is that a difference you can only see by
comparing two rows is no use on a screen where every row is inert at once, which is exactly the day
that has not arrived.

**4. A tick row that offers a tick and is not kept gets an open `circle` at the trailing edge.**
Where it is kept it keeps the existing plain `checkmark`. Same slot, never both — a row shows one
trailing mark or none. This gives the tick kind the affordance every other kind already has in that
slot, and it is what makes decision 3's "mark the target" true on the rows there are most of.

**Reversed 2026-09-09, on a day of using it.** The circle was built, merged and lived with, and what
it turned out to be is a blue ring on nearly every row of the screen every morning — a mark that is
on the rows there are most of is a mark that is on almost the whole list, and a list that is mostly
marked marks nothing. The owner's words were *"I really don't like the blue circle that is drawn
next to a commitment when it is due."* **An unkept tick row now draws nothing in the trailing slot.**
This is the third thing in this record settled by building it and looking at it rather than by
arguing it, and it is the second time that method has overturned something the same method chose.

What is not reversed with it: the kept checkmark, its green, the strikethrough, the plain name and
the fade all stand. The affordance argument above was not wrong about the tick kind having less in
that slot than the other kinds — it is that the cost of saying so on every row every day is higher
than the gap it fills, and a want for a quieter way to say it is judged fresh rather than against
this paragraph.

**5. A row that offers nothing fades.** One opacity over the whole label, so the name, the rhythm and
any checkmark recede together as one thing rather than three. Grey was rejected as the axis: a grey
name already means *kept* (`chore/draw-kept`, and decision 11 below, which strikes that name through
as well), and a second meaning for grey would make a kept row and a row for a day that has not
arrived read alike.

**The opacity value is not a decision, and this record does not fix one.** It is the implementer's to
set and the owner's to tune at `pnpm run phone`. Start near half strength — 0.5 — and move it until an
inert row reads as inert without becoming unreadable; the row still says what that day will ask of
you, so it may not fade to the point of not being read.

**6. Category headings do not fade.** Nor does anything in the head: the weekday, the date row, the
chevrons either side of the week strip where they have a week to page to. A heading was never a target
on any day, and the head's controls are still targets on a day that has not arrived — the fade is about
what a row offers, and it belongs to rows. On the
**week strip** it belongs to a slot that holds no date, past an end of the calendar, and to nothing
else there: a strip day with a date is a target however early it is, the day being shown aside.

**7. The circle goes on tick rows only.** Number, note and total rows keep their chevron and get no
circle. The two marks say different and simultaneously true things: a chevron means the tap opens a
sheet, a circle means it toggles in place.

**Moot since the reversal of decision 4** — there is no circle to keep off the other kinds. What
survives it is the reasoning, for whatever the trailing slot is next asked to hold: a chevron says
the tap opens a sheet, and anything put beside it has to say something else that is true at the same
time.

**8. The circle takes the accent; the checkmark takes the system green.** Blue for the thing you can
press, green for the day that is done. Both styles are **stated explicitly at the one place the mark
is drawn, which is what makes them true inside the `Button` and outside it alike** — that half of
this decision has never moved through any of its three positions and matters more than either colour
does, because an unstyled mark inherits the accent inside a `Button` and the label colour outside
one, and nothing chose either. The name of a kept row is not touched by this: it stays dimmed and
struck through (decision 11), so a kept row is now a quiet name beside a coloured mark rather than
two grey things together. `chore/draw-kept`'s "no colour" is withdrawn by this decision, for the second
time and this time knowingly.

**What the trailing slot's colours mean, now that green is spent.** There were three; **since the
reversal of decision 4 there are two**, because the accent left the slot with the circle.
**Green — this day is done**, and **grey — nothing here is a target**, which is decision 5's fade
and decision 10's chevron. The meaning the accent carried — *there is something here to tap* — is
now said by nothing in that slot, deliberately: an unkept tick row is a plain name and an empty
slot. Any later control that wants a colour there is judged against those two the way a want is
judged against `CONTEXT.md` § *Offered* — it either says one of these things, or it owes an argument
for a third meaning on a strip of screen that holds one mark at a time, and *there is something here
to tap* has been tried and taken back.

**This colour has been decided three times, and every time by building it and looking at it rather
than by arguing it.** The trail is kept whole because it is the clearest thing in this repository
about why the shell gets built at all (ADR-1019), and because two of the three positions were reached
against a well-made argument.

*First, the accent on both marks — built, and rejected on the phone.* It read *both trailing marks
take the accent — a blue circle and a blue checkmark*, taken against the conductor's recommendation,
on the owner's argument that the two marks occupy one slot and swap into each other on a tap, so a
colour change riding along with the shape change reads as a second event, where one accent across
both makes the tick and the take-back one control that changes shape. That is a good argument and it
is why the accent was built rather than talked about. It was put on the phone with `pnpm run phone`,
and the owner's words on seeing it were: *"i don't like it too much that the checkmark has the same
color as the circle."* What the argument predicted — a tap reading as two events — is not what a
screen full of blue checkmarks turned out to be about; a kept mark holding the same colour as a mark
you can press makes a row that is finished go on asking for a press.

*Second, grey matching the name — the conductor's rejected recommendation, taken when it was seen.*
Asked what the checkmark should take instead, the owner chose the grey a kept name already carries,
over the plain label colour and over dropping the mark altogether, so that a kept row's name and its
mark receded together as one thing. That is the shape this record held for a day: struck-through
dimmed name, grey checkmark. It was built, shipped to the phone and lived with.

*Third, green — asked for on a second look at the same build.* The owner: *"almost, everything is
perfect, just please make the checkmarks green now, I think i like that more."* Everything else in
the branch was accepted in the same breath — the circle, the fade, the headings, the strikethrough,
the plain name — so this is one value on one line, and the grey it replaces is one day old rather
than settled.

**`CONTEXT.md` § *Nothing congratulates you* genuinely bears on this, which it did not on anything
else in this record, and the objection was put to the owner in as many words before green was
taken.** That principle is the owner's own, agreed 2026-08-28 with `EPIC: Daily commitments` (#1): a
ticked row "just goes quiet", no streaks, no gamification, no celebration of a run of good days. It
is not a taste — streaks are the mechanic the owner abandoned other apps over, and a product built on
the durability of a record cannot afford a reason to stop opening it. **Green is the canonical
congratulation colour**: it is the colour habit trackers paint a completed day in, the colour a
filled ring and an unbroken chain are drawn in, and grey was chosen over exactly this one day earlier
partly on that ground. The objection was raised in those terms and **the owner
overruled it; the instruction stands and this is what the record now says.**

The argument on the other side is real and deserves stating rather than conceding. What the principle
forbids is **accumulating**: naming, counting, ranking, charting and celebrating a *run* of days — a
streak number, a percentage, a badge, a wall of squares that punishes the first gap. A per-day mark
says only *this one is done*. It is gone when the day is gone, nothing sums it, nothing counts it,
and no screen this app has today puts two *days*' marks next to each other — there are two screens,
a day and the commitments list, and neither can show a run of days as a run. Green also does a plain
legibility job that grey did not: a list of dimmed struck names is hard to scan for what is still
owed, and a coloured
mark separates done from not-done at arm's length, which is the posture `CONTEXT.md` § *An iPhone, in
your hand* describes. On both counts the row still goes quiet — it just goes quiet in a colour.

**It is nonetheless the closest this app has come to that line**, and that is written here so that
whoever reopens it has the argument and not only the outcome. The defence of green is that it counts
nothing, and that defence stops applying the moment a second green thing appears that adds the first
one up — a green day-level anything, a green run, a green number. The next want of that shape is
judged against this paragraph, not against the fact that green is already on the screen.

**9. The name takes the plain label colour, no longer the accent.** Names read as text and controls
read as controls, and the kept dimming from `chore/draw-kept` now reads against plain rather than
against blue.

**10. The chevron stays grey.** A disclosure chevron is a hint about what happens next rather than the
control itself, and grey is the platform's convention for one. It is not brought under decision 8.

**11. A kept row's name is struck through, and only the name.** The owner, on seeing the branch on
the phone: *"when something is ticked, it would be nice if it is striked through, to make it even
more clear that it is done."* The strikethrough **covers the name and stops there — the rhythm beside
it is not struck.** Asked directly whether to strike the whole line, the owner chose the name
alone: striking the name says *this day is done*, while the rhythm is what the commitment runs on and
is exactly as true after the tick as before it, so a rule through it would say something false.

This composes with what is already there rather than replacing any of it. **A kept row is a
struck-through, dimmed name, a green checkmark, and no animation.** It follows `row.isKept` and
nothing else, so a kept row that also offers nothing gets decision 5's opacity riding over the whole
label exactly as it rides over the mark — the two are different axes and they stack.

It is on the right side of `CONTEXT.md` § *Nothing congratulates you*, and one clause is enough
because a later reader will check: a rule through a name is a statement that the day is done, in the
same class as the checkmark beside it — it accumulates nothing, counts nothing and celebrates
nothing, and the row still goes quiet. The long form of that test is at decision 8, where the mark's
colour spends far more of the principle than a rule through a word does.

**Two things the grill considered and refused.** A **faded circle** on a row that offers nothing was
refused: that is drawn-and-inert, and `CONTEXT.md` § *Offered* says a screen draws as a target only
what it offers. The mark is absent on such a row, not dimmed. And a **day-level treatment** — fading
or marking the whole screen when the day it shows has not arrived — was not pursued: the requirement
is deliberately per-row, so that a kind added later which offers nothing on a day that *has* arrived
is covered without any of this being reopened.

**12. Whether a control is offered is the screen's own answer, and nothing outside works it out.**
This sits one step earlier than the decisions above rather than beside them: they say how what is
offered is *drawn*, and this says who knows. A day screen gives out neither the today it was handed
nor the day it is showing, so nothing holding one of them can compare the two; the way back to today
is therefore something the screen answers, and a caller deciding whether to offer it asks the screen
and nothing else. Two ask it since decision 13: a second tap on the **Day** tab, which goes to today
where the way back is offered and scrolls the list to its top where it is not, and the date row, which
says "Today" where it is not. **The answer is about the control and not about the position.** It must not be
phrased as, or stand in for, whether the screen is showing its today — the two coincide, and saying
the second would make the screen's own today readable through an answer that exists to hide it, and
would leave the next control added anywhere judged by an answer that was never about it. Offering
none is not a refusal either: the way back stays something a day screen does from whatever day it is
showing, including from its today, where it leaves the screen showing that today. `CONTEXT.md`
§ *Offered* holds the rule — what bounds an offer is what the screen holds the answer to — and this
is why it lands on the screen for this control.

**13. The head of the day screen starts right under the status bar, and carries no way back to
today.** Added 2027-01-01. The *Today* button is gone from every day and nothing takes its place. The
way back is a second tap on the **Day** tab, as it already was beside the button: a page open on that
tab closes first, the next tap goes to today, and on today a tap scrolls the list to its top. None of
that changes.

*At rest, on today and on any other day alike*, the weekday in full is the first thing under the status
bar, at the leading edge, as far below the status bar's foot as it stood below the bar until now: a
touch, and none at the accessibility text sizes. No empty bar stands above it. The date row, the week
strip, the store lines and the day's rows follow with the gaps they had, so all of them stand higher by
the height of the bar, which is about one more row of the day. Between today and another day nothing in
the head moves, appears or goes: the date row reads "Today, 1 January 2027" on the one and
"31 December 2026" on the other, and the strip marks the day.

*Scrolled*, the head ends where it ended before, so nothing is gained there. The weekday and the date
row rise with the list, fade out by half-way and are cut off at the status bar's foot, never drawn
behind the clock. From half-way the single line with the weekday and the date stands centred under the
status bar, where it stands now, and a tap on it opens the day picker. The strip comes to rest under that
line and the rows pass behind the head. What is shorter is the way there: the head gives up the title's
height less the line's, and no longer the title's whole height.

*What holds through both*: the title and the line are never both there and never both gone, for the eye
and for VoiceOver; the room the lists keep for the head is the same however far it is pushed up, so no
row moves but under the finger; a list let go with the head less than half shut goes back to its top; a
day turned to has its head whole; every control in the head takes a tap over the whole of what it draws,
the date row included, now that it stands where the bar's own view may be. How the bar's room is
given up is the implementer's. The other tabs, and the pages opened on this one, keep their bars.

### Where each decision lands, and which of them a person sees every day

Everything below is in `src/DayByDay/DayByDay/ContentView.swift`, in the per-row `ForEach` of
`dayList` at roughly `:200`–`:291`. Nothing outside that file changes, and nothing in
`src/DayByDayKit` changes at all. **The line numbers are read off `28b1dda`, the reversal commit on
`chore/unmark-the-offered-row`**, and they were re-read at this amendment rather than carried over,
as they were at the one before it: the earlier sets were off `1c16c20` and `6a039bf`, and every one
of these amendments has moved lines the table names.

| Decision | Where | Seen when |
|---|---|---|
| 4 — **reversed**: no mark on an unkept tick row | `markSystemName` at `:215`, now `row.isKept` alone | **every day**, on most rows |
| 8 — green on the checkmark, and nothing else in the slot | `markColor` at `:221`, applied at `:256` | **every day**, on every kept row |
| 9 — plain label colour on the name | `:210`, and the composition at `:229`–`:236` | **every day**, on every row |
| 11 — a kept row's name is struck through | `:233`, on the child `Text` handed to `commitmentLine` | **every day**, on every kept row |
| 3, 5 — the whole label recedes | the bare-label branch at `:284`–`:289` | only a day that has not arrived |
| 6 — headings, title and chevrons untouched | `:292` and the day header above `dayList` | — |
| 7, 10 — chevron unchanged, and now the only mark on an unkept row of any kind | `:258`–`:262` | — |

Decisions 8, 9 and 11 change the screen the owner looks at five times a day, and the reversal of
decision 4 changes it more than any of them, since the mark it removes was on most rows; decisions 3
and 5 change only a day that has not arrived. That split is worth knowing before each phone build,
because most of what looks different is not the thing this record was opened for — and it is what
every phone build has then proved, since all four of the changes sent back — the checkmark's colour
twice, the strikethrough, and now the circle — were about a day that has arrived.

## Consequences

- **`docs/backlog.md` § *Decided* is amended by this record, and now three times.** The decision
  decisions 8 and 11 touch is not in an ADR: it is the 2026-09-03 `chore/draw-kept` line in that
  ledger, which read "Kept is a dimmed name and a plain checkmark, no colour, no animation — the row
  goes quiet." This record's first version put the accent on that checkmark, the phone took it off
  again, and a second look put green on it. As the record now stands the line reads: *kept is a
  struck-through dimmed name and a green checkmark, no animation — the row goes quiet.* So **"no
  colour" is withdrawn**, after one day of standing restored; what the line gains beyond the colour
  is the strikethrough. Updating that line is the conductor's, not this branch's:
  **`chore/mark-the-offered-row` does not edit `docs/backlog.md`.**
- **Nothing on the screen says that the Day tab goes to today, and under the keyboard it is out of
  reach.** That is the price of decision 13. The button said its own name and could be tapped while a
  one-off was being typed; the tab says "Day", and the keyboard stands over it until it is put away. The
  date row still says whether this is today, and the strip marks today within its own week. The trigger
  for reopening it is the owner looking for the way back and not finding it.
- **The smoke test and the sample walk look for the button, and have to stop.** Both take it as proof
  that a swipe left today; the date row's words, which then no longer begin with "Today", are that proof
  now. `WalkthroughUITests.swift` and `docs/running-the-app.md` § *The walk* move with the shell.
- **The trailing slot is spent for a kept tick row and free again for an unkept one.** That price
  was booked knowingly against decision 4 and the reversal hands half of it back: a later want for
  something on an unkept tick row — a long-press affordance, a per-row indicator — has the slot to
  use, and owes only the argument that whatever it draws is worth seeing on most rows every day,
  which is the argument the circle lost. On a kept row the slot is still spent, by the checkmark.
- **`isTickRow` is gone with the circle, and the warning it carried is kept here rather than in the
  file.** The trailing slot no longer asks which kind an unkept row is, so the only place that still
  tests it is the `else` at `:280`–`:282` that calls `screen.tick(row)`. Should anything need that
  test a second time again, it is that `numberEntry`, `noteEntry` and `totalEntry` are all `nil` —
  **not** `row.tick(asOf:) != nil`, which returns non-`nil` for a row of **every** kind on a day that
  has arrived, because it guards on the date and not on the commitment's kind
  (`DayView.swift:64`–`:72`).
- **Decision 9 is a change of style *kind*, not of colour name.** `.primary` and `.secondary` are
  hierarchical, which is precisely why the name is blue inside a `Button` today; asking for the label
  colour means a concrete style rather than a hierarchical one at that call site. The hyphen and the
  rhythm composed inside `commitmentLine` are `.secondary` and resolve the same way, so they follow
  the name — a name that goes plain while the rhythm beside it stays tinted grey is the split decision
  9 exists to remove, and it is the same run of text. `commitmentLine` is shared with
  `CommitmentsView`, whose rows are not inside a `Button` and are therefore already drawing the label
  colour, so nothing there should move: whatever achieves this belongs at the day screen's call site
  and not inside `CommitmentLine.swift`.
- **Both trailing marks have to be styled explicitly, and they no longer take the same style.** They
  are drawn by one `if let markSystemName` at `:227`–`:230`, so the colour is a second value derived
  beside `markSystemName` — one `markColor` at `:194` — and never a second branch in the body. The
  kept arm is what decision 8 moves: `let markColor: Color = row.isKept ? Color.green : .accentColor`,
  where it currently reads `Color.secondary`. **The recommended spelling is `Color.green`**, written
  out at that `let` rather than left to inference at the `.foregroundStyle` call site.
  - **It must be a concrete `Color`, and this is the trap the grey was caught in.** Hierarchical
    styles — `.primary`, `.secondary` and the rest — resolve against the enclosing `Button`'s accent
    tint, which is the whole of why a name read blue in the first place, so `.foregroundStyle(.secondary)`
    on a mark inside a `Button` draws a dimmed blue and not grey. Green is less exposed than grey was,
    because there is no hierarchical green for a bare `.green` to resolve to and the `let` is
    annotated `Color`, so `.green` there is already `Color.green`; the spelling is a recommendation
    for a line that a reader should be able to check without knowing which of its two arms is
    hierarchical, not a defence against a bug that exists for this value. Leaving the mark unstyled
    is still the worst of the three — accent inside the `Button`, label colour outside, and neither
    chosen.
  - **`Color.green` does adapt across appearances — resolved, not assumed.** `Color.green.resolve(in:)`
    against an `EnvironmentValues` with `colorScheme` set each way, on Xcode 26.6 / Swift 6.3.3,
    gives sRGB `52, 199, 89` in light and `48, 209, 88` in dark — brighter and a shade more
    saturated against a dark background, and the documented `systemGreen` pair. It is a dynamic
    colour like `.accentColor` (`0, 136, 255` light / `0, 145, 255` dark) rather than a fixed one, so
    nothing further is needed for dark mode. Resolved with the macOS SwiftUI runtime rather than on
    the phone, which is the same caveat the strikethrough measurement above carries; nothing in the
    values looks device-specific, and `pnpm run phone` is still the last word.

  Decision 5's opacity then rides over whichever colour the mark has.
- **The strikethrough belongs at the day screen's call site, never in `CommitmentLine.swift`.** It
  goes on the child `Text` at `:206`, beside `nameColor` —
  `Text(row.name).foregroundStyle(nameColor).strikethrough(row.isKept)`, which type-checks against
  the iOS 26.0 SDK this app builds for. This is the same reasoning that already keeps decision 9 out
  of that file: `commitmentLine` is shared with `CommitmentsView`, whose rows are not a day's rows,
  know nothing about `isKept` and must not gain a rule through their names.
- **A strikethrough on the child `Text` does survive `commitmentLine`'s interpolation — measured on
  2026-09-09, not assumed.** `commitmentLine` composes `Text("\(name) \(rhythm)")` from two child
  `Text` values, and a modifier that did not survive that would have sent decision 11 into
  `CommitmentLine.swift`, which is the one place it must not go. The exact composition the day screen
  builds — `commitmentLine(Text(name).foregroundStyle(Color.secondary).strikethrough(),
  rhythmInWords:).foregroundStyle(Color.primary)` — was rendered through `ImageRenderer` and diffed
  against the same line unstruck, on Xcode 26.6 / Swift 6.3.3. Three findings, all of them things a
  cold implementer would otherwise guess at:
  - **It survives, and it stays on the name.** The only pixels that change are a three-pixel band at
    one height running `x 0…255`, where the name's own ink ends at `x 253` and the rhythm occupies
    `x 253…317`. The rule stops at the name; the rhythm is untouched, which is decision 11 exactly.
  - **The outer `.foregroundStyle(Color.primary)` does not eat it.** The same composition with and
    without that modifier produced a pixel-for-pixel identical difference.
  - **The rule takes the child `Text`'s own colour**, median brightness 0.502 against a
    `Color.secondary` name and 0.153 against a `Color.primary` one. So on a kept row the rule is
    already grey with the dimmed name it crosses and needs no colour of its own.

  For contrast, `.strikethrough()` on the *composed* `Text` is wrong rather than merely redundant: it
  draws **two** rules, three pixels deep across the name at one height and a separate one-pixel rule
  across the rhythm lower down, because the rhythm is `.caption` and sits on its own baseline. That is
  decision 11's rejected alternative, drawn. The measurement was made with `ImageRenderer` on macOS
  rather than on the phone, because `Text` interpolation is the same SwiftUI machinery on both; the
  last word is still `pnpm run phone`.
- **A kept row no longer recedes as one thing, and that is the trade green makes.** Under the grey
  the name and the mark went quiet together; under green the name is dimmed and struck while the mark
  beside it is the most saturated thing on the row. What is bought is that *done* is legible down a
  list at arm's length instead of having to be read word by word, which decision 8 takes as the
  better half of the trade. It is the piece to look at again if a day screen of mostly-kept rows ever
  reads as loud.
- **Green is spent, and the trailing slot's colour vocabulary is closed at three.** Accent means
  there is something to tap, green means this day is done, grey means nothing here is a target.
  Decision 8 records the test a fourth would have to pass; the practical consequence is that the next
  want asking for a colour in that slot — an overdue mark, a partial-progress mark, anything at day
  level — is judged against those three meanings and against `CONTEXT.md` § *Nothing congratulates
  you* rather than against the fact that colour is already in use there.
- **Nothing automated proves any of this.** The smoke layer is one XCUITest asserting the day screen
  draws (`WalkthroughUITests.swift`, ADR-1029), and no test in the repo can see a colour, an opacity
  or a rule through a word. This is checked by the owner looking at it on the phone, which is what the
  shell is for and what makes it a chore rather than a Story — and it is not a formality: the first
  build sent back a reversal and a new decision within the hour, and the second sent back a colour.
- **`CONTEXT.md` is untouched and no term is landed.** *Offered* and *target* are already there, and a
  circle, a fade, an accent and a green are implementation detail rather than domain vocabulary — the
  glossary is deliberately devoid of it. § *Nothing congratulates you* is the one part of that file
  this record leans on, and decision 8 reads it rather than changing it. `openspec/` is untouched
  too, which the chore lane requires (`docs/process.md` §5).
- **The reversal trigger is a kind whose row offers nothing on a day that *has* arrived.** Decisions 3
  and 5 make "offers nothing" read as "this day has not come yet", which is true of every kind there
  is today but is not what the requirement says. The first kind that breaks that coincidence makes the
  fade say the wrong thing, and this record is reopened rather than stretched.

## Alternatives considered

**Fade the inert row and mark nothing — which is what now stands, and what nobody argued for.** It is
the mirror of the first alternative below and it was never on the table at the grill: the reversal of
decision 4 arrived at it by removal, a day after the circle shipped, rather than by anyone proposing
it. So the objection decision 3 raises against the alternative below — that a difference legible only
by comparison is no use on a screen where every row is inert at once — applies to this shape too, and
is answered only by the fade being an absolute rather than a comparative signal: a faded row is
readable as faded on its own, where an unmarked row is readable as unmarked only beside a marked one.
That is thinner than what decision 3 asked for, and it is what a day of use preferred anyway.

**Mark the target and leave the inert row exactly as it is.** The conductor's recommendation at
decision 3, and the cheaper half of what was taken: a circle appearing on tappable tick rows is
already a difference, and one change is easier to judge on a phone than two. Rejected because the
difference is only legible by comparison, and a day that has not arrived offers nothing on any row —
there is no marked row anywhere on that screen to compare an unmarked one against. The signal has to
survive being the only thing on screen.

**One accent across both trailing marks — a blue circle and a blue checkmark.** Decision 8's first
position, and what was actually built: the circle and the checkmark are one control in one slot
swapping shape on a tap, and changing colour at the same moment would make the tap read as two events
rather than one. It was taken over the conductor's recommendation, which was grey and was argued from
`CONTEXT.md` § *Nothing congratulates you* — that a mark saying you did the thing is the last place
this product should spend colour. Rejected on the phone rather than in the argument: a screen of blue
checkmarks reads as a screen of rows still asking to be pressed. The tap never did read as two
events, so the argument that won the round was answering a question the built app did not ask. It is
kept here because the reasoning for the accent is genuinely good and someone will reach for it again
— and because it is the one position of the three that is now ruled out on the strongest ground
available, which is that it was looked at.

**Grey matching the name.** Decision 8's second position: the conductor's recommendation, rejected
when it was argued and taken when the accent was seen, and the shape this record held for one day. It
is the strongest thing that can be said against green — a grey mark makes the whole kept row recede
together, name and mark as one quiet thing, and it keeps `chore/draw-kept`'s "no colour" intact and
`CONTEXT.md` § *Nothing congratulates you* untested. Rejected the same way the accent was: the owner
looked at it built and asked for green. Nothing in the argument for grey was refuted; it lost to a
second look, which is the loop ADR-1019 exists for, and decision 8 records what green costs so that
this paragraph is a live option rather than a closed one if the screen ever reads as loud.

**The plain label colour for the checkmark, and dropping the checkmark altogether.** The two other
answers offered when the mark's colour was first reopened at the phone, and both still rejected under
green. The label colour leaves the mark as loud as the name while saying nothing the name does not
already say; dropping the mark leaves the strikethrough and the dimming saying *done* about the name
while nothing says it about the row's trailing edge, and the slot would sit empty on the one kind
that has no chevron. Green is the loudest answer to the same question, which is why decision 8 has to
argue the principle and these two did not.

**Striking the whole line, rhythm included.** The obvious way to do decision 11 — one
`.strikethrough()` on the composed `Text`, which is also one call rather than two. Rejected by the
owner when asked directly: a strikethrough is a statement that *this day is done*, and the rhythm is
what the commitment runs on, which is exactly as true after the tick as before it. Striking it would
say something false about the commitment in order to say something true about the day. It is also
visibly wrong rather than merely over-broad — measured, the composed strike draws two rules at two
heights, because the rhythm is `.caption` and sits on its own baseline.

**Grey as the axis for a row that offers nothing** — dim the name the way a kept name is dimmed,
rather than fading the whole label. Rejected because grey is already spoken for: `chore/draw-kept`
made a dimmed name mean *kept*, so a grey name would mean two unlike things on one screen and a kept
row would read as a row for a day that has not arrived. Opacity over the whole label is a different
axis and takes the checkmark with it, which grey on the name alone would not. Decision 8's third
position leaves this argument standing on the name alone: grey means *kept* on a name and *not a
target* on the chevron and under the fade, green now carries *done* in the trailing slot, and opacity
stays the one thing that means *this day has not arrived*.

**A faded circle on a row that offers nothing**, so that every tick row has a mark and only its
strength varies. Rejected on `CONTEXT.md` § *Offered* directly: a screen draws as a target only what
it offers, and a dimmed control is drawn-and-inert, which is the shape that rule exists to forbid.
The mark is absent.

**A day-level treatment** — one fade, one banner or one wash over the whole screen when the day it
shows has not arrived. Rejected without much argument, because the requirement it would be drawing is
not the requirement that exists: *A row says whether it offers anything at all* is per-row on purpose,
so that a kind offering nothing on a day that has arrived is covered without reopening anything. A
screen-level treatment would be right for a day and wrong for a row, and would have to be undone the
first time the two came apart.
