## ADDED Requirements

### Requirement: A day screen draws a waiting row on its today for an every-N-days due day that went by with nothing recorded

A day screen keeping its record and its roster SHALL hold, in the day view of its today and of no
other day, one waiting row for each commitment on an every-N-days schedule that has a day waiting,
in that commitment's place among the rows. The day waiting SHALL be the commitment's latest due day
before the today, read with days away laid over it.

It SHALL wait only while it holds no record of any kind, the today is fewer than N days after it, the
commitment is kept on the today and not due on it, no days away over the commitment cover the today,
and nothing of the commitment stands after it: no shift with a later day but the one that put it
there, no era kept from a later day and no record on one. Only an every-N-days schedule SHALL have a
day waiting.

#### Scenario: an every-N-days due day that went by with nothing recorded waits on the today, in its commitment's own place

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Creatine" on a schedule listing all seven weekdays, one named
  "Contact lenses" on a schedule of every 14 days starting on Tuesday 25 August 2026, kept from that
  day, and one named "Magnesium" on a schedule listing all seven weekdays, the first and the last
  kept from 1 January 2026
- **THEN** its rows are named "Creatine", "Contact lenses" and "Magnesium", in that order, and only
  the second says it is waiting
- **AND** that row says it is not kept, and offers the tick of "Contact lenses" on Thursday 10
  September 2026
- **AND** neither day view it says of a day either side holds a row named "Contact lenses", and once
  it is moved to the day after, the day view it says of the day before holds that waiting row

#### Scenario: a due day waits until the day before its commitment's next due day, and is let go on it

- **WHEN** day screens are opened as of Monday 21, Tuesday 22 and Wednesday 23 September 2026, each
  at places where nothing has been kept, of a commitment named "Contact lenses" on a schedule of
  every 14 days starting on Tuesday 25 August 2026, kept from that day
- **THEN** the one row of the first is waiting, and says "since Tue 8 Sep"
- **AND** the one row of the second is not waiting, and offers the tick of "Contact lenses" on
  Tuesday 22 September 2026
- **AND** the one row of the third is waiting, and says "since Tue 22 Sep"

#### Scenario: a due day holding any record does not wait, a decline and a total short of its target included

- **WHEN** a day screen is opened as of Thursday 10 September 2026, of four commitments each on a
  schedule of every 14 days starting on Tuesday 25 August 2026 and kept from that day, "Contact
  lenses", "Filter", "Razor" and "Water", the last of the total kind with a target of 140, at a
  record place holding, on Tuesday 8 September 2026, a tick for "Contact lenses", a decline of
  "Filter" and an addition of 37 for "Water"
- **THEN** its day view holds one row, named "Razor", and it is waiting

#### Scenario: a due day does not wait while something of its commitment stands after it

- **WHEN** a roster place holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Thursday 3 September 2026 is shifted
  to Saturday 5 September 2026, and a day screen is opened at it as of Tuesday 1 September 2026, at
  a record place where nothing has been kept
- **THEN** its day view holds no row
- **AND** neither does one opened as of that day where, in place of that shift, "Nails" takes a
  number and its range was changed at a commitments screen as of Monday 31 August 2026
- **AND** neither does one opened as of Thursday 3 September 2026 with no such shift, whose "Nails"
  row is ticked, once it is shown again as of Wednesday 2 September 2026

#### Scenario: nothing waits while days away cover the today, and the count begun again after them is waited for from there

- **WHEN** a roster place holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, with days away over it from Tuesday 1 through Saturday
  5 September 2026, and day screens are opened at it, at a record place where nothing has been kept,
  as of Monday 31 August, Tuesday 1, Saturday 5, Sunday 6 and Monday 7 September 2026
- **THEN** the one row of the first is waiting, and says "since Sun 30 Aug"
- **AND** the second and the third hold no row
- **AND** the one row of the fourth is not waiting, and the one row of the fifth is waiting and says
  "since Sun 6 Sep"

#### Scenario: a commitment on any other schedule, one due every day and one stopped have no day waiting

- **WHEN** a day screen is opened as of Tuesday 1 September 2026, at a record place where nothing
  has been kept and a roster place holding a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, one named "Finances" on a schedule on the 31st of the month and one named
  "Reading" on a weekly quota of 3 times a week, all three kept from 1 January 2026, one named
  "Stretch" on a schedule of every 1 day starting on Thursday 20 August 2026, kept from that day,
  and one named "Nails" on a schedule of every 4 days starting on Thursday 6 August 2026, kept from
  that day, stopped as of Monday 31 August 2026
- **THEN** its rows are named "Reading" and "Stretch", and neither is waiting

#### Scenario: a day a shift put a due day on waits as any other due day does

- **WHEN** a roster place holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026, and a day screen is opened at it as of Thursday 3 September 2026, at a
  record place where nothing has been kept
- **THEN** its one row is waiting, and says "since Mon 31 Aug"

#### Scenario: a due day waits for fewer days than its interval, though days away put the next due day further off

- **WHEN** a roster place holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026
  is shifted to Tuesday 1 September 2026, with days away over it from Thursday 3 through Monday 7
  September 2026, and day screens are opened at it, at a record place where nothing has been kept,
  as of Monday 14 and Tuesday 15 September 2026
- **THEN** the one row of the first is waiting, and says "since Tue 1 Sep"
- **AND** the second holds no row, and once moved to Tuesday 22 September 2026 it holds one row,
  saying "Every 14 days"

#### Scenario: a day screen that cannot read its record draws no waiting row

- **WHEN** a day screen is opened as of Thursday 10 September 2026, of a commitment named "Contact
  lenses" on a schedule of every 14 days starting on Tuesday 25 August 2026, kept from that day, at
  a roster place where nothing has been kept and a record place holding a run of bytes that is not
  what a record is written as
- **THEN** its day view holds no row

### Requirement: A day screen marks a waiting row Waiting

Asked about a row of the today it was last handed, a day screen SHALL answer the mark "Waiting"
exactly where the row says it is waiting, whatever kind its commitment's days take and whether its
rhythm switch is on or off. Once the row is kept or declined, no row of its commitment
SHALL carry that mark. No row SHALL carry two marks. Asking SHALL change nothing the screen holds
and nothing at any of its places.

#### Scenario: a waiting row carries the mark Waiting until it is kept

- **WHEN** a day screen is opened as of Sunday 13 September 2026, at a record place holding ticks
  for "Reading" on Monday 7 and Tuesday 8 September 2026, of a commitment named "Contact lenses" on
  a schedule of every 14 days starting on Tuesday 25 August 2026, kept from that day, one named
  "Reading" on a weekly quota of 3 times a week, kept from 1 January 2026, and one named "Creatine"
  on a schedule listing all seven weekdays, kept from 1 January 2026
- **THEN** it answers the mark "Waiting" for its "Contact lenses" row, "Needed today" for its
  "Reading" row and no mark for its "Creatine" row
- **AND** once its "Contact lenses" row is ticked, it answers no mark for the "Contact lenses" row
  it then holds

### Requirement: A record kept on a waiting row moves the day it waits since to the today, both or neither

Where a change made on a waiting row keeps a record on the today — a tick, a number typed or chosen,
a note, or an addition typed or of a usual amount — a day screen SHALL in the same act shift the day
the row waits since onto the today at its roster place, as a shift a keeping made, before its day
view says so. A shift that put that due day there SHALL stand as it was, one made from the today
included. The count SHALL run on from the today.

Where either place cannot keep its part, neither SHALL be left holding any of it, and the change
SHALL be refused to the caller and told on the row naming no cause. A commit that keeps no record
SHALL shift nothing.

#### Scenario: a tick on a waiting row keeps the today and moves its due day there, its count running on from it

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, and its one row is ticked
- **THEN** the row it then holds says it is kept, is not waiting and says "from Tue 8 Sep"
- **AND** a day screen opened afterwards at the same places holds, once moved to each, a row saying
  "to Thu 10 Sep" on Tuesday 8 September, no row on Tuesday 22 September and a row on Thursday 24
  September 2026

#### Scenario: a number, a note and a total's first addition kept on a waiting row each move its due day as a tick does

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of five commitments each on a schedule of every 14 days starting on Tuesday 25 August 2026
  and kept from that day: "Weight" of the number kind from 40 to 150, "Mood" of the number kind from
  1 to 5, "Diary" of the note kind, "Water" of the total kind with a target of 140, and "Protein" of
  the total kind with a target of 120 and a usual amount of 35; and "72.5" is entered on the first,
  3 is chosen on the second, "Fine" is entered on the third, "37" is entered on the fourth and the
  usual amount is added on the fifth
- **THEN** each of the five rows it then holds says "from Tue 8 Sep" and is not waiting, "Water" and
  "Protein" saying they are not kept
- **AND** once "40" is entered on "Water" as well, its row says "from Tue 8 Sep" still and its day's
  sum is 77

#### Scenario: a value refused or blank on a waiting row shifts nothing and leaves it waiting

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of three commitments each on a schedule of every 14 days starting on Tuesday 25 August 2026
  and kept from that day: "Weight" of the number kind from 40 to 150, "Diary" of the note kind and
  "Water" of the total kind with a target of 140; and "30" is entered on the first, " " on the
  second and "0" on the third
- **THEN** each of the three rows is still waiting, and says "since Tue 8 Sep"
- **AND** the content at its roster place is byte-for-byte what it was immediately after it was
  opened

#### Scenario: a keeping its record place cannot take is refused, and leaves the due day where it was

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day; what is at the record place is then made impossible to write; and
  its one row is ticked
- **THEN** the change is refused with an error, and told on that row naming no cause
- **AND** that row is still waiting, and a roster store opened at the roster place holds "Contact
  lenses" with no shift

#### Scenario: a keeping its roster place cannot take is refused, and keeps no record

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day; what is at the roster place is then made impossible to write; and
  its one row is ticked
- **THEN** the change is refused with an error, and told on that row naming no cause
- **AND** that row is still waiting, and a record store opened at the record place holds no record
  of "Contact lenses"

#### Scenario: a waiting day a shift put there is moved on, and both shifts stand

- **WHEN** a roster place holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026; a day screen is opened at it as of Thursday 3 September 2026, at a record
  place where nothing has been kept; its one row is ticked; and a day screen is opened again at the
  same places
- **THEN** its one row says it is kept and says "from Mon 31 Aug"
- **AND** once moved to each, it holds a row saying "to Mon 31 Aug" on Sunday 30 August, one saying
  "to Thu 3 Sep" on Monday 31 August, no row on Friday 4 September and a row on Monday 7 September
  2026

#### Scenario: a due day waiting on the day a shift took it from is kept there, and both shifts stand

- **WHEN** a roster place holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026
  is shifted to Saturday 5 September 2026, and a day screen is opened at it as of Tuesday 8
  September 2026, at a record place where nothing has been kept
- **THEN** its one row is waiting, says "since Sat 5 Sep" and offers the tick of "Contact lenses" on
  Tuesday 8 September 2026
- **AND** once that row is ticked, and a day screen is opened again at the same places, its one row
  says it is kept and says "from Sat 5 Sep"
- **AND** once moved to each, it holds a row saying "to Tue 8 Sep" and offering nothing on Saturday 5
  September, no row on Saturday 19 September and a row on Tuesday 22 September 2026

#### Scenario: a due day shifted to before days away and kept after them runs its count on from the today, whatever is unticked later

- **WHEN** a roster place holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026 is
  shifted to Tuesday 1 September 2026; days away from Thursday 3 through Monday 7 September 2026 are said
  over it; and a day screen is opened at it as of Monday 14 September 2026, at a record place where
  nothing has been kept, and its one row ticked
- **THEN** the row it then holds says it is kept and says "from Tue 1 Sep"
- **AND** once moved to each, it holds no row on Tuesday 22 September and a row on Monday 28 September
  2026
- **AND** once a day screen as of that 28 September ticks its one row, is moved to Monday 14 September and
  ticks its one row there, which takes that tick back, a day screen opened again at the same places holds
  no row on Tuesday 22 September and says its row on Monday 28 September is kept

#### Scenario: a waiting day kept on its own page ends the wait and leaves the count where it was

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day; it is moved to Tuesday 8 September 2026; and its one row is
  ticked
- **THEN** the row it then holds says it is kept and says "Every 14 days"
- **AND** once moved to each, it holds no row on Thursday 10 September and a row on Tuesday 22
  September 2026

### Requirement: Taking back the last record of a day a keeping moved a due day onto puts the due day back

Where a change takes back the last record a day holds — a tick, a number, a note or a total's last
addition — and a keeping put a due day on that day, a day screen SHALL in the same act take that
shift back at its roster place, whatever its today, so that every date answers as it did before the
keeping. While an addition is left, the shift SHALL stand.

