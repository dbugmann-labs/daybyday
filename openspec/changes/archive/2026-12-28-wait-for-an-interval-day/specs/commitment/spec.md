## ADDED Requirements

### Requirement: A roster tells a shift a keeping made from one a person made, and lets it take a due day from the day another shift put it on

A roster SHALL hold, of every shift of a commitment, whether a keeping made it or a person did. It
SHALL make a keeping's shift only of a commitment it holds, from the day waiting on the date it is
handed onto that date, as `day-screen` says which day waits, and SHALL refuse every other, changing
nothing. A keeping's shift from a day another shift put a due day on SHALL stand beside that shift,
leaving it as it was.

A keeping's shift SHALL answer which days are due as any other shift does. A new name, category, set
of usual amounts, range, target or rhythm, a stop and a taking up again SHALL each leave it a
keeping's. Shifted again by a person it SHALL be a shift a person made.

#### Scenario: a keeping's shift is still one once its commitment is renamed and put under another category

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day; its one row is ticked; a commitments screen opened at the same
  places as of that day names it "Lenses" and puts it under the category "Care"; the day screen is
  returned to; and its one row is ticked again
- **THEN** the row it then holds is named "Lenses", is waiting and says "since Tue 8 Sep"

#### Scenario: a roster makes a keeping's shift only from the day waiting on the date it is handed

- **WHEN** a roster holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, and one named "Gym" on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and is asked, against a history that has
  taken no record, to move the day waiting of "Contact lenses" to Tuesday 22 September 2026, a day
  it is due on, that of "Gym" to Thursday 10 September 2026, and that of a commitment it does not
  hold to that same day
- **THEN** it refuses all three, and holds no shift
- **AND** it refuses to move the day waiting of "Contact lenses" to Thursday 10 September 2026
  against a history holding a tick for it on Tuesday 8 September 2026
- **AND** against the history that has taken no record it moves it there, and "Contact lenses" is
  then due on Thursday 10 and Thursday 24 September 2026 and on neither Tuesday 8 nor Tuesday 22
  September 2026

### Requirement: A roster store keeps which shifts a keeping made, and reads a roster written before it said so as holding none

A roster store SHALL keep beside every shift whether a keeping made it, alike on every era of the
commitment, across the app being closed and opened again, and SHALL say so of every shift, one a
person made included, in every form written since. A roster in an earlier form SHALL be read with
every shift standing and none a keeping's, and what is at its place SHALL stay byte-for-byte as it
was until a change is kept.

A roster store saying it where its form does not, leaving it unsaid where its form does, or whose
eras of one commitment disagree about one shift SHALL be refused as holding something that could not
be a roster, rather than as a later form, and SHALL leave the content at its place byte-for-byte as
it was.

#### Scenario: a roster store opened again tells a keeping's shift from one a person made

- **WHEN** a roster store is opened at a roster place where nothing has been kept; a commitment
  named "Nails" on a schedule of every 4 days starting on Thursday 6 August 2026, kept from that
  day, is taken on through it; its due day on Sunday 30 August 2026 is shifted to Monday 31 August
  2026; and the day waiting is then moved to Thursday 3 September 2026 by a keeping
- **THEN** a roster store opened afterwards at that place holds "Nails" with both shifts, the one
  from Sunday 30 August 2026 a person's and the one from Monday 31 August 2026 a keeping's
- **AND** "Nails" is due there on Thursday 3 and Monday 7 September 2026 and on none of Sunday 30
  August, Monday 31 August and Friday 4 September 2026

#### Scenario: a roster written before a keeping's shift was told apart is read with every shift a person's, and left as it was

- **WHEN** a roster store is opened at a place holding a roster in the form this app wrote last
  before a keeping's shift was told apart, whose one commitment, named "Contact lenses" on a
  schedule of every 14 days starting on Tuesday 25 August 2026, kept from that day, holds a shift
  from Tuesday 8 to Thursday 10 September 2026
- **THEN** opening is not refused, and "Contact lenses" holds that shift, a person's
- **AND** the content at the place is byte-for-byte what it was before
- **AND** once a second commitment is taken on through it, a roster store opened afterwards at that
  place holds the same shift, a person's

#### Scenario: a roster store whose shape and declared form disagree about which shifts a keeping made is refused

- **WHEN** a roster store is opened at a place holding a roster in the form this app writes, whose
  one commitment, named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, holds a shift from Tuesday 8 to Thursday 10 September 2026 and
  leaves unsaid whether a keeping made it
- **THEN** opening is refused with an error that says the content is not a roster store rather than
  that it is from a later form
