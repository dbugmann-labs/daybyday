## RENAMED Requirements

- FROM: `### Requirement: A day screen draws a waiting row on its today for an every-N-days due day that went by with nothing recorded`
- TO: `### Requirement: A day screen draws a waiting row on its today for an every-N-days or day-of-month due day that went by with nothing recorded`

## MODIFIED Requirements

### Requirement: A day view holds the commitments due on a date and those a shift took a due day from, each with whether it is kept

A day view SHALL be formed from some commitments, a calendar date and a history, and SHALL hold one
row for each commitment due on that date, one for each a shift took a due day from on that date, as
*A day view holds a row for a day a shift took a due day from, and that row offers nothing* says,
one where a day screen draws a waiting row, as *A day screen draws a waiting row on its today for an
every-N-days or day-of-month due day that went by with nothing recorded* says, and none for any
other. Each row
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

### Requirement: A day screen draws a waiting row on its today for an every-N-days or day-of-month due day that went by with nothing recorded

A day screen keeping record and roster SHALL hold, in the day view of its today and no other, one
waiting row for each commitment with a day waiting, in its commitment's place. The day waiting
SHALL be the latest due day before the today of an every-N-days or day-of-the-month commitment, and
of no other, read as days away leave it.

It SHALL wait only while it holds no record, its commitment is kept and not due on the today, no days
away over it cover the today, and no era is kept from a later day. On every N days the today SHALL be
fewer than N days after it and no record or shift, but the one that put it there, have a later day.
On a day of the month no such shift SHALL have taken a due day from a later day up to the today.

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
  that day, "Finances" and "Nails" stopped as of Monday 31 August 2026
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

#### Scenario: a day-of-month due day waits until the day before the next one, in the next month too, and is let go on it

- **WHEN** day screens are opened as of Saturday 26 December 2026, Sunday 24, Monday 25 and Tuesday
  26 January 2027, each at places where nothing has been kept, of a commitment named "Finances" on a
  schedule on the 25th of the month, kept from 1 January 2026
- **THEN** the one row of the first and the one row of the second are waiting, and say "since Fri 25
  Dec"
- **AND** the one row of the third is not waiting and says "The 25th", and the one row of the fourth
  is waiting and says "since Mon 25 Jan"
- **AND** where "Finances" is on the 31st of the month, the one row of one opened as of Tuesday 30
  March 2027 is waiting and says "since Sun 28 Feb", and the one row of one opened as of the day
  after is not waiting

#### Scenario: a day-of-month due day waits past days away that hid the next one, until one no days away hide comes

- **WHEN** a roster place holds a commitment named "Finances" on a schedule on the 25th of the month,
  kept from 1 January 2026, with days away over it from Wednesday 20 through Sunday 31 January 2027,
  and day screens are opened at it, at a record place where nothing has been kept, as of Monday 25
  January, Monday 1, Wednesday 24 and Thursday 25 February 2027
- **THEN** the first holds no row
- **AND** the one row of the second and the one row of the third are waiting, and say "since Fri 25
  Dec"
- **AND** the one row of the fourth is not waiting
- **AND** where the days away run from Sunday 20 through Sunday 27 December 2026 instead, the one row
  of one opened as of Monday 28 December 2026 is waiting and says "since Wed 25 Nov"

#### Scenario: a day-of-month due day waits again after days away that hid no due day

- **WHEN** a roster place holds a commitment named "Finances" on a schedule on the 25th of the month,
  kept from 1 January 2026, with days away over it from Tuesday 29 December 2026 through Tuesday 5
  January 2027, and day screens are opened at it, at a record place where nothing has been kept, as
  of Monday 28 and Tuesday 29 December 2026, Tuesday 5 and Wednesday 6 January 2027
- **THEN** the one row of the first and the one row of the fourth are waiting, and say "since Fri 25
  Dec"
- **AND** the second and the third hold no row

#### Scenario: a day-of-month due day does not wait once a later one was kept, declined, short of its target or shifted away

- **WHEN** a day screen is opened as of Thursday 28 January 2027, of four commitments each on a
  schedule on the 25th of the month and kept from 1 January 2026, "Finances", "Rent", "Savings", of
  the total kind with a target of 140, and "Taxes", whose due day on Monday 25 January 2027 is shifted
  to Friday 5 February 2027, at a record place holding, on that Monday, a tick for "Finances", a
  decline of "Rent" and an addition of 37 for "Savings"
- **THEN** its day view holds no row

#### Scenario: a day-of-month due day waits on while the next one is shifted, until the day that one left or was put on comes

- **WHEN** a roster place holds a commitment named "Finances" on a schedule on the 25th of the month,
  kept from 1 January 2026, whose due day on Monday 25 January 2027 is shifted to Wednesday 27
  January 2027, and day screens are opened at it, at a record place where nothing has been kept, as
  of Sunday 24, Monday 25, Tuesday 26 and Wednesday 27 January 2027
- **THEN** the one row of the first is waiting, and says "since Fri 25 Dec"
- **AND** the one row of the second is not waiting and says "to Wed 27 Jan", the third holds no row,
  and the one row of the fourth is not waiting and says "from Mon 25 Jan"
- **AND** where that due day is shifted to Wednesday 20 January 2027 instead, the one row of one
  opened as of Tuesday 19 January 2027 is waiting and says "since Fri 25 Dec", the one row of one
  opened as of the day after is not waiting, and the one row of one opened as of Monday 25 and of one
  opened as of Tuesday 26 January 2027 is waiting and says "since Wed 20 Jan"