Where something of the commitment that would keep that day from waiting stands after it, the shift
SHALL stay, a shift a person made from then on. A shift a person made SHALL stay when its day's
record is taken back. Where either place cannot take its part, both SHALL be left as they were, and
the change refused to the caller and told on the row naming no cause.

#### Scenario: a kept waiting row unticked waits again, its due day and its count where they were

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day; its one row is ticked; a day screen is opened again at the same
  places as of that day; and its one row is ticked again
- **THEN** the row it then holds says it is not kept, is waiting and says "since Tue 8 Sep"
- **AND** once moved to each, it holds a row saying "Every 14 days" on Tuesday 8 September, a row on
  Tuesday 22 September and no row on Thursday 24 September 2026

#### Scenario: a number, a note and a total's last addition taken back make the day wait again, and an addition left keeps the shift

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of four commitments each on a schedule of every 14 days starting on Tuesday 25 August 2026
  and kept from that day: "Weight" of the number kind from 40 to 150, "Mood" of the number kind from
  1 to 5, "Diary" of the note kind and "Water" of the total kind with a target of 140; "72.5" is
  entered on the first, 3 is chosen on the second, "Fine" is entered on the third, and "37" and then
  "40" are entered on the fourth; and the first is emptied, the second cleared, the third emptied
  and the last addition of the fourth taken back
- **THEN** the first three rows are waiting again and say "since Tue 8 Sep", and the fourth is not
  waiting and says "from Tue 8 Sep"
- **AND** once its last addition is taken back again, the fourth is waiting and says "since Tue 8
  Sep"

#### Scenario: a kept waiting row unticked on a later day puts its due day back

- **WHEN** a day screen is opened as of Tuesday 1 September 2026, at places where nothing has been
  kept, of a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August
  2026, kept from that day; its one row is ticked; it is shown again as of Wednesday 2 September
  2026 and moved to Tuesday 1 September 2026; and its one row is ticked again
- **THEN** its day view holds no row
- **AND** once moved to Wednesday 2 September 2026, it holds one row, waiting, saying "since Sun 30
  Aug"

#### Scenario: a shift a person made to the today stays when its day is ticked and unticked

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day; its one row is shifted to Thursday 10 September 2026; and the row
  it then holds is ticked, and ticked again
- **THEN** the row it then holds says it is not kept, is not waiting and says "from Tue 8 Sep"

#### Scenario: a keeping taken back leaves the shift a person made before it

- **WHEN** a roster place holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026; a day screen is opened at it as of Thursday 3 September 2026, at a record
  place where nothing has been kept; and its one row is ticked, and ticked again
- **THEN** the row it then holds is waiting, and says "since Mon 31 Aug"
- **AND** once moved to each, it holds a row saying "to Mon 31 Aug" on Sunday 30 August, one saying
  "from Sun 30 Aug" on Monday 31 August and a row on Friday 4 September 2026

#### Scenario: a keeping on the day a shift had taken its due day from, taken back, leaves that shift as it was

- **WHEN** a roster place holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026
  is shifted to Saturday 5 September 2026; a day screen is opened at it as of Tuesday 8 September
  2026, at a record place where nothing has been kept; and its one row is ticked
- **THEN** the row it then holds says it is kept
- **AND** once that row is ticked again, the row it then holds is waiting, and says "since Sat 5 Sep"
- **AND** once moved to each, it holds a row saying "from Tue 8 Sep" on Saturday 5 September, a row on
  Saturday 19 September and no row on Tuesday 22 September 2026
- **AND** a roster store opened at that roster place holds one shift of "Contact lenses", from
  Tuesday 8 to Saturday 5 September 2026, a person's

#### Scenario: a keeping on the day a shift had taken its due day from, unticked while a later day is kept, leaves that day due

- **WHEN** a roster place holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026
  is shifted to Saturday 5 September 2026; a day screen is opened at it as of Tuesday 8 September
  2026, at a record place where nothing has been kept; its one row is ticked; it is shown again as
  of Tuesday 22 September 2026; the one row it then holds is ticked; it is moved to Tuesday 8
  September 2026; and its one row is ticked again
- **THEN** the row it then holds says it is not kept, says "from Sat 5 Sep" and offers its tick
- **AND** once moved to each, it holds a row saying "to Tue 8 Sep" and offering nothing on Saturday 5
  September, and one saying it is kept on Tuesday 22 September 2026

#### Scenario: a kept waiting day unticked while a later day is kept keeps its shift, as one a person made

- **WHEN** a day screen is opened as of Tuesday 1 September 2026, at places where nothing has been
  kept, of a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August
  2026, kept from that day; its one row is ticked; it is shown again as of Saturday 5 September
  2026; the one row it then holds is ticked; it is moved to Tuesday 1 September 2026; and its one
  row is ticked again
- **THEN** the row it then holds says it is not kept and says "from Sun 30 Aug", and the row of
  Saturday 5 September 2026, once it is moved there, says it is kept
- **AND** once that row is ticked again, and the row of Tuesday 1 September 2026 is ticked and
  ticked again, that row says "from Sun 30 Aug" still

#### Scenario: a take-back either place cannot take leaves the day kept and its due day moved

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day; its one row is ticked; what is at the roster place is then made
  impossible to write; and the row it then holds is ticked again
- **THEN** the change is refused with an error, and told on that row naming no cause
- **AND** that row still says it is kept and says "from Tue 8 Sep", and a day screen opened at the
  same places says so too
- **AND** the same is so where what is at the record place, and not at the roster place, is made
  impossible to write

### Requirement: A day screen puts back a due day moved by a keeping whose record was never kept

Each time a day screen keeping its record and its roster reads those places — opened, shown again or
returned to — it SHALL take back, before its day view is formed, every shift a keeping made onto a
day holding no record of the commitment, as *Taking back the last record of a day a keeping moved a
due day onto puts the due day back* says of a day whose last record is taken back.

Where its roster place cannot be written, it SHALL draw the day from what that place holds, leave
both places as they are, and take the shift back when it next reads them. A day screen that cannot
read its record SHALL take none back.

#### Scenario: a keeping whose record was never kept is undone when a day screen is opened, shown again or returned to

- **WHEN** a roster place holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026
  a keeping moved to Thursday 10 September 2026; a record place holds nothing; and a day screen is
  opened at them as of Thursday 10 September 2026
- **THEN** its one row is waiting, and says "since Tue 8 Sep"
- **AND** a roster store opened at that roster place holds "Contact lenses" with no shift
- **AND** the same is so of a day screen already open at those places when they come to hold that,
  once it is shown again, and once it is returned to

#### Scenario: a keeping that could not be undone is undone once the roster place can be written

- **WHEN** a roster place holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026
  a keeping moved to Thursday 10 September 2026, and cannot be written; a record place holds
  nothing; and a day screen is opened at them as of Thursday 10 September 2026
- **THEN** its one row says "from Tue 8 Sep" and says it is not kept, and the content at both places
  is what it was
- **AND** once the roster place can be written and the screen is shown again, its one row is waiting
  and says "since Tue 8 Sep"

#### Scenario: a day screen that cannot read its record undoes no keeping

- **WHEN** a roster place holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026
  a keeping moved to Thursday 10 September 2026; a record place holds a run of bytes that is not
  what a record is written as; and a day screen is opened at them as of Thursday 10 September 2026
- **THEN** its one row says "from Tue 8 Sep"
- **AND** the content at the roster place is byte-for-byte what it was

### Requirement: A waiting row's shift days and its decline are those of the day it waits since

Asked which days a waiting row's due day can be shifted to, to shift it, whether it offers a decline
or to decline it, a day screen SHALL answer and act for the day the row waits since, as it does for
that day's own row. A shift so made SHALL be a shift a person made, onto the today included. A
decline SHALL be of the day the row waits since, SHALL move no due day and SHALL leave the today
holding no row of the commitment but, where a shift took its due day from the today, the one saying
where it went. Once that decline is taken back on the day it is of, that day
SHALL wait again.

#### Scenario: a waiting row offers the days its due day's own row offers, the today among them, and shifted past the today it leaves it

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day
- **THEN** it offers its one row 26 days, the first Wednesday 26 August 2026, said "Wed 26 Aug", the
  last Monday 21 September 2026, said "Mon 21 Sep", and Thursday 10 September 2026 among them
- **AND** once moved to Tuesday 8 September 2026, it offers its one row the same 26 days
- **AND** once moved back and that row is shifted to Saturday 12 September 2026, its day view holds
  no row, and the row of that Saturday says "from Tue 8 Sep"

#### Scenario: a waiting row declined leaves the today, and its due day says it is declined, with the reason

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, and its one row is declined with the reason "Ran out"
- **THEN** its day view holds no row
- **AND** once moved to each, it holds a row on Tuesday 8 September 2026 saying it is declined,
  giving back the reason "Ran out" and saying "Every 14 days", and a row on Tuesday 22 September
  2026

#### Scenario: a waiting row's decline taken back on its due day's own page makes it wait again

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day; its one row is declined with no reason; it is moved to Tuesday 8
  September 2026; the decline of its one row is taken back; and it is moved back to the today
- **THEN** its one row is waiting, and says "since Tue 8 Sep"

#### Scenario: a waiting row declined on the day a shift took its due day from leaves that day saying where the due day went

- **WHEN** a roster place holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026
  is shifted to Saturday 5 September 2026; a day screen is opened at it as of Tuesday 8 September
  2026, at a record place where nothing has been kept; and its one row is declined with the reason
  "Ran out"
- **THEN** its day view holds one row, not waiting, saying "to Sat 5 Sep" and offering nothing
- **AND** once moved to Saturday 5 September 2026, it holds one row, saying "from Tue 8 Sep", saying it
  is declined and giving back the reason "Ran out"
- **AND** once that decline is taken back and it is moved back to the today, its one row is waiting,
  and says "since Sat 5 Sep"

#### Scenario: a waiting row declined after days away declines the day its commitment's count was begun again on

- **WHEN** a roster place holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, with days away over it from Tuesday 1 through Saturday
  5 September 2026; a day screen is opened at it as of Monday 7 September 2026, at a record place
  where nothing has been kept; and its one row is declined with no reason
- **THEN** its day view holds no row
- **AND** once moved to Sunday 6 September 2026, its one row says it is declined and says "Every 4
  days"

## MODIFIED Requirements

### Requirement: A day screen takes back the last addition a row offers, and keeps it before the day view says so

A day screen SHALL take back, on one of its rows, the last addition that day holds, and SHALL keep
the change before its day view says so. It SHALL take back exactly one addition each time it is
asked, SHALL leave every earlier addition standing in the order they were made, and SHALL offer no
act that clears a day. It SHALL change nothing — nothing kept, nothing shown, nothing told — on a
row the screen's day view does not hold, on a row that offers no take-back, or on a screen that is
not keeping a record. The day view SHALL then be formed again. A change that could not be kept SHALL
be refused, reported to the caller, told on the row naming no cause, and SHALL leave the day view as
it was. A take-back SHALL reach the record's place and the copy place, and the roster's place only
where it undoes a keeping.

#### Scenario: taking back the last addition on a row leaves the day short by exactly that amount

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "30" and then "90" are committed
  on the row it holds each time; and that row's last addition is then taken back
- **THEN** the entry the row the day screen then holds offers says "30 of 120"
- **AND** the day view says the commitment is not kept on that date

#### Scenario: taking back the last addition twice removes the two most recent

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "30", then "45", then "50" are
  committed on the row it holds each time; and the last addition of the row it then holds is taken
  back twice
- **THEN** the entry the row the day screen then holds offers says "30 of 120"
- **AND** that row still offers taking its day's last addition back
- **AND** taking it back once more leaves the entry saying "0 of 120" and the row offering no
  take-back

#### Scenario: a take-back is held by a day screen opened afterwards at the same place

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "30" and then "90" are committed
  on the row it holds each time; that row's last addition is taken back; and a second day screen of
  the same commitment is then opened at the same place as of the same day
- **THEN** the second day screen's day view says the commitment is not kept on that date
- **AND** the entry its one row offers says "30 of 120"

#### Scenario: a take-back that cannot be kept is refused and leaves the day view as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place that can be read from but
  not written to and that holds a record in which a commitment named "Protein" of the total kind
  with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026, has added 30 and 90 on that date, and that row's last addition is taken back
- **THEN** taking back is refused with an error
- **AND** the entry the row the day screen then holds offers still says "120 of 120"
- **AND** the day screen tells, on that row, that the change could not be kept
- **AND** what it tells names no cause