- **AND** a roster in the form this app wrote last before a keeping's shift was told apart, saying
  of that shift that a keeping made it, is refused the same way
- **AND** the content at each place is byte-for-byte what it was before

#### Scenario: a roster store whose eras of one commitment disagree about which shift a keeping made is refused

- **WHEN** a roster store is opened at a place holding a roster in the form this app writes, whose
  two eras of one commitment named "Nails" each hold a shift from Sunday 30 August to Tuesday 1
  September 2026, one saying a keeping made it and the other that a person did
- **THEN** opening is refused with an error that says the content is not a roster store rather than
  that it is from a later form
- **AND** the content at the place is byte-for-byte what it was before

## MODIFIED Requirements

### Requirement: A commitment is due exactly when its schedule is due, on and after the day it is kept from, but where a shift moved a due day

On the day a commitment is kept from and on every date after it, the commitment SHALL be due exactly
when the schedule it carries is due on that date, and SHALL NOT be due on any other such date, but
that a date a shift of it took a due day from SHALL NOT be due, though another shift put one on it,
and any other date a shift of it put a due
day on SHALL be due, whatever its schedule says of either. Where a shift leads from each of two dates
to the other, the later SHALL NOT be a date a shift took a due day from. On an every-N-days schedule,
the count SHALL run from the latest day on or before the date asked about that a shift put a due day on,
in place of the schedule's start date, where that day is on or after the earlier of that start date and
the day the commitment is kept from, and so is either the day the shift took the due day from or, another
shift having put it there, the day that one took it from.
Beyond its shifts it SHALL add nothing and
take nothing away: the system MUST NOT consider the commitment's name, the
current time, the device's time zone, the locale, or whether the commitment has been ticked. The
question SHALL be asked of a calendar date rather than of the present moment, and a date in the past
SHALL answer today as it did when it was today.

Delegation SHALL hold for every schedule shape the `schedule` capability defines and for every shape
added to it later. A commitment on a schedule due on no date SHALL answer that it is not due, rather
than the system treating it as an error.

#### Scenario: a commitment on a weekday-set schedule is due on a listed weekday and not on another

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is asked about Monday 31 August 2026
- **THEN** the commitment is due on that date
- **AND** the same commitment asked about Tuesday 1 September 2026 answers that it is not due

#### Scenario: a commitment on a day-of-month schedule is due on the last day of a month too short for its day

- **WHEN** a commitment named "Finances" on a schedule on the 31st of the month, kept from 1 January
  2026, is asked about 28 February 2027
- **THEN** the commitment is due on that date
- **AND** the same commitment asked about 1 March 2027 answers that it is not due

#### Scenario: a commitment on an every-N-days schedule is due on its start date and not on the day before it

- **WHEN** a commitment named "Contact lenses" on a schedule of every 14 days starting on 25 August
  2026, kept from that same 25 August 2026, is asked about 25 August 2026
- **THEN** the commitment is due on that date
- **AND** the same commitment asked about 24 August 2026 answers that it is not due

#### Scenario: two commitments with different names and the same schedule are due on the same dates

- **WHEN** a commitment named "Gym" and a commitment named "Run", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are each asked about every date from
  Monday 31 August through Sunday 6 September 2026
- **THEN** the two answer identically on all seven dates — due on 31 August, 2 September and
  5 September 2026, and not due on the other four

#### Scenario: a commitment on a schedule that is due on no date is never due

- **WHEN** a commitment named "Gym" on a schedule listing no weekday at all, kept from 1 January
  2026, is asked about each date from Monday 31 August through Sunday 6 September 2026
- **THEN** the commitment is due on none of those seven dates

#### Scenario: a commitment on a weekly-quota schedule is due on every date on and after the day it is kept from

- **WHEN** a commitment named "Reading" on a weekly quota of 3 times a week, kept from 1 January
  2026, is asked about each date from Monday 31 August through Sunday 6 September 2026
- **THEN** the commitment is due on all seven of those dates

#### Scenario: a commitment is not due on the day a shift took its due day from, and is due on the day it put it on

- **WHEN** a roster holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Monday 31 August 2026 is shifted to Tuesday
  1 September 2026, and the commitment it keeps is asked about each date from Monday 31 August
  through Monday 7 September 2026
- **THEN** it is due on Tuesday 1, Wednesday 2, Saturday 5 and Monday 7 September 2026
- **AND** it is due on none of the other four, Monday 31 August 2026 among them

#### Scenario: an every-N-days commitment is due counting on from the day a shift put its due day on

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026, and the commitment it keeps is asked about each date from Wednesday 26
  August through Tuesday 8 September 2026