#### Scenario: a day-of-month due day waits no longer once its commitment's day, rhythm or range is changed, or it is taken up again on a later day

- **WHEN** a roster place holds four commitments each on a schedule on the 25th of the month and kept
  from 1 January 2026, "Finances", "Rent", "Weight", of the number kind from 40 to 150, and "Taxes"; a
  commitments screen opened at it as of Monday 28 December 2026, at a record place where nothing has
  been kept, puts "Finances" on the 10th of the month and "Rent" on every 14 days, gives "Weight" a
  range of 40 to 200 and stops "Taxes"; one opened as of the day after takes "Taxes" up again; and a
  day screen is opened at them as of that day
- **THEN** its day view holds one row, named "Rent", and it is waiting and says "since Mon 28 Dec"
- **AND** one opened as of that day, at places where nothing has been kept, of a commitment on a
  schedule on the 25th of the month, kept from Monday 28 December 2026, holds no row

### Requirement: A record kept on a waiting row moves the day it waits since to the today, both or neither

Where a change made on a waiting row keeps a record on the today — a tick, a number typed or chosen,
a note, or an addition typed or of a usual amount — a day screen SHALL in the same act shift the day
the row waits since onto the today at its roster place, as a shift a keeping made, before its day
view says so. A shift that put that due day there SHALL stand as it was, one made from the today
included. An every-N-days count SHALL run on from the today; no other day-of-month due day SHALL move.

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

#### Scenario: a tick on a waiting day-of-month row moves its due day to the today, and no other due day

- **WHEN** a day screen is opened as of Monday 28 December 2026, at places where nothing has been
  kept, of a commitment named "Finances" on a schedule on the 25th of the month, kept from 1 January
  2026, and its one row is ticked
- **THEN** the row it then holds says it is kept, is not waiting and says "from Fri 25 Dec"
- **AND** a day screen opened afterwards at the same places holds, once moved to each, a row saying
  "to Mon 28 Dec" on Friday 25 December 2026, a row saying "The 25th" on Monday 25 January 2027 and
  no row on Thursday 28 January 2027

#### Scenario: a day-of-month due day is kept where it waits after a shift, in the next month or on the day it had left, and both shifts stand

- **WHEN** a roster place holds a commitment named "Finances" on a schedule on the 25th of the month,
  kept from 1 January 2026, whose due day on Friday 25 December 2026 is shifted to Saturday 2 January
  2027; a day screen is opened at it as of Tuesday 5 January 2027, at a record place where nothing has
  been kept; its one row, which says "since Sat 2 Jan", is ticked; and a day screen is opened again at
  the same places
- **THEN** its one row says it is kept and says "from Sat 2 Jan"
- **AND** once moved to each, it holds a row saying "to Sat 2 Jan" on Friday 25 December 2026, one
  saying "to Tue 5 Jan" on Saturday 2 January and one saying "The 25th" on Monday 25 January 2027
- **AND** where that due day is shifted to Tuesday 22 December 2026 instead, and the row that says
  "since Tue 22 Dec" as of Friday 25 December 2026 is ticked, a day screen opened again as of that
  Friday holds one row, kept, saying "from Tue 22 Dec", and once moved to Tuesday 22 December 2026 one
  saying "to Fri 25 Dec"

### Requirement: Taking back the last record of a day a keeping moved a due day onto puts the due day back

Where a change takes back the last record a day holds — a tick, a number, a note or a total's last
addition — and a keeping put a due day on that day, a day screen SHALL in the same act take that
shift back at its roster place, whatever its today, so that every date answers as it did before the
keeping. While an addition is left, the shift SHALL stand.

Where an era, or on every N days anything, of the commitment that would keep that day from waiting
stands after it, the shift SHALL stay, a shift a person made from then on. A shift a person made
SHALL stay when its day's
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

#### Scenario: a kept waiting day-of-month row unticked puts its due day back though a later one is kept or shifted, and not once the rhythm is changed

- **WHEN** a day screen is opened as of Monday 28 December 2026, at places where nothing has been
  kept, of a commitment named "Finances" on a schedule on the 25th of the month, kept from 1 January
  2026; its one row is ticked; it is shown again as of Monday 25 January 2027; the one row it then
  holds is ticked; it is moved to Monday 28 December 2026; and its one row is ticked again
- **THEN** its day view holds no row
- **AND** once moved to each, it holds a row saying "The 25th" and not kept on Friday 25 December 2026
  and one saying it is kept on Monday 25 January 2027
- **AND** where, in place of that later tick and as of Monday 28 December 2026, the due day on Monday
  25 January 2027 is shifted to Wednesday 27 January 2027, the row ticked again is waiting and says
  "since Fri 25 Dec"
- **AND** where, in place of it, a commitments screen puts "Finances" on the 10th of the month as of
  Monday 4 January 2027, the row ticked again says it is not kept and says "from Fri 25 Dec" still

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

#### Scenario: a waiting day-of-month row a shift had moved offers every day its due day's own row offers

- **WHEN** a roster place holds a commitment named "Finances" on a schedule on the 25th of the month,
  kept from 1 January 2026, whose due day on Friday 25 December 2026 is shifted to Wednesday 20
  January 2027, and a day screen is opened at it as of Friday 22 January 2027, at a record place where
  nothing has been kept
- **THEN** its one row says "since Wed 20 Jan", and it offers it 59 days, the first Thursday 26
  November 2026, said "Thu 26 Nov", and the last Sunday 24 January 2027, said "Sun 24 Jan"
- **AND** once moved to Wednesday 20 January 2027, it offers its one row the same 59 days