#### Scenario: taking back on a row that offers no take-back changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" of the tick kind and a commitment named "Protein" of the total
  kind with a target of 120, both on a schedule listing Monday, Wednesday and Saturday and both kept
  from 1 January 2026, and the last addition is taken back on each of its two rows in turn
- **THEN** the day screen's day view says neither commitment is kept on that date
- **AND** the entry the second row offers says "0 of 120"
- **AND** the day screen tells nothing on any row

#### Scenario: taking back on a row for a day that has not arrived changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing all seven weekdays, kept from 1 January 2026; "30" is committed on its one row; the screen
  is moved to the day after; and the last addition is taken back on the row it then holds
- **THEN** a day screen opened afterwards at that place as of Monday 31 August 2026 says "30 of 120"
- **AND** the day screen tells nothing on any row

#### Scenario: taking back on a row the day screen's day view does not hold changes nothing

- **WHEN** two day screens of a commitment named "Protein" of the total kind with a target of 120,
  on a schedule listing all seven weekdays, kept from 1 January 2026, are opened at one place where
  nothing has been kept, the first as of Monday 31 August 2026 and the second as of Tuesday
  1 September 2026; "30" is committed on each screen's own row; and the second screen's row is then
  taken back on the first screen
- **THEN** a day screen opened afterwards at that place as of Tuesday 1 September 2026 says "30 of
  120"

#### Scenario: taking back on a day screen that is not keeping a record changes nothing and keeps nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Protein" of the total kind with a
  target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, and
  the last addition is taken back on its one row
- **THEN** it says it is not keeping a record
- **AND** the day screen tells nothing on any row
- **AND** the content at that place is byte-for-byte what it was before the screen was opened

#### Scenario: taking back writes nothing to the roster's place

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place and a roster place
  where nothing has been kept, of a commitment named "Protein" of the total kind with a target of
  120, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026; "30" is
  committed on its one row; the roster place is read; and that row's last addition is then taken
  back
- **THEN** the content at the roster place is byte-for-byte what it was before the take-back
- **AND** the day screen says it is keeping its roster

### Requirement: A day screen makes every change on the day it is showing and none on a day either side of it

Every change a day screen makes SHALL be made on the day it is showing: a tick made or taken back, a
number or a note entered or taken back, an amount added, a last addition taken back and a due day
shifted are all changes to the day being shown, and none of them SHALL be made on the day before it
or the day after it, but as this requirement says of a waiting row. A shift SHALL reach another day
as well: the day it
puts the due day on and, for a day a shift put a due day on, the day that shift took it from,
wherever in the week either falls. A record kept on a waiting row, and one taken back with the shift
its keeping made, SHALL reach the day the row waited since as well, and a waiting row's decline
SHALL be made on that day. No other change SHALL reach another day. A row that only a day either
side holds SHALL change nothing:
ticking, entering, taking back and shifting with it SHALL each leave the record's place, the roster's
place, the screen's day view and what it says of the days either side exactly as they were — the shipped rule that a row the screen's day view does not hold
changes nothing, read over the rows this capability says. Nothing SHALL be told on such a row, and
what the screen is telling SHALL be left as it was.

#### Scenario: ticking a row a day screen says of the day before changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and the one row of the day view it says of the day before is ticked
- **THEN** the day view it says of the day before still says the commitment is not kept on Sunday
  30 August 2026
- **AND** its day view is the same day view as the one it held when it was opened
- **AND** the content at its record place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: entering a number on a row a day screen says of the day after changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing all seven weekdays, kept from 1 January 2026; and "72" is committed on the one row of the
  day view it says of the day after
- **THEN** the entry that row offers, asked again from the day view the screen then says of the day
  after, says no number
- **AND** its day view is the same day view as the one it held when it was opened
- **AND** the content at its record place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: taking back the last addition on a row a day screen says of the day before changes nothing

- **WHEN** a day screen is opened as of Sunday 30 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing all seven weekdays, kept from 1 January 2026; "30" is committed on the one row it holds;
  it is moved to the day after; and the last addition is then taken back on the one row of the day
  view it says of the day before
- **THEN** the entry that row offers, asked again from the day view the screen then says of the day
  before, says "30 of 120"
- **AND** the content at its record place is byte-for-byte what it was immediately before that
  take-back was asked for

#### Scenario: a day screen tells nothing on a row of a day either side of the one it is showing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Journaling" on a
  schedule listing all seven weekdays, kept from 1 January 2026, and the one row of the day view it
  says of the day before is ticked
- **THEN** it is telling nothing on any row
- **AND** ticking that row is not refused with an error

#### Scenario: every change asked of a row a day screen says of the day before changes nothing and leaves what it is telling

- **WHEN** a record holding, on Sunday 30 August 2026, a tick for a commitment named "Gym" of the
  tick kind, a number of 70.5 for one named "Weight" of the number kind with a range of 40 to 150, a
  note of "Ran 8k." for one named "Journal" of the note kind and an addition of 30 for one named
  "Protein" of the total kind with a target of 120, all four on a schedule listing all seven
  weekdays and kept from 1 January 2026, is kept at a place; a day screen of those four
  commitments, in that order, is opened at that place as of Monday 31 August 2026; "300" is
  committed on its own row named "Weight"; and on the rows of the day view it then says of the day
  before, the row named "Gym" is ticked, nothing at all and then "1.2.3" are committed on the row
  named "Weight", "Rested." and then nothing at all on the row named "Journal", and "30" and then
  "0" on the row named "Protein"
- **THEN** the day view it says of the day before is the same day view as the one it said before
  those changes were asked for
- **AND** its day view is the same day view as the one it held before those changes were asked for
- **AND** the content at its record place is byte-for-byte what it was immediately after the screen
  was opened
- **AND** it still tells, on its own row named "Weight", that the number must be between 40 and 150

### Requirement: A row is its commitment, its date and what that day holds

A row SHALL be its commitment, its day view's date, whether that day is kept, whether it is declined
and with what reason or none, and, for a number, a note or a total, what that day holds, its starting number or none, for a total the usual amounts its
commitment declares, and, only where its commitment is on a weekly quota, its standing on that date
and what its week owes, and, where a shift took its due day from that date or put one on it, the
day that due day went to or came from, and, where it is a waiting row, the day it waits since. Two
rows SHALL be the same row when all of these agree, and SHALL be
different when any one differs.

Two rows of one commitment on one date SHALL be different rows where their days hold different
numbers or notes, or additions summing differently or ending in different amounts, and SHALL be the
same row where their days' additions differ but sum alike and end in the same amount, a total row
holding the day's sum and its day's last addition and never the additions before it. A row SHALL
hold only what its commitment's kind can put there, and every row but a total's SHALL hold a sum of
zero, as a sum rather than nothing at all.

#### Scenario: two rows for the same commitment and date saying the same thing are the same row

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Gym" on
  a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, each from a history
  holding a tick for that commitment on that date
- **THEN** each holds one row saying the commitment is kept
- **AND** the two rows are the same row

#### Scenario: two rows for the same commitment on different dates are different rows

- **WHEN** two day views are formed of a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, each from a history that has taken no tick,
  one on Monday 31 August 2026 and one on Wednesday 2 September 2026
- **THEN** each holds one row named "Gym", saying the commitment is not kept
- **AND** the two rows are different rows

#### Scenario: two rows for the same commitment and date differing in whether it is kept are different rows

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Gym" on
  a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, the first from a
  history that has taken no tick and the second from a history holding a tick for that commitment
  on that date
- **THEN** the two rows are different rows

#### Scenario: two rows for the same number commitment and date holding different numbers are different rows

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Weight"
  of the number kind with a range of 40 to 150, on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, the first from a history holding a number of 70.5 for that
  commitment on that date and the second from a history holding a number of 71 for it on that date
- **THEN** each holds one row saying the commitment is kept
- **AND** the two rows are different rows

#### Scenario: two rows for the same number commitment and date holding the same number are the same row

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Weight"
  of the number kind with a range of 40 to 150, on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, each from a history holding a number of 70.5 for that
  commitment on that date
- **THEN** each holds one row saying the commitment is kept
- **AND** the two rows are the same row

#### Scenario: two rows for the same number commitment and date holding no number but differing in starting number are different rows

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Weight"
  of the number kind with a range of 40 to 150, on a schedule listing all seven weekdays, kept from
  1 January 2026, the first from a history holding a number of 72.4 for that commitment on Sunday
  30 August 2026 and the second from a history holding a number of 71.8 for it on that date
- **THEN** each holds one row saying the commitment is not kept
- **AND** the two rows are different rows
- **AND** a row of a day view formed the same way from a history holding 72.4 on Sunday 30 August
  2026 and 60 on Saturday 29 August 2026 is the same row as the first

#### Scenario: two rows for the same note commitment and date holding different notes are different rows

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Journal"
  of the note kind, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026,
  the first from a history holding a note of "Ran 8k." for that commitment on that date and the
  second from a history holding a note of "Rested." for it on that date
- **THEN** each holds one row saying the commitment is kept
- **AND** the two rows are different rows

#### Scenario: two rows for the same note commitment and date holding the same note are the same row

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Journal"
  of the note kind, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026,
  each from a history holding a note of "Ran 8k." for that commitment on that date
- **THEN** each holds one row saying the commitment is kept
- **AND** the two rows are the same row

#### Scenario: two rows for the same total commitment and date whose days have added different amounts are different rows

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Protein"
  of the total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 January 2026, the first from a history holding an addition of 30 for that commitment on that
  date and the second from a history holding one of 90 for it on that date
- **THEN** each holds one row saying the commitment is not kept
- **AND** the two rows are different rows

#### Scenario: two rows for the same total commitment and date whose days have added the same amount are the same row

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Protein"
  of the total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 January 2026, each from a history holding an addition of 30 for that commitment on that date
- **THEN** each holds one row saying the commitment is not kept
- **AND** the two rows are the same row

#### Scenario: two rows whose days hold different additions summing alike are the same row

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Protein"
  of the total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 January 2026, the first from a history holding additions of 30 and then 30 for that
  commitment on that date and the second from a history holding additions of 10, then 20, then 30
  for it on that date
- **THEN** the two rows are the same row
- **AND** the entry each offers says "60 of 120"
- **AND** each, asked as of that same day, says the take-back words "Take back last (30)"

#### Scenario: two rows whose days hold additions summing alike but ending in different amounts are different rows

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Protein"
  of the total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 January 2026, the first from a history holding additions of 30 and then 30 for that
  commitment on that date and the second from a history holding one addition of 60 for it on that
  date
- **THEN** the two rows are different rows
- **AND** the entry each offers says "60 of 120"
- **AND** the first, asked as of that same day, says the take-back words "Take back last (30)", and
  the second "Take back last (60)"
- **AND** a row formed the same way from a history holding additions of 30 and then 90 is a
  different row from one formed from a history holding 90 and then 30

#### Scenario: two weekly-quota rows alike in commitment, date and day but differing in standing are different rows

- **WHEN** two day views are formed on Wednesday 2 September 2026, each of a commitment named
  "Reading" on a weekly quota of 3 times a week, kept from 1 January 2026, the first from a history
  that has taken no tick and the second from a history holding a tick for that commitment on Monday
  31 August 2026
- **THEN** each holds one row named "Reading", saying the commitment is not kept
- **AND** the first says "0/3x a week" and the second says "1/3x a week"
- **AND** the two rows are different rows

#### Scenario: two weekly-quota rows whose histories differ only outside the row's week through its date are the same row

- **WHEN** two day views are formed on Wednesday 2 September 2026, each of a commitment named
  "Reading" on a weekly quota of 3 times a week, kept from 1 January 2026, each from a history
  holding a tick for that commitment on Monday 31 August 2026, the second history also holding ticks
  for it on Sunday 30 August and Thursday 3 September 2026
- **THEN** both rows say "1/3x a week"
- **AND** the two rows are the same row

#### Scenario: two rows on a schedule that is not a weekly quota whose histories differ on another day of the week are the same row

- **WHEN** two day views are formed on Wednesday 2 September 2026, each of a commitment named "Gym"
  on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, the first from a
  history that has taken no tick and the second from a history holding a tick for that commitment on
  Monday 31 August 2026
- **THEN** both rows say "Mon, Wed, Sat", saying the commitment is not kept
- **AND** the two rows are the same row

#### Scenario: two weekly-quota rows alike but for what their week owes are different rows

- **WHEN** two day views are formed on Wednesday 2 September 2026, each from a history that has
  taken no tick, the first of a commitment named "Reading" on a weekly quota of 3 times a week, kept
  from 1 January 2026, and the second of an era of that same commitment on that same quota, kept
  from Wednesday 2 September 2026
- **THEN** the first row says "0/3x a week" and the second says "0/2x a week"
- **AND** the two rows are different rows