- **THEN** it is due on Wednesday 26 August, Monday 31 August, Friday 4 September and Tuesday
  8 September 2026
- **AND** it is due on none of the other ten, Sunday 30 August, Thursday 3 September and Monday
  7 September 2026 among them
- **AND** a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday
  25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026 is shifted to
  Saturday 5 September 2026, is due on Saturday 5 and Saturday 19 September 2026 and on neither
  Tuesday 8 nor Tuesday 22 September 2026

#### Scenario: an every-N-days count runs on from a shift only where the shift took a due day on or after its start date

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026, and a further era of "Nails", on a schedule of every 5 days starting on
  Tuesday 1 September 2026, kept from that day, is then put on it
- **THEN** the commitment it answers on Monday 31 August 2026 is due on that date
- **AND** the ones it answers on Tuesday 1 and Sunday 6 September 2026 are due on those dates, and
  the one it answers on Friday 4 September 2026 is not

#### Scenario: a new interval's count does not run on from a shift made before it, though the shift took its due day from the day that count starts

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Saturday 29 August 2026, and a further era of "Nails", on a schedule of every 5 days starting on
  Sunday 30 August 2026, kept from that day, is then put on it
- **THEN** the commitment it answers on Saturday 29 August 2026 is due on that date, and the one it
  answers on Sunday 30 August 2026 is not
- **AND** the ones it answers on Friday 4 and Wednesday 9 September 2026 are due on those dates, and
  the ones it answers on Thursday 3 and Tuesday 8 September 2026 are not
- **AND** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Saturday 5 September 2026 is shifted to
  Friday 4 September 2026, and given a further era on a schedule of every 3 days starting on Saturday
  5 September 2026, kept from that day, answers due on Tuesday 8, Friday 11 and Monday 14 September
  2026 and not on Monday 7, Thursday 10 or Sunday 13 September 2026

#### Scenario: a commitment is not due on a day one shift put a due day on and another took it from, and its count runs on from the last

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026 and moved from there to Thursday 3 September 2026 by a keeping, and the
  commitment it keeps is asked about each date from Wednesday 26 August through Friday 11 September
  2026
- **THEN** it is due on Wednesday 26 August, Thursday 3 September, Monday 7 September and Friday 11
  September 2026
- **AND** it is due on none of the other thirteen, Sunday 30 August, Monday 31 August and Friday 4
  September 2026 among them

#### Scenario: a commitment is due on the later of two days a shift leads from each to the other, and its count runs on from it

- **WHEN** a roster holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026
  is shifted to Saturday 5 September 2026 and moved from there back to Tuesday 8 September 2026 by a
  keeping, and the commitment it keeps is asked about each date from Tuesday 25 August through
  Tuesday 22 September 2026
- **THEN** it is due on Tuesday 25 August, Tuesday 8 and Tuesday 22 September 2026
- **AND** it is due on none of the other twenty-six, Saturday 5 and Saturday 19 September 2026 among
  them
- **AND** a roster store opened at a place holding that roster, each of its two shifts a person's, is
  not refused, and the commitment it holds answers alike on every one of those dates

### Requirement: A roster shifts an every-N-days due day onto a day between the due days either side of it, and runs its count on from there

A roster SHALL shift a due day of a commitment it holds, kept or stopped, where the era holding it
runs every N days, only onto a free day of it, and SHALL refuse every other such shift, changing
nothing. A free day SHALL be after any due day before it and before the due day after it; held by
the era holding the due day; and no day another shift of the commitment took a due day from or put
one on. It SHALL refuse the shift while another shift has a day after it, or an era of it is kept
from a day after it. A day a shift put a due day on SHALL be shifted as
the day it came from would be without that shift, keeping that day, and shifted to that day SHALL
leave no such shift. This SHALL bind no keeping's shift.

#### Scenario: a roster shifts an every-N-days due day onto any day between the due days either side of it, a week crossed or not

- **WHEN** six rosters each hold a commitment named "Nails" on a schedule of every 4 days starting
  on Thursday 6 August 2026, kept from that day, and each is asked to shift its due day on Sunday 30
  August 2026 to one of Thursday 27, Friday 28 and Saturday 29 August, and Monday 31 August, Tuesday
  1 and Wednesday 2 September 2026
- **THEN** each of the six answers that it shifted it
- **AND** each still holds one era of "Nails", kept from Thursday 6 August 2026 and saying "Every
  4 days"
- **AND** a roster holding a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, shifts its due day on Tuesday 8 September
  2026 to Saturday 5 September 2026, a day of the week before

