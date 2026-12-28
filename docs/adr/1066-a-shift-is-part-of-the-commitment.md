# 1066. A shift is part of the commitment

- Status: accepted — taken while the delta of `shift-a-due-day` (#392) was written, on 2026-10-07;
  this record is written by that Story and approved at its G4
- Date: 2026-10-07
- Deciders: Diego Bugmann
- Amended: 2026-12-28 — `wait-for-an-interval-day` (#446): a day one shift put a due day on and
  another took it from is not due, but the later of two days a shift leads from each to the other, and
  the roster says of every shift whether a keeping made it. ADR-1070. A shift counts, too, where another
  shift had brought its due day from a day of the count. And a record beside a shift that spans its
  commitment's interval or more, as a rhythm shortened after the shift leaves one, is kept with no shift
  and its schedule starting on the day the shift landed, and the record store judges neither a shift's
  span nor a number's range when it reads one
- Amended: 2026-10-08 — `shift-an-interval-day` (#393): an every-N-days shift runs its count on from
  where it landed, the record store keeps that shift beside every record its count reaches, and the
  roster form moves with no change of shape so an older app refuses it
- Amended: 2026-10-23 — `shift-a-day-across-weeks` (#433): a weekday-set or day-of-month shift
  reaches past its week to its schedule's due days either side, so neither store judges a shift's
  reach when it reads one, only its shape, and both forms move with no change of shape

## Context

A **shift** puts one due day of a commitment on a free day (`CONTEXT.md` § *Shift*, § *Free day*):
one of its week or between its schedule's due days either side for a weekday set or a day of the
month, one between the due days either side for every N days, whose count then runs on from where
it landed.
Whether a commitment is due on a date is answered in one place, `Commitment.isDue(on:)`, and that
answer is asked everywhere a due day matters: a tick, a number, a note and an addition each refuse
to form on a day their commitment is not due; a history re-forms a tick to say whether a day is
kept; a day view drops what is not due; a look-back walks the days an era says are due; and the
change sheet refuses a change that would leave a recorded day not due.

The record store writes each record beside the commitment it was made against and re-forms it
through those same refusals when it is read. A record that does not form refuses the whole store,
which is the store's protection against holding what could not be a history.

So a shift kept anywhere but on the commitment would leave every one of those askers answering
"not due" on the day it landed on: a tick there could not be made, and one made by another path
would make the record store unreadable the next time the app opened.

## Decision

**A shift is part of the commitment, beside its schedule, and `isDue(on:)` answers it.** A date a
shift took a due day from is not due, even where another shift put one on it, but the later of two
dates a shift leads from each to the other; that one and any other date a shift put one on is due,
and every other date answers its schedule — an every-N-days schedule counting from the latest day on
or before the date that a shift of one of its own due days put a due day on, in place of its start
date. A shift counts as one of its own where both of its days are on or after the earlier of that
start date and the day the era is kept from, or where another shift had brought the due day from such a
day to the one it left, which only a keeping's leaves (ADR-1070). So a shift made under an older
interval never reaches a new one, even one whose origin is the day of the change, unless the day kept
from is later moved to before it, and one made before a range or target change, which keeps the count,
still does. Every era of a commitment carries the same shifts, as it carries the same name, so the answer does not
depend on which era is asked or on an era beginning between a shift's two days. Identity stays the
whole of equality: two values of one commitment differing only in shifts are the same commitment.

**Each store keeps the shifts it needs and no more.** The roster store writes every shift on every
era, and says of each whether a keeping made it (ADR-1070). The record store writes, beside a record
on a day a shift put due, the day that shift took it from — enough for the record to re-form; beside
a record on a later day an every-N-days count reaches from a landing, both days of that shift, for
the same reason; and nothing beside any other record, so a history does not grow with every shift
ever made.

**A shift that spans the interval of the record's commitment or more is not kept beside it.** The bound
on a shift is judged by the rhythm it was made under, and that rhythm may be shortened the same day, so
such a shift is ordinary. The record is kept with its schedule starting on the day the shift landed
instead, as days away begin a count again: the record's day is due on that start alone, whatever app
reads it, and the roster goes on holding the shift. The app wrote records beside such a shift until this
was found, and could not read its own store again; one is now read whatever its shift spans, its
commitment counting from the day the shift landed. A shift that left a day before its era's count, which a
keeping after days away makes, is read the same way; an app before #446 would refuse that record, as it
already refuses the roster that holds the keeping.

**A number is read whatever the range beside it.** A range is the one other bound a later change can move:
the app kept a corrected number beside the range the first was typed under, and refused its own store. The
number is now kept with its own commitment, and the range is judged where it is entered and never again.

## Consequences

- **Every asker is right without being touched.** Ticks, entries, look-backs, the day view and the
  recorded-day refusal all ask the commitment they were handed, and that commitment knows.
- **Both store forms move**, the roster's and the record's, each additively: an earlier form reads
  as holding no shift. The every-N-days shift moves both again — the record's for the landing kept
  beside a later record, the roster's with no change of shape, because an app reading the earlier
  form would take an every-N-days shift for a weekday one and answer the wrong days due. The reach
  past the week moves both again with no change of shape, so an older app refuses a shift across
  weeks as a later form rather than as content that is not a store. The roster's moves once more for
  whether a keeping made a shift, an earlier form reading every shift as a person's. A copy nests
  both as written and needs no form of its own.
- **A store judges a shift's shape, never its reach.** The reach is judged where the shift is made;
  one judged again when a store is read is one a later change of era or of the day kept from can
  turn into a refused store, and a refused roster store loses every commitment at once. So the
  roster store refuses only one day twice, two shifts from or onto one day and eras carrying
  different shifts, and the record store, beside a record, only what could not re-form it.
- **Equality cannot see a shift.** Nothing may decide whether to write, redraw or carry by comparing
  commitments, entries or rosters; a day view's row stores its shift for exactly that reason.
- **A shift outlives the era it was made in.** One whose day is today survives a rhythm change made
  today, its landing still due in the new era; one made in an era later replaced still answers on
  its own two days.

## Alternatives considered

- **Shifts held by the roster beside the commitment, as usual amounts are.** Every one of the askers
  above would need the roster as well as the commitment, and the record store, which has no roster,
  could not re-form a record on a landing day at all.
- **A shift as a one-week era with its own weekday set.** No new concept on disk, but a day of the
  month cannot be said as a weekday set, the row could not say where its day came from, and every
  shift would draw an era boundary through the look-back.
- **An every-N-days shift as an era begun where it landed**, as a restart is kept. The day it came
  from would still need the map to say where it went, every shift would draw an era boundary, and
  each would read as a later change to the next.
- **An every-N-days shift written as a new start date on its era.** Every due day of that era before
  the shift would move under the records already kept on them.
- **A record outside such a bound refused still, as shipped scenarios had it.** Nothing in the file tells
  one the app broke from one it could not have written, and what is refused is the whole record.
- **The number's range asked of the roster when the record is opened.** Every opening, a copy's too, would
  need both places, and a range narrowed since would refuse the number all the same.
- **The one record left out and the rest read.** The store would lose it without a word.
- **That shift left out only where the era is due on the day by its own schedule.** Not enough: a day
  kept from moved past the older era and back leaves a day due by the shift alone.
- **Every shift written beside every record.** Simplest for the record writer; the history would
  then grow with the product of records and shifts.