#### Scenario: two total rows alike but for the usual amounts their commitment declares are different rows

- **WHEN** a commitment named "Protein" of the total kind with a target of 120, on a schedule listing
  all seven weekdays, kept from 1 January 2026, declaring a usual amount of 35 named "Müesli", is
  taken on at a roster place; a day screen is opened at that roster place and at a record place where
  nothing has been kept as of Monday 31 August 2026, and its one row is read; a commitments screen
  opened at the same places changes "Protein" to a usual amount typed as "35" named "Shake", on
  everything else it already has; and the day screen is returned to
- **THEN** the row the day screen then holds is a different row from the one read before
- **AND** once "Protein" is changed back to 35 named "Müesli" and the day screen is returned to
  again, the row it then holds is the same row as the one read first

#### Scenario: a row of a day a shift took its due day from is a different row from the one that day held before

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026; the one row of its day view is held; and that row is then shifted to Tuesday
  1 September 2026 through the screen
- **THEN** the row named "Gym" its day view then holds is a different row from the one held
- **AND** once the screen is moved to the day after, that day's "Gym" row is shifted to Monday
  31 August 2026 and the screen is moved back, the row its day view holds is the same row as the one
  held

#### Scenario: two rows alike but for whether their day is declined, or for its reason, are different rows

- **WHEN** three day views are formed on Monday 31 August 2026, each of a commitment named "Gym" on a
  schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, the first from a history
  that has taken no record, the second from a history holding a decline of it on that date with the
  reason "Away", and the third from a history holding one with the reason "Ill"
- **THEN** the three rows are different rows, and none says the commitment is kept
- **AND** a row of a day view formed the same way from a history holding a decline with no reason is
  different from all three
- **AND** a row of a day view formed the same way from a history holding a decline with the reason
  "Away" is the same row as the second

#### Scenario: a waiting row is a different row from the one its due day makes once shifted to the today

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, and its one row is shifted to Thursday 10 September 2026
- **THEN** the row it held before and the row it then holds are different rows, though each is of
  "Contact lenses" on Thursday 10 September 2026 and says it is not kept
- **AND** a day screen opened the same way whose row is ticked, and ticked again, then holds the
  same row it held before

### Requirement: A row gives back what a screen draws and what a tap makes

A row SHALL be reachable only through the day view holding it, and SHALL give back seven things: its
commitment's name, its rhythm in words, whether it is kept, whether it is waiting, whether it is
declined, the reason it is
declined with, whole, or none, and what it offers — a tick or the entry
its commitment's kind takes. It MUST NOT give back the commitment, its schedule, the day it is kept
from, the date or its standing, and SHALL give out the number, the note and the sum only inside the
entry it offers.

The words SHALL be `schedule`'s for the commitment's schedule, said given the row's standing and
what its week owes on a weekly quota and plainly otherwise, and composed by no other capability.
Both SHALL be counted as `look-back` counts a week, the standing through the row's date, whatever the
kind and whether or not it has arrived. A row of a day a shift put its due day on SHALL say instead
"from" and the day that due day came from, named as a day screen offers a day, as "from Mon
31 Aug", and a row of a day a shift took its due day from SHALL say "to" and the day it went to, as
"to Tue 1 Sep", each in place of its rhythm, in this package's own English and whatever rhythm its
commitment runs on. A row of a day one shift put a due day on and another took it from SHALL say
where it went, and one of a day its due day came back to where it came back from. A waiting row SHALL
say "since" and the day it waits since, named alike, as "since Tue 8 Sep", in place of its rhythm.
Every other row SHALL say its rhythm,
kept or not and whatever it offers. A row's words SHALL NOT depend on a rhythm switch; a day
screen SHALL answer which of them it says.

#### Scenario: a row says the rhythm its commitment runs on in words

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick,
  of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, one named
  "Finances" on a schedule on the 31st of the month, one named "Contact lenses" on a schedule of
  every 14 days starting on 31 August 2026, and one named "Reading" on a schedule of 3 times a
  week, all kept from 1 January 2026
- **THEN** the day view holds four rows, saying "Mon, Wed, Sat", "The 31st", "Every 14 days" and
  "0/3x a week" in that order

#### Scenario: a row says its rhythm whether or not its commitment is kept

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Gym" on
  a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, the first from a
  history that has taken no tick and the second from a history holding a tick for that commitment
  on that date
- **THEN** the first day view's row says it is not kept and says "Mon, Wed, Sat"
- **AND** the second day view's row says it is kept and says "Mon, Wed, Sat"

#### Scenario: a row for a day that has not arrived says its rhythm

- **WHEN** a day view is formed on Friday 4 September 2026, from a history that has taken no tick,
  of a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026,
  and its row is asked for the tick it offers as of Thursday 3 September 2026
- **THEN** the row offers no tick
- **AND** the row says "Every day"

#### Scenario: two rows for commitments alike in name and not in rhythm say different rhythms

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick,
  of a commitment named "Vitamins" on a schedule listing Monday and Wednesday and a commitment
  named "Vitamins" on a schedule listing all seven weekdays, both kept from 1 January 2026
- **THEN** the day view holds two rows, both named "Vitamins"
- **AND** the first says "Mon, Wed" and the second says "Every day"

#### Scenario: a weekly-quota row says its standing counted through its own date and from its own week's Monday

- **WHEN** day views are formed of a commitment named "Reading" on a weekly quota of 3 times a week,
  kept from 1 January 2026, from a history holding ticks for that commitment on Sunday 30 August,
  Monday 31 August, Wednesday 2 September and Friday 4 September 2026
- **THEN** the row on Sunday 30 August 2026 says "1/3x a week"
- **AND** the rows on Monday 31 August and Tuesday 1 September 2026 say "1/3x a week"
- **AND** the row on Wednesday 2 September 2026 says "2/3x a week" and the row on Sunday 6 September
  2026 says "3/3x a week"

#### Scenario: a weekly-quota row past its quota says the true count and still offers a tick

- **WHEN** day views are formed of a commitment named "Reading" on a weekly quota of 3 times a week,
  kept from 1 January 2026, from a history holding ticks for that commitment on each day from Monday
  31 August through Thursday 3 September 2026, and each row is asked as of Saturday 5 September 2026
- **THEN** the row on Thursday 3 September 2026 says "4/3x a week", says it is kept and offers a
  tick
- **AND** the row on Saturday 5 September 2026 says "4/3x a week", says it is not kept and offers a
  tick

#### Scenario: a weekly-quota row for a day that has not arrived says its standing through its own date

- **WHEN** a day view is formed on Friday 4 September 2026 of a commitment named "Reading" on a
  weekly quota of 3 times a week, kept from 1 January 2026, from a history holding ticks for that
  commitment on Monday 31 August and Thursday 3 September 2026, and its row is asked as of Wednesday
  2 September 2026
- **THEN** the row offers no tick
- **AND** the row says "2/3x a week"

#### Scenario: a weekly-quota row whose commitment is not a tick says its standing by the days kept

- **WHEN** day views are formed on Wednesday 2 September 2026, each on a weekly quota of 3 times a
  week and kept from 1 January 2026, of a commitment named "Weight" of the number kind from a
  history holding a number of 70.5 for it on Monday 31 August 2026, one named "Journal" of the note
  kind from a history holding a note of "Ran 8k." for it on that Monday, and one named "Protein" of
  the total kind with a target of 120 from a history holding an addition of 120 for it on that
  Monday and one of 30 on Tuesday 1 September 2026
- **THEN** each of the three rows says "1/3x a week"

#### Scenario: a row on a schedule that is not a weekly quota says its plain words whatever its week holds

- **WHEN** a day view is formed on Wednesday 2 September 2026 of a commitment named "Gym" on a
  schedule listing Monday, Wednesday and Saturday and one named "Vitamins" on a schedule listing all
  seven weekdays, both kept from 1 January 2026, from a history holding ticks for both on Monday
  31 August and Wednesday 2 September 2026
- **THEN** the first row says "Mon, Wed, Sat" and the second says "Every day"

#### Scenario: a weekly-quota row in a part week says what its week owes

- **WHEN** a day view is formed on Wednesday 2 September 2026 of a commitment named "Reading" on a
  weekly quota of 3 times a week, kept from that day, and one on Saturday 5 September 2026 of a
  commitment named "Stretch" on a weekly quota of 1 time a week, kept from that day, each from a
  history that has taken no tick
- **THEN** the row of "Reading" says "0/2x a week"
- **AND** the row of "Stretch" says "0/0x a week"

#### Scenario: a weekly-quota row counts a day kept before a stop in the week it was taken up again

- **WHEN** a commitment named "Reading" on a weekly quota of 3 times a week, kept from 1 January
  2026, is taken on at a roster place; a tick for it on Monday 31 August 2026 is kept at a record
  place; "Reading" is stopped at that roster place as of Monday 31 August 2026 and taken up again
  there from Thursday 3 September 2026; and a day screen of no commitments at all is opened at those
  places as of Thursday 3 September 2026
- **THEN** its day view holds one row, named "Reading", saying "1/2x a week"

#### Scenario: a row says where a shifted due day came from, and the row of the day it left says where it went

- **WHEN** a roster place holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Monday 31 August 2026 is shifted to Tuesday
  1 September 2026, and a day screen is opened at it as of Tuesday 1 September 2026, at a record
  place where nothing has been kept
- **THEN** its one row says "from Mon 31 Aug"
- **AND** the row of the day view it says of the day before says "to Tue 1 Sep", and the row of
  Wednesday 2 September 2026, once the screen is moved there, says "Mon, Wed, Sat"
- **AND** a commitment named "Finances" on a schedule on the 1st of the month, kept from 1 January
  2026, whose due day on Tuesday 1 September 2026 is shifted to Monday 31 August 2026, has a row
  saying "from Tue 1 Sep" on Monday 31 August 2026 and one saying "to Mon 31 Aug" on Tuesday
  1 September 2026
- **AND** a commitment named "Pool" on a schedule listing Friday, kept from 1 January 2026, whose
  due day on Friday 4 September 2026 is shifted to Monday 7 September 2026, has a row saying "from
  Fri 4 Sep" on Monday 7 September 2026 and one saying "to Mon 7 Sep" on Friday 4 September 2026

#### Scenario: an every-N-days row says where its shifted due day came from, and the row of the day it left where it went, each by weekday and date

- **WHEN** a roster place holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026, and a day screen is opened at it as of Monday 31 August 2026, at a record
  place where nothing has been kept
- **THEN** its one row says "from Sun 30 Aug"
- **AND** the row of the day view it says of the day before says "to Mon 31 Aug"

#### Scenario: a declined row gives back that it is declined and its whole reason, and says its rhythm

- **WHEN** a day view is formed on Monday 31 August 2026 of a commitment named "Run" on a schedule
  listing Monday, Wednesday and Saturday, one named "Magnesium" on a schedule listing all seven
  weekdays and one named "Gym" on a schedule listing Monday, Wednesday and Saturday, all three kept
  from 1 January 2026, from a history holding a decline of "Run" on that date with the reason "Knee
  still sore after Tuesday's run, resting it until the weekend." and one of "Magnesium" with no
  reason
- **THEN** the row of "Run" says it is declined, gives back that reason whole, says "Mon, Wed, Sat"
  and says its commitment is not kept
- **AND** the row of "Magnesium" says it is declined, gives back no reason and says "Every day"
- **AND** the row of "Gym" says it is not declined and gives back no reason

#### Scenario: a row of a day one shift put a due day on and another took it from says where the due day went

- **WHEN** a roster place holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026 and moved from there to Thursday 3 September 2026 by a keeping; a record
  place holds a tick for "Nails" on that Thursday; and a day screen is opened at them as of that
  Thursday and moved to Monday 31 August 2026
- **THEN** its one row says "to Thu 3 Sep" and offers nothing
- **AND** the row of the day view it says of the day before says "to Mon 31 Aug"

#### Scenario: a waiting row says the day it waits since in place of its rhythm, by weekday and date

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day
- **THEN** its one row says it is waiting and says "since Tue 8 Sep"
- **AND** the row of Tuesday 8 September 2026, once it is moved there, says it is not waiting and
  says "Every 14 days"

### Requirement: A day screen says the day view of the day either side of the one it is showing, formed as a move there would form it

A day screen SHALL say two further day views beside the one it is showing: the day view of the
calendar date one day earlier than the day being shown, and that of the date one day later. They
SHALL be two answers rather than one, and the day view of the day being shown SHALL go on being said
exactly as it is, unchanged in name, in shape and in every answer. Each SHALL be the day view this
screen would hold had it been moved onto that day, formed from the commitments its roster had not
stopped keeping there and from the record it holds, so a change on the day shown SHALL alter either
only where it reaches it. This capability MUST NOT form either from the commitments answered for the
day being shown. Exactly one day either side SHALL be said, never a run of them.

