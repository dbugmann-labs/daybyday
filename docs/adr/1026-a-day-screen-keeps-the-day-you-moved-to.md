# 1026. A day screen keeps the day you moved to, except when it is on today

- Status: accepted — the decision was the owner's at the Story grill of `add-screen-navigation`
  (#93) on 2026-09-04, answered against the recommendation; this record is written by that change
- Date: 2026-09-04
- Deciders: Diego Bugmann
- Amended: 2026-12-28 — `move-to-tabs` (#448): the day you moved to is kept for the rest of that day and
  no longer; shown on a later day the screen is on the new today, unless something is open over it
- Amended: 2026-09-10 — a day view is a value rather than a window, which is what lets this
  decision hold no state of its own; recorded here by `condense-day-screen-spec` (#201), which
  deletes the requirement prose that argued it.

## Context

Until this Story a day screen was on exactly one day: the one the phone's clock handed it when the
app came to the front. `openspec/specs/day-screen/spec.md` says so — "A day screen SHALL hold that
day until the app is shown again, and SHALL be moved onto another day by nothing else" — and the
requirement that re-reads on being shown adds "This SHALL be the only moment a day screen changes
day."

That rule exists for a good reason, and it is a small one worth stating: put the phone down on Monday
night with the app open, pick it up on Tuesday morning, and land on **Tuesday**. Nothing else in the
product reads a clock (ADR-1004), so being shown is the only moment a day can arrive at all.

`add-screen-navigation` gives a person a second way onto another day: they move there themselves. The
two ways now collide, because **being shown again is not only the next morning**. It is every glance
at another app: a message, a call, a photo checked mid-sentence. On iOS that is `scenePhase` going to
`.active`, and it happens many times an hour.

So: someone is filling in last Thursday, which they missed. Their phone buzzes. They read the
message and come back. What day is the screen on?

Three answers were available.

**Always return to today.** One rule, no state, and the screen is never quietly somewhere the person
has forgotten about. This was the recommendation put to the owner. Its cost is the scenario above:
the work in progress is the day you navigated to, and an app-switch is a normal part of doing it. You
come back to today and have to navigate again — and if you were four days back, four times.

**Never return to today.** Also one rule. Its cost is the Monday-night-to-Tuesday-morning case,
which is the *most common* thing that happens to this app and the reason the shown-again requirement
was written in the first place. A person who never navigates would find the screen showing yesterday
every morning, for ever, which is worse than the failure the first answer has.

**Return to today only from today.** Two behaviours, one comparison.

## Decision

**Being shown again keeps the day the screen is showing, except that a screen showing its today
moves onto the new day.**

The owner's answer, in his words: *"stay where you navigated — ideally also with a button to bring
you back to today with a click."* Both halves were taken: the day survives, and
`add-screen-navigation` also carries a way straight back to today in one step rather than deferring
it, because once the day survives, stepping home is what makes the survival cheap.

**It needs no state of its own.** The same Story splits what a day screen holds into two days — the
**today** it was handed, and the **day it is showing** — for an unrelated and stronger reason: a
screen that moved by writing its today would ask every *as of* question as of the day being
displayed, and a tap would then offer a tick for a day that has not arrived. Given those two days,
the exception is `shownDay == today`, evaluated before the new today is assigned. There is no flag,
no "has been moved" bit, and nothing to reset: a screen stepped back onto today, or sent back to it,
is in exactly the state a screen that never moved is in, and greets the next morning the same way.

**A day view is a value, and that is what makes holding no state possible.** A day view is an
answer given from a history as that history stood, and not a window onto one: ticking a history
after a day view was formed from it changes nothing, and the answer that takes the new tick into
account is a day view formed again. Two day views a person could not tell apart are the same day
view — the same commitments, in the same groups, in the same order, on the same date, from the same
history — and a difference in what one was handed that never reaches a row makes no difference to
it. A screen can therefore keep two days and form its view again from them, which is why the
exception above needs a comparison and nothing else; it is also what lets ADR-1043 hold three day
views at once while a day change pages under the finger. The rules stay stated in `day-screen`'s
*A day view is a value and nothing else*, and the reasoning is here because this is the decision
that rests on them.

**On a later day the exception is the rule.** The owner's answer at the grill of `move-to-tabs` (#448): opened
again on a later day the app stands on Day, on today, whichever tab and day it was left on. The loss this record
was written to prevent is a day being filled in while a message is read, and that is over in minutes; a day still
open the next morning is one nobody is filling in. So the day moves where the new today is later than the one
held, or where the screen was on its today, and it still takes one comparison of two days and no state. What is
being filled in is told apart by what can be seen: with a sheet, a question or a popover open over the day, the day
stays, and what is typed there is kept on it.

## Consequences

- **A day being filled in survives an app-switch**, which is the failure this record exists to
  prevent and the one the owner named.
- **The morning still lands on the morning.** A person who never navigates sees no change at all
  from the behaviour shipped by `add-day-screen` (#91), and the shown-again scenarios written for it
  pass unedited.
- **One comparison produces two opposite behaviours, and that is the surprising part.** A reader
  meeting `if shownDay == today { shownDay = day }` will reasonably wonder why the day sometimes
  follows the clock and sometimes does not. Both "fixes" — always assign, never assign — break one of
  the two cases above. That is the whole reason this file exists.
- **A screen can be left on a day that is not today**, until the app is shown on a later day.
  Accepted knowingly. Two things make it survivable, and neither is optional: `add-screen-date`
  (#92) put the day on the screen in words the day before this Story, so a person can always read
  where they are; and the way home is in this Story rather than a later one, so getting back is one
  tap. Removing either would make this decision wrong.
- **Someone reading an old day across midnight** finds the new today once the app has been out of
  sight for a moment, and pages or picks their way back. The other way round, every morning after a
  look back would start on an old day.
- **The exception is invisible to a caller.** A day screen answers no question about whether it is
  on today — no `isShowingToday`, no way to ask what it would do next time it is shown. What it says
  is its day, in words, which is the thing a person reads. Adding the predicate would be adding
  surface no requirement asks for.
- **Reversal trigger.** If the owner is observed repeatedly finding the app on a day he did not mean
  to be on — reaching for the way home as a reflex on opening — the answer is not to reset on every
  showing but to make *where you are* harder to miss, since resetting reintroduces the loss this
  record was written to prevent. A time-based middle answer ("return to today after an hour away")
  was considered and rejected outright: it is a rule about the clock in the one capability that reads
  none, and the number could not be defended.