#### Scenario: a roster refuses to shift an every-N-days due day onto a due day either side of it, a day beyond them, or itself

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, and is asked to shift its due day on Sunday 30 August
  2026 to Wednesday 26 August, Tuesday 25 August, Thursday 3 September and Friday 4 September 2026,
  and to Sunday 30 August 2026 itself
- **THEN** the roster refuses each of the five
- **AND** the commitment it keeps is still due on Sunday 30 August and Thursday 3 September 2026

#### Scenario: an era's first every-N-days due day is shifted back no further than the day that era is kept from

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from Tuesday 4 August 2026, and is asked to shift its due day on
  Thursday 6 August 2026 to Monday 3 August 2026 and then to Tuesday 4 August 2026
- **THEN** it refuses the first and shifts the second
- **AND** the commitment it keeps is due on Tuesday 4 and Saturday 8 August 2026, and on neither
  Thursday 6 nor Monday 10 August 2026
- **AND** a roster holding a commitment named "Mood" of the number kind with a range of 1 to 10, on
  a schedule of every 4 days starting on Thursday 6 August 2026, kept from that day, given a further
  era ranging 1 to 5 on that same schedule, kept from Tuesday 1 September 2026, refuses to shift its
  due day on Thursday 3 September 2026 to Monday 31 August 2026 and shifts it to Tuesday 1 September
  2026

#### Scenario: a roster refuses to shift an every-N-days due day while a later shift or a later era of it stands

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Thursday 3 September 2026 is shifted
  to Friday 4 September 2026, and is asked to shift its due day on Sunday 30 August 2026 to Monday
  31 August 2026
- **THEN** the roster refuses it, and the commitment it keeps is still due on Sunday 30 August 2026
- **AND** a roster holding "Nails" alike, unshifted but given a further era on a schedule of every
  5 days starting on Tuesday 1 September 2026, kept from that day, refuses the same shift

#### Scenario: an every-N-days day a shift put a due day on, shifted again, keeps the day it came from and that day's bounds

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026, and is asked to shift Monday 31 August 2026 to Wednesday 2 September 2026
- **THEN** the roster answers that it shifted it
- **AND** the commitment it keeps is due on Wednesday 2 and Sunday 6 September 2026, and on none of
  Sunday 30 August, Monday 31 August and Friday 4 September 2026
- **AND** the roster then refuses to shift Wednesday 2 September 2026 to Thursday 3 September 2026
- **AND** it shifts Wednesday 2 September 2026 to Sunday 30 August 2026, leaving the commitment due
  on Sunday 30 August and Thursday 3 September 2026 and on neither Monday 31 August nor Wednesday
  2 September 2026

#### Scenario: a roster refuses to shift an every-N-days due day onto a day another shift took a due day from

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Saturday 29 August 2026, and is asked to shift its due day on Wednesday 2 September 2026 to Sunday
  30 August 2026 and then to Monday 31 August 2026
- **THEN** it refuses the first and shifts the second
- **AND** the commitment it keeps is due on Saturday 29 August, Monday 31 August and Friday
  4 September 2026, and on neither Sunday 30 August nor Wednesday 2 September 2026

#### Scenario: a roster shifts an every-N-days day of a commitment it has stopped only onto a day it held

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, stopped as of the day it was kept until, Monday 31
  August 2026, and is asked to shift its due day on Sunday 30 August 2026 to Tuesday 1 September
  2026 and then to Monday 31 August 2026
- **THEN** it refuses the first and shifts the second
- **AND** a roster holding "Nails" alike, not stopped, whose due day on Sunday 30 August 2026 is
  shifted to Saturday 29 August 2026 and which is then stopped as of the day it was kept until,
  Saturday 29 August 2026, refuses to shift Saturday 29 August 2026 to Sunday 30 August 2026, and
  the commitment it holds is still due on Saturday 29 August 2026

#### Scenario: a roster shifts an every-N-days due day before days away said over it

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 1 October
  2026, kept from that day, is taken on at a roster place; days away from Tuesday 20 through Sunday
  25 October 2026 are said over it through a commitments screen opened at that roster place as of
  Monday 12 October 2026; and a roster store opened afterwards at that place is asked to shift its due
  day on Tuesday 13 October 2026 to Wednesday 14 October 2026
- **THEN** it shifts it
- **AND** the commitment it holds is due on Wednesday 14 and Sunday 18 October 2026, on neither
  Tuesday 13 nor Saturday 17 October 2026, and on Monday 26 and Friday 30 October 2026
- **AND** the roster store then refuses to shift its due day on Sunday 18 October 2026 to Tuesday
  20 October 2026