#### Scenario: a day screen says the day view of the day before the one it is showing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Journaling" on a schedule listing all seven weekdays, in that order and both kept
  from 1 January 2026
- **THEN** the day view it says of the day before is the same day view as one formed directly of
  those two commitments, in that order and of one-offs holding nothing, on Sunday 30 August 2026 as
  of that same day, from a history that has taken no tick
- **AND** that day view holds one row, named "Journaling"

#### Scenario: a day screen says the day view of the day after the one it is showing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Journaling" on a schedule listing all seven weekdays, in that order and both kept
  from 1 January 2026
- **THEN** the day view it says of the day after is the same day view as one formed directly of
  those two commitments, in that order and of one-offs holding nothing, on Tuesday 1 September 2026
  as of that same day, from a history that has taken no tick
- **AND** that day view holds one row, named "Journaling"

#### Scenario: a day screen says the day one calendar day either side and no day further

- **WHEN** a day screen is opened as of Sunday 1 March 2026, at a place where nothing has been kept,
  of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1 January
  2026
- **THEN** the day view it says of the day before is the same day view as one formed directly of
  that commitment and of one-offs holding nothing, on Saturday 28 February 2026 as of that same day,
  from a history that has taken no tick, which is one calendar day earlier and not two
- **AND** the day view it says of the day after is the same day view as one formed directly of that
  commitment and of one-offs holding nothing, on Monday 2 March 2026 as of that same day, from that
  same history

#### Scenario: a day screen says a day either side drawn from the commitments its roster had not stopped keeping on that day

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place and stopped as of Sunday 30 August 2026; and a day
  screen of no commitments at all is opened at that roster place as of Monday 31 August 2026, at a
  record place where nothing has been kept
- **THEN** its day view holds no rows, Monday 31 August 2026 being after the day the commitment was
  kept until
- **AND** the day view it says of the day before holds one row, named "Journaling"
- **AND** the day view it says of the day after holds no rows

#### Scenario: a day screen says a day either side drawn from the record it already holds

- **WHEN** a tick for a commitment named "Journaling" on a schedule listing all seven weekdays, kept
  from 1 January 2026, on Tuesday 1 September 2026 is kept at a place; and a day screen of that
  commitment is then opened at that place as of Monday 31 August 2026
- **THEN** the day view it says of the day after holds one row, saying the commitment is kept
- **AND** the day view it says of the day before holds one row, saying the commitment is not kept
- **AND** its own day view holds one row, saying the commitment is not kept

#### Scenario: a tick made on the day a day screen is showing leaves the day either side of it as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; the day views it says of the day before and of the day after are read; and its one
  row is then ticked
- **THEN** its day view says the commitment is kept on Monday 31 August 2026
- **AND** the day view it says of the day before is the same day view as the one it said before the
  tick, saying the commitment is not kept on Sunday 30 August 2026
- **AND** the day view it says of the day after is the same day view as the one it said before the
  tick, saying the commitment is not kept on Tuesday 1 September 2026

### Requirement: A row offers the tick that keeps its commitment, and offers none for a day that has not arrived

A row SHALL offer, asked as of a calendar date, exactly one tick or nothing at all: the tick of its
commitment on its day view's date. A row asked as of its own date SHALL offer that tick, and so
SHALL a row whose date is earlier, however much earlier. A row SHALL offer nothing where its date is
later than the day it is asked as of, nothing where its commitment's kind is not a tick, whatever
day it is asked as of, and nothing where a shift took its due day from its date, as
*A day view holds a row for a day a shift took a due day from, and that row offers nothing* says;
such a row SHALL stay in the day view unchanged. A row SHALL refuse for those three reasons and no
other, and SHALL offer the same tick whether or not it says the commitment is kept.

The day a row is asked as of SHALL be given to it, never read from a clock or a locale and never
kept, so a row asked as of two different days SHALL answer each on its own. Adding the tick a row
offers to the history SHALL make a day view formed again from it say the row is kept, a waiting
row's due day moved with it, and taking it
back SHALL make one say it is not; the row SHALL neither add nor take back anything itself, and MUST
NOT hold, copy or alter a history.

#### Scenario: adding the tick a row offers makes a day view formed again say the commitment is kept

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026; its one row is asked as of that same day; and the tick it offers is added to that history
- **THEN** a day view formed again on Monday 31 August 2026, of the same commitment and from the
  history as it now stands, holds one row named "Gym" saying the commitment is kept

#### Scenario: taking back the tick a row offers makes a day view formed again say the commitment is not kept

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, from a history holding a tick
  for that commitment on that date; its one row is asked as of that same day; and the tick it offers
  is taken back from that history
- **THEN** that row says the commitment is kept
- **AND** a day view formed again on Monday 31 August 2026, of the same commitment and from the
  history as it now stands, holds one row named "Gym" saying the commitment is not kept

#### Scenario: a row already saying the commitment is kept offers the same tick

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Gym" on a
  schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, the first from a
  history that has taken no tick and the second from a history holding a tick for that commitment on
  that date, and each one's row is asked as of that same day
- **THEN** the first row says the commitment is not kept and the second says it is
- **AND** both offer the same tick

#### Scenario: a row for a date later than the day it is asked as of offers no tick

- **WHEN** a day view is formed on Wednesday 2 September 2026, from a history that has taken no
  tick, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and its one row is asked as of Monday 31 August 2026
- **THEN** the day view holds one row named "Gym"
- **AND** that row offers no tick

#### Scenario: a row for a date earlier than the day it is asked as of offers the tick

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026, and its one row is asked as of Saturday 5 September 2026
- **THEN** the row offers a tick
- **AND** that tick is the same tick as one formed directly for that commitment on Monday 31 August
  2026

#### Scenario: a row for a date later than the day it is asked as of offers no tick even where it says the commitment is kept

- **WHEN** a day view is formed on Saturday 5 September 2026, of a commitment named "Gym" on a
  schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, from a history holding
  a tick for that commitment on that date, and its one row is asked as of Monday 31 August 2026
- **THEN** that row says the commitment is kept
- **AND** it offers no tick

#### Scenario: a row's answer follows the day it is asked as of rather than the day the day view was formed

- **WHEN** a day view is formed on Wednesday 2 September 2026, from a history that has taken no
  tick, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and its one row is asked twice — once as of Tuesday 1 September 2026 and once as
  of Wednesday 2 September 2026
- **THEN** the first asking offers no tick
- **AND** the second offers the tick for that commitment on Wednesday 2 September 2026

#### Scenario: a row offers the tick in the first supported year and in the last

- **WHEN** a day view is formed on Monday 3 January 1583, from a history that has taken no tick, of
  a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  1583, and its one row is asked as of Monday 3 January 1583
- **THEN** the row offers a tick
- **AND** the row of a day view of the same commitment and history on Monday 27 December 9999, asked
  as of Monday 27 December 9999, offers a tick
- **AND** that same row, asked as of Monday 3 January 1583, offers none

#### Scenario: every row of a day view whose date has not arrived offers no tick

- **WHEN** a day view is formed on Wednesday 2 September 2026, from a history that has taken no
  tick, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, then one
  named "Vitamins" on a schedule listing all seven weekdays, then one named "Reading" on a weekly
  quota of 3 times a week, all three kept from 1 January 2026, and every one of its rows is asked as
  of Monday 31 August 2026
- **THEN** the day view holds three rows, named "Gym", "Vitamins" and "Reading"
- **AND** none of them offers a tick

#### Scenario: a row for a commitment on a weekly quota offers a tick even where its quota is already met

- **WHEN** a day view is formed on Sunday 6 September 2026, of a commitment named "Reading" on a
  weekly quota of 3 times a week, kept from 1 January 2026, from a history holding ticks for that
  commitment on Monday 31 August, Wednesday 2 September and Saturday 5 September 2026, and its one
  row is asked as of Sunday 6 September 2026
- **THEN** the day view holds one row named "Reading", saying the commitment is not kept
- **AND** that row offers a tick

#### Scenario: a row for a commitment whose kind is not a tick offers nothing

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is asked as of Monday
  31 August 2026
- **THEN** the day view holds one row named "Weight", saying the commitment is not kept
- **AND** that row offers no tick
- **AND** the same row asked as of Sunday 6 September 2026, a day later than its own, offers no tick
  either
- **AND** a row for a commitment alike in every way but of the tick kind, asked as of Monday
  31 August 2026, offers a tick

### Requirement: A day view is a value and nothing else

A day view SHALL be the groups it holds, its One-offs group where it holds one, its Birthdays group
where it holds one, and the calendar date it was formed on, and nothing else. Two day views SHALL be
the same day view when they are of the same date and hold the same groups in the same order, each
group holding the same rows in the same order, the same One-offs group or none, and the same
Birthdays group or none, and SHALL be different when any of that differs;
two day views holding the same rows in the same order under different groupings SHALL therefore be
two day views.

A difference in what a day view was handed that does not reach a row SHALL make no difference to the
day view: a commitment not due, with no day waiting there, and no shift of which took a due day from
that date, produces no row,
a group holding no row produces no group, and a tick for a commitment the day view was not handed is never looked up, and a one-off
standing on another day produces no one-off row, so a day view handed any of the four SHALL be the
same day view as one that was not handed it. A day view handed no one-offs at all SHALL NOT be the
same day view as one handed one-offs holding none. A day view SHALL be an answer given from a
history as it stood rather than a window onto one, and ticking that history afterwards MUST NOT
change the day view.

#### Scenario: two day views of the same commitments and history on different dates are different day views

- **WHEN** two day views are formed of a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, each from a history that has taken no tick, one
  on Monday 31 August 2026 and one on Wednesday 2 September 2026
- **THEN** each holds one row named "Gym", saying the commitment is not kept
- **AND** the two are different day views

#### Scenario: two day views differing only in a commitment that is not due are the same day view

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026, and a second day view is formed on that same date and from that same history, of that same
  commitment followed by one named "Finances" on a schedule on the 25th of the month, also kept from
  1 January 2026
- **THEN** each holds one row named "Gym", saying the commitment is not kept
- **AND** the two are the same day view

#### Scenario: two day views differing only in a tick for a commitment neither was handed are the same day view

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Gym" on a
  schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, the first from a history
  that has taken no tick and the second from a history holding a tick on that date for a commitment
  named "Run" on a schedule listing Monday and Thursday, kept from 1 January 2026
- **THEN** each holds one row named "Gym", saying the commitment is not kept
- **AND** the two are the same day view

#### Scenario: a day view does not change when the history it was built from is ticked afterwards

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, from a history that has taken no
  tick, and a tick for that commitment on that date is then added to the history
- **THEN** that day view still holds one row saying the commitment is not kept
- **AND** a day view formed again from the history as it now stands holds one row saying it is kept
- **AND** the two are different day views

#### Scenario: two day views differing only in how their commitments were grouped are different day views

- **WHEN** two day views are formed on Monday 31 August 2026, from a history that has taken no tick,
  each of a commitment named "Creatine" and one named "Magnesium", both on a schedule listing all
  seven weekdays and both kept from 1 January 2026 and handed over in that order — the first with
  both under no category, the second with both in a group under "Supplements"
- **THEN** each holds two rows, named "Creatine" and then "Magnesium"
- **AND** the two are different day views

#### Scenario: two day views differing only in a group none of whose commitments is due are the same day view

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, under no category, and a second day view is formed on that same date and from that
  same history of that same commitment together with a group under "Money" holding one commitment
  named "Finances" on a schedule on the 25th of the month, also kept from 1 January 2026
- **THEN** each holds one group, with no category, holding one row named "Gym"
- **AND** the two are the same day view

#### Scenario: two day views differing only in a one-off standing on another day are the same day view

- **WHEN** a day view is formed on Monday 28 September 2026 as of that same day, from a history that
  has taken no tick, of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, and of one-offs holding nothing; and a second is formed the same way of
  one-offs holding "Send form" on 30 September 2026, not done
- **THEN** the two are the same day view
- **AND** a third formed the same way of one-offs holding "Call mum" on 25 September 2026, not done,
  is a different day view from both
- **AND** a fourth formed the same way and handed no one-offs at all is a different day view from the
  first

### Requirement: A day screen makes and takes back the tick a row offers, and keeps the change before the day view says so

A day screen SHALL make the tick one of its rows offers and SHALL take that same tick back where the
row says its commitment is kept; which of the two a tap means SHALL be read off the row and MUST NOT
be given to the screen. The tick SHALL be the one the row offers asked as of the today the screen
was handed, never as of the day it is showing, so moving a screen forward MUST NOT make a tick
formable that was not formable before. A row the screen's day view does not hold SHALL change
nothing at all.

