# 1070. A waiting day is worked out, and keeping it is a marked shift

- Status: accepted — taken while the delta of `wait-for-an-interval-day` (#446) was written, on
  2026-12-28, on the answers of its Story grill and of B-092's Feature grill; this record is written
  by that Story and approved at its G4
- Date: 2026-12-28
- Deciders: Diego Bugmann

## Context

A due day of an every-N-days commitment that went by with nothing recorded now **waits** on today
(`CONTEXT.md` § *Waiting day*). Keeping it from there does two things in one tap: it records the today
and it moves the due day to it, so the count runs on from the day the thing was really done. Unticking
must put everything back, and a shift a person made by hand must stay when its day is unticked.

Three things made that harder than a tick. The move is written at the roster place and the record at
the record place, two files that nothing writes as one. Nothing on disk tells a move a tap made from
one a person chose. And a due day can wait where the shift rules would not let a person put it: Nails
every 4 days, due on Sunday, shifted to Monday, still not done on Thursday. Monday's due day waits on
Thursday, but a person may shift it only within the days around Sunday.

## Decision

**A waiting day is worked out each time a day is drawn, and never stored.** It is the latest due day
before today, and it waits only while nothing of its commitment stands after it and for fewer days than
the interval. There is no start line and nothing to clean up when it stops waiting.

**Keeping a waiting day makes a shift of its own, marked as a keeping's.** The roster holds the mark
beside the shift. Where a person's shift put the due day there, both stand, one leading to the other,
and the day between them is not due. Such a shift always spans fewer days than the interval, which is
what lets the record store form the record again on its own, and why a day waits no longer than that: a
due day shifted to before days away would otherwise wait on until the count begun after them came round.

**Where today is the day the person's shift had left, the due day comes back to it.** The two shifts then
lead to each other, and the later of their days is the one that is due, whoever made either. Reading it
off the days and not off the mark is what keeps the due day in place once the mark is dropped. It is
sound because the second of two such shifts is always a keeping's: a person who shifts a day back to
where it came from leaves no shift, and a keeping only ever moves a due day forward.

**Taking back a day's last record takes back the marked shift and no other.** Where something of the
commitment already stands on it — a later record, a later shift, a later era — it stays and loses its
mark, because taking it away would leave that later record on a day that is not due.

**The roster place is written first when keeping, and the record place first when taking back.** Either
way a stop between the two writes leaves the same thing: a marked shift onto a day with no record. That
says by itself what happened, so a day screen takes it back whenever it reads its places, and no third
file is needed. A refused second write is put right on the spot.

## Consequences

- **The roster form moves** and says of every shift whether a keeping made it. Shifts already on a
  phone read as a person's, which they are.
- **A chain of shifts is ordinary**, where before one shift moved a due day once. ADR-1066 is amended:
  a day one shift put a due day on and another took it from is not due, but the later of two days that
  a shift leads from each to the other.
- **ADR-1049's order has one exception**, the keeping, because a tick on a day that is not due is
  refused. It is amended.
- **A keeping's shift binds as a person's does afterwards.** Days away may not be said over either of
  its days, and the change sheet reads it like any other.
- **A day-of-the-month commitment's waiting day (#447) uses the same mark**, with its own rule for when
  a day is let go.

## Alternatives considered

- **Replace the person's shift with one from the first day to today.** Refused by the span the record
  store can form a record from, and it would make the days between due again.
- **Refuse to let a shifted day wait past the shift's reach.** It would drop the row a day or two
  before the next due day, for a reason nobody could see.
- **Let a day be due wherever a keeping put it, whatever left it.** Unticked under a later record, the
  shift stays and its mark goes: each of the two days would then say "to" the other, and neither be due.
- **Take the person's shift away when the day it had left is kept.** Unticking could not put it back.
- **Let the record store read a shift as long as the interval or longer.** It would take a new record
  form to let a due day wait on past the day its next one would have been.
- **Tell a keeping's shift by its day holding a record.** A person who shifts a day by hand and then
  ticks it would lose the shift on unticking.
- **A save in progress beside the record place, as a change that carries records leaves.** It names two
  commitments, not a shift, and the copy, the restore and the take-out all read it.
- **Store the waiting day when it slips.** Nothing runs at midnight to store it, and it would need
  taking away at every change that ends the wait.