The change SHALL be kept at the screen's record place before its day view says so, the day view then
being formed again, on the day the screen is showing, from the record as it stands and the
commitments its roster answers with on that day. A change that could not be kept SHALL be refused,
SHALL be reported to the caller rather than passed over, and SHALL leave the day view exactly as it
was. Making a tick or taking one back MUST NOT write to the roster's place but where it keeps a
waiting row or undoes a keeping, and MUST NOT change what
the screen says about its roster.

#### Scenario: ticking a row that says its commitment is kept takes the tick back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026; its one row is ticked; and the row the day screen then holds is ticked again
- **THEN** the day screen's day view says the commitment is not kept on that date
- **AND** its day view is the same day view as the one the screen held when it was opened

#### Scenario: a tick taken back on a day screen is not held by a day screen opened afterwards at the same place

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026; its one row is ticked and the resulting row ticked again; and a second day screen
  of the same commitment is then opened at the same place as of the same day
- **THEN** the second day screen's day view says the commitment is not kept on that date

#### Scenario: ticking one row leaves the other rows of the day as they were

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, a
  commitment named "Journaling" on a schedule listing all seven weekdays and a commitment named
  "Supplements and habits" on that same schedule, in that order and all kept from 1 January 2026,
  and the second of its three rows is ticked
- **THEN** the day screen's day view holds three rows in that same order
- **AND** only the second says its commitment is kept

#### Scenario: a change that cannot be kept is refused and leaves the day view as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is ticked
- **THEN** ticking is refused with an error
- **AND** the day screen's day view still says the commitment is not kept on that date
- **AND** a day screen opened afterwards at the same place says the same

#### Scenario: a row the day screen's day view does not hold changes nothing

- **WHEN** two day screens of a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, are opened at one place where nothing has been kept, the first
  as of Monday 31 August 2026 and the second as of Wednesday 2 September 2026, and the second
  screen's row is ticked on the first screen
- **THEN** the first day screen's day view still says the commitment is not kept on Monday 31 August
  2026
- **AND** a day screen opened afterwards at that place as of Wednesday 2 September 2026 says the
  commitment is not kept on that date either

#### Scenario: ticking a row on a day a day screen has moved back to keeps the tick on that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day before; and its one row is ticked
- **THEN** its day view says the commitment is kept on Sunday 30 August 2026
- **AND** a day screen opened afterwards at that place as of Sunday 30 August 2026 says the
  commitment is kept on that date
- **AND** a day screen opened afterwards at that place as of Monday 31 August 2026 says the
  commitment is not kept on that date

#### Scenario: ticking a row on a day a day screen has moved onto that has not arrived keeps nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day after; and its one row is ticked
- **THEN** its day view still says the commitment is not kept on Tuesday 1 September 2026
- **AND** a day screen opened afterwards at that place as of Tuesday 1 September 2026 says the
  commitment is not kept on that date

#### Scenario: a tick made on a day screen does not change what it says about its roster

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place and a record place
  where nothing has been kept, of a commitment named "Journaling" on a schedule listing all seven
  weekdays, kept from 1 January 2026; its roster place is then made to hold a run of bytes that is
  not what a roster is written as; and its one row is ticked
- **THEN** it says it is keeping a roster, exactly as it did before the tick
- **AND** its day view holds one row, named "Journaling", saying the commitment is kept on that date

### Requirement: A day screen enters the number a row's entry takes, and keeps the change before the day view says so

A day screen SHALL enter, on one of its rows, the number a person commits in that row's number
entry, and SHALL take that day's number back where what is committed is empty; which of the two a
commit means SHALL be read off what was committed and MUST NOT be given to the screen. The entry
SHALL be the one the row itself offers, asked as of the today the screen was handed and never the
day it is showing.

A commit SHALL change nothing at all — nothing kept, nothing shown, nothing told — on a row the
screen's day view does not hold, on a row that offers no number entry, and on a screen that is not
keeping a record. A number the commitment refuses SHALL keep nothing and SHALL leave the day exactly
as it was. The change SHALL be kept at the screen's record place before its day view says so, and
the day view SHALL then be formed again from the record as it stands rather than altered; a change
that could not be kept SHALL be refused, reported to the caller, and SHALL leave the day view
exactly as it was. A number entered on a day that already holds one SHALL replace it. Taking one
back SHALL reach the place only where the day holds a number, and SHALL be refused only by the
place.
Entering a number or taking one back MUST NOT write to the roster's place, but where it keeps a
waiting row or undoes a keeping, or change what the screen
says about its roster.

#### Scenario: a number entered on a day that already holds one replaces it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "70.5" is committed on its one
  row; and "71.2" is then committed on the row it then holds
- **THEN** the entry the row the day screen then holds offers says the number 71.2
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: committing an empty entry takes the number back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "70.5" is committed on its one
  row; and nothing at all is then committed on the row it then holds
- **THEN** the day screen's day view says the commitment is not kept on that date
- **AND** the entry its row offers says no number
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: committing an empty entry on a day that holds no number leaves the day as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and nothing at all is
  committed on its one row
- **THEN** the day screen's day view says the commitment is not kept on that date
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: a number the commitment refuses keeps nothing and leaves the day as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "70.5" is committed on its one
  row; and "300" is then committed on the row it then holds
- **THEN** the entry the row the day screen then holds offers says the number 70.5
- **AND** the day view says the commitment is kept on that date
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: a number that cannot be kept is refused and leaves the day view as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Weight" of the
  number kind with a range of 40 to 150, on a schedule listing Monday, Wednesday and Saturday,
  kept from 1 January 2026, and "70.5" is committed on its one row
- **THEN** committing is refused with an error
- **AND** the day screen's day view still says the commitment is not kept on that date
- **AND** a day screen opened afterwards at the same place says the same

#### Scenario: entering a number on a row the day screen's day view does not hold changes nothing

- **WHEN** two day screens of a commitment named "Weight" of the number kind with a range of 40 to
  150, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, are opened
  at one place where nothing has been kept, the first as of Monday 31 August 2026 and the second
  as of Wednesday 2 September 2026, and "70.5" is committed on the first screen in the second
  screen's row's number entry
- **THEN** the first day screen's day view still says the commitment is not kept on Monday 31
  August 2026
- **AND** a day screen opened afterwards at that place as of Wednesday 2 September 2026 says the
  commitment is not kept on that date either

#### Scenario: committing on a row that offers no number entry changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" of the tick kind and a commitment named "Weight" of the number
  kind with a range of 40 to 150, both on a schedule listing all seven weekdays and both kept from
  1 January 2026; "70.5" is committed on the row named "Gym"; the screen is then moved to the day
  after; and "70.5" is committed on the row it then holds named "Weight"
- **THEN** the day screen's day view says neither commitment is kept on Tuesday 1 September 2026
- **AND** a day screen opened afterwards at that place as of Monday 31 August 2026 says neither is
  kept on that date

#### Scenario: entering a number on a day screen that is not keeping a record changes nothing and keeps nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Weight" of the number kind with
  a range of 40 to 150, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026, and "70.5" is committed on its one row
- **THEN** its day view still says the commitment is not kept on that date
- **AND** it still says it is not keeping a record
- **AND** the content at that place is byte-for-byte what it was before the screen was opened

#### Scenario: entering a number on one row leaves the other rows of the day as they were

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" of the tick kind, a commitment named "Weight" of the number
  kind with a range of 40 to 150 and a commitment named "Mood" of the number kind with a range of
  1 to 10, in that order, all three on a schedule listing all seven weekdays and all kept from 1
  January 2026, and "70.5" is committed on the second row
- **THEN** the day screen's day view holds three rows in that same order
- **AND** only the second says its commitment is kept

#### Scenario: entering a number on a day a day screen has moved back to keeps it on that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing all seven weekdays, kept from 1 January 2026; it is moved to the day before; and "70.5"
  is committed on its one row
- **THEN** its day view says the commitment is kept on Sunday 30 August 2026
- **AND** a day screen opened afterwards at that place as of Sunday 30 August 2026 says the
  commitment is kept on that date
- **AND** a day screen opened afterwards at that place as of Monday 31 August 2026 says the
  commitment is not kept on that date

#### Scenario: entering a number writes nothing to the roster's place

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place and a roster
  place where nothing has been kept, of a commitment named "Weight" of the number kind with a
  range of 40 to 150, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026; the roster place is read once the screen has been opened; and "70.5" is then committed on
  its one row, and nothing at all committed on the row it then holds
- **THEN** the content at the roster place is byte-for-byte what it was after the screen was
  opened
- **AND** the day screen says it is keeping its roster

#### Scenario: committing an empty entry at a place that cannot be written is refused only on a row whose day holds a number

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place that can be read from but
  not written to and that holds a record in which a commitment named "Weight" of the number kind
  with a range of 40 to 150 holds the number 70.5 on that date, of that commitment and a commitment
  named "Sleep" of the number kind with a range of 0 to 24, in that order, both on a schedule listing
  Monday, Wednesday and Saturday and both kept from 1 January 2026; nothing at all is committed on
  the row named "Sleep"; and nothing at all is then committed on the row named "Weight"
- **THEN** committing on the row named "Sleep" is not refused and the day screen tells nothing
- **AND** committing on the row named "Weight" is refused with an error
- **AND** the day screen then tells, on the row named "Weight", that the change could not be kept
- **AND** its day view still says "Weight" holds the number 70.5 on that date

### Requirement: A day screen keeps the value chosen in a row's entry, and takes the day's number back through its clear

A day screen SHALL keep the value chosen in a row's chosen entry, replacing any number the day
holds, one not among the values included, and SHALL take the day's number back where the entry's
clear is chosen instead. Choosing the value the day holds, or the clear on a day holding no number,
SHALL write nothing and SHALL NOT be refused.

A choice SHALL change nothing on a row the day view does not hold, on a row offering no chosen entry
as of the screen's today, on a screen keeping no record, and for a value not among the entry's
values. A change SHALL be kept at the record place before the day view says so; one that cannot be
kept SHALL be refused and told on its row naming no cause, leaving the day view as it was. A choice
SHALL write where entering a number does.

#### Scenario: a value chosen in a chosen entry is kept, and the entry then says it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place and a roster place
  where nothing has been kept, of a commitment named "Mood" of the number kind with a range of 1 to
  10, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026; the roster
  place is read once the screen has been opened; and 7 is chosen in its one row's entry
- **THEN** the day screen's day view says the commitment is kept on that date
- **AND** the entry the row it then holds offers says the number 7
- **AND** a day screen opened afterwards at the same places as of the same day says the same
- **AND** the content at the roster place is byte-for-byte what it was after the screen was opened

#### Scenario: a value chosen on a day holding another number replaces it, one not among the values included

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a record in which a
  commitment named "Mood" of the number kind with a range of 1 to 10 holds the number 5.5 on that
  date, of that commitment on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026, and 7 is chosen in its one row's entry
- **THEN** the entry the row the day screen then holds offers says the number 7
- **AND** choosing 3 in the entry of the row it then holds leaves it saying the number 3
- **AND** a day screen opened afterwards at the same place as of the same day says the number 3

#### Scenario: choosing the value the day already holds writes nothing and is not refused

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place that can be read from but
  not written to and that holds a record in which a commitment named "Mood" of the number kind with
  a range of 1 to 10 holds the number 7 on that date, of a commitment named "Weight" of the number
  kind with a range of 40 to 150 and that commitment, in that order, both on a schedule listing
  Monday, Wednesday and Saturday and both kept from 1 January 2026; "300" is committed on the row
  named "Weight"; and 7 is then chosen in the entry of the row named "Mood"
- **THEN** choosing is not refused
- **AND** the entry the row named "Mood" then offers says the number 7
- **AND** the day screen still tells, on the row named "Weight", that the number must be between 40
  and 150, and tells nothing on the row named "Mood"

#### Scenario: the clear takes the day's number back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Mood" of the number kind with a range of 1 to 10, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; 7 is chosen in its one row's
  entry; and the clear is then chosen in the entry of the row it then holds
- **THEN** the day screen's day view says the commitment is not kept on that date
- **AND** the entry its row offers says no number
- **AND** a day screen opened afterwards at the same place as of the same day says the same
- **AND** the clear chosen on a day screen opened at a place whose record holds 5.5 for that
  commitment on that date leaves its row's entry saying no number too

#### Scenario: the clear on a day holding no number writes nothing and is not refused

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place that can be read from but
  not written to and that holds a record in which a commitment named "Weight" of the number kind
  with a range of 40 to 150 holds the number 70.5 on that date, of that commitment and a commitment
  named "Mood" of the number kind with a range of 1 to 10, in that order, both on a schedule listing
  Monday, Wednesday and Saturday and both kept from 1 January 2026, and the clear is chosen in the
  entry of the row named "Mood"
- **THEN** choosing is not refused and the day screen tells nothing
- **AND** its day view still says "Weight" holds the number 70.5 on that date

#### Scenario: a choice that cannot be kept is refused, told on its row naming no cause, and leaves the day view as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Mood" of the number
  kind with a range of 1 to 10, on a schedule listing Monday, Wednesday and Saturday, kept from 1
  January 2026, and 7 is chosen in its one row's entry
- **THEN** choosing is refused with an error
- **AND** the day screen tells, on that row, that the change could not be kept, and names no cause
- **AND** its day view still says the commitment is not kept on that date
- **AND** the clear chosen on a day screen opened at a place that can be read from but not written
  to, whose record holds 7 for that commitment on that date, is refused and told alike, its day
  view still saying the number 7

#### Scenario: a value that is not among the entry's values changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Mood" of the number kind with a range of 1 to 10, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and each of 11, 0, -1 and 5.5 is
  chosen in turn in its one row's entry
- **THEN** the day screen's day view says the commitment is not kept on that date
- **AND** the day screen tells nothing on any row
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: a choice on a row that offers no chosen entry changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" of the tick kind, a commitment named "Weight" of the number kind
  with a range of 40 to 150 and a commitment named "Mood" of the number kind with a range of 1 to
  10, all three on a schedule listing all seven weekdays and all kept from 1 January 2026; 70 is
  chosen on the row named "Weight" and 7 on the row named "Gym"; the screen is then moved to the day
  after; and 7 is chosen on the row it then holds named "Mood"
- **THEN** the day screen's day view says none of the three is kept on Tuesday 1 September 2026
- **AND** it tells nothing on any row
- **AND** a day screen opened afterwards at that place as of Monday 31 August 2026 says none of the
  three is kept on that date

#### Scenario: choosing on a row the day screen's day view does not hold changes nothing

- **WHEN** two day screens of a commitment named "Mood" of the number kind with a range of 1 to 10,
  on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, are opened at one
  place where nothing has been kept, the first as of Monday 31 August 2026 and the second as of
  Wednesday 2 September 2026, and 7 is chosen on the first screen in the second screen's row's entry
- **THEN** the first day screen's day view still says the commitment is not kept on Monday 31 August
  2026
- **AND** a day screen opened afterwards at that place as of Wednesday 2 September 2026 says the
  commitment is not kept on that date either

#### Scenario: choosing on a day screen that is not keeping a record changes nothing and keeps nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes that
  is not what a record is written as, of a commitment named "Mood" of the number kind with a range of
  1 to 10, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, and 7 is
  chosen in its one row's entry
- **THEN** its day view still says the commitment is not kept on that date
- **AND** it still says it is not keeping a record
- **AND** the content at that place is byte-for-byte what it was before the screen was opened

### Requirement: A day screen adds a usual amount tapped in a row's total entry, and keeps the change before the day view says so

A day screen SHALL add, on one of its rows, a usual amount the total entry that row offers says, as
an addition of that usual amount's amount on the row's day, and SHALL keep the change before its day
view says so. The day SHALL keep the amount and never the name. It SHALL add one addition each time
it is asked and SHALL ask for no confirmation, and that addition SHALL be taken back as the day's
last like any other. The day view SHALL then be formed again. A change that could not be kept SHALL
be refused, reported to the caller, told on the row naming no cause, and SHALL leave the day view as
it was. An addition SHALL reach the record's place and the copy place, and the roster's place only
where it keeps a waiting row.

#### Scenario: a usual amount tapped in a total entry is added to the day, and kept before the day view says so

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place where nothing has
  been kept and a roster place holding a commitment named "Protein" of the total kind with a target
  of 120, on a schedule listing all seven weekdays, kept from 1 January 2026, declaring a usual amount
  of 20 with no name and one of 35 named "Müesli"; and the usual amount of 35 named "Müesli" its one
  row's entry says is added on that row, and then again on the row it then holds
- **THEN** the entry the row the day screen then holds offers says "70 of 120"
- **AND** the day screen tells nothing on any row
- **AND** a day screen opened afterwards at the same places as of the same day says "70 of 120"
- **AND** the content at the roster place is byte-for-byte what it was before the first addition

#### Scenario: an addition made by a usual amount is taken back as the day's last

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place where nothing has
  been kept and a roster place holding a commitment named "Protein" of the total kind with a target
  of 120, on a schedule listing all seven weekdays, kept from 1 January 2026, declaring a usual amount
  of 35 named "Müesli"; "30" is committed on its one row; the usual amount of 35 named "Müesli" is
  added on the row it then holds; and that row's last addition is then taken back
- **THEN** the entry the row the day screen then holds offers says "30 of 120"
- **AND** taking back the last addition once more leaves it saying "0 of 120"

#### Scenario: a usual amount whose addition cannot be kept is refused and leaves the day view as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place that can be read
  from but not written to, holding an addition of 30 for a commitment named "Protein" of the total
  kind with a target of 120, on a schedule listing all seven weekdays, kept from 1 January 2026, on
  that date, and a roster place holding that commitment declaring a usual amount of 35 named
  "Müesli"; and that usual amount is added on its one row
- **THEN** adding it is refused with an error
- **AND** the entry the row the day screen then holds offers still says "30 of 120"
- **AND** the day screen tells, on that row, that the change could not be kept, naming no cause

#### Scenario: a day screen returned to from a commitments screen offers the usual amounts declared there

- **WHEN** a commitment named "Protein" of the total kind with a target of 120, on a schedule listing
  all seven weekdays, kept from 1 January 2026, declaring a usual amount of 20 with no name, is taken
  on at a roster place; a day screen is opened at that roster place and at a record place where
  nothing has been kept as of Monday 31 August 2026; a commitments screen opened at the same places
  changes "Protein" to a usual amount typed as "25" named "Shake", on everything else it already has;
  and the day screen is returned to
- **THEN** the entry its one row offers says one usual amount, "25" named "Shake"
- **AND** adding it on that row leaves the entry saying "25 of 120"

### Requirement: A day screen marks a weekly-quota row of its today whose week has no slack, while the row is not kept

Asked about a row of the today it was last handed, a day screen SHALL answer the mark "Needed today"
exactly where the row's commitment is on a weekly quota, the row says its commitment is not kept,
and what the row's week owes, less its standing, equals the days from the row's
date through that week's Sunday, both counted, that the commitment's eras hold and its days away
leave. The owing and
the standing SHALL be the numbers the row's rhythm words say.

It SHALL withhold that mark where the week still owes fewer days than are left in it, where it owes
nothing more, where it owes more days than are left in it, for a row that says its commitment is
kept, and for a row whose commitment is on any other schedule. Asking SHALL change nothing the
screen holds and nothing at any of its places.

#### Scenario: a weekly-quota row on today owing every day left in its week is marked Needed today

- **WHEN** a day screen is opened as of Thursday 8 October 2026, at a record place holding a tick
  for "Yuno" on Monday 5 October 2026, of a commitment named "Yuno" on a weekly quota of 5 times a
  week, kept from 1 January 2026
- **THEN** its one row says "1/5x a week" and says it is not kept
- **AND** the day screen answers the mark "Needed today" for that row
- **AND** a day screen opened as of Sunday 11 October 2026, at a record place holding ticks for
  "Gym" on Monday 5 and Wednesday 7 October 2026, of a commitment named "Gym" on a weekly quota of
  3 times a week, kept from 1 January 2026, answers "Needed today" for its row saying "2/3x a week"

#### Scenario: a weekly-quota row on today with a day to spare carries no mark

- **WHEN** a day screen is opened as of Thursday 8 October 2026, at a record place holding ticks
  for "Yuno" on Monday 5 and Tuesday 6 October 2026, of a commitment named "Yuno" on a weekly quota
  of 5 times a week, kept from 1 January 2026
- **THEN** its one row says "2/5x a week" and the day screen answers no mark for it
- **AND** a day screen opened the same way as of Wednesday 7 October 2026, at a record place holding
  a tick for "Yuno" on Monday 5 October 2026 alone, answers no mark for its row saying "1/5x a week"

#### Scenario: a weekly-quota row on today whose week owes nothing more carries no mark

- **WHEN** a day screen is opened as of Thursday 8 October 2026, at a record place holding ticks for
  "Gym" on Monday 5, Tuesday 6 and Wednesday 7 October 2026, of a commitment named "Gym" on a weekly
  quota of 3 times a week, kept from 1 January 2026
- **THEN** its one row says "3/3x a week" and the day screen answers no mark for it
- **AND** a day screen opened as of Saturday 10 October 2026, at a place where nothing has been
  kept, of a commitment named "Stretch" on a weekly quota of 1 time a week, kept from that day,
  answers no mark for its row saying "0/0x a week"

#### Scenario: a weekly-quota row on today whose week can no longer be met carries no mark

- **WHEN** a day screen is opened as of Thursday 8 October 2026, at a place where nothing has been
  kept, of a commitment named "Yuno" on a weekly quota of 5 times a week, kept from 1 January 2026
- **THEN** its one row says "0/5x a week" and says it is not kept
- **AND** the day screen answers no mark for it

#### Scenario: a marked row loses its mark once ticked and has it back once the tick is taken back

- **WHEN** a day screen is opened as of Thursday 8 October 2026, at a record place holding a tick
  for "Yuno" on Monday 5 October 2026, of a commitment named "Yuno" on a weekly quota of 5 times a
  week, kept from 1 January 2026, and its one row is ticked
- **THEN** the row the day screen then holds says "2/5x a week", says it is kept and carries no mark
- **AND** once that row is ticked again, the row the day screen then holds says "1/5x a week" and
  the day screen answers "Needed today" for it

#### Scenario: a lost week ticked on today carries no mark though its standing owes every day left

- **WHEN** a day screen is opened as of Thursday 8 October 2026, at a place where nothing has been
  kept, of a commitment named "Yuno" on a weekly quota of 5 times a week, kept from 1 January 2026,
  and its one row is ticked
- **THEN** the row the day screen then holds says "1/5x a week" and says it is kept
- **AND** the day screen answers no mark for it

#### Scenario: a weekly-quota total row is marked while its day falls short of its target

- **WHEN** a day screen is opened as of Thursday 8 October 2026, at a record place holding an
  addition of 120 for "Protein" on Monday 5 October 2026 and one of 30 on Thursday 8 October 2026,
  of a commitment named "Protein" of the total kind with a target of 120, on a weekly quota of 5
  times a week, kept from 1 January 2026
- **THEN** its one row says "1/5x a week" and says it is not kept
- **AND** the day screen answers "Needed today" for it
- **AND** once "90" is committed on that row, the row the day screen then holds says "2/5x a week",
  says it is kept and carries no mark

#### Scenario: a week owing every day it holds is marked on today until a day of it is missed

- **WHEN** a day screen is opened as of Monday 5 October 2026, at a place where nothing has been
  kept, of a commitment named "Vitamins" on a weekly quota of 7 times a week, kept from 1 January
  2026
- **THEN** the day screen answers "Needed today" for its row saying "0/7x a week"
- **AND** one opened the same way as of Wednesday 7 October 2026, at a record place holding ticks for
  "Vitamins" on Monday 5 and Tuesday 6 October 2026, answers "Needed today" for its row saying
  "2/7x a week", and one holding a tick on Monday 5 October 2026 alone answers no mark for its row
  saying "1/7x a week"
- **AND** one opened as of Thursday 8 October 2026, at a place where nothing has been kept, of
  "Vitamins" on that same quota kept from that day, answers "Needed today" for its row saying
  "0/4x a week"

#### Scenario: a row on a schedule that is not a weekly quota carries no mark

- **WHEN** a day screen is opened as of Thursday 8 October 2026, at a place where nothing has been
  kept, of a commitment named "Creatine" on a schedule listing all seven weekdays and a commitment
  named "Run" on a schedule listing Tuesday, Thursday and Sunday, both kept from 1 January 2026
- **THEN** its rows say "Every day" and "Tue, Thu, Sun", each not kept
- **AND** the day screen answers no mark for either

#### Scenario: a weekly-quota row on today owing every day left before days away later in its week is marked Needed today

- **WHEN** a commitment named "Yuno" on a weekly quota of 5 times a week, kept from 1 January 2026, is
  taken on at a roster place; days away from Friday 16 through Sunday 18 October 2026 are said over
  it through a commitments screen opened at that roster place as of Monday 12 October 2026; a tick for
  "Yuno" on that Monday is kept at a record place; and a day screen is opened at those places as of
  Wednesday 14 October 2026
- **THEN** its one row says "1/3x a week" and says it is not kept
- **AND** the day screen answers "Needed today" for it
- **AND** a day screen opened the same way as of Tuesday 13 October 2026 answers no mark for its row
  saying "1/3x a week"

#### Scenario: a weekly-quota row on a day under days away holding a record counts that day among the days its week holds

- **WHEN** a commitment named "Protein" of the total kind with a target of 120, on a weekly quota of
  5 times a week, kept from 1 January 2026, is taken on at a roster place; an addition of 30 for
  "Protein" on Monday 12 October 2026 is kept at a record place; days away from that Monday through
  Wednesday 14 October 2026 are said over it through a commitments screen opened at those places as
  of that Monday; and a day screen is opened at those places as of that Monday
- **THEN** its one row says "0/4x a week" and says it is not kept
- **AND** the day screen answers no mark for it

### Requirement: A day view holds the commitments due on a date and those a shift took a due day from, each with whether it is kept

A day view SHALL be formed from some commitments, a calendar date and a history, and SHALL hold one
row for each commitment due on that date, one for each a shift took a due day from on that date, as
*A day view holds a row for a day a shift took a due day from, and that row offers nothing* says,
one where a day screen draws a waiting row, as *A day screen draws a waiting row on its today for an
every-N-days due day that went by with nothing recorded* says, and none for any other. Each row
SHALL carry its
commitment's name exactly as given, and SHALL say whether the history holds that commitment kept on
that date.

Whether a commitment is due SHALL be the `commitment` capability's answer, asked of the commitment
itself rather than of the schedule it carries; whether it is kept SHALL be the `record`
capability's. A day view MUST NOT recompute either, MUST NOT consider a commitment's name, a clock,
a time zone or a locale, and SHALL be formed for any supported date, arrived or not. It SHALL NOT
count, total or rank anything. Rows SHALL come only from the commitments handed over: the history
SHALL be asked about each of them in turn and SHALL never be enumerated. A day view with no such
commitment, or none at all, SHALL hold no rows rather than refuse.

#### Scenario: a day view holds a row for each commitment due on the date

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, a commitment named
  "Run" on a schedule listing Monday and Thursday, and a commitment named "Finances" on a schedule on
  the 25th of the month, all three kept from 1 January 2026
- **THEN** the day view holds two rows
- **AND** they are named "Gym" and "Run"

#### Scenario: a commitment not due on the date has no row

- **WHEN** a day view is formed on Tuesday 1 September 2026, from a history that has taken no tick,
  of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026
- **THEN** the day view holds no rows

#### Scenario: a commitment ticked on the date has a row that says it is kept

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, from a history holding a tick for
  that commitment on that date
- **THEN** the day view holds one row
- **AND** that row is named "Gym" and says the commitment is kept

#### Scenario: a day view of no commitments at all has no rows

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  no commitments at all
- **THEN** the day view holds no rows

#### Scenario: a day view holds no rows when none of the commitments is due

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of a
  commitment named "Finances" on a schedule on the 25th of the month, kept from 1 January 2026, and a
  commitment named "Contact lenses" on a schedule of every 14 days starting on 25 August 2026, kept
  from that same day
- **THEN** the day view holds no rows

#### Scenario: a commitment whose schedule is due but which is kept from a later day has no row

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from Wednesday
  2 September 2026
- **THEN** the day view holds no rows, though the schedule is due on that date
- **AND** a day view of the same commitment on Wednesday 2 September 2026 holds one row named "Gym"

#### Scenario: a tick for a commitment the day view was not handed adds no row

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, from a history holding a tick on
  that date for a commitment named "Run" on a schedule listing Monday and Thursday, kept from the
  same day
- **THEN** the day view holds one row
- **AND** that row is named "Gym" and says the commitment is not kept

#### Scenario: a tick on another date does not make the row say it is kept

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, from a history holding a tick for
  that commitment on Saturday 5 September 2026
- **THEN** the day view holds one row saying the commitment is not kept
- **AND** a day view of the same commitment and history on Saturday 5 September 2026 holds one row
  saying it is kept

#### Scenario: two commitments with the same name and different schedules each have their own row

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday and a commitment named "Gym" on a schedule listing Monday
  and Thursday, both kept from 1 January 2026, from a history holding a tick on that date for the
  first of them only
- **THEN** the day view holds two rows, both named "Gym"
- **AND** the first says the commitment is kept and the second says it is not

#### Scenario: a commitment on a weekly quota has a row on every day of the week

- **WHEN** a day view is formed on each date from Monday 31 August through Sunday 6 September 2026,
  from a history that has taken no tick, of a commitment named "Reading" on a schedule of 3 times a
  week, kept from 1 January 2026
- **THEN** each of the seven day views holds one row named "Reading", saying the commitment is not
  kept
- **AND** when the history holds ticks for that commitment on Monday 31 August, Wednesday 2 September
  and Saturday 5 September 2026, those three dates' rows say it is kept and the other four dates
  still hold a row saying it is not

#### Scenario: a day view is formed in the first supported year and in the last

- **WHEN** a day view is formed on Monday 3 January 1583, from a history that has taken no tick, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  1583
- **THEN** the day view holds one row named "Gym", saying the commitment is not kept
- **AND** a day view of the same commitment and history on Monday 27 December 9999 holds one row
  saying the same

#### Scenario: a row carries the commitment's name exactly as it was given

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of a
  commitment named " Gym ", with a space at each end, and a commitment named with the single emoji
  🏋️, both on a schedule listing Monday, Wednesday and Saturday and both kept from 1 January 2026
- **THEN** the first row is named " Gym ", with both spaces
- **AND** the second row is named with that emoji

### Requirement: A day view holds a row for a day a shift took a due day from, and that row offers nothing

A day view SHALL hold a row for each commitment handed to it a shift of which took a due day from
its date, in the place among its rows that commitment was handed in. That row SHALL say its
commitment is not kept, and SHALL offer no tick, no number entry, no note entry, no total entry and
no take-back, whatever its kind and whatever day it is asked as of; it SHALL say it offers nothing
at all, and a day screen SHALL offer it no day to shift to. A group holding no row but such a row
SHALL still be drawn, holding it.

A waiting row SHALL stand in the place of such a row. Where a shift leads from each of two days to
the other, the later SHALL NOT be a day a shift took a due day from, wherever this capability names
one.

#### Scenario: a row of a day a shift took a due day from offers nothing, whatever its kind

- **WHEN** a day screen is opened as of Tuesday 1 September 2026, at a record place where nothing
  has been kept and a roster place holding, in this order and each on a schedule listing Monday,
  Wednesday and Saturday and kept from 1 January 2026, a commitment named "Gym" of the tick kind,
  one named "Weight" of the number kind with a range of 40 to 150, one named "Journal" of the note
  kind and one named "Protein" of the total kind with a target of 120, the due day of each on Monday
  31 August 2026 shifted to Tuesday 1 September 2026; and the screen is moved to the day before
- **THEN** its day view holds four rows, named "Gym", "Weight", "Journal" and then "Protein", each
  saying its commitment is not kept
- **AND** asked as of Tuesday 1 September 2026, none of them offers a tick, a number entry, a note
  entry, a total entry or a take-back, and each says it offers nothing at all
- **AND** the day screen offers none of the four a day to shift to

#### Scenario: a group holding only a row a shift took a due day from is still drawn

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a group under "Sport" holding a commitment named "Gym" on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026, as a roster holds it once its due day on that date is
  shifted to Tuesday 1 September 2026, and then a group with no category holding one named
  "Journaling" on a schedule listing all seven weekdays, kept from 1 January 2026
- **THEN** the day view holds two groups, under "Sport" and then under no category
- **AND** the group under "Sport" holds one row, named "Gym", saying "to Tue 1 Sep"

#### Scenario: a due day shifted from the today to a day gone by waits on the today until kept on its own page, and the today then says where it went

- **WHEN** a day screen is opened as of Tuesday 8 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, and its one row is shifted to Saturday 5 September 2026
- **THEN** its day view holds one row, waiting, saying "since Sat 5 Sep" and offering the tick of
  "Contact lenses" on Tuesday 8 September 2026
- **AND** once it is moved to Saturday 5 September 2026, the one row it then holds is ticked, and it is
  moved back to the today, its day view holds one row, not waiting, saying "to Sat 5 Sep" and
  offering nothing

### Requirement: A day screen says in the rhythm's place only what is news, while its rhythm switch is off

Asked about a row, a day screen SHALL answer what it says in that row's rhythm's place. While its
rhythm switch is off, it SHALL answer the row's own words where the row's commitment is on a weekly
quota, where a shift put the row's due day on its date or took it from there, and where the row is
waiting. It SHALL answer
nothing for every other row, whatever the rhythm and the kind of its commitment, and whether its day
is kept, declined, empty or not yet arrived. It SHALL answer alike for a row of the day it is showing
and for one of the day either side as it says that day. A day screen handed no rhythm switch SHALL
answer as one whose switch is off. What a row offers, and what its entry says, SHALL NOT depend on
the switch.

#### Scenario: a row on a weekday set, an interval or a day of the month says nothing in the rhythm's place while the rhythm switch is off

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  with a rhythm switch that is off, of a commitment named "Creatine" on a schedule listing all seven
  weekdays, one named "Gym" on a schedule listing Monday, Wednesday and Saturday, one named "Contact
  lenses" on a schedule of every 14 days starting on 31 August 2026 and one named "Finances" on a
  schedule on the 31st of the month, all kept from 1 January 2026
- **THEN** it says nothing in the rhythm's place of any of its four rows
- **AND** the rows themselves still say "Every day", "Mon, Wed, Sat", "Every 14 days" and "The 31st"
- **AND** a day screen opened the same way, handed no rhythm switch, says nothing there either

#### Scenario: a weekly-quota row says its standing in the rhythm's place while the rhythm switch is off, met or not and on any day

- **WHEN** a day screen is opened as of Wednesday 2 September 2026, at a record place holding a tick
  for "Reading" on Monday 31 August 2026, with a rhythm switch that is off, of a commitment named
  "Reading" on a weekly quota of 3 times a week, kept from 1 January 2026
- **THEN** it says "1/3x a week" in the rhythm's place of its one row
- **AND** it says "1/3x a week" there for the row of the day view it says of the day before, and for
  the row of the one it says of the day after
- **AND** a day screen opened the same way at a record place holding ticks for "Reading" on Monday
  31 August, Tuesday 1 and Wednesday 2 September 2026 says "3/3x a week" there

#### Scenario: a shifted row says where its due day came from or went in the rhythm's place while the rhythm switch is off

- **WHEN** a roster place holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Monday 31 August 2026 is shifted to Tuesday
  1 September 2026, and a day screen is opened at it as of that Tuesday, at a record place where
  nothing has been kept, with a rhythm switch that is off
- **THEN** it says "from Mon 31 Aug" in the rhythm's place of its one row
- **AND** it says "to Tue 1 Sep" there for the row of the day view it says of the day before
- **AND** once it is moved to the day after, it says nothing there for that day's "Gym" row

#### Scenario: a row that is kept, declined or on a day not yet arrived says nothing in the rhythm's place while the rhythm switch is off

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding a tick for
  "Creatine" on that day and a decline of "Gym" on that day with the reason "Ill", with a rhythm
  switch that is off, of a commitment named "Creatine" on a schedule listing all seven weekdays and
  one named "Gym" on a schedule listing Monday, Wednesday and Saturday, both kept from
  1 January 2026
- **THEN** its "Creatine" row says it is kept, its "Gym" row says it is declined and gives back the
  reason "Ill", and the day screen says nothing in the rhythm's place of either
- **AND** it says nothing there for the "Creatine" row of the day view it says of the day before, nor
  for that of the one it says of the day after

#### Scenario: a total row's entry says its sum of its target whether the rhythm switch is off or on

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding an addition
  of 37 for "Protein" on that day, with a rhythm switch that is off, of a commitment named "Protein"
  of the total kind with a target of 140, on a schedule listing all seven weekdays, kept from
  1 January 2026
- **THEN** it says nothing in the rhythm's place of its one row, and the entry that row offers says
  "37 of 140"
- **AND** once the switch is turned on, it says "Every day" there, and the entry still says "37 of
  140"

#### Scenario: a waiting row says the day it waits since in the rhythm's place while the rhythm switch is off, and while it is on

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, with a rhythm switch that is off, of a commitment named "Contact lenses" on a schedule of
  every 14 days starting on Tuesday 25 August 2026, kept from that day
- **THEN** it says "since Tue 8 Sep" in the rhythm's place of its one row
- **AND** once the switch is turned on, it says "since Tue 8 Sep" there still
