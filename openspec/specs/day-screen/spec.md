# Day Screen Specification

## Purpose

Describes what one calendar date asks of a person and what they did about it — the commitments due
on that date, each with whether it is kept, in the order the day view was handed them. It is where
`commitment`'s answer about a date and `record`'s answer about a tick are brought together for a
single day, and it is what the screen a person lands on draws.

## Requirements

### Requirement: A day view moves to the day before it and the day after it

Handed some commitments and a history, a day view SHALL move to the day view of the calendar date
one day either side of its own, giving exactly what forming a day view from those commitments, on
that date, in that history would give. A move SHALL carry nothing else across: it MUST NOT keep a
row, a name or an answer about whether a commitment is kept, and MUST NOT reuse what the day view
moved from was formed from.

The commitments and the history a move is handed MAY be different ones, and the day view given back
SHALL then be of those. A move MUST NOT consult a clock, a time zone or a locale and SHALL NOT be
given the day it is being made on, so a day view SHALL move onto a date that has not arrived as
readily as onto one that has, and a row of such a day view SHALL offer no tick asked as of an
earlier day. Moving SHALL leave the day view moved from unchanged.

#### Scenario: moving to the day after gives the day view of the next date

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, then one named
  "Run" on a schedule listing Monday and Thursday, then one named "Vitamins" on a schedule listing
  all seven weekdays, all three kept from 1 January 2026, and it is moved to the day after, handed
  those same commitments and that same history
- **THEN** the day view moved to holds one row, named "Vitamins", saying the commitment is not kept
- **AND** it is the same day view as one formed on Tuesday 1 September 2026 from those same
  commitments, in that same order, and that same history

#### Scenario: moving to the day before gives the day view of the previous date

- **WHEN** a day view is formed on Wednesday 2 September 2026, from a history that has taken no
  tick, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, then one
  named "Run" on a schedule listing Monday and Thursday, then one named "Vitamins" on a schedule
  listing all seven weekdays, all three kept from 1 January 2026, and it is moved to the day before,
  handed those same commitments and that same history
- **THEN** the day view moved to holds one row, named "Vitamins", saying the commitment is not kept
- **AND** it is the same day view as one formed on Tuesday 1 September 2026 from those same
  commitments, in that same order, and that same history

#### Scenario: the rows of the day moved to are asked again rather than carried across

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Vitamins" on a
  schedule listing all seven weekdays, kept from 1 January 2026, from a history holding a tick for
  that commitment on Monday 31 August 2026 and no other tick, and it is moved to the day after,
  handed that same commitment and that same history
- **THEN** the day view moved from holds one row saying the commitment is kept
- **AND** the day view moved to holds one row, named "Vitamins", saying the commitment is not kept

#### Scenario: a move uses the commitments and history it is handed rather than the ones the day view came from

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026, and it is moved to the day after, handed instead a single commitment named "Vitamins" on a
  schedule listing all seven weekdays, kept from that same day, and a history holding a tick for
  "Vitamins" on Tuesday 1 September 2026
- **THEN** the day view moved to holds one row, named "Vitamins", saying the commitment is kept
- **AND** it holds no row named "Gym"

#### Scenario: a day view moves onto a date that has not arrived, and its rows offer no tick

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  a commitment named "Vitamins" on a schedule listing all seven weekdays, kept from 1 January 2026,
  and it is moved to the day after, handed that same commitment and that same history
- **THEN** the day view moved to holds one row named "Vitamins"
- **AND** that row, asked as of Monday 31 August 2026, offers no tick
- **AND** the same row, asked as of Tuesday 1 September 2026, offers a tick

#### Scenario: moving to the day after and back again gives the day view it started from

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday and a commitment named "Vitamins" on a schedule listing all
  seven weekdays, both kept from 1 January 2026 and handed over in that order, from a history
  holding a tick for "Gym" on that date, and it is moved to the day after and then to the day
  before, handed those same commitments and that same history each time
- **THEN** the day view arrived at is the same day view as the one started from
- **AND** moving the one started from to the day before and then to the day after gives that same
  day view again

### Requirement: A move is one calendar day, and never more

A move SHALL step exactly one calendar day. The day after the last day of a month SHALL be the first
day of the month that follows it, the day after 31 December SHALL be 1 January of the next year, and
the day after 28 February SHALL be 29 February in a leap year and 1 March in a year that is not one.
Moving to the day before SHALL be the same step taken the other way, so that either move undoes the
other.

A move SHALL step to the next date whether or not anything is due on it. It MUST NOT skip a date
because no commitment it was handed is due there, MUST NOT stop at the first date something is due
on, and MUST NOT look at the commitments or the history to decide where it lands.

#### Scenario: moving does not skip a date on which nothing is due

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026, and it is moved to the day after, handed that same commitment and that same history
- **THEN** the day view moved to holds no rows, though Wednesday 2 September 2026 is the next date
  "Gym" is due on
- **AND** moving that day view to the day after in turn holds one row named "Gym"

#### Scenario: moving across the end of a month

- **WHEN** a day view is formed on Wednesday 30 September 2026, from a history that has taken no
  tick, of a commitment named "Vitamins" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day after, handed that same commitment and that same
  history
- **THEN** the day view moved to is the same day view as one formed on Thursday 1 October 2026 from
  that commitment and that history
- **AND** moving that day view to the day before gives the day view started from

#### Scenario: moving across the turn of a year

- **WHEN** a day view is formed on Thursday 31 December 2026, from a history that has taken no tick,
  of a commitment named "Vitamins" on a schedule listing all seven weekdays, kept from 1 January
  2026, and it is moved to the day after, handed that same commitment and that same history
- **THEN** the day view moved to is the same day view as one formed on Friday 1 January 2027 from
  that commitment and that history
- **AND** moving that day view to the day before gives the day view started from

#### Scenario: moving across the leap day of a leap year

- **WHEN** a day view is formed on Monday 28 February 2028, from a history that has taken no tick,
  of a commitment named "Vitamins" on a schedule listing all seven weekdays, kept from 1 January
  2026, and it is moved to the day after, handed that same commitment and that same history
- **THEN** the day view moved to is the same day view as one formed on Tuesday 29 February 2028 from
  that commitment and that history
- **AND** moving that day view to the day after in turn gives the day view of Wednesday 1 March 2028

#### Scenario: moving across the end of February in a year that is not a leap year

- **WHEN** a day view is formed on Sunday 28 February 2100, from a history that has taken no tick,
  of a commitment named "Vitamins" on a schedule listing all seven weekdays, kept from 1 January
  2026, and it is moved to the day after, handed that same commitment and that same history
- **THEN** the day view moved to is the same day view as one formed on Monday 1 March 2100 from that
  commitment and that history, 2100 having no leap day
- **AND** moving that day view to the day before gives the day view started from

### Requirement: There is no day before the first supported date and none after the last

A day view of 1 January 1583 SHALL give nothing when moved to the day before, and a day view of 31
December 9999 SHALL give nothing when moved to the day after; those are the first and last dates the
system forms. Nothing SHALL be given rather than the same day view handed back.

The refusal SHALL be about the calendar and about nothing else. It MUST NOT depend on which
commitments the move was handed, on what the history holds, on whether the day view being moved from
has any rows, or on which day the caller believes it is: the same day view moved the other way SHALL
move normally, and every day view of any other date SHALL move both ways.

#### Scenario: the first supported date has no day before it

- **WHEN** a day view is formed on Saturday 1 January 1583, from a history that has taken no tick,
  of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 1583, and it is moved to the day before, handed that same commitment and that same
  history
- **THEN** nothing is given
- **AND** moving that same day view to the day after gives the day view of Sunday 2 January 1583,
  which holds no rows

#### Scenario: the last supported date has no day after it

- **WHEN** a day view is formed on Friday 31 December 9999, from a history that has taken no tick,
  of a commitment named "Vitamins" on a schedule listing all seven weekdays, kept from 1 January
  1583, and it is moved to the day after, handed that same commitment and that same history
- **THEN** nothing is given
- **AND** moving that same day view to the day before gives the day view of Thursday 30 December
  9999, which holds one row named "Vitamins"

#### Scenario: the date one day inside each end of the supported dates moves onto that end

- **WHEN** a day view is formed on Sunday 2 January 1583, from a history that has taken no tick, of
  a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  1583, and it is moved to the day before, handed that same commitment and that same history
- **THEN** the day view moved to is the same day view as one formed on Saturday 1 January 1583 from
  that commitment and that history
- **AND** a day view formed on Thursday 30 December 9999, from a history that has taken no tick, of
  a commitment named "Vitamins" on a schedule listing all seven weekdays, kept from 1 January 1583,
  moved to the day after, is the same day view as one formed on Friday 31 December 9999 from that
  commitment and that history

#### Scenario: the refusal at either end does not depend on what the day view holds

- **WHEN** a day view is formed on Saturday 1 January 1583, from a history that has taken no tick,
  of a commitment named "Run" on a schedule listing Monday and Thursday, kept from 1 January 1583,
  and a second is formed on Friday 31 December 9999, of a commitment named "Vitamins" on a schedule
  listing all seven weekdays, also kept from 1 January 1583, from a history holding a tick for
  "Vitamins" on Friday 31 December 9999
- **THEN** the first holds no rows and gives nothing when moved to the day before
- **AND** the second holds one row saying the commitment is kept and gives nothing when moved to the
  day after

### Requirement: A day screen moves the day it is showing one calendar day either way

A day screen SHALL move the day it is showing one calendar day either way, giving what moving the
day view it holds gives, handed the record the screen holds and the commitments its roster answers
with on the day landed on. A move SHALL be asked of the screen and handed nothing. The today SHALL
NOT move, and every question a day screen asks as of a day SHALL still be asked as of that today.

A day screen SHALL step as far either way as the calendar goes: it MUST NOT stop at the today it
holds, at the earliest day a commitment its roster answers with is kept from, or at any day read off
what the record or the roster holds. A move SHALL NOT read either place again: it SHALL form the day
view from the record as the screen last read it — the reading done when the app was shown, together
with every change kept on the screen since — and from the roster as last read, asked afresh about
the day landed on, and SHALL leave what the screen says about either place exactly as it was. A day
screen not keeping one of them SHALL move like any other and go on saying so.

#### Scenario: a day screen moved to the day before shows the previous day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Journaling" on a schedule listing all seven weekdays, in that order and both kept
  from 1 January 2026, and it is moved to the day before
- **THEN** its day view is the same day view as one formed directly of those two commitments, in
  that order and of one-offs holding nothing, on Sunday 30 August 2026 as of that same day, from a
  history that has taken no tick
- **AND** it holds one row, named "Journaling"

#### Scenario: a day screen moved to the day after shows the next day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Journaling" on a schedule listing all seven weekdays, in that order and both kept
  from 1 January 2026, and it is moved to the day after
- **THEN** its day view is the same day view as one formed directly of those two commitments, in
  that order and of one-offs holding nothing, on Tuesday 1 September 2026 as of that same day, from
  a history that has taken no tick
- **AND** it holds one row, named "Journaling"

#### Scenario: moving a day screen does not change the today it was handed

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day after
- **THEN** its day picker opens on Tuesday 1 September 2026, and it offers the way back to today
- **AND** moving it to the day before makes its day picker open on Monday 31 August 2026, which is
  the day it was handed, and makes it offer no way back

#### Scenario: a day screen moves onto a day that has not arrived and shows it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day after four times
- **THEN** its day view is the same day view as one formed directly of that commitment and of
  one-offs holding nothing, on Friday 4 September 2026 as of that same day, from a history that has
  taken no tick
- **AND** its day picker opens on Friday 4 September 2026

#### Scenario: a day screen moves back to a day before every commitment was kept from and shows no rows

- **WHEN** a day screen is opened as of Thursday 1 January 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day before
- **THEN** its day view holds no rows, Wednesday 31 December 2025 being before the day the commitment
  is kept from
- **AND** moving it to the day after gives back the day view it held when it was opened

#### Scenario: moving a day screen does not read the record again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; a tick for that commitment on Sunday 30 August 2026 is then kept at that place by
  something else; and the day screen is moved to the day before
- **THEN** its day view says the commitment is not kept on Sunday 30 August 2026
- **AND** it says it is keeping a record, exactly as it did before the move

#### Scenario: moving a day screen away and back shows the day it started from

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Journaling" on a schedule listing all seven weekdays, in that order and both kept
  from 1 January 2026, and it is moved to the day after and then to the day before
- **THEN** its day view is the same day view as the one it held when it was opened
- **AND** moving it to the day before and then to the day after gives that same day view again

#### Scenario: a day screen that is not keeping a record moves and goes on saying it is keeping none

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes that
  is not what a record is written as, of a commitment named "Journaling" on a schedule listing all
  seven weekdays, kept from 1 January 2026, and it is moved to the day before
- **THEN** its day view is the same day view as one formed directly of that commitment and of
  one-offs holding nothing, on Sunday 30 August 2026 as of that same day, from a history that has
  taken no tick
- **AND** it says it is not keeping a record

#### Scenario: a day screen that is not keeping a roster moves and goes on saying why

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place holding a roster
  written in a form one later than the form this app writes, holding no commitments, at a record
  place where nothing has been kept, of a commitment named "Journaling" on a schedule listing all
  seven weekdays, kept from 1 January 2026, and it is moved to the day before and then to the day
  after
- **THEN** after the move to the day before, its day view is the same day view as one formed
  directly of no commitments at all and of one-offs holding nothing, on Sunday 30 August 2026 as of
  that same day, from a history that has taken no tick
- **AND** after the move to the day after, its day view is the same day view as one formed directly
  of no commitments at all and of one-offs holding nothing, on Monday 31 August 2026 as of that same
  day, from that same history
- **AND** after each move it says it is not keeping a roster
- **AND** after each move it says the roster was written by a later version of DayByDay
- **AND** after each move its day view holds no rows

#### Scenario: a tick kept on a day screen is still shown after it moves away and back, goes back to today or has that day picked

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; its one row is ticked; and it is moved to the day before and then to the day after
- **THEN** its day view says the commitment is kept on Monday 31 August 2026
- **AND** moved to the day before and then sent back to today, its day view says the same
- **AND** moved to the day before and then with Monday 31 August 2026 picked on its day picker, its
  day view says the same

### Requirement: A day screen goes straight back to the today it was handed

A day screen SHALL go back, in one step and from whatever day it is showing, to the today it was
handed, making the day being shown that today and forming the day view again on it, from the
commitments its roster answers with on that today and the record the screen holds. It SHALL read
neither the record nor the roster again, SHALL leave what the screen says about either of them
alone, and SHALL move the day being shown and never the today.

The day it goes back to SHALL be the today the screen was last handed, and this capability MUST NOT
read a clock to find it. Going back SHALL take no day from the caller and SHALL reach that today and
no other. A day screen already showing its today SHALL be left showing it.

#### Scenario: a day screen moved into the past goes back to today in one step

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Journaling" on a schedule listing all seven weekdays, in that order and both kept
  from 1 January 2026; it is moved to the day before three times; and it is then sent back to today
- **THEN** its day view is the same day view as the one it held when it was opened
- **AND** its day picker opens on Monday 31 August 2026, and it offers no way back to today

#### Scenario: a day screen moved into the future goes back to today in one step

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Journaling" on a schedule listing all seven weekdays, in that order and both kept
  from 1 January 2026; it is moved to the day after three times; and it is then sent back to today
- **THEN** its day view is the same day view as the one it held when it was opened
- **AND** its day picker opens on Monday 31 August 2026, and it offers no way back to today

#### Scenario: a day screen already showing today is left where it is when it is sent back to today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is sent back to today without having been moved
- **THEN** its day view is the same day view as the one it held when it was opened
- **AND** its day picker opens on Monday 31 August 2026, and it offers no way back to today

#### Scenario: a day screen goes back to the today it was last handed rather than the day it opened on

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; the app is then shown again as of Wednesday 2 September 2026; it is moved to the
  day before twice; and it is then sent back to today
- **THEN** its day picker opens on Wednesday 2 September 2026, and it offers no way back to today

#### Scenario: going back to today does not read the record again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day before; a tick for that commitment on Monday 31 August 2026
  is then kept at that place by something else; and it is sent back to today
- **THEN** its day view says the commitment is not kept on Monday 31 August 2026
- **AND** it says it is keeping a record, exactly as it did before

#### Scenario: going back to today does not read the roster again

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept; it
  is moved to the day before; a commitment named "Gym" on that same schedule, kept from that same
  day, is then taken on at that roster place by something else; and it is sent back to today
- **THEN** its day view holds one row, named "Journaling"
- **AND** it says it is keeping a roster, exactly as it did before
- **AND** a day screen of no commitments at all opened as of that same day at a roster place of its
  own holding a roster written in a form one later than the form this app writes, holding no
  commitments, and at a record place of its own where nothing has been kept, moved to the day
  before, with what is at that roster place then removed so that nothing has been kept there, and
  sent back to today, says it is not keeping a roster, says the roster was written by a later
  version of DayByDay, and holds no rows

#### Scenario: a day screen sent back to today draws the commitments its roster had not stopped keeping on that today

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place and stopped as of Sunday 30 August 2026; a day
  screen of no commitments at all is opened at that roster place as of Monday 31 August 2026, at a
  record place where nothing has been kept; it is moved to the day before; and it is sent back to
  today
- **THEN** its day view holds no rows, Monday 31 August 2026 being after the day the commitment was
  kept until
- **AND** before it was sent back, its day view held one row, named "Journaling"

### Requirement: A move with nowhere to go leaves a day screen exactly as it was

A day screen showing 1 January 1583 SHALL be left exactly as it is when moved to the day before, and
one showing 31 December 9999 SHALL be left exactly as it is when moved to the day after. Staying
SHALL be the whole of the answer: the screen SHALL go on showing the day it was showing, holding the
day view it was holding and saying what it was saying about its record, and it MUST NOT report that
the move had nowhere to go.

A day screen SHALL NOT say whether it can move either way. A caller MUST NOT stand a move down on
the strength of a day view a screen says on neither side, and asking for a move that has nowhere to
go SHALL go on being answered by this requirement. Being left as it was SHALL be about the calendar
and about nothing else, depending neither on which commitments the screen was handed, nor on what
its record holds, nor on whether its day view has any rows, nor on which day it was handed as today:
a screen at either end SHALL move normally the other way, and one showing any other date SHALL move
both ways.

#### Scenario: a day screen showing the first supported date is unchanged when it is moved to the day before

- **WHEN** a day screen is opened as of Sunday 2 January 1583, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1
  January 1583; it is moved to the day before; and it is moved to the day before again
- **THEN** its day view is the same day view as one formed directly of that commitment and of
  one-offs holding nothing, on Saturday 1 January 1583 as of that same day, from a history that has
  taken no tick
- **AND** its day picker opens on Saturday 1 January 1583
- **AND** it says it is keeping a record

#### Scenario: a day screen showing the last supported date is unchanged when it is moved to the day after

- **WHEN** a day screen is opened as of Thursday 30 December 9999, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 1583; it is moved to the day after; and it is moved to the day after again
- **THEN** its day view is the same day view as one formed directly of that commitment and of
  one-offs holding nothing, on Friday 31 December 9999 as of that same day, from a history that has
  taken no tick
- **AND** its day picker opens on Friday 31 December 9999
- **AND** it says it is keeping a record

#### Scenario: a day screen at either end of the calendar still moves the other way

- **WHEN** a day screen is opened as of Saturday 1 January 1583, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 1583, and a second day screen is opened the same way as of Friday 31 December 9999
- **THEN** after the first is moved to the day before and then to the day after, its day picker
  opens on Sunday 2 January 1583
- **AND** after the second is moved to the day after and then to the day before, its day picker
  opens on Thursday 30 December 9999

### Requirement: A day screen holds the day view of the day it was handed, formed from the record kept at its place

A day screen SHALL be opened from five things: some commitments, the day it is being opened on, the
place its record is kept at, the place its roster is kept at and the place its one-offs are kept at.
It SHALL hold the day view of that day, of the commitments its roster answers with on it and of the
one-offs held at its one-off place, formed from the history held at the record's place, and SHALL
give that day view back whole and unaltered. The commitments it is opened from SHALL be the ones it
takes on when its roster holds nothing at all, and SHALL NOT be a list it draws.

The today SHALL be given to a day screen and never asked for, this capability reading no clock and
consulting no time zone or locale. A day screen SHALL hold two separate days: the today it was
handed, as of which every question it asks is asked, and the day it is showing, which SHALL begin as
that same today and SHALL be the one a move changes. A day screen MUST NOT keep only one of them. It
SHALL hold the day it is showing until it is moved, a day is picked, or the app is shown again, and
SHALL be moved onto another day by nothing else, neither by time passing nor by a tick made on it;
its today SHALL be replaced only when the app is shown again.

#### Scenario: a day screen opened where nothing has been kept holds the day view of that day with nothing kept

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Run" on a schedule listing Tuesday, Thursday and Sunday, both kept from 1 January
  2026
- **THEN** its day view holds one row, for "Gym"
- **AND** that row says the commitment is not kept

#### Scenario: a day screen opened where a tick was kept holds a day view that says the commitment is kept

- **WHEN** a tick for a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday,
  kept from 1 January 2026, on Monday 31 August 2026 is kept at a place, and a day screen of that
  commitment is then opened at that place as of Monday 31 August 2026
- **THEN** its day view's one row says the commitment is kept

#### Scenario: a day screen holds the day it was handed rather than the day it really is

- **WHEN** a day screen is opened as of Monday 3 January 1583, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 1583
- **THEN** its day view is the same day view as one formed directly of that commitment and of
  one-offs holding nothing, on Monday 3 January 1583 as of that same day, from a history that has
  taken no tick
- **AND** a day screen opened the same way as of Monday 27 December 9999 holds the day view of that
  date instead

#### Scenario: a day screen holds the same day view as one formed directly from the same commitments, day and history

- **WHEN** ticks for a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday
  and for a commitment named "Journaling" on a schedule listing all seven weekdays, both kept from
  1 January 2026, on Monday 31 August 2026 are kept at a place; the "Journaling" tick is then taken
  back; and a day screen of those two commitments, in that order, is opened at that place as of
  Monday 31 August 2026
- **THEN** its day view is the same day view as one formed directly of those two commitments, in
  that order and of one-offs holding nothing, on Monday 31 August 2026 as of that same day, from a
  history holding exactly the remaining tick

### Requirement: A day screen keeps its record at a place that survives the app being closed

A day screen SHALL name the place it keeps its record at, and MUST NOT leave that choice to whatever
draws it. The place SHALL be one whose contents survive the app being closed, being force-quit and
the device being restarted, and are carried in a backup of the device: it SHALL be inside the
directory the platform reserves for an application's own supporting data — `Application Support` —
within a directory belonging to this app, and it SHALL be one file. It MUST NOT be the caches
directory, and MUST NOT be the temporary directory. The place SHALL be the same place every time it
is asked for.

#### Scenario: the place a day screen keeps its record is under Application Support, in a directory of the app's own

- **WHEN** the place a day screen keeps its record at is asked for
- **THEN** it is inside the platform's application-support directory
- **AND** it is one file inside a directory of this app's own within it, rather than directly inside
  it

#### Scenario: the place a day screen keeps its record is neither the caches directory nor the temporary directory

- **WHEN** the place a day screen keeps its record at is asked for
- **THEN** it is not inside the platform's caches directory
- **AND** it is not inside the temporary directory

#### Scenario: the place a day screen keeps its record is the same place every time it is asked

- **WHEN** the place a day screen keeps its record at is asked for twice
- **THEN** the two are the same place

### Requirement: A day screen that cannot read its record draws the day and keeps nothing

Opening a day screen at a place holding something that cannot be read as a record SHALL give a day
screen rather than an error: it SHALL hold the day view of its day formed from a history that has
taken no tick, and SHALL say that it is not keeping a record. Such a screen SHALL take no tick — a
tick made on it MUST NOT be shown as kept, MUST NOT be held in memory to be kept later, and MUST NOT
be kept anywhere else — and SHALL leave what is at the place exactly as it was, not overwritten, not
moved, not emptied. Every way a store can refuse to open SHALL be answered in that one way.

A day screen that is not keeping a record SHALL say which of two things is so: that the record at
its place was written by a later version of DayByDay, or only that it could not be read. It MUST NOT
tell any other reason apart, and MUST NOT say a record was written by a later version when it was
refused for any other reason. A day screen that could read its record SHALL say that it is keeping
one.

#### Scenario: a day screen opened where the record cannot be read still holds the day view of that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday and a commitment named "Run" on a schedule listing Tuesday, Thursday and
  Sunday, both kept from 1 January 2026
- **THEN** its day view holds one row, for "Gym"
- **AND** that row says the commitment is not kept

#### Scenario: a day screen opened where the record cannot be read says it is not keeping one and gives no further reason

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026
- **THEN** it says it is not keeping a record
- **AND** it does not say the record was written by a later version of DayByDay

#### Scenario: a record written in a later form than this app knows makes a day screen that says the record is from a later version

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a record written
  in a form one later than the form this app writes, holding no ticks, of a commitment named "Gym"
  on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026
- **THEN** it says it is not keeping a record
- **AND** it says the record was written by a later version of DayByDay
- **AND** its day view holds one row, for "Gym", saying the commitment is not kept

#### Scenario: a day screen opened where the record can be read says it is keeping one

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026
- **THEN** it says it is keeping a record
- **AND** a day screen opened at a place where a tick has been kept says the same

#### Scenario: ticking a row on a day screen that is not keeping a record changes nothing and keeps nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, and its one row is ticked
- **THEN** its day view still says the commitment is not kept on that date
- **AND** it still says it is not keeping a record

#### Scenario: a day screen opened where the record cannot be read leaves what is at the place as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, and its one row is ticked
- **THEN** the content at that place is byte-for-byte what it was before the screen was opened

#### Scenario: ticking a row on a day screen holding a record from a later version keeps nothing and leaves the record as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a record written
  in a form one later than the form this app writes, holding no ticks, of a commitment named "Gym"
  on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is
  ticked
- **THEN** its day view still says the commitment is not kept on that date
- **AND** it still says the record was written by a later version of DayByDay
- **AND** the content at that place is byte-for-byte what it was before the screen was opened

#### Scenario: a tick made on a day screen that cannot read its record is not kept once the record can be read

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday and one named "Run" on a schedule listing all seven days, in that order,
  both kept from 1 January 2026; the row for "Gym" is ticked; what is at that place is then removed,
  so that nothing has been kept there; the app is shown again as of Monday 31 August 2026; and the
  row for "Run" is then ticked
- **THEN** it says it is keeping a record
- **AND** its day view says "Gym" is not kept on that date and "Run" is kept on that date
- **AND** a day screen of those two commitments opened afterwards at that place as of that same day
  says the same

#### Scenario: a day screen whose record place cannot be opened for another reason answers as one that cannot read its record

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place that is a directory
  holding nothing rather than a file, of a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, and its one row is ticked
- **THEN** it says it is not keeping a record
- **AND** it does not say the record was written by a later version of DayByDay
- **AND** its day view holds one row, for "Gym", saying the commitment is not kept
- **AND** that place is still a directory holding nothing

### Requirement: A day screen takes on the commitments it was handed when its roster holds nothing at all

A day screen SHALL be handed some commitments and SHALL take them on, in the order handed, exactly
when the roster it has just read holds nothing at all. It SHALL keep them at its roster place before
drawing from them. A roster holding anything at all SHALL be left exactly as it is, and the
commitments handed in SHALL NOT be taken on again: a roster every one of whose commitments has been
stopped still holds them, and a roster emptied — by deleting its last commitment, by erasing every
commitment a stored roster held removed, or by restoring a copy of an emptied roster — is not a
roster holding nothing at all; neither SHALL be written over. Only a roster place where nothing has
been kept, or one holding a roster given nothing, SHALL be given the commitments handed in.

A day screen that could not read its roster SHALL take nothing on and SHALL leave that place exactly
as it was. One that could read its roster but could not keep what it was handed SHALL hold a roster
holding nothing and no rows, and SHALL say it is not keeping a roster.

#### Scenario: a day screen opened where no roster has been kept takes on the commitments it was handed

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place and a record place
  where nothing has been kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday
  and Saturday and a commitment named "Journaling" on a schedule listing all seven weekdays, in that
  order and both kept from 1 January 2026
- **THEN** its day view holds two rows, named "Gym" and then "Journaling"
- **AND** a roster store opened afterwards at that roster place reads back those two commitments, in
  that order

#### Scenario: a day screen opened a second time does not take the commitments on again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place and a record place
  where nothing has been kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday
  and Saturday and a commitment named "Journaling" on a schedule listing all seven weekdays, in that
  order and both kept from 1 January 2026; "Gym" is then stopped at that roster place as of Sunday
  30 August 2026 by something else; and a second day screen of those same two commitments is opened
  at those same two places as of Monday 31 August 2026
- **THEN** the second day screen's day view holds one row, named "Journaling"
- **AND** a roster store opened afterwards at that roster place reads back one commitment and holds
  no second copy of either

#### Scenario: a day screen opened on a roster whose commitments have all been stopped takes nothing on

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place and stopped as of Sunday 30 August 2026; and a day
  screen of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  that same day, is opened at that roster place as of Monday 31 August 2026, at a record place where
  nothing has been kept
- **THEN** its day view holds no rows
- **AND** a roster store opened afterwards at that roster place holds a roster that is the same
  roster as one given "Journaling" once and asked to stop keeping it as of Sunday 30 August 2026

#### Scenario: a day screen that cannot read its roster takes nothing on and leaves what is at the place as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place holding a run of
  bytes that is not what a roster is written as, at a record place where nothing has been kept, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026
- **THEN** the content at that roster place is byte-for-byte what it was before the screen was opened
- **AND** its day view holds no rows

#### Scenario: a day screen that could not keep the commitments it was handed says it is not keeping a roster

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place where nothing can be
  written — a path beneath an existing ordinary file — at a record place where nothing has been kept,
  of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1 January
  2026
- **THEN** it says it is not keeping a roster
- **AND** its day view holds no rows
- **AND** it says it is keeping a record

#### Scenario: a day screen shown again on a roster that holds nothing takes the commitments on again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place and a record place
  where nothing has been kept, of a commitment named "Journaling" on a schedule listing all seven
  weekdays, kept from 1 January 2026; what is at its roster place is then replaced by a roster store
  that has been given no commitment; and the app is shown again as of Monday 31 August 2026
- **THEN** its day view holds one row, named "Journaling"
- **AND** a roster store opened afterwards at that roster place reads back that one commitment

#### Scenario: a day screen opened on a roster whose commitments have all been removed takes nothing on

- **WHEN** a roster written in the form used before a commitment could be deleted is at a roster
  place, whose one commitment, named "Journaling" on a schedule listing all seven weekdays and kept
  from 1 January 2026, is held removed and kept until Sunday 30 August 2026; and a day screen of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from that same
  day, is opened at that roster place as of Monday 31 August 2026, at a record place where nothing
  has been kept
- **THEN** its day view holds no rows
- **AND** the content at that roster place is byte-for-byte what it was before the screen was opened
- **AND** "Gym" is not at that roster place

#### Scenario: a day screen opened on a roster whose last commitment was deleted takes nothing on

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place and deleted there; and a day screen of a commitment
  named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from that same day, is
  opened at that roster place as of Monday 31 August 2026, at a record place where nothing has been
  kept, and then shown again as of Tuesday 1 September 2026
- **THEN** its day view holds no rows
- **AND** a roster store opened afterwards at that roster place reads back nothing it keeps and
  nothing it has stopped, and "Gym" is not at that roster place

### Requirement: A day screen keeps its roster at its own place, beside its record

A day screen SHALL name the place it keeps its roster at, and MUST NOT leave that choice to whatever
draws it. The place SHALL be inside the directory the platform reserves for an application's own
supporting data — `Application Support` — within a directory belonging to this app, and it SHALL be
one file. Its contents SHALL survive the app being closed, being force-quit and the device being
restarted, and SHALL be carried in a backup of the device. It MUST NOT be the caches directory and
MUST NOT be the temporary directory. It SHALL be the same place every time it is asked for, and it
SHALL NOT be the place the day screen keeps its record at.

#### Scenario: the place a day screen keeps its roster is under Application Support, in a directory of the app's own

- **WHEN** the place a day screen keeps its roster at is asked for
- **THEN** it is inside the platform's application-support directory
- **AND** it is one file inside a directory of this app's own within it, rather than directly inside
  it

#### Scenario: the place a day screen keeps its roster is neither the caches directory nor the temporary directory

- **WHEN** the place a day screen keeps its roster at is asked for
- **THEN** it is not inside the platform's caches directory
- **AND** it is not inside the temporary directory

#### Scenario: the place a day screen keeps its roster is the same place every time it is asked

- **WHEN** the place a day screen keeps its roster at is asked for twice
- **THEN** the two are the same place

#### Scenario: the place a day screen keeps its roster is not the place it keeps its record

- **WHEN** the place a day screen keeps its roster at and the place it keeps its record at are both
  asked for
- **THEN** the two are different places

### Requirement: A day screen that cannot read its roster draws the day and no rows

A day screen opened where the roster cannot be read SHALL still be a day screen: it SHALL hold no
rows, SHALL say it is not keeping a roster, and SHALL leave the place exactly as it was, not written
over with the commitments it was handed. It SHALL say which of two things is so: the roster was
written by a later version of DayByDay, or it only could not be read. It MUST NOT tell another
reason apart or name a later version for any other refusal.

What a day screen says about its roster SHALL be read off the roster's place and what it says about
its record off the record's, neither off the other, and it may be keeping one and not the other. A
day screen that could read its roster SHALL say so; one that could not SHALL say its day just the
same.

#### Scenario: a day screen opened where the roster cannot be read holds no rows and says it is not keeping one

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place holding a run of
  bytes that is not what a roster is written as, at a record place where nothing has been kept, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026
- **THEN** its day view holds no rows
- **AND** it says it is not keeping a roster
- **AND** it does not say the roster was written by a later version of DayByDay

#### Scenario: a roster written in a later form than this app knows makes a day screen that says the roster is from a later version

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place holding a roster
  written in a form one later than the form this app writes, holding no commitments, at a record place
  where nothing has been kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026
- **THEN** it says it is not keeping a roster
- **AND** it says the roster was written by a later version of DayByDay
- **AND** its day view holds no rows

#### Scenario: a day screen opened where the roster can be read says it is keeping one

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place and a record place
  where nothing has been kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026
- **THEN** it says it is keeping a roster
- **AND** a day screen opened at a roster place where a commitment has already been taken on says the
  same

#### Scenario: a day screen that cannot read its roster still says the day and goes on keeping its record

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place holding a run of
  bytes that is not what a roster is written as, at a record place where nothing has been kept, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026
- **THEN** it says the day is "Mon"
- **AND** it says it is keeping a record
- **AND** it says it is not keeping a roster

#### Scenario: a day screen that cannot read its record still draws the commitments its roster keeps

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and then one
  named "Journaling" on a schedule listing all seven weekdays, both kept from 1 January 2026, are
  taken on at a roster place; and a day screen of no commitments at all is opened at that roster place
  as of Monday 31 August 2026, at a record place holding a run of bytes that is not what a record is
  written as
- **THEN** its day view holds two rows, named "Gym" and then "Journaling", neither saying its
  commitment is kept
- **AND** it says it is not keeping a record
- **AND** it says it is keeping a roster

#### Scenario: a day screen whose roster place cannot be opened for another reason does not say the roster is from a later version

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place that is a directory
  holding nothing rather than a file, at a record place where nothing has been kept, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026
- **THEN** it says it is not keeping a roster
- **AND** it does not say the roster was written by a later version of DayByDay

### Requirement: A row offers the number entry its commitment takes, and offers none for a day that has not arrived

A row asked as of a calendar date SHALL offer either exactly one number entry or nothing at all, and
the entry SHALL be for its commitment on the day view's date. It SHALL offer nothing when its
commitment's kind is not a number, and nothing when the day view's date is later than the day it is
asked as of, whatever that day already holds. It SHALL offer nothing where a shift took its due
day from the day view's date, as *A day view holds a row for a day a shift took a due day from, and that row offers nothing*
says, and SHALL otherwise offer the entry for its own date and any earlier one, however much
earlier.

A row SHALL offer at most one of a tick, a number entry, a note entry and a total entry, and never
two; the kind its commitment declares decides which. Whether a row offers an entry SHALL NOT depend
on what the history says. The day a row is asked as of SHALL be given to it and MUST NOT be read
from a clock or a locale.

#### Scenario: a row offers the number entry for its commitment on the date the day view is of

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is asked as of
  Monday 31 August 2026
- **THEN** the day view holds one row named "Weight"
- **AND** that row offers a number entry

#### Scenario: a row for a commitment whose kind is not a number offers no number entry

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Gym" of the tick kind, one named "Journal" of the note kind and one named
  "Water" of the total kind with a target of 120, all three on a schedule listing Monday,
  Wednesday and Saturday and all kept from 1 January 2026, and each of its rows is asked as of
  Monday 31 August 2026
- **THEN** the day view holds three rows, named "Gym", "Journal" and "Water"
- **AND** none of them offers a number entry
- **AND** a row for a commitment alike in every way but of the number kind with no range, asked as
  of that same day, offers one

#### Scenario: a row offers a tick or a number entry and never both

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Gym" of the tick kind and a commitment named "Weight" of the number kind
  with a range of 40 to 150, both on a schedule listing Monday, Wednesday and Saturday and both
  kept from 1 January 2026, and both its rows are asked as of Monday 31 August 2026
- **THEN** the row named "Gym" offers a tick and no number entry
- **AND** the row named "Weight" offers a number entry and no tick
- **AND** a row for a commitment alike in every way but of the note kind, asked as of that same
  day, offers neither of them
- **AND** a row for one alike in every way but of the total kind with a target of 120 offers neither
  of them either

#### Scenario: a row for a date later than the day it is asked as of offers no number entry

- **WHEN** a day view is formed on Wednesday 2 September 2026, from a history that has taken no
  record, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a
  schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is
  asked as of Monday 31 August 2026
- **THEN** the day view holds one row named "Weight"
- **AND** that row offers no number entry
- **AND** it offers no tick either

#### Scenario: a row for a date later than the day it is asked as of offers no number entry even where the day holds a number

- **WHEN** a day view is formed on Wednesday 2 September 2026, of a commitment named "Weight" of
  the number kind with a range of 40 to 150, on a schedule listing Monday, Wednesday and Saturday,
  kept from 1 January 2026, from a history holding a number of 70.5 for that commitment on that
  date, and its one row is asked as of Monday 31 August 2026
- **THEN** that row says the commitment is kept
- **AND** it offers no number entry

#### Scenario: a row for a date earlier than the day it is asked as of offers the number entry

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is asked as of
  Saturday 5 September 2026
- **THEN** the row offers a number entry

#### Scenario: a row offers the number entry whether or not the day is already kept

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Weight"
  of the number kind with a range of 40 to 150, on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, the first from a history that has taken no record and the
  second from a history holding a number of 70.5 for that commitment on that date, and each one's
  row is asked as of that same day
- **THEN** the first row says the commitment is not kept and the second says it is
- **AND** both offer a number entry

### Requirement: A number entry says the range its commitment takes and the number the day already holds

A number entry SHALL say three things and no others: the number the history the day view was formed
from holds for that commitment on that date, or no number where it holds none; the range the
commitment declares, as a hint where the entry is typed and as its values where it is chosen, or no
hint where it declares none; and its starting number, or none.

The hint SHALL be the lowest bound the commitment declares, an en dash, and the highest — "40–150"
for 40 to 150 — in this package's own words and no locale's, each bound said as given, no
digit added or dropped. The number SHALL be the one the `record` capability answers for that
commitment on that date, MUST NOT be recomputed here, and SHALL be none where the history has had it
taken back. A row SHALL NOT say the number itself.

#### Scenario: a number entry says the range its commitment declares as a hint

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Weight" of the number kind with a range of 40 to 150 and a commitment
  named "Sleep" of the number kind with a range of 0 to 24, both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, and both its rows are asked as of that
  same day
- **THEN** the entry the first row offers says the hint "40–150"
- **AND** the entry the second row offers says the hint "0–24"
- **AND** the entry of a row for a commitment alike in every way but with a range of 40.5 to
  150.25 says the hint "40.5–150.25"

#### Scenario: a number entry of a commitment that declares no range says no hint

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Weight" of the number kind with no range, on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, and its one row is asked as of that same day
- **THEN** the entry that row offers says no hint

#### Scenario: a number entry says the number the history holds for that commitment on that date

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Weight" of the
  number kind with a range of 40 to 150, on a schedule listing Monday, Wednesday and Saturday,
  kept from 1 January 2026, from a history holding a number of 70.5 for that commitment on that
  date, and its one row is asked as of that same day
- **THEN** the entry that row offers says the number 70.5
- **AND** it says 70.5 exactly, not 70 and not 71

#### Scenario: a number entry says no number where the day holds none

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Weight"
  of the number kind with a range of 40 to 150, on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, the first from a history that has taken no record and the
  second from a history a number of 70.5 for that commitment on that date was added to and then
  taken back from, and each one's row is asked as of that same day
- **THEN** the entry the first row offers says no number
- **AND** the entry the second row offers says no number

#### Scenario: a row for a number commitment holding a number says its name, its rhythm and that the day is kept

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Weight" of the
  number kind with a range of 40 to 150, on a schedule listing Monday, Wednesday and Saturday,
  kept from 1 January 2026, from a history holding a number of 70.5 for that commitment on that
  date
- **THEN** the day view holds one row named "Weight"
- **AND** that row says "Mon, Wed, Sat"
- **AND** it says the commitment is kept
- **AND** a row of a day view formed the same way but from a history holding a number of 71
  instead says all three of those things identically

### Requirement: A day screen reads what an entry is committed with as a number, as a take-back, or as neither

A day screen SHALL read what is committed in a number entry as exactly one of three things: a
number, a take-back, or a value that is not a number. It MUST NOT consult the device's locale,
region or keyboard. Blank space around what is committed SHALL be disregarded before it is read, and
SHALL mean whatever the `record` capability means by it, decided neither again here nor differently
for a note entry; a character of no width is not blank space.

What holds nothing once blank space is disregarded SHALL be a take-back, and nothing else SHALL be
one. It SHALL be a number when it holds, in this order and nothing else, an optional minus sign,
then digits and at most one decimal separator with at least one digit among them; the separator
SHALL be a full stop or a comma, read alike, and the number SHALL be exactly what those digits say.
Up to thirty-eight significant digits SHALL be kept, counted from the first digit that is not a zero
to the last that is not a zero; text saying more, or a number too large or too near zero to hold,
MUST NOT be rounded, shortened or fitted to what can be held. Everything else SHALL be a value that
is not a number: two separators, a separator with no digit beside it, a sign anywhere but the front,
an exponent, letters or spaces among the digits, a character of no width anywhere in it, a digit
that is not one of the ten this package reads, and digits saying a number that cannot be kept
exactly. Such a value SHALL keep nothing, take nothing back, and leave the day exactly as it was.

#### Scenario: a number typed with a full stop is entered exactly as it was typed

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with no range, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and "70.5" is committed on its one row
- **THEN** the entry the row the day screen then holds offers says the number 70.5
- **AND** committing "0.000001" and then "98765432109876543210.5" on that row leaves it saying
  each of those numbers in turn, digit for digit

#### Scenario: a number typed with a comma is entered as the same number as one typed with a full stop

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and "70,5" is committed on its
  one row
- **THEN** the entry the row the day screen then holds offers says the number 70.5

#### Scenario: a number typed with leading zeros or a trailing separator is entered as the number it says

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with no range, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and "0000070.50" is committed on its
  one row
- **THEN** the entry the row the day screen then holds offers says the number 70.5
- **AND** committing "70." on that row leaves it saying the number 70
- **AND** committing " 70.5 " on that row leaves it saying the number 70.5

#### Scenario: a negative number is entered where the commitment declares no range

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Balance" of the number kind with no range, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and "-12.75" is committed on its one
  row
- **THEN** the entry the row the day screen then holds offers says the number -12.75
- **AND** the day view says the commitment is kept on that date

#### Scenario: an entry committed empty takes the number back, and one holding nothing but space does the same

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150 and a
  commitment named "Sleep" of the number kind with a range of 0 to 24, both on a schedule listing
  Monday, Wednesday and Saturday and both kept from 1 January 2026; "70.5" is committed on the
  first row and "8" on the second; and then nothing at all is committed on the first row and two
  spaces on the second
- **THEN** the day screen's day view says neither commitment is kept on that date
- **AND** the entry each of its rows offers says no number

#### Scenario: an entry committed with line breaks alone takes the number back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "70.5" is committed on its one
  row; and a text of three line breaks is then committed on the row it then holds
- **THEN** the day screen's day view says the commitment is not kept on that date
- **AND** the entry its row offers says no number
- **AND** the day screen tells nothing on any row
- **AND** committing "70.5" again and then a text of one tab followed by one line break leaves it
  saying no number too
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: an entry committed with a zero-width space alone keeps nothing and takes nothing back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "70.5" is committed on its one
  row; and a text of one zero-width space is then committed on the row it then holds
- **THEN** the entry the row the day screen then holds offers says the number 70.5
- **AND** the day view says the commitment is kept on that date
- **AND** the day screen tells, on that row, that it is not a number
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: a value that is not a number keeps nothing and takes nothing back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with no range, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026; "70.5" is committed on its one row;
  and each of "1.2.3", ".", "-", "12abc", "1e3", "7-0" and "٧٠" is then committed in turn on the
  row it then holds
- **THEN** the entry the row the day screen then holds offers says the number 70.5 after every one
  of them
- **AND** the day view says the commitment is kept on that date
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: a number of as many digits as can be kept is entered exactly

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with no range, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and a whole number of thirty-eight
  nines is committed on its one row
- **THEN** the entry the row the day screen then holds offers says that number, digit for digit
- **AND** the day view says the commitment is kept on that date
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: a number too long to be kept exactly keeps nothing and takes nothing back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with no range, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026; "70.5" is committed on its one row; and
  a whole number of thirty-nine nines, a whole number of two hundred ones, and a number whose only
  digit that is not a zero is at the hundred-and-twenty-ninth place after the point are each then
  committed in turn on the row it then holds
- **THEN** the entry the row the day screen then holds offers says the number 70.5 after every one
  of them
- **AND** the day screen tells, on that row, that it is not a number
- **AND** the day view says the commitment is kept on that date
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: a number whose zeros lie outside its significant digits is entered exactly

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with no range, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and a whole number written as a one
  followed by fifty zeros is committed on its one row
- **THEN** the entry the row the day screen then holds offers says that number, digit for digit
- **AND** committing a number whose only digit that is not a zero is a one at the fifty-first place
  after the point leaves it saying that number, digit for digit
- **AND** committing a whole number written as thirty-eight nines followed by ten zeros leaves it
  saying that number, digit for digit

#### Scenario: a number too large to hold keeps nothing and takes nothing back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with no range, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026; "70.5" is committed on its one row; and
  a whole number written as a one followed by two hundred zeros is then committed on the row it
  then holds
- **THEN** the entry the row the day screen then holds offers says the number 70.5
- **AND** the day screen tells, on that row, that it is not a number
- **AND** the day view says the commitment is kept on that date

#### Scenario: a number with spaces among its digits keeps nothing and takes nothing back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with no range, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026; "70.5" is committed on its one row; and
  each of "7 0", "1 000" and "70. 5" is then committed in turn on the row it then holds
- **THEN** the entry the row the day screen then holds offers says the number 70.5 after every one
  of them
- **AND** the day screen tells, on that row, that it is not a number
- **AND** the day view says the commitment is kept on that date

### Requirement: A row offers the note entry its commitment takes, and offers none for a day that has not arrived

A row asked as of a calendar date SHALL offer either exactly one note entry or nothing at all, and
the entry SHALL be for its commitment on the day view's date. It SHALL offer nothing when its
commitment's kind is not a note, and nothing when the day view's date is later than the day it is
asked as of, whatever that day already holds. It SHALL offer nothing where a shift took its due
day from the day view's date, as *A day view holds a row for a day a shift took a due day from, and that row offers nothing*
says, and SHALL otherwise offer the entry for its own date and any earlier one, however much
earlier.

A row offers at most one of a tick, a number entry, a note entry and a total entry, as the
requirement on the number entry a row offers states. Whether a row offers an entry SHALL NOT depend
on what the history says. The day a row is asked as of SHALL be given to it and MUST NOT be read
from a clock or a locale.

#### Scenario: a row offers the note entry for its commitment on the date the day view is of

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, and its one row is asked as of Monday 31 August 2026
- **THEN** the day view holds one row named "Journal"
- **AND** that row offers a note entry

#### Scenario: a row for a commitment whose kind is not a note offers no note entry

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Gym" of the tick kind, one named "Weight" of the number kind with a range
  of 40 to 150 and one named "Water" of the total kind with a target of 120, all three on a schedule
  listing Monday, Wednesday and Saturday and all kept from 1 January 2026, and each of its rows is
  asked as of Monday 31 August 2026
- **THEN** the day view holds three rows, named "Gym", "Weight" and "Water"
- **AND** none of them offers a note entry
- **AND** a row for a commitment alike in every way but of the note kind, asked as of that same day,
  offers one

#### Scenario: a row offers a tick, a number entry or a note entry and never two of them

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Gym" of the tick kind, a commitment named "Weight" of the number kind with
  a range of 40 to 150 and a commitment named "Journal" of the note kind, all on a schedule listing
  Monday, Wednesday and Saturday and all kept from 1 January 2026, and all three of its rows are
  asked as of Monday 31 August 2026
- **THEN** the row named "Gym" offers a tick and neither a number entry nor a note entry
- **AND** the row named "Weight" offers a number entry and neither a tick nor a note entry
- **AND** the row named "Journal" offers a note entry and neither a tick nor a number entry
- **AND** a row for a commitment alike in every way but of the total kind with a target of 120,
  asked as of that same day, offers none of those three

#### Scenario: a row for a date later than the day it is asked as of offers no note entry

- **WHEN** a day view is formed on Wednesday 2 September 2026, from a history that has taken no
  record, of a commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026, and its one row is asked as of Monday 31 August 2026
- **THEN** the day view holds one row named "Journal"
- **AND** that row offers no note entry
- **AND** it offers neither a tick nor a number entry either

#### Scenario: a row for a date later than the day it is asked as of offers no note entry even where the day holds a note

- **WHEN** a day view is formed on Wednesday 2 September 2026, of a commitment named "Journal" of
  the note kind, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026,
  from a history holding a note of "Ran 8k." for that commitment on that date, and its one row is
  asked as of Monday 31 August 2026
- **THEN** that row says the commitment is kept
- **AND** it offers no note entry

#### Scenario: a row for a date earlier than the day it is asked as of offers the note entry

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, and its one row is asked as of Saturday 5 September 2026
- **THEN** the row offers a note entry

#### Scenario: a row offers the note entry whether or not the day is already kept

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Journal"
  of the note kind, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026,
  the first from a history that has taken no record and the second from a history holding a note of
  "Ran 8k." for that commitment on that date, and each one's row is asked as of that same day
- **THEN** the first row says the commitment is not kept and the second says it is
- **AND** both offer a note entry

### Requirement: A day screen reads what is committed in a note entry as a note or as a take-back

A day screen SHALL read what is committed in a note entry as exactly one of two things: a note, or a
take-back. It SHALL be a take-back when it says nothing — the empty text, and any text made only of
blank space — and a note otherwise. Blank space SHALL mean whatever the `record` capability means by
it, and this capability SHALL NOT decide it a second time: spaces, tabs and line breaks alike.

Blank space at the start and end of what is committed SHALL be disregarded before the note is
formed, and everything between the first and last character that is not blank space SHALL be kept
exactly as written, line breaks, tabs and runs of spaces among them. This reading SHALL NOT be the
number entry's, and neither SHALL be applied to the other; what the two share is what counts as
blank space.

#### Scenario: a note committed with space around it is kept without that space and unchanged within it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026, and a text of two spaces, then "Ran 8k.", then a line
  break, then "Knee held up.", then a line break and two spaces, is committed on its one row
- **THEN** the entry the row the day screen then holds offers says "Ran 8k." then a line break then
  "Knee held up.", and nothing else
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: a note committed with space inside it keeps every character of that space

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026, and the text "Monday" followed by two line breaks, three
  spaces, a tab and "Tuesday" is committed on its one row
- **THEN** the entry the row the day screen then holds offers says exactly that text, character for
  character

#### Scenario: an entry committed empty takes the note back, and one holding nothing but blank space does the same

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind and a commitment named "Sleep" of the note
  kind, both on a schedule listing Monday, Wednesday and Saturday and both kept from 1 January 2026;
  "Ran 8k." is committed on the first row and "Slept badly." on the second; and then nothing at all
  is committed on the first row and two spaces on the second
- **THEN** the day screen's day view says neither commitment is kept on that date
- **AND** the entry each of its rows offers says no note

#### Scenario: an entry committed with line breaks alone takes the note back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026; "Ran 8k." is committed on its one row; and a text of three
  line breaks is then committed on the row it then holds
- **THEN** the day screen's day view says the commitment is not kept on that date
- **AND** the entry its row offers says no note
- **AND** committing "Ran 8k." again and then a text of one tab followed by one line break leaves it
  saying no note too
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: a note of one visible character among blank space is written rather than taken back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026, and a text of a line break, two spaces, a full stop, a tab
  and a line break is committed on its one row
- **THEN** the day screen's day view says the commitment is kept on that date
- **AND** the entry its row offers says the note "."

#### Scenario: a note of any length, any script and any number of lines is entered whole

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026, and each of a text of a hundred thousand characters, the
  text "שלום עולם", a text of one emoji and a text of twenty lines is committed in turn on the row
  the screen then holds
- **THEN** the entry the row offers says each of them in turn, character for character
- **AND** the day view says the commitment is kept on that date after every one of them
- **AND** a day screen opened afterwards at the same place as of the same day says the same

### Requirement: A row offers the total entry its commitment takes, and offers none for a day that has not arrived

A row SHALL offer, when asked as of a calendar date, either one total entry or nothing at all, and
that entry SHALL be the one for its commitment on the date its day view is of. The row SHALL offer
nothing where its commitment's kind is not a total, and nothing where its day view's date is later
than the day it is asked as of, whatever additions that day holds, and nothing where a shift took
its due day from that date, as *A day view holds a row for a day a shift took a due day from, and that row offers nothing*
says. Where none of the three holds it SHALL offer the entry, on its own date and on any earlier
one. Whether it offers one SHALL NOT depend on
the history. A row SHALL offer at most one entry kind, as *A row offers the number entry its
commitment takes, and offers none for a day that has not arrived* requires. The day it is asked as
of SHALL be given to it and MUST NOT be read from a clock.

#### Scenario: a row offers the total entry for its commitment on the date the day view is of

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Protein" of the total kind with a target of 120, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is asked as of Monday
  31 August 2026
- **THEN** the day view holds one row named "Protein"
- **AND** that row offers a total entry

#### Scenario: a row for a commitment whose kind is not a total offers no total entry

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Gym" of the tick kind, one named "Weight" of the number kind with a range
  of 40 to 150 and one named "Journal" of the note kind, all three on a schedule listing Monday,
  Wednesday and Saturday and all kept from 1 January 2026, and each of its rows is asked as of Monday
  31 August 2026
- **THEN** the day view holds three rows, named "Gym", "Weight" and "Journal"
- **AND** none of them offers a total entry
- **AND** a row for a commitment alike in every way but of the total kind with a target of 120, asked
  as of that same day, offers one

#### Scenario: a row offers a tick, a number entry, a note entry or a total entry and never two of them

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Gym" of the tick kind, one named "Weight" of the number kind with a range
  of 40 to 150, one named "Journal" of the note kind and one named "Protein" of the total kind with
  a target of 120, all on a schedule listing Monday, Wednesday and Saturday and all kept from
  1 January 2026, and all four of its rows are asked as of Monday 31 August 2026
- **THEN** the row named "Gym" offers a tick and none of the three entries
- **AND** the row named "Weight" offers a number entry and nothing else of the four
- **AND** the row named "Journal" offers a note entry and nothing else of the four
- **AND** the row named "Protein" offers a total entry and nothing else of the four

#### Scenario: a row for a date later than the day it is asked as of offers no total entry

- **WHEN** a day view is formed on Wednesday 2 September 2026, from a history that has taken no
  record, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is asked as of
  Monday 31 August 2026
- **THEN** the day view holds one row named "Protein"
- **AND** that row offers no total entry
- **AND** it offers no tick, no number entry and no note entry either

#### Scenario: a row for a date later than the day it is asked as of offers no total entry even where the day holds additions

- **WHEN** a day view is formed on Wednesday 2 September 2026, of a commitment named "Protein" of
  the total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 January 2026, from a history holding additions of 30 and 90 for that commitment on that
  date, and its one row is asked as of Monday 31 August 2026
- **THEN** that row says the commitment is kept
- **AND** it offers no total entry

#### Scenario: a row for a date earlier than the day it is asked as of offers the total entry

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Protein" of the total kind with a target of 120, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is asked as of Saturday
  5 September 2026
- **THEN** the row offers a total entry

#### Scenario: a row offers the total entry whether or not the day is already kept

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Protein"
  of the total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 January 2026, the first from a history holding an addition of 30 for that commitment on that
  date and the second from a history holding one of 120, and each one's row is asked as of that same
  day
- **THEN** the first row says the commitment is not kept and the second says it is
- **AND** both offer a total entry

### Requirement: A row offers taking back its day's last addition, and offers none where the day holds none

A row SHALL offer, when asked as of a calendar date, taking its day's last addition back, exactly
where two things hold: it offers a total entry as of that day, and the day it is for holds at least
one addition. Where either fails it SHALL offer no such thing. The take-back SHALL be a second thing
the row offers, beside the entry, and MUST NOT be the entry's own gesture. Whether the day holds an
addition SHALL be read off the day's sum being above zero, and this capability SHALL NOT ask for any
addition but the day's last. A row that offers no take-back MUST NOT be hidden, MUST NOT be drawn as
kept, and MUST NOT be given some other act in its place; it offers a total entry like every other
total row and says its name, its rhythm and whether the day is kept.

#### Scenario: a row whose day holds an addition offers taking the last one back

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Protein" of the
  total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, from a history holding an addition of 30 for that commitment on that date, and its
  one row is asked as of that same day
- **THEN** that row offers taking its day's last addition back
- **AND** a row of a day view formed the same way but from a history holding additions of 120 and 30
  offers it too, though that day is kept and past its target

#### Scenario: a row whose day holds no addition offers no take-back

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Protein"
  of the total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 January 2026, the first from a history that has taken no record and the second from a
  history an addition of 30 for that commitment on that date was added to and then taken back from,
  and each one's row is asked as of that same day
- **THEN** neither row offers taking its day's last addition back
- **AND** both offer a total entry

#### Scenario: a row for a commitment whose kind is not a total offers no take-back

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Gym" of the tick
  kind, one named "Weight" of the number kind with a range of 40 to 150 and one named "Journal" of
  the note kind, all three on a schedule listing Monday, Wednesday and Saturday and all kept from
  1 January 2026, from a history holding a tick for "Gym", a number of 70.5 for "Weight" and a note
  holding "Ran 8k." for "Journal", all on that date, and each of its rows is asked as of that same
  day
- **THEN** none of the three rows offers taking its day's last addition back

#### Scenario: a row for a date later than the day it is asked as of offers no take-back

- **WHEN** a day view is formed on Wednesday 2 September 2026, of a commitment named "Protein" of
  the total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 January 2026, from a history holding an addition of 30 for that commitment on that date,
  and its one row is asked as of Monday 31 August 2026
- **THEN** that row offers no take-back
- **AND** the same row asked as of Wednesday 2 September 2026 offers one

#### Scenario: a row goes on offering the take-back while the day still holds an addition

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Protein" of the
  total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, from a history holding additions of 30 and 90 for that commitment on that date;
  that day's last addition is taken back from that history; and a day view is formed again from the
  history as it now stands
- **THEN** the row of the day view formed again offers taking its day's last addition back
- **AND** its entry says "30 of 120"
- **AND** a day view formed again after that day's last addition is taken back once more offers no
  take-back, and its entry says "0 of 120"

### Requirement: A day screen reads what is committed in a total entry as an amount to add, as nothing at all, or as a value it refuses

A day screen SHALL read what is committed in a total entry as one of three things, none a take-back:
an amount to add, nothing, or a value it refuses. A commit saying nothing — empty text, or blank
space only — SHALL keep nothing, refuse nothing and be told of nothing. Blank space SHALL mean what
`record` means by it and SHALL be disregarded at both ends; what is left SHALL be read as a decimal
number exactly as a number entry's commit is read. Any other commit SHALL be refused, keep nothing,
and be told on the row: "Not a number" where what is left does not read as one, "Must be more than
0" where it is not above zero, and "Too large to add" where it would take the day's sum, as
arithmetic gives it, past thirty-eight significant digits. No further cause SHALL be named.

#### Scenario: an amount committed with space around it is added

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and a text of two spaces, then
  "30", then a line break, is committed on its one row
- **THEN** the entry the row the day screen then holds offers says "30 of 120"
- **AND** the day screen tells nothing on any row

#### Scenario: an amount typed with a comma is added as the same amount as one typed with a full stop

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and "45,5" is committed on its
  one row
- **THEN** the entry the row the day screen then holds offers says "45.5 of 120"
- **AND** committing "0000030.50" on the row it then holds leaves it saying "76 of 120"

#### Scenario: an amount of zero or below is refused and told on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "30" is committed on its one
  row; and "0" is then committed on the row it then holds
- **THEN** the entry the row the day screen then holds offers still says "30 of 120"
- **AND** the day screen tells, on that row, that it must be more than 0
- **AND** committing "-30" and then "-0.000001" on the row leaves it saying "30 of 120" and telling
  the same thing each time
- **AND** a day screen opened afterwards at the same place as of the same day says "30 of 120"

#### Scenario: a value that is not a number committed in a total entry is refused and told on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "30" is committed on its one
  row; and each of "1.2.3", ".", "-", "12abc", "1e3" and a text of one zero-width space is then
  committed in turn on the row it then holds
- **THEN** the entry the row the day screen then holds offers says "30 of 120" after every one of
  them
- **AND** the day screen tells, on that row, that it is not a number
- **AND** a day screen opened afterwards at the same place as of the same day says "30 of 120"

#### Scenario: an amount that would take the day's sum past what can be kept exactly is refused and told on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; a whole number of thirty-eight
  nines is committed on its one row; and "0.5" is then committed on the row it then holds
- **THEN** the entry the row the day screen then holds offers says the day's sum as that whole number
  of thirty-eight nines, of 120
- **AND** the day screen tells, on that row, that it is too large to add
- **AND** a day screen opened afterwards at the same place as of the same day says the same sum

#### Scenario: an amount that takes the day's sum to a number that can be kept exactly is added

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; a whole number of thirty-eight
  nines is committed on its one row; and "1" is then committed on the row it then holds
- **THEN** the entry the row the day screen then holds offers says a sum of 1 followed by
  thirty-eight zeros, of 120
- **AND** the day screen tells nothing on any row
- **AND** committing "0.5" on the row it then holds tells, on that row, that it is too large to add,
  and leaves the sum as it was

#### Scenario: a commit saying nothing in a total entry changes nothing and tells nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "30" is committed on its one
  row; "0" is then committed on the row it then holds; and nothing at all is then committed on the
  row it then holds
- **THEN** the entry the row the day screen then holds offers says "30 of 120"
- **AND** the day screen still tells, on that row, that it must be more than 0
- **AND** committing a text of one tab followed by one line break leaves it saying and telling the
  same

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

### Requirement: A row says whether it offers anything at all

A row SHALL say, when asked as of a calendar date, whether it offers anything at all: it SHALL say
it offers something where it offers, as of that day, a tick, a number entry, a note entry or a total
entry, and nothing where it offers none of the four. The answer SHALL be read off those offers and
MUST NOT be worked out from the date. The take-back a total row offers SHALL NOT widen the answer.
The answer SHALL say whether there is something to offer and never which thing. The day it is asked
as of SHALL be given to it and MUST NOT be read from a clock. A row that offers nothing SHALL be a
row like every other: it MUST NOT be hidden, MUST NOT be drawn as kept, and MUST NOT be given some
other act in its place.

#### Scenario: a row of every kind offers something on a day that has arrived

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Gym" of the tick
  kind, one named "Weight" of the number kind with a range of 40 to 150, one named "Journal" of the
  note kind and one named "Protein" of the total kind with a target of 120, all four on a schedule
  listing Monday, Wednesday and Saturday and all kept from 1 January 2026, from a history that has
  taken no record, and every one of its rows is asked as of that same day
- **THEN** the day view holds four rows, named "Gym", "Weight", "Journal" and then "Protein"
- **AND** every one of them says it offers something

#### Scenario: no row of a day view whose date has not arrived offers anything

- **WHEN** a day view is formed on Wednesday 2 September 2026, of a commitment named "Gym" of the
  tick kind, one named "Weight" of the number kind with a range of 40 to 150, one named "Journal" of
  the note kind and one named "Protein" of the total kind with a target of 120, all four on a
  schedule listing all seven weekdays and all kept from 1 January 2026, from a history that has taken
  no record, and every one of its rows is asked as of Monday 31 August 2026
- **THEN** the day view holds four rows, named "Gym", "Weight", "Journal" and then "Protein"
- **AND** none of them says it offers anything

#### Scenario: a row for a date earlier than the day it is asked as of offers something

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record, of
  a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026, and its one row is asked as of Saturday 5 September 2026
- **THEN** that row says it offers something
- **AND** it offers the tick for that commitment on Monday 31 August 2026

#### Scenario: a row's answer about offering anything follows the day it is asked as of

- **WHEN** a day view is formed on Wednesday 2 September 2026, from a history that has taken no
  record, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing all seven weekdays, kept from 1 January 2026, and its one row is asked twice — once as of
  Tuesday 1 September 2026 and once as of Wednesday 2 September 2026
- **THEN** the first asking says the row offers nothing
- **AND** the second says it offers something

#### Scenario: a row offers something whether or not its day says the commitment is kept

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Gym" on a
  schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, the first from a history
  that has taken no tick and the second from a history holding a tick for that commitment on that
  date, and each one's row is asked as of that same day
- **THEN** the first row says the commitment is not kept and the second says it is
- **AND** both say they offer something

#### Scenario: a total row whose day holds no addition offers something

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Protein" of
  the total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 January 2026, the first from a history that has taken no record and the second from a
  history holding an addition of 30 for that commitment on that date, and each one's row is asked as
  of that same day
- **THEN** the first row offers no take-back and the second offers one
- **AND** both say they offer something

#### Scenario: a row offers something on its own date in the first supported year and in the last

- **WHEN** a day view is formed on Monday 3 January 1583, from a history that has taken no record, of
  a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  1583, and its one row is asked as of Monday 3 January 1583
- **THEN** that row says it offers something
- **AND** the row of a day view of the same commitment and history on Monday 27 December 9999, asked
  as of Monday 27 December 9999, says it offers something
- **AND** that same row, asked as of Monday 3 January 1583, says it offers nothing

### Requirement: A day screen says no day view before the first supported date and none after the last

A day screen showing 1 January 1583 SHALL say no day view of the day before it, and one showing 31
December 9999 SHALL say none of the day after it; the absence is the whole of the answer. The
absence SHALL be about the calendar and about nothing else: a screen showing either end SHALL go on
saying the day view on its other side, and a screen showing any other date SHALL say one on both
sides, whatever its roster holds, whatever its record holds, whether its day view has any rows, and
whichever day it was handed as today. The absence SHALL NOT be read as an answer about moving,
which *A move with nowhere to go leaves a day screen exactly as it was* states.

#### Scenario: a day screen showing the first supported date says no day view before it and says the day after

- **WHEN** a day screen is opened as of Saturday 1 January 1583, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 1583
- **THEN** it says no day view of the day before
- **AND** the day view it says of the day after is the same day view as one formed directly of that
  commitment and of one-offs holding nothing, on Sunday 2 January 1583 as of that same day, from a
  history that has taken no tick

#### Scenario: a day screen showing the last supported date says no day view after it and says the day before

- **WHEN** a day screen is opened as of Friday 31 December 9999, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 1583
- **THEN** it says no day view of the day after
- **AND** the day view it says of the day before is the same day view as one formed directly of that
  commitment and of one-offs holding nothing, on Thursday 30 December 9999 as of that same day, from
  a history that has taken no tick

#### Scenario: a day screen moved off an end of the calendar says a day view either side of it

- **WHEN** a day screen is opened as of Saturday 1 January 1583, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 1583, and it is moved to the day after
- **THEN** the day view it says of the day before is the same day view as one formed directly of
  that commitment and of one-offs holding nothing, on Saturday 1 January 1583 as of that same day,
  from a history that has taken no tick
- **AND** the day view it says of the day after is the same day view as one formed directly of that
  commitment and of one-offs holding nothing, on Monday 3 January 1583 as of that same day, from
  that same history

#### Scenario: a day screen showing the first supported date says no day view before it whatever its places, its rows and its today

- **WHEN** a day screen is opened as of Sunday 2 January 1583, at a roster place holding a run of
  bytes that is not what a roster is written as and a record place holding a run of bytes that is
  not what a record is written as, of a commitment named "Journaling" on a schedule listing all
  seven weekdays, kept from 1 January 1583, and it is moved to the day before
- **THEN** its day view holds no rows, and it says no day view of the day before
- **AND** the day view it says of the day after is the same day view as one formed directly of no
  commitments at all and of one-offs holding nothing, on Sunday 2 January 1583 as of that same day,
  from a history that has taken no tick
- **AND** moved to the day after, it says a day view of the day before and a day view of the day
  after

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

### Requirement: A day screen asked the day either side reads neither place again and is left exactly as it was

Saying either SHALL read neither place again: the roster asked SHALL be the one read when the app
was last shown or the screen was last returned to, whichever happened later, and the record the one
the screen last read, each with every change kept since. Saying either SHALL change nothing about
the screen: the day being shown SHALL be the day it was, the today SHALL NOT move, nothing SHALL be
kept at either place, and what the screen is telling on a row SHALL be left exactly as it was. Both
SHALL follow the day being shown, whatever put the screen on it, and SHALL be formed from the roster
and the record then held. A day screen not keeping a record or not keeping a roster SHALL say them
like any other, and what it says about either place SHALL be untouched by being asked.

#### Scenario: saying the day either side of a day screen leaves the day it is showing exactly as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and the day views it says of the day before and of the day after are both read
- **THEN** its day view is the same day view as the one it held when it was opened
- **AND** its day picker opens on Monday 31 August 2026, and it offers no way back to today

#### Scenario: a day screen moved to another day says the day either side of that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day after
- **THEN** the day view it says of the day before is the same day view as one formed directly of
  that commitment and of one-offs holding nothing, on Monday 31 August 2026 as of that same day,
  from a history that has taken no tick
- **AND** the day view it says of the day after is the same day view as one formed directly of that
  commitment and of one-offs holding nothing, on Wednesday 2 September 2026 as of that same day,
  from that same history

#### Scenario: a day screen sent back to today says the day either side of that today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day before three times; and it is then sent back to today
- **THEN** the day view it says of the day before is the same day view as one formed directly of
  that commitment and of one-offs holding nothing, on Sunday 30 August 2026 as of that same day,
  from a history that has taken no tick
- **AND** the day view it says of the day after is the same day view as one formed directly of that
  commitment and of one-offs holding nothing, on Tuesday 1 September 2026 as of that same day, from
  that same history

#### Scenario: a day screen showing a day picked on its day picker says the day either side of that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and Friday 25 September 2026 is picked on its day picker
- **THEN** the day view it says of the day before is the same day view as one formed directly of
  that commitment and of one-offs holding nothing, on Thursday 24 September 2026 as of that same
  day, from a history that has taken no tick
- **AND** the day view it says of the day after is the same day view as one formed directly of that
  commitment and of one-offs holding nothing, on Saturday 26 September 2026 as of that same day,
  from that same history

#### Scenario: a day screen shown again on a new day says the day either side of that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and the app is then shown again as of Wednesday 2 September 2026
- **THEN** the day view it says of the day before is the same day view as one formed directly of
  that commitment and of one-offs holding nothing, on Tuesday 1 September 2026 as of that same day,
  from a history that has taken no tick
- **AND** the day view it says of the day after is the same day view as one formed directly of that
  commitment and of one-offs holding nothing, on Thursday 3 September 2026 as of that same day, from
  that same history

#### Scenario: saying the day either side of a day screen does not read its record or its roster again

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept; a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from that same day, is then
  taken on at that roster place by something else, and a tick for "Journaling" on Sunday 30 August
  2026 is kept at that record place by something else
- **THEN** the day view it says of the day before holds one row, named "Journaling", saying the
  commitment is not kept
- **AND** the day view it says of the day after holds one row, named "Journaling"
- **AND** it says it is keeping a roster and keeping a record, exactly as it did before

#### Scenario: a day screen that cannot read its record says the day either side of it with nothing kept

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes that
  is not what a record is written as, of a commitment named "Journaling" on a schedule listing all
  seven weekdays, kept from 1 January 2026
- **THEN** the day view it says of the day before is the same day view as one formed directly of
  that commitment and of one-offs holding nothing, on Sunday 30 August 2026 as of that same day,
  from a history that has taken no tick
- **AND** the day view it says of the day after is the same day view as one formed directly of that
  commitment and of one-offs holding nothing, on Tuesday 1 September 2026 as of that same day, from
  that same history
- **AND** it says it is not keeping a record

#### Scenario: a day screen that cannot read its roster says the day either side of it and neither holds rows

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place holding a run of
  bytes that is not what a roster is written as, at a record place where nothing has been kept, of a
  commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1 January 2026
- **THEN** the day view it says of the day before holds no rows
- **AND** the day view it says of the day after holds no rows
- **AND** it says it is not keeping a roster

#### Scenario: a day screen goes on telling what it was telling on a row when it is asked the day either side of it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Journaling" on a
  schedule listing all seven weekdays, kept from 1 January 2026; its one row is ticked and the
  change is refused; and the day views it says of the day before and of the day after are then both
  read
- **THEN** it is still telling, on that row, that the change could not be kept
- **AND** its day view is the same day view as the one it held when it was opened

#### Scenario: a day screen returned to says the day either side of it from the roster it then holds

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept; a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from that same day, is then
  taken on at that roster place by something else; and the screen is returned to
- **THEN** the day view it says of the day before holds two rows, named "Journaling" and then "Gym"
- **AND** the day view it says of the day after holds two rows, named "Journaling" and then "Gym"

#### Scenario: saying the day either side of a day screen keeps nothing at either place

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place and a roster place
  where nothing has been kept, of a commitment named "Journaling" on a schedule listing all seven
  weekdays, kept from 1 January 2026; the roster place is read; and the day views it says of the
  day before and of the day after are both read
- **THEN** nothing has been kept at its record place
- **AND** the content at its roster place is byte-for-byte what it was before those day views were
  read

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

### Requirement: A day view's rows are in the order it was handed its commitments

A day view's rows SHALL appear in the order its commitments were handed to it, with the ones that
have no row on the date left out and every other one left where it was. A day view SHALL NOT impose
an order of its own: it MUST NOT sort by name, by the rhythm a commitment runs on, by the day it is
kept from or by whether it is kept, and it MUST NOT move a row that has been ticked. A day view
SHALL hold one row per commitment it was handed that has one on the date and SHALL NOT combine two
into one, so
handing the same commitment to a day view twice SHALL give two rows.

#### Scenario: handing the same commitments in the opposite order reverses the rows

- **WHEN** the same three commitments — "Gym", "Run" and "Vitamins" — are handed to a day view on
  Monday 31 August 2026, from a history that has taken no tick, in the order "Vitamins", "Run", "Gym"
- **THEN** the day view's rows are named "Vitamins", "Run" and "Gym", in that order

#### Scenario: a kept commitment keeps its place among the ones that are not kept

- **WHEN** a day view is formed on Monday 31 August 2026, of the commitments "Gym", "Run" and
  "Vitamins" handed over in that order, from a history holding a tick for "Run" on that date
- **THEN** the day view's rows are named "Gym", "Run" and "Vitamins", in that order
- **AND** only the middle row says its commitment is kept

#### Scenario: dropping a commitment that is not due leaves the others in their order

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, then one named
  "Finances" on a schedule on the 25th of the month, then one named "Run" on a schedule listing
  Monday and Thursday, all three kept from 1 January 2026
- **THEN** the day view holds two rows, named "Gym" and "Run", in that order

#### Scenario: a commitment handed twice has two rows

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  one commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026, handed over twice
- **THEN** the day view holds two rows, both named "Gym"
- **AND** both say the commitment is not kept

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

### Requirement: A day screen re-reads its day and its places when the app is shown again

A day screen SHALL be told when the app has been shown — opened from nothing, or brought back in
front of a person — and SHALL be handed the day it has been shown on and what stands open in front of
the app for a person to fill in or answer: nothing, something over the day, or something over another
page. It SHALL then take that day as its today and form its day view again from the record, the
roster and the one-offs read again at their places, whatever day it is showing, a tick made on it
being no such moment. With something open over the day it SHALL go on showing the day it shows. In
every other case it SHALL show the day it has now been shown on where that day is later than the
today it was last handed or it was showing that today, and SHALL otherwise go on showing the day it
shows; that comparison SHALL be made against the today the screen held before it was told, and
against nothing kept for the purpose. A day screen shown again on the day it is already showing SHALL
hold that day's day view, formed again rather than merely kept.

Reading either place again SHALL be a fresh opening there, so a change made since SHALL be seen, and
what the screen says about the record, about the roster and about its one-offs SHALL each be formed
again from what is then there, the reason included and nothing carried over. A roster read again
that holds nothing at all SHALL have the commitments the screen was handed taken on into it. Nothing
else SHALL survive being shown again: what the screen was opened from and the day it is showing are
all a day screen carries across.

#### Scenario: a day screen shown again on a later day holds that day's day view

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Run" on a schedule listing Tuesday, Thursday and Sunday, both kept from 1 January
  2026, and it is then shown as of Tuesday 1 September 2026
- **THEN** its day view holds one row, for "Run"

#### Scenario: a day screen shown again on the day it is already on holds that day's day view

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and it is then shown as of Monday 31 August 2026
- **THEN** its day view is the same day view as the one it held when it was opened

#### Scenario: a day screen that could not read its record starts keeping one when it is shown again and the record can be read

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026; what is at that place is then replaced by a
  record holding a tick for that commitment on that date; and the day screen is shown as of Monday
  31 August 2026
- **THEN** it says it is keeping a record
- **AND** its day view says the commitment is kept on that date

#### Scenario: a day screen that was keeping a record stops when it is shown again and the record cannot be read

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026; what is at that place is then replaced by a run of bytes that is not what a record
  is written as; and the day screen is shown as of Monday 31 August 2026
- **THEN** it says it is not keeping a record
- **AND** its day view says the commitment is not kept on that date

#### Scenario: a day screen shown again where the record is from a later version says so

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026; what is at that place is then replaced by a record written in a form one later
  than the form this app writes, holding no ticks; and the day screen is shown as of Monday 31
  August 2026
- **THEN** it says it is not keeping a record
- **AND** it says the record was written by a later version of DayByDay
- **AND** its day view says the commitment is not kept on that date

#### Scenario: a day screen does not change day when a tick is made on it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Run" on a schedule listing Tuesday, Thursday and Sunday, both kept from 1 January
  2026, and its one row is ticked
- **THEN** its day view is the same day view as one formed directly of those two commitments, in
  that order and of one-offs holding nothing, on Monday 31 August 2026 as of that same day, from a
  history holding exactly that one tick

#### Scenario: a day screen shown again reads its roster again

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept; a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from that same
  day, is then taken on at that roster place by something else; and the day screen is shown as of
  Monday 31 August 2026
- **THEN** its day view holds two rows, named "Journaling" and then "Gym"

#### Scenario: a day screen that could not read its roster starts keeping one when it is shown again and the roster can be read

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place holding a run of
  bytes that is not what a roster is written as, at a record place where nothing has been kept, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026; what is at that roster place is then replaced by a roster that has been given a commitment
  named "Journaling" on a schedule listing all seven weekdays, kept from that same day; and the day
  screen is shown as of Monday 31 August 2026
- **THEN** it says it is keeping a roster
- **AND** its day view holds one row, named "Journaling"

#### Scenario: a day screen that was keeping a roster stops when it is shown again and the roster cannot be read

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place and a record place
  where nothing has been kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026; what is at that roster place is then replaced by a roster
  written in a form one later than the form this app writes, holding no commitments; and the day
  screen is shown as of Monday 31 August 2026
- **THEN** it says it is not keeping a roster
- **AND** it says the roster was written by a later version of DayByDay
- **AND** its day view holds no rows

#### Scenario: a day screen moved off today keeps the day it is showing when the app is shown again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Journaling" on a schedule listing all seven weekdays, in that order and both kept
  from 1 January 2026; it is moved to the day before; and the app is then shown again as of that same
  Monday
- **THEN** its day view is the same day view as one formed directly of those two commitments, in
  that order and of one-offs holding nothing, on Sunday 30 August 2026 as of that same day, from a
  history that has taken no tick
- **AND** its day picker opens on Sunday 30 August 2026, and it offers the way back to today

#### Scenario: a day screen moved away and back onto today moves onto the new day when the app is shown again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Journaling" on a schedule listing all seven weekdays, in that order and both kept
  from 1 January 2026; it is moved to the day before and then to the day after; and the app is then
  shown again as of Wednesday 2 September 2026
- **THEN** its day view is the same day view as one formed directly of those two commitments, in
  that order and of one-offs holding nothing, on Wednesday 2 September 2026 as of that same day,
  from a history that has taken no tick
- **AND** its day picker opens on Wednesday 2 September 2026, and it offers no way back to today

#### Scenario: a day screen sent back to today moves onto the new day when the app is shown again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day before three times; it is sent back to today; and the app is
  then shown again as of Wednesday 2 September 2026
- **THEN** its day picker opens on Wednesday 2 September 2026, and it offers no way back to today

#### Scenario: a day screen kept on a day that has since arrived offers the tick it refused before

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day after, onto Tuesday 1 September 2026, and its one row is
  ticked; the app is then shown again as of Tuesday 1 September 2026; and the one row it then holds
  is ticked
- **THEN** the first ticking left the day view saying the commitment is not kept
- **AND** after being shown again its day picker opens on Tuesday 1 September 2026, and it offers
  no way back to today
- **AND** the second ticking makes its day view say the commitment is kept on Tuesday 1 September
  2026

#### Scenario: a day screen moved off today reads its record again when the app is shown again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day before; a tick for that commitment on Sunday 30 August 2026
  is then kept at that place by something else; and the app is shown again as of Monday 31 August
  2026
- **THEN** its day view says the commitment is kept on Sunday 30 August 2026
- **AND** its day picker still opens on Sunday 30 August 2026, the screen not having moved

#### Scenario: a day screen shown again carries over no reason it gave for not keeping its record or its roster

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding a record
  and a roster place holding a roster, each written in a form one later than the form this app
  writes and holding nothing, of a commitment named "Gym" on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026; what is at each place is then replaced by a run of bytes
  that is not what a record or a roster is written as; and the app is shown again as of Monday
  31 August 2026
- **THEN** it says it is not keeping a record, and does not say the record was written by a later
  version of DayByDay
- **AND** it says it is not keeping a roster, and does not say the roster was written by a later
  version of DayByDay

#### Scenario: a day screen that could not read its one-offs starts keeping them when shown again and they can be read

- **WHEN** a day screen of no commitments at all is opened as of Monday 28 September 2026, at a
  one-off place holding a run of bytes that is not what one-offs are written as, at a record place
  and a roster place where nothing has been kept; what is at that one-off place is then replaced by a
  one-off store holding "Call mum" on 25 September 2026; and the app is shown again as of that same
  day
- **THEN** it says it is keeping one-offs
- **AND** its One-offs group holds one row, named "Call mum"

### Requirement: A day screen tells on the row that was tapped that its change could not be kept

Where a change a row offers cannot be kept, a day screen SHALL tell it on the row tapped or
committed on and SHALL refuse the change to the caller as well; where the value given was refused
instead, that telling SHALL be the whole report and nothing SHALL be thrown. A cause SHALL be named
only where a person can act on it: a change the place refused SHALL name none, and MUST NOT tell
which change was asked or why it was refused.

Exactly four causes SHALL be named and no fifth: "Not a number" for a value that is not a number, in
a number entry or a total entry; "Must be between 40 and 150" — the commitment's own declared range
— for a number it refuses; "Must be more than 0" for an amount not above zero; and "Too large to
add" for an amount that would take the day past what can be kept exactly. The words SHALL be this
package's own English and no locale's. Nothing about a note's
length, script, line breaks or characters SHALL be named as a cause. At most one row SHALL be told
at a time, the one tapped or committed on last, and a second refusal SHALL move what is told, with
its cause, onto its own row, leaving nothing on the first. Where a day view holds two rows that are
the same row, both SHALL be told of. Telling MUST NOT change what a day screen says about keeping a
record.

#### Scenario: a refused tick is told on the row that was tapped and on no other row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, a commitment named "Journaling" on a schedule listing
  all seven weekdays and a commitment named "Supplements and habits" on that same schedule, in
  that order and all kept from 1 January 2026, and the second of its three rows is ticked
- **THEN** the day screen tells, on the second row, that the change could not be kept
- **AND** it tells nothing on the first row and nothing on the third

#### Scenario: a refused take-back is told on the row that was tapped

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place that can be read from
  but not written to and that holds a record in which a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, is already kept on that date,
  and its one row — which says the commitment is kept — is ticked
- **THEN** taking the tick back is refused with an error
- **AND** the day screen tells, on that row, that the change could not be kept
- **AND** its day view still says the commitment is kept on that date

#### Scenario: a second refused tap is told on the row tapped last and no longer on the first

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday and a commitment named "Journaling" on a schedule listing
  all seven weekdays, in that order and both kept from 1 January 2026; its first row is ticked;
  and its second row is then ticked
- **THEN** both taps are refused with an error
- **AND** the day screen tells, on the second row, that the change could not be kept
- **AND** it tells nothing on the first row

#### Scenario: a refused change does not change what a day screen says about keeping a record

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is ticked
  twice
- **THEN** the day screen says it is keeping a record
- **AND** it tells, on that row, that the change could not be kept

#### Scenario: a number outside the commitment's range is told on the row, naming the bounds it broke

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150 and a
  commitment named "Sleep" of the number kind with a range of 0 to 24, both on a schedule listing
  Monday, Wednesday and Saturday and both kept from 1 January 2026, and "300" is committed on the
  first row
- **THEN** the day screen tells, on that row, that the number must be between 40 and 150
- **AND** it tells nothing on the second row
- **AND** committing "25" on the second row of the screen it then holds tells, on that row, that
  the number must be between 0 and 24

#### Scenario: a number refused by the place is told on the row and names no cause

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Weight" of the
  number kind with a range of 40 to 150, on a schedule listing Monday, Wednesday and Saturday,
  kept from 1 January 2026, and "70.5" is committed on its one row
- **THEN** committing is refused with an error
- **AND** the day screen tells, on that row, that the change could not be kept
- **AND** what it tells names no cause

#### Scenario: a second refused commit is told on the row committed on last and no longer on the first

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150 and a
  commitment named "Sleep" of the number kind with a range of 0 to 24, in that order and both on a
  schedule listing Monday, Wednesday and Saturday and both kept from 1 January 2026; "300" is
  committed on the first row; and "1.2.3" is then committed on the second row of the screen it
  then holds
- **THEN** the day screen tells, on the second row, that it is not a number
- **AND** it tells nothing on the first row

#### Scenario: a note refused by the place is told on the row and names no cause

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Journal" of the note
  kind, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, and
  "Ran 8k." is committed on its one row
- **THEN** committing is refused with an error
- **AND** the day screen tells, on that row, that the change could not be kept
- **AND** what it tells names no cause
- **AND** committing a note of a hundred thousand characters on that row tells the same thing on it
  and names no cause either

#### Scenario: an amount that is not above zero is told on the row, saying so

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120 and a commitment
  named "Water" of the total kind with a target of 2, both on a schedule listing Monday, Wednesday
  and Saturday and both kept from 1 January 2026, and "0" is committed on the first row
- **THEN** the day screen tells, on that row, that it must be more than 0
- **AND** it tells nothing on the second row
- **AND** committing "-1" on the second row of the screen it then holds tells, on that row, that it
  must be more than 0, and tells nothing on the first

#### Scenario: an amount too large to add to the day is told on the row, saying so

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; a whole number of thirty-eight
  nines is committed on its one row; and "0.5" is then committed on the row it then holds
- **THEN** the day screen tells, on that row, that it is too large to add
- **AND** what it tells is not "Not a number" and not "Must be more than 0"

#### Scenario: a value that is not a number committed in a total entry is told the same thing a number entry tells

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150 and a commitment
  named "Protein" of the total kind with a target of 120, in that order and both on a schedule
  listing Monday, Wednesday and Saturday and both kept from 1 January 2026, and "1.2.3" is committed
  on the first row and then on the second row of the screen it then holds
- **THEN** the day screen tells, on the second row, that it is not a number
- **AND** what it tells there is word for word what it told on the first row

#### Scenario: an addition refused by the place is told on the row and names no cause

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Protein" of the total
  kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and "30" is committed on its one row
- **THEN** committing is refused with an error
- **AND** the day screen tells, on that row, that the change could not be kept
- **AND** what it tells names no cause

### Requirement: What a day screen tells on a row lasts only until the app is shown again, a change is kept, or the day it is showing changes

A day screen SHALL go on telling it, on the same row, until one of exactly three things happens, and
SHALL then tell nothing on any row. Nothing else SHALL end it, time passing included. The app being
shown again SHALL end it, whether or not the record can then be read. A change reaching the record's
place, the one-off place or the birthday place SHALL end it, on whichever row it was made, whatever the change; a copy
restored through a commitments screen is such a change, and SHALL end it once the day screen is
returned to from that commitments screen. The day
being shown changing SHALL end it — the day changing and never the gesture made — so a move with
nowhere to go, and today sent back to today, SHALL leave it standing.

A change that reaches none of those places SHALL NOT end it: a refused value moves what is told rather
than ending it. A commit in a total entry that says nothing is neither an end nor a refusal, so what
was told SHALL stand exactly as it was; closing a number or note entry without committing it SHALL
end nothing either.

#### Scenario: what a day screen tells on a row ends when the app is shown again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; its one row is ticked; and the
  app is then shown again as of that same day
- **THEN** the day screen tells nothing on any row
- **AND** its one row still says the commitment is not kept on that date

#### Scenario: what a day screen tells on a row ends when the app is shown again where the record then cannot be read

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; its one row is ticked; that
  place is then made to hold a run of bytes that is not what a record is written as; and the app
  is shown again as of that same day
- **THEN** the day screen says it is not keeping a record
- **AND** it tells nothing on any row

#### Scenario: what a day screen tells on a row ends when a change is kept on another row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place that can be read from
  but not written to and where nothing has been kept, of a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday and a commitment named "Journaling" on a schedule listing
  all seven weekdays, in that order and both kept from 1 January 2026; its first row is ticked and
  refused; the place is then made writable; and its second row is ticked
- **THEN** the day screen's day view says "Journaling" is kept on that date and "Gym" is not
- **AND** it tells nothing on any row

#### Scenario: what a day screen tells on a row ends when a take-back is kept

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Journaling" on a schedule listing all seven weekdays, in that order and both
  kept from 1 January 2026; its second row is ticked and kept; the place is then made unwritable;
  its first row is ticked and refused; the place is made writable again; and the row for
  "Journaling" is ticked once more
- **THEN** the day screen's day view says "Journaling" is not kept on that date
- **AND** it tells nothing on any row

#### Scenario: what a day screen tells on a row ends when the day screen is moved to the day before

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Journaling" on a
  schedule listing all seven weekdays, kept from 1 January 2026; its one row is ticked; and it is
  then moved to the day before
- **THEN** the day screen tells nothing on any row
- **AND** its day picker opens on Sunday 30 August 2026

#### Scenario: what a day screen tells on a row ends when the day screen is moved to the day after

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Journaling" on a
  schedule listing all seven weekdays, kept from 1 January 2026; its one row is ticked; and it is
  then moved to the day after
- **THEN** the day screen tells nothing on any row
- **AND** its day picker opens on Tuesday 1 September 2026

#### Scenario: what a day screen tells on a row ends when the day screen is sent back to today from another day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Journaling" on a
  schedule listing all seven weekdays, kept from 1 January 2026; it is moved to the day before;
  its one row is ticked; and it is then sent back to today
- **THEN** the day screen tells nothing on any row
- **AND** its day picker opens on Monday 31 August 2026, and it offers no way back to today

#### Scenario: what a day screen tells on a row stands when a move has nowhere to go

- **WHEN** a day screen is opened as of Saturday 1 January 1583 and another as of Friday 31
  December 9999, each at its own place where nothing can be written — a path beneath an existing
  ordinary file — of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 1583; each screen's one row is ticked; and the first is then moved to the
  day before and the second to the day after
- **THEN** each day screen still tells, on the row that was ticked on it, that the change could
  not be kept
- **AND** the first's day picker still opens on Saturday 1 January 1583 and the second's on Friday
  31 December 9999

#### Scenario: what a day screen tells on a row stands when a day screen showing today is sent back to today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Journaling" on a
  schedule listing all seven weekdays, kept from 1 January 2026; its one row is ticked; and it is
  then sent back to today without having been moved
- **THEN** the day screen still tells, on that row, that the change could not be kept
- **AND** its day picker still opens on Monday 31 August 2026, and it offers no way back to today

#### Scenario: what a day screen tells on a row ends when a number is entered and kept

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place that can be read from
  but not written to and where nothing has been kept, of a commitment named "Weight" of the number
  kind with a range of 40 to 150, on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026; "70.5" is committed on its one row and refused; the place is then made writable;
  and "70.5" is committed again on the row the screen then holds
- **THEN** the day screen's day view says the commitment is kept on that date
- **AND** it tells nothing on any row

#### Scenario: what a day screen tells on a row ends when a number is taken back and kept

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150 on a schedule
  listing Monday, Wednesday and Saturday and a commitment named "Journaling" of the tick kind on a
  schedule listing all seven weekdays, in that order and both kept from 1 January 2026; "70.5" is
  committed on the first row and kept; the place is then made unwritable; the second row is ticked
  and refused; the place is made writable again; and nothing at all is committed on the row for
  "Weight"
- **THEN** the day screen's day view says "Weight" is not kept on that date
- **AND** it tells nothing on any row

#### Scenario: what a day screen tells about a refused value ends when the app is shown again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "300" is committed on its one
  row; and the app is then shown again as of that same day
- **THEN** the day screen tells nothing on any row
- **AND** its one row still says the commitment is not kept on that date

#### Scenario: what a day screen tells about a refused value ends when the day screen is moved to the day before

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing all seven weekdays, kept from 1 January 2026; "1.2.3" is committed on its one row; and
  it is then moved to the day before
- **THEN** the day screen tells nothing on any row
- **AND** its day picker opens on Sunday 30 August 2026

#### Scenario: what a day screen tells on a row ends when a note is written and kept

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place that can be read from but
  not written to and where nothing has been kept, of a commitment named "Journal" of the note kind,
  on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026; "Ran 8k." is
  committed on its one row and refused; the place is then made writable; and "Ran 8k." is committed
  again on the row the screen then holds
- **THEN** the day screen's day view says the commitment is kept on that date
- **AND** it tells nothing on any row

#### Scenario: what a day screen tells on a row ends when a note is taken back and kept

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind on a schedule listing Monday, Wednesday and
  Saturday and a commitment named "Gym" of the tick kind on a schedule listing all seven weekdays,
  in that order and both kept from 1 January 2026; "Ran 8k." is committed on the first row and kept;
  the place is then made unwritable; the second row is ticked and refused; the place is made
  writable again; and nothing at all is committed on the row for "Journal"
- **THEN** the day screen's day view says "Journal" is not kept on that date
- **AND** it tells nothing on any row

#### Scenario: what a day screen tells on a row ends when an addition is made and kept

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place that can be read from but
  not written to and where nothing has been kept, of a commitment named "Protein" of the total kind
  with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026; "30" is committed on its one row and refused; the place is then made writable; and "30" is
  committed again on the row the screen then holds
- **THEN** the entry the row the day screen then holds offers says "30 of 120"
- **AND** it tells nothing on any row

#### Scenario: what a day screen tells on a row ends when a last addition is taken back and kept

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120 on a schedule listing
  Monday, Wednesday and Saturday and a commitment named "Gym" of the tick kind on a schedule listing
  all seven weekdays, in that order and both kept from 1 January 2026; "30" is committed on the first
  row and kept; the place is then made unwritable; the second row is ticked and refused; the place is
  made writable again; and the last addition is taken back on the row for "Protein"
- **THEN** the entry that row then offers says "0 of 120"
- **AND** it tells nothing on any row

#### Scenario: a commit saying nothing in a total entry leaves what a day screen is telling standing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Protein" of the total
  kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026; "30" is committed on its one row and refused; and nothing at all is then committed
  on the row it holds
- **THEN** the day screen still tells, on that row, that the change could not be kept
- **AND** the entry that row offers still says "0 of 120"

#### Scenario: what a day screen tells on a row ends when a one-off tick is kept

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place; a day screen
  of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1 January
  2026, is opened at that one-off place as of Monday 28 September 2026, at a record place where
  nothing can be written — a path beneath an existing ordinary file — and a roster place where
  nothing has been kept; its one commitment row is ticked and refused; and its one one-off row is
  then ticked
- **THEN** its One-offs group holds one row, named "Call mum", saying it is done
- **AND** it tells nothing on any row

#### Scenario: what a day screen tells on a one-off row ends when a commitment tick is kept

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place that is then
  made so that it can be read from but not written to; a day screen of a commitment named
  "Journaling" on a schedule listing all seven weekdays, kept from 1 January 2026, is opened at that
  one-off place as of Monday 28 September 2026, at a record place and a roster place where nothing
  has been kept; its one one-off row is ticked and refused; and its one commitment row is then ticked
- **THEN** its day view says "Journaling" is kept on that date
- **AND** it tells nothing on any row

#### Scenario: what a day screen tells on a one-off row stands when returned to and ends when the app is shown again

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place that is then
  made so that it can be read from but not written to; a day screen of no commitments at all is
  opened at that one-off place as of Monday 28 September 2026, at a record place and a roster place
  where nothing has been kept; its one one-off row is ticked and refused; and it is returned to
- **THEN** it still tells, on that one-off row, that the change could not be kept
- **AND** after the app is then shown again as of that same day, it tells nothing on any row

#### Scenario: what a day screen tells on a row ends when a one-off rename is kept, a blank one included

- **WHEN** one-offs named "Call mum" and then "Pay fine", both on 25 September 2026, are added at a
  one-off place; a day screen of a commitment named "Journaling" on a schedule listing all seven
  weekdays, kept from 1 January 2026, is opened at that one-off place as of Monday 28 September 2026,
  at a record place where nothing can be written — a path beneath an existing ordinary file — and a
  roster place where nothing has been kept; its one commitment row is ticked and refused; and
  "Ring mum" is committed in the name field of the row named "Call mum"
- **THEN** its One-offs group holds rows named "Ring mum" and then "Pay fine"
- **AND** it tells nothing on any row
- **AND** after its commitment row is ticked and refused again and a text of blank space alone is
  committed in the name field of the row named "Pay fine", its One-offs group holds one row, named
  "Ring mum", and it tells nothing on any row

#### Scenario: what a day screen tells on a row ends when a birthday tick is kept

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Tuesday 20 January 2026 at a record place where nothing
  can be written — a path beneath an existing ordinary file — and a roster place, a one-off place and
  a birthday place where nothing has been kept, with birthdays on and a calendar holding the contact
  "kate"'s birthday worded "Kate Bell's 48th Birthday" on 20 January 2026; its one commitment row is
  ticked and refused; and its one birthday row is then ticked
- **THEN** its Birthdays group holds one row, saying it is ticked
- **AND** it tells nothing on any row

#### Scenario: what a day screen tells on a birthday row ends when a commitment tick is kept

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Tuesday 20 January 2026 at a birthday place where nothing
  can be written — a path beneath an existing ordinary file — and a record place, a roster place and
  a one-off place where nothing has been kept, with birthdays on and a calendar holding the contact
  "kate"'s birthday worded "Kate Bell's 48th Birthday" on 20 January 2026; its one birthday row is
  ticked and refused; and its one commitment row is then ticked
- **THEN** its day view says "Journaling" is kept on that date
- **AND** it tells nothing on any row

### Requirement: A day screen tells nothing on a row where there was no change to refuse

A tap or a commit that reaches no place is not a refused change: apart from the four causes named
above, a day screen SHALL tell nothing on its row and SHALL NOT end what it is already telling on
another row. It SHALL tell nothing for a tap or commit on a day screen not keeping a record, whatever
the reason its store would not open and whatever was committed, a refused value included; for one on
a row for a day that has not arrived; for one on a row the screen's day view does not hold; and for a
commit on a row that offers no entry at all, or a take-back asked of a row offering none, whatever makes it offer none. A commit in a total entry that says nothing SHALL
likewise be told nothing and SHALL NOT end what is already told.

#### Scenario: a tap on a day screen that is not keeping a record is told nothing on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Gym" on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is ticked
- **THEN** the day screen tells nothing on any row
- **AND** it says it is not keeping a record

#### Scenario: a tap on a day screen holding a record from a later version is told nothing on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a record written
  in a form one later than the form this app writes, holding no ticks, of a commitment named "Gym"
  on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row
  is ticked
- **THEN** the day screen tells nothing on any row
- **AND** it says the record was written by a later version of DayByDay

#### Scenario: a tap on a row for a day that has not arrived is told nothing on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Journaling" on a
  schedule listing all seven weekdays, kept from 1 January 2026; it is moved to the day after; and
  its one row is ticked
- **THEN** the day screen tells nothing on any row
- **AND** its day view still says the commitment is not kept on Tuesday 1 September 2026

#### Scenario: a tap on a row a day screen's day view does not hold does not end what is already told

- **WHEN** two day screens of a commitment named "Journaling" on a schedule listing all seven
  weekdays, kept from 1 January 2026, are opened at one place where nothing can be written — a
  path beneath an existing ordinary file — the first as of Monday 31 August 2026 and the second as
  of Wednesday 2 September 2026; the first screen's own row is ticked; and the second screen's row
  is then ticked on the first screen
- **THEN** the first day screen still tells, on its own row, that the change could not be kept

#### Scenario: a commit on a row for a day that has not arrived is told nothing on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing all seven weekdays, kept from 1 January 2026; it is moved to the day after; and "300" is
  committed on its one row
- **THEN** the day screen tells nothing on any row
- **AND** its day view still says the commitment is not kept on Tuesday 1 September 2026

#### Scenario: a commit on a row a day screen's day view does not hold is told nothing and does not end what is already told

- **WHEN** two day screens of a commitment named "Weight" of the number kind with a range of 40 to
  150, on a schedule listing all seven weekdays, kept from 1 January 2026, are opened at one place
  where nothing has been kept, the first as of Monday 31 August 2026 and the second as of
  Wednesday 2 September 2026; "300" is committed on the first screen's own row; and "1.2.3" is
  then committed on the first screen, on the second screen's row
- **THEN** the first day screen still tells, on its own row, that the number must be between 40
  and 150

#### Scenario: a commit on a row that offers no entry at all is told nothing on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" of the tick kind, on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, and "Ran 8k." is committed on its one row
- **THEN** the day screen tells nothing on any row
- **AND** its day view still says the commitment is not kept on that date
- **AND** committing "30" and then nothing at all on that row tells nothing on any row either

#### Scenario: a commit on a note row for a day that has not arrived is told nothing on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind, on a schedule listing all seven weekdays,
  kept from 1 January 2026; it is moved to the day after; and "Ran 8k." is committed on its one row
- **THEN** the day screen tells nothing on any row
- **AND** its day view still says the commitment is not kept on Tuesday 1 September 2026

#### Scenario: a commit on a total row on a day screen that is not keeping a record is told nothing on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Protein" of the total kind with a
  target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, and
  "30" is committed on its one row
- **THEN** the day screen tells nothing on any row
- **AND** it says it is not keeping a record
- **AND** committing "0", then "1.2.3", then nothing at all on that row tells nothing on any row
  either
- **AND** taking that row's last addition back tells nothing on any row either

#### Scenario: a commit on a total row for a day that has not arrived is told nothing on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing all seven weekdays, kept from 1 January 2026; it is moved to the day after; and "0" is
  committed on its one row
- **THEN** the day screen tells nothing on any row
- **AND** its day view still says the commitment is not kept on Tuesday 1 September 2026
- **AND** taking that row's last addition back tells nothing on any row either

#### Scenario: taking back on a row that offers no take-back is told nothing on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Gym" of the tick kind
  and a commitment named "Protein" of the total kind with a target of 120, in that order and both on
  a schedule listing Monday, Wednesday and Saturday and both kept from 1 January 2026; the first row
  is ticked and refused; and the last addition is then taken back on the second row, whose day holds
  none
- **THEN** the day screen still tells, on the first row, that the change could not be kept
- **AND** it tells nothing on the second row

#### Scenario: a commit on a day screen holding a record from a later version is told nothing whatever was committed

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a record written
  in a form one later than the form this app writes, holding nothing, of a commitment named "Weight"
  of the number kind with a range of 40 to 150, one named "Journal" of the note kind and one named
  "Protein" of the total kind with a target of 120, all three on a schedule listing Monday,
  Wednesday and Saturday and kept from 1 January 2026; and "300" and then "1.2.3" are committed on
  the row named "Weight", "Ran 8k." and then nothing at all on the row named "Journal", and "0" on
  the row named "Protein"
- **THEN** no commit is refused with an error
- **AND** the day screen tells nothing on any row
- **AND** it says the record was written by a later version of DayByDay

#### Scenario: a tick on a one-off row a day screen's day view does not hold does not end what is already told

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place; two day
  screens of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, are opened at that one-off place, the first as of Monday 28 September 2026 at a
  record place where nothing can be written — a path beneath an existing ordinary file — and the
  second as of Tuesday 29 September 2026 at a record place of its own where nothing has been kept,
  each at a roster place of its own where nothing has been kept; the first screen's commitment row is
  ticked and refused; and the second screen's one-off row is then ticked on the first screen
- **THEN** the first day screen still tells, on its commitment row, that the change could not be kept
- **AND** it tells nothing on its one-off row

### Requirement: A day screen reads its roster again whenever it is returned to

A day screen returned to SHALL read its roster place again and SHALL form its day view from the
roster it then reads. Being returned to SHALL NOT take a new today nor move the day being shown. It
SHALL read its record place again where it is keeping a record and SHALL NOT where it is not: a
screen not keeping one does not start by being returned to, and that state, with anything else that
lasts until the app is shown again, SHALL stand across being returned to. What a day screen tells on
a row ends on exactly three things, of which being returned to is not one; it SHALL go on telling
it. Where the roster it then reads holds nothing at all, it SHALL take on the commitments it was
handed; where that place cannot be read, it SHALL say so and draw no rows. A day screen returned to
from a commitments screen that has restored a copy SHALL instead be returned to as `restore` says.

#### Scenario: a commitment taken on at a day screen's roster place is drawn when the screen is returned to

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept; a
  commitment named "Gym" on that same schedule, kept from that same day, is then taken on at that
  roster place by something else; and the day screen is returned to
- **THEN** its day view holds two rows, named "Journaling" and then "Gym"
- **AND** the day view it held before it was returned to held one row, named "Journaling"

#### Scenario: a commitment stopped at a day screen's roster place is not drawn when the screen is returned to

- **WHEN** a commitment named "Journaling" and one named "Gym", both on a schedule listing all
  seven weekdays and kept from 1 January 2026, are taken on at a roster place; a day screen of no
  commitments at all is opened at that roster place as of Monday 31 August 2026, at a record place
  where nothing has been kept; "Gym" is then stopped at that roster place by something else, as of
  Sunday 30 August 2026; and the day screen is returned to
- **THEN** its day view holds one row, named "Journaling"

#### Scenario: a day screen returned to goes on showing the day it was showing

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept; it
  is moved to the day before; and it is returned to
- **THEN** its day picker opens on Sunday 30 August 2026
- **AND** its day view holds one row, named "Journaling"

#### Scenario: a day screen returned to keeps the today it was handed

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept; and
  it is returned to
- **THEN** its day picker opens on Monday 31 August 2026, and it offers no way back to today

#### Scenario: a day screen returned to does not read its record again

- **WHEN** a run of bytes that is not a record store is written at a record place; a day screen of
  a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is opened as of Monday 31 August 2026 at that record place and at a roster place
  where nothing has been kept; what is at the record place is removed, so that nothing has been kept
  there and the place reads clean; and the day screen is returned to
- **THEN** it still says it is keeping no record
- **AND** its day view holds one row, named "Journaling"

#### Scenario: a day screen that could not read its roster starts keeping one when it is returned to and the roster can be read

- **WHEN** a run of bytes that is not a roster store is written at a roster place; a day screen of
  no commitments at all is opened at that place as of Monday 31 August 2026, at a record place where
  nothing has been kept; what is at the roster place is replaced with a roster store holding a
  commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1 January 2026;
  and the day screen is returned to
- **THEN** it says it is keeping a roster
- **AND** its day view holds one row, named "Journaling"

#### Scenario: a day screen returned to on a roster that holds nothing takes the commitments it was handed on again

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Monday 31 August 2026 at a roster place where nothing
  has been kept and a record place where nothing has been kept; everything kept at the roster place
  is removed; and the day screen is returned to
- **THEN** a roster store opened afterwards at that place holds one commitment, named "Journaling"
- **AND** its day view holds one row, named "Journaling"

#### Scenario: a day screen returned to goes on telling what it was telling on a row

- **WHEN** a day screen of no commitments at all is opened as of Monday 31 August 2026 at a roster
  place holding a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and at a record place where nothing can be written — a path beneath an existing
  ordinary file; its one row is ticked and refused; and the day screen is returned to
- **THEN** it still tells, on that row, that the change could not be kept
- **AND** its day view holds one row, named "Journaling"

#### Scenario: a commitment renamed at a day screen's places is drawn under its new name and still kept when the screen is returned to

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Monday 31 August 2026 is kept at a
  record place; a day screen of no commitments at all is opened at that roster place and that record
  place as of Monday 31 August 2026; that commitment is then changed at both places by something else
  to the name "Gym 🏋️"; and the day screen is returned to
- **THEN** its day view holds one row, named "Gym 🏋️"
- **AND** that row says its commitment was kept

#### Scenario: a day screen returned to where its roster cannot be read says so and draws no rows

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept;
  that roster place is then made to hold a run of bytes that is not what a roster is written as;
  and the day screen is returned to
- **THEN** it says it is not keeping a roster
- **AND** its day view holds no rows
- **AND** before it was returned to, its day view held one row, named "Journaling"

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

### Requirement: A note entry says the whole note the day already holds, and says nothing else

A note entry SHALL say exactly one thing: the note the history the day view was formed from holds
for that commitment on that date, or no note where it holds none. It SHALL say no hint and nothing else. The note SHALL be the one the `record` capability answers for
that commitment on that date, MUST NOT be recomposed, shortened or otherwise altered here, and SHALL
be the whole of what was written, however long and however many lines. An entry offered again from a
history the note has been taken back from SHALL say no note. A row SHALL NOT say the note itself.

#### Scenario: a note entry says a note of many lines and many characters whole

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Journal" of the
  note kind, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, from a
  history holding a note of three lines separated by line breaks for that commitment on that date,
  and its one row is asked as of that same day
- **THEN** the entry that row offers says all three lines, with the line breaks between them
- **AND** an entry formed the same way from a history holding a note of a hundred thousand
  characters says that note whole

#### Scenario: a note entry says no note where the day holds none

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Journal"
  of the note kind, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026,
  the first from a history that has taken no record and the second from a history a note of
  "Ran 8k." for that commitment on that date was added to and then taken back from, and each one's
  row is asked as of that same day
- **THEN** the entry the first row offers says no note
- **AND** the entry the second row offers says no note

#### Scenario: a row for a note commitment holding a note says its name, its rhythm and that the day is kept

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Journal" of the
  note kind, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, from a
  history holding a note of "Ran 8k." for that commitment on that date
- **THEN** the day view holds one row named "Journal"
- **AND** that row says "Mon, Wed, Sat"
- **AND** it says the commitment is kept
- **AND** a row of a day view formed the same way but from a history holding a note of "Rested."
  instead says all three of those things identically

### Requirement: A day screen enters the note a row's entry takes, and keeps the change before the day view says so

A day screen SHALL enter, on one of its rows, the note a person commits in that row's note entry,
and SHALL take that day's note back where what is committed says nothing; which of the two a commit
means SHALL be read off what was committed and MUST NOT be given to the screen. Which entry a commit
lands in SHALL be decided by the row it was made on and by nothing about the text itself, so a
number committed on a note row is kept as a note.

Entering a note and taking one back SHALL answer as entering a number and taking one back do,
behaviour for behaviour, under the requirement on entering a number. A note written on a day that
already holds one SHALL replace it. No note a person commits SHALL be refused for anything but the
place refusing to take it.

#### Scenario: a note entered on a day screen is held by a day screen opened afterwards at the same place

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026; "Ran 8k before work." is committed on its one row; and a
  second day screen of the same commitment is then opened at the same place as of the same day
- **THEN** the second day screen's day view says the commitment is kept on that date
- **AND** the entry its one row offers says the note "Ran 8k before work."

#### Scenario: a note entered on a day that already holds one replaces it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026; "Ran 8k." is committed on its one row; and "Ran 8k. Knee
  held up." is then committed on the row it then holds
- **THEN** the entry the row the day screen then holds offers says the note "Ran 8k. Knee held up."
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: committing an empty note entry takes the note back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026; "Ran 8k." is committed on its one row; and nothing at all
  is then committed on the row it then holds
- **THEN** the day screen's day view says the commitment is not kept on that date
- **AND** the entry its row offers says no note
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: committing an empty note entry on a day that holds no note leaves the day as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026, and nothing at all is committed on its one row
- **THEN** the day screen's day view says the commitment is not kept on that date
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: a note that cannot be kept is refused and leaves the day view as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Journal" of the note
  kind, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, and
  "Ran 8k." is committed on its one row
- **THEN** committing is refused with an error
- **AND** the day screen's day view still says the commitment is not kept on that date
- **AND** a day screen opened afterwards at the same place says the same

#### Scenario: entering a note on a row the day screen's day view does not hold changes nothing

- **WHEN** two day screens of a commitment named "Journal" of the note kind, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, are opened at one place where nothing
  has been kept, the first as of Monday 31 August 2026 and the second as of Wednesday 2 September
  2026, and "Ran 8k." is committed on the first screen in the second screen's row's note entry
- **THEN** the first day screen's day view still says the commitment is not kept on Monday 31 August
  2026
- **AND** a day screen opened afterwards at that place as of Wednesday 2 September 2026 says the
  commitment is not kept on that date either

#### Scenario: committing on a row that offers no note entry changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" of the tick kind and a commitment named "Journal" of the note
  kind, both on a schedule listing all seven weekdays and both kept from 1 January 2026; "Ran 8k."
  is committed on the row named "Gym"; the screen is then moved to the day after; and "Ran 8k." is
  committed on the row it then holds named "Journal"
- **THEN** the day screen's day view says neither commitment is kept on Tuesday 1 September 2026
- **AND** a day screen opened afterwards at that place as of Monday 31 August 2026 says neither is
  kept on that date

#### Scenario: a commit is read as the entry the row it was made on offers

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150 and a commitment
  named "Journal" of the note kind, in that order and both on a schedule listing Monday, Wednesday
  and Saturday and both kept from 1 January 2026; "70.5" is committed on the first row; and "70.5"
  is then committed on the second row of the screen it then holds
- **THEN** the entry the first row of the screen it then holds offers says the number 70.5
- **AND** the entry the second row offers says the note "70.5"
- **AND** the day view says both commitments are kept on that date

#### Scenario: entering a note on a day screen that is not keeping a record changes nothing and keeps nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Journal" of the note kind, on a
  schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, and "Ran 8k." is
  committed on its one row
- **THEN** its day view still says the commitment is not kept on that date
- **AND** it still says it is not keeping a record
- **AND** the content at that place is byte-for-byte what it was before the screen was opened

#### Scenario: entering a note on one row leaves the other rows of the day as they were

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" of the tick kind, a commitment named "Journal" of the note kind
  and a commitment named "Weight" of the number kind with a range of 40 to 150, in that order, all
  three on a schedule listing all seven weekdays and all kept from 1 January 2026, and "Ran 8k." is
  committed on the second row
- **THEN** the day screen's day view holds three rows in that same order
- **AND** only the second says its commitment is kept

#### Scenario: entering a note on a day a day screen has moved back to keeps it on that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journal" of the note kind, on a schedule listing all seven weekdays,
  kept from 1 January 2026; it is moved to the day before; and "Ran 8k." is committed on its one row
- **THEN** its day view says the commitment is kept on Sunday 30 August 2026
- **AND** a day screen opened afterwards at that place as of Sunday 30 August 2026 says the
  commitment is kept on that date
- **AND** a day screen opened afterwards at that place as of Monday 31 August 2026 says the
  commitment is not kept on that date

#### Scenario: entering a note writes nothing to the roster's place

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place and a roster place
  where nothing has been kept, of a commitment named "Journal" of the note kind, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; the roster place is read once
  the screen has been opened; and "Ran 8k." is then committed on its one row, and nothing at all
  committed on the row it then holds
- **THEN** the content at the roster place is byte-for-byte what it was after the screen was opened
- **AND** the day screen says it is keeping its roster

### Requirement: A day screen adds what is committed in a row's total entry, and keeps the change before the day view says so

A day screen SHALL add, on one of its rows, the amount committed in its total entry to the additions
that day holds. A commit in a total entry SHALL always be an addition, never a replacement or a
take-back; one that says nothing SHALL keep nothing, take nothing back and change nothing. Which
entry a commit lands in SHALL be decided by the row it was made on and never by the text, for all
four kinds. The entry SHALL be the one the row offers, asked as of the today the screen was handed.
The change SHALL be kept at the record place before the day view says so, and the day view SHALL
then be formed again. Adding SHALL otherwise answer as entering a number does, under the requirement
on entering a number, except where this requirement or the one on reading a total entry states
otherwise.

#### Scenario: adding on a total row makes the day screen say what the day has added

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and "30" is committed on its one
  row
- **THEN** the entry the row the day screen then holds offers says "30 of 120"
- **AND** the day view says the commitment is not kept on that date

#### Scenario: a day's additions accumulate rather than replace one another

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and "30" is committed on its one
  row and then "30" again on the row it then holds
- **THEN** the entry the row the day screen then holds offers says "60 of 120"
- **AND** committing "45.5" on the row it then holds leaves it saying "105.5 of 120"

#### Scenario: an addition past the target keeps the day and says the true sum

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and "120" and then "30" are
  committed on the row it holds each time
- **THEN** the day screen's day view says the commitment is kept on that date
- **AND** the entry its row offers says "150 of 120"

#### Scenario: an addition that cannot be kept is refused and leaves the day view as it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing can be
  written — a path beneath an existing ordinary file — of a commitment named "Protein" of the total
  kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and "30" is committed on its one row
- **THEN** committing is refused with an error
- **AND** the entry the row the day screen then holds offers still says "0 of 120"
- **AND** a day screen opened afterwards at the same place says the same

#### Scenario: committing nothing at all in a total entry keeps nothing and takes nothing back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "30" and then "90" are committed
  on the row it holds each time; and nothing at all is then committed on the row it then holds
- **THEN** the entry the row the day screen then holds offers still says "120 of 120"
- **AND** the day view still says the commitment is kept on that date
- **AND** committing two spaces, and then a text of three line breaks, leaves it saying the same
- **AND** a day screen opened afterwards at the same place as of the same day says the same

#### Scenario: adding on a row the day screen's day view does not hold changes nothing

- **WHEN** two day screens of a commitment named "Protein" of the total kind with a target of 120,
  on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, are opened at one
  place where nothing has been kept, the first as of Monday 31 August 2026 and the second as of
  Wednesday 2 September 2026, and "30" is committed on the first screen in the second screen's row's
  total entry
- **THEN** the entry the first day screen's row offers still says "0 of 120"
- **AND** a day screen opened afterwards at that place as of Wednesday 2 September 2026 says "0 of
  120" too

#### Scenario: committing on a row that offers no total entry changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" of the tick kind and a commitment named "Protein" of the total
  kind with a target of 120, both on a schedule listing all seven weekdays and both kept from
  1 January 2026; "30" is committed on the row named "Gym"; the screen is then moved to the day
  after; and "30" is committed on the row it then holds named "Protein"
- **THEN** the day screen's day view says neither commitment is kept on Tuesday 1 September 2026
- **AND** a day screen opened afterwards at that place as of Monday 31 August 2026 says neither is
  kept on that date, and says "0 of 120" for "Protein"

#### Scenario: a commit is read as the entry the row it was made on offers, for all four kinds

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" of the tick kind, one named "Weight" of the number kind with a
  range of 40 to 150, one named "Journal" of the note kind and one named "Protein" of the total kind
  with a target of 120, in that order and all on a schedule listing Monday, Wednesday and Saturday
  and all kept from 1 January 2026, and "120" is committed in turn on each of the four rows the
  screen holds at the time
- **THEN** the entry the second row of the screen it then holds offers says the number 120
- **AND** the entry the third row offers says the note "120"
- **AND** the entry the fourth row offers says "120 of 120"
- **AND** the day view says "Gym" is not kept and the other three are kept on that date

#### Scenario: adding on a day screen that is not keeping a record changes nothing and keeps nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Protein" of the total kind with a
  target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, and
  "30" is committed on its one row
- **THEN** the entry its row offers still says "0 of 120"
- **AND** it still says it is not keeping a record
- **AND** the content at that place is byte-for-byte what it was before the screen was opened

#### Scenario: adding on one row leaves the other rows of the day as they were

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" of the tick kind, a commitment named "Protein" of the total kind
  with a target of 120 and a commitment named "Water" of the total kind with a target of 2, in that
  order, all three on a schedule listing all seven weekdays and all kept from 1 January 2026, and
  "120" is committed on the second row
- **THEN** the day screen's day view holds three rows in that same order
- **AND** only the second says its commitment is kept
- **AND** the entry the third row offers says "0 of 2"

#### Scenario: adding on a day a day screen has moved back to keeps it on that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing all seven weekdays, kept from 1 January 2026; it is moved to the day before; and "120" is
  committed on its one row
- **THEN** its day view says the commitment is kept on Sunday 30 August 2026
- **AND** a day screen opened afterwards at that place as of Sunday 30 August 2026 says the
  commitment is kept on that date
- **AND** a day screen opened afterwards at that place as of Monday 31 August 2026 says the
  commitment is not kept on that date, and says "0 of 120"

#### Scenario: adding writes nothing to the roster's place

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place and a roster place
  where nothing has been kept, of a commitment named "Protein" of the total kind with a target of
  120, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026; the roster
  place is read once the screen has been opened; and "30" is then committed on its one row, and
  nothing at all committed on the row it then holds
- **THEN** the content at the roster place is byte-for-byte what it was after the screen was opened
- **AND** the day screen says it is keeping its roster

### Requirement: A day screen answers whether it offers the way back to today

A day screen SHALL say whether it offers the way back to the today it was handed, offering it where
the day being shown is not that today and none where it is. The answer SHALL be about the control
and not the position, about the day being shown and the today and nothing else, and MUST NOT stand
in for whether the screen shows its today. It SHALL take no day from the caller and read no clock,
and SHALL be measured against the today last handed. It SHALL follow the day being shown, a move
with nowhere to go MUST NOT change it, and a new today SHALL be answered against the days as they
stand. Offering none SHALL NOT make the way back a refusal: it is still done from whatever day the
screen shows, including its today, leaving it showing that today.

#### Scenario: a day screen moved into the past offers the way back to today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day before
- **THEN** it offers the way back to today
- **AND** a screen moved to the day before three times offers it too

#### Scenario: a day screen moved into the future offers the way back to today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day after
- **THEN** it offers the way back to today
- **AND** a screen moved to the day after three times offers it too

#### Scenario: a day screen offers no way back to today once it has gone back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day before twice; and it is then sent back to today
- **THEN** it offers no way back to today
- **AND** a second screen opened the same way, moved to the day before and then to the day after,
  offers none either

#### Scenario: going back to today on a day screen that offers no way back leaves it showing that today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is sent back to today without having been moved
- **THEN** its day picker opens on Monday 31 August 2026
- **AND** it offers no way back to today, exactly as it did before

#### Scenario: a day screen shown again on a later day offers the way back to today from the day it stayed on

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day before; and the app is then shown again as of Wednesday
  2 September 2026 with something open over the day
- **THEN** it offers the way back to today
- **AND** sent back, its day picker opens on Wednesday 2 September 2026 and it offers no way back

#### Scenario: a day screen showing its today when the app is shown again on a later day offers no way back to today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and the app is shown again as of Wednesday 2 September 2026 without it having been
  moved
- **THEN** it offers no way back to today
- **AND** its day picker opens on Wednesday 2 September 2026

#### Scenario: a day screen the day it is showing has caught up with offers no way back to today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day after; and the app is then shown again as of Tuesday
  1 September 2026
- **THEN** it offers no way back to today
- **AND** its day picker opens on Tuesday 1 September 2026

#### Scenario: a day screen whose move had nowhere to go offers no way back to today

- **WHEN** a day screen is opened as of Saturday 1 January 1583, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 1583, and it is moved to the day before; and a second day screen is opened the same way
  as of Friday 31 December 9999 and moved to the day after
- **THEN** neither offers a way back to today
- **AND** the first, moved to the day after, offers the way back

#### Scenario: a day screen that cannot read its record says whether it offers the way back to today like any other

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes that
  is not what a record is written as, of a commitment named "Journaling" on a schedule listing all
  seven weekdays, kept from 1 January 2026, and it is moved to the day before
- **THEN** it offers the way back to today
- **AND** it says it is not keeping a record
- **AND** sent back, it offers no way back to today and still says it is not keeping a record

### Requirement: A day view says its day as its weekday

A day view SHALL say the day it is of in words, as its day title, read off its date and off nothing
else: it MUST NOT read a clock, and MUST NOT depend on the rows it holds or on whether any is kept.
It SHALL be the name of the weekday its date falls on and nothing else — no day of the month, no
month, no year, no word in front of it — and the names SHALL be the three-letter "Mon", "Tue",
"Wed", "Thu", "Fri", "Sat" and "Sun". It SHALL NOT depend on any other day: two dates on the same
weekday SHALL have the same title. The names SHALL be this capability's own English and MUST NOT
come from the device's language, region, locale or calendar. What day of the month, month and year
it is SHALL be said by the day picker, never here.

#### Scenario: every weekday is said by its own name

- **WHEN** the day views of the seven days from Monday 31 August 2026 to Sunday 6 September 2026 are
  each asked what their day is
- **THEN** they say "Mon", "Tue", "Wed", "Thu", "Fri", "Sat" and "Sun"

#### Scenario: two day views whose dates fall on the same weekday say the same day title

- **WHEN** the day views of Monday 31 August 2026, of Monday 15 June 2026 and of Monday 3 January
  1583 are each asked what their day is
- **THEN** each of them says "Mon"

#### Scenario: a day view says its day in the first supported year and in the last

- **WHEN** a day view of Saturday 1 January 1583 is asked what its day is
- **THEN** it says "Sat"
- **AND** a day view of Friday 31 December 9999 says "Fri"

#### Scenario: a day view says the leap day of a leap year

- **WHEN** a day view of Tuesday 29 February 2028 is asked what its day is
- **THEN** it says "Tue"

#### Scenario: a day view holding no rows says its day just the same

- **WHEN** a day view of no commitments at all on Wednesday 2 September 2026 is asked what its day is
- **THEN** it holds no rows
- **AND** it says "Wed"

### Requirement: A day screen says which day it is showing

A day screen SHALL say the day it is showing, and that SHALL be its day view's day title, to which
it adds nothing; the words SHALL follow the day being shown and nothing else. They MUST NOT follow
the today the screen was handed, and no word, mark or spacing SHALL tell a screen showing its today
from one showing any other day; whether it is that today is answered by *A day screen answers
whether it offers the way back to today*. A day screen MUST NOT read a clock to say its day, and
SHALL go on saying the day it was handed until it is moved, a day is picked, or the app is shown
again. A tick made on it MUST NOT change what it says the day is. It SHALL say its day whether or
not it is keeping a record or a roster.

#### Scenario: a day screen says its day the same way whether or not it is showing its today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day before seven times, onto Monday 24 August 2026
- **THEN** it says the day is "Mon", exactly as it did before it was moved
- **AND** it offers the way back to today, where before it was moved it offered none

#### Scenario: a day screen says the day its own day view says

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026
- **THEN** what it says the day is is what its day view says

#### Scenario: a day screen says the day it was handed rather than the day it really is

- **WHEN** a day screen is opened as of Monday 3 January 1583, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 1583
- **THEN** it says the day is "Mon"
- **AND** a day screen opened the same way as of Friday 31 December 9999 says the day is "Fri"

#### Scenario: a day screen shown again on a later day says that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and the app is then shown again as of Tuesday 1 September 2026
- **THEN** it says the day is "Tue"

#### Scenario: a day screen moved to another day says that day

- **WHEN** a day screen is opened as of Thursday 3 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day before
- **THEN** it says the day is "Wed"
- **AND** moving it to the day before again makes it say the day is "Tue"

#### Scenario: a day screen sent back onto today says that today's weekday

- **WHEN** a day screen is opened as of Thursday 3 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day before twice; and it is then sent back to today
- **THEN** it says the day is "Thu"

#### Scenario: a day screen showing a day picked on its day picker says that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and Wednesday 10 June 2026 is picked
- **THEN** it says the day is "Wed"

#### Scenario: a day screen that cannot read its record still says the day

- **WHEN** a day screen is opened as of Monday 31 August 2026, of a commitment named "Journaling" on
  a schedule listing all seven weekdays, kept from 1 January 2026, at a place holding a run of bytes
  that is not a record
- **THEN** it says it is not keeping a record
- **AND** it says the day is "Mon"

#### Scenario: a day screen says the same day after a tick is made on it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and its one row is ticked
- **THEN** it says the day is "Mon", exactly as it did before the tick

### Requirement: A day view draws the one-offs standing on its date as one group headed One-offs

A day view MAY be handed one-offs and a today beside its commitments. It SHALL then hold one group
of one-off rows, headed "One-offs" in this package's own words, holding a row for each one-off
standing on its date as of that today, in the order the `one-off` capability answers them; a day
view MUST NOT order them itself. Where none stands on its date it SHALL still hold that group,
holding no rows. That group SHALL NOT be one of its groups of commitments, its rows SHALL NOT be
among the commitment rows it holds, and it SHALL come after every group of commitments. A day view
handed no one-offs SHALL hold no One-offs group. A one-off row SHALL say its one-off's name exactly
as given.

#### Scenario: a day view holds a One-offs group of the one-offs standing on its date

- **WHEN** a day view is formed on Monday 28 September 2026 as of that same day, from a history that
  has taken no tick, of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, and of one-offs holding "Call mum" on 25 September 2026 and "Send form"
  on 30 September 2026, neither done
- **THEN** it holds one group of commitments, with no category, holding one row named "Journaling"
- **AND** it holds a One-offs group headed "One-offs", holding one row named "Call mum"
- **AND** its commitment rows are named "Journaling" alone

#### Scenario: a day view of a past day draws no undone one-off owed on that day

- **WHEN** a day view is formed on Friday 25 September 2026 as of Monday 28 September 2026, from a
  history that has taken no tick, of no commitments at all and of one-offs holding "Call mum" on
  25 September 2026, not done
- **THEN** it holds a One-offs group headed "One-offs", holding no rows
- **AND** a day view formed on that date from that same history of no commitments and handed no
  one-offs holds no One-offs group

#### Scenario: a day view's one-off rows are in the order one-offs answer them

- **WHEN** a day view is formed on Monday 28 September 2026 as of that same day, from a history that
  has taken no tick, of no commitments at all and of one-offs to which "Send form" on 28 September
  2026, "Call mum" on 25 September 2026 and "Book dentist" on 25 September 2026 were added in that
  order, none done
- **THEN** its One-offs group holds rows named "Call mum", "Book dentist" and then "Send form"
- **AND** it holds no group of commitments and no commitment rows

### Requirement: A one-off row says how late it is while undone, and offers its tick where its day has arrived

A one-off row SHALL say whether its one-off is done. In the place a commitment row says its rhythm,
it SHALL say how many days late its one-off is where the one-off is not done and the row's date is
later than the one-off's date, and SHALL say nothing there otherwise. The count SHALL be the row's
date less the one-off's date in calendar days, said "1 day late" for one and "N days late" for any
other number, however large, and MUST NOT be said in weeks, months or as a date. A one-off row
SHALL offer its tick when asked as of a today no earlier than its date, whether or not its one-off is
done, and SHALL offer none when asked as of an earlier today; the day it is asked as of SHALL be
given to it. A row offering no tick SHALL still be held.

#### Scenario: an undone one-off row on a day after its date says how many days late it is

- **WHEN** a day view is formed on Monday 28 September 2026 as of that same day, of no commitments at
  all and of one-offs holding "Call mum" on 25 September 2026 and "Call dad" on 27 September 2026,
  neither done
- **THEN** the row named "Call mum" says "3 days late" and says it is not done
- **AND** the row named "Call dad" says "1 day late"

#### Scenario: a one-off row late by more than a year still says days

- **WHEN** a day view is formed on Monday 28 September 2026 as of that same day, of no commitments at
  all and of one-offs holding "Renew passport" on 24 August 2025, not done
- **THEN** its one row says "400 days late"

#### Scenario: a one-off row on its own date says nothing in the rhythm's place

- **WHEN** a day view is formed on Monday 28 September 2026 as of that same day, of no commitments at
  all and of one-offs holding "Send form" on 28 September 2026, not done
- **THEN** its one row says nothing in the rhythm's place
- **AND** the row of a day view formed the same way on Wednesday 30 September 2026, of one-offs
  holding "Pay fine" on 30 September 2026, says nothing there either

#### Scenario: a one-off ticked late says nothing in the rhythm's place on the day it was ticked

- **WHEN** a day view is formed on Monday 28 September 2026 as of Monday 5 October 2026, of no
  commitments at all and of one-offs holding "Call mum" on 25 September 2026, ticked on
  28 September 2026
- **THEN** its one row says it is done and says nothing in the rhythm's place
- **AND** a day view formed on that same date as of 28 September 2026 holds a row saying the same

#### Scenario: a one-off row offers its tick where its day has arrived, done or not

- **WHEN** a day view is formed on Monday 28 September 2026 as of that same day, of no commitments at
  all and of one-offs holding "Call mum" on 25 September 2026, not done, and "Call dad" on
  28 September 2026, ticked on 28 September 2026, and each row is asked as of that same day
- **THEN** both rows offer their tick
- **AND** a row of "Pay fine" on 30 September 2026, not done, in a day view formed on that date as of
  28 September 2026, offers no tick asked as of 28 September 2026 and offers one asked as of
  30 September 2026
- **AND** the row of "Call dad" in a day view formed on 28 September 2026 as of 5 October 2026 offers
  its tick asked as of 5 October 2026

### Requirement: A one-off row is its one-off, its date and whether it is done

A one-off row SHALL be its one-off, its day view's date and whether its one-off is done. Two one-off
rows SHALL be the same row exactly when all three agree, and SHALL be different rows when any one
differs. A one-off row SHALL give back its name, what it says in the rhythm's place, whether its
one-off is done and whether it offers its tick, and MUST NOT give back the one-off, the one-off's
date or the row's date. A one-off row SHALL also give back a key. The keys of two one-off rows SHALL
be equal exactly when their one-offs and their dates agree, whether or not either one-off is done,
and a key MUST NOT give back the one-off, the one-off's date or the row's date.

#### Scenario: two one-off rows alike in one-off, date and whether done are the same row

- **WHEN** two day views are formed on Monday 28 September 2026 as of that same day, each of no
  commitments at all and of one-offs holding "Call mum" on 25 September 2026, the first with it not
  done and the second with it not done either
- **THEN** the two one-off rows are the same row
- **AND** a third day view formed the same way with "Call mum" ticked on 28 September 2026 holds a
  row that is a different row from both

#### Scenario: two one-off rows of one one-off on different dates are different rows

- **WHEN** a day view is formed on Monday 28 September 2026 as of that same day and another on
  Tuesday 29 September 2026 as of that same day, each of no commitments at all and of one-offs
  holding "Call mum" on 25 September 2026, not done
- **THEN** the first row says "3 days late" and the second says "4 days late"
- **AND** the two rows are different rows

#### Scenario: a one-off row keeps its key when its one-off is ticked, and no other row shares it

- **WHEN** a day view is formed on Monday 28 September 2026 as of that same day, of no commitments at
  all and of one-offs holding "Call mum" on 25 September 2026 and "Call mum" on 28 September 2026,
  neither done; and a second is formed the same way with "Call mum" on 25 September 2026 ticked on
  28 September 2026
- **THEN** the row of the first saying "3 days late" and the row of the second saying it is done
  have the same key, and are different rows
- **AND** the two rows of the first day view have different keys
- **AND** the row of "Call mum" on 25 September 2026, not done, in a day view formed the same way on
  Tuesday 29 September 2026 as of that same day has a different key from the row of the first
  saying "3 days late"

### Requirement: A day screen keeps its one-offs at its own place, beside its record and its roster

A day screen SHALL name the place it keeps its one-offs at, and MUST NOT leave that choice to
whatever draws it. The place SHALL be one file inside a directory belonging to this app, within the
directory the platform reserves for an application's own supporting data — `Application Support` —
so that its contents survive the app being closed, being force-quit and the device being restarted,
and are carried in a backup of the device. It MUST NOT be the caches directory and MUST NOT be the
temporary directory. It SHALL be the same place every time it is asked for, and SHALL be neither the
place the day screen keeps its record at nor the place it keeps its roster at.

#### Scenario: the place a day screen keeps its one-offs is a file of the app's own under Application Support

- **WHEN** the place a day screen keeps its one-offs at is asked for
- **THEN** it is one file inside a directory of this app's own within the platform's
  application-support directory, rather than directly inside it
- **AND** it is not inside the platform's caches directory, and not inside the temporary directory

#### Scenario: the place a day screen keeps its one-offs is the same place every time it is asked

- **WHEN** the place a day screen keeps its one-offs at is asked for twice
- **THEN** the two are the same place

#### Scenario: the place a day screen keeps its one-offs is neither its record place nor its roster place

- **WHEN** the places a day screen keeps its one-offs, its record and its roster at are all asked for
- **THEN** the three are three different places

### Requirement: A day screen that cannot read its one-offs draws its commitments and no One-offs group

Opening a day screen at a one-off place holding something that cannot be read as one-offs SHALL give
a day screen rather than an error. It SHALL draw its commitments exactly as it would otherwise, hold
no One-offs group on any day, say that it is not keeping one-offs, and leave what is at that place
exactly as it was. It SHALL say which of two things is so: the one-offs were written by a later
version of DayByDay, or they only could not be read; it MUST NOT tell any other reason apart, nor
name a later version for any other refusal. What a day screen says about its one-offs SHALL be read
off the one-off place alone, and what it says about its record and its roster SHALL NOT be read off
that place.

#### Scenario: a day screen whose one-off place cannot be read draws its commitments and no One-offs group

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Monday 28 September 2026, at a one-off place holding a
  run of bytes that is not what one-offs are written as, at a record place and a roster place where
  nothing has been kept
- **THEN** its day view holds one row, named "Journaling", and no One-offs group
- **AND** it says it is not keeping one-offs, and does not say they were written by a later version
  of DayByDay
- **AND** it says it is keeping a record and keeping a roster
- **AND** the content at that one-off place is byte-for-byte what it was before the screen was opened
- **AND** a day screen opened the same way at a one-off place that is a directory holding nothing
  says the same, and that place is still a directory holding nothing

#### Scenario: one-offs written in a later form make a day screen that says they are from a later version

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Monday 28 September 2026, at a one-off place holding a
  one-off store written in a form one later than the form this app writes, holding no one-offs, at a
  record place and a roster place where nothing has been kept
- **THEN** it says it is not keeping one-offs
- **AND** it says the one-offs were written by a later version of DayByDay
- **AND** its day view holds one row, named "Journaling", and no One-offs group
- **AND** the content at that one-off place is byte-for-byte what it was before the screen was opened

#### Scenario: a day screen that cannot read its record still draws and ticks its one-offs

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place, and a day
  screen of no commitments at all is opened at that one-off place as of Monday 28 September 2026, at
  a record place holding a run of bytes that is not what a record is written as and a roster place
  where nothing has been kept; and its one one-off row is ticked
- **THEN** it says it is not keeping a record and says it is keeping one-offs
- **AND** its One-offs group holds one row, named "Call mum", saying it is done

### Requirement: A day screen makes and takes back a one-off row's tick on the today, and keeps the change before the day view says so

A day screen SHALL make the tick a one-off row offers where its one-off is not done, and SHALL take
that tick back where it is done; which of the two SHALL be read off the row. A tick SHALL record the
today the screen was last handed and MUST NOT record the day being shown. The change SHALL be kept
at the one-off place before the day view says so, every day view then being formed again from the
one-offs as they stand. A change that could not be kept SHALL be refused to the caller and SHALL
leave the day view as it was. A one-off row the screen's day view does not hold, and one offering no
tick as of that today, SHALL change nothing and SHALL throw nothing. A one-off change MUST NOT write
to the record's place or the roster's.

#### Scenario: ticking a late one-off row keeps it done on the today and it says nothing late

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place; a day screen
  of no commitments at all is opened at that one-off place as of Monday 28 September 2026, at a
  record place and a roster place where nothing has been kept; and its one one-off row is ticked
- **THEN** its One-offs group holds one row, named "Call mum", saying it is done and saying nothing
  in the rhythm's place
- **AND** a one-off store opened afterwards at that one-off place holds "Call mum" standing on
  28 September 2026 as of 5 October 2026
- **AND** nothing has been kept at its record place or its roster place

#### Scenario: a one-off tick taken back on a past day leaves that day and stands on today again

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place and ticked
  there on 25 September 2026; a day screen of a commitment named "Journaling" on a schedule listing
  all seven weekdays, kept from 1 January 2026, is opened at that one-off place as of Monday
  28 September 2026, at a record place and a roster place where nothing has been kept; Friday
  25 September 2026 is picked; and its one one-off row is ticked
- **THEN** its One-offs group holds no rows
- **AND** sent back to today, its One-offs group holds one row, named "Call mum", saying it is not
  done and saying "3 days late"

#### Scenario: a one-off tick that cannot be kept is refused and leaves the day view as it was

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place that is then
  made so that it can be read from but not written to, and a day screen of no commitments at all is
  opened at that one-off place as of Monday 28 September 2026, at a record place and a roster place
  where nothing has been kept; and its one one-off row is ticked
- **THEN** ticking is refused with an error
- **AND** its One-offs group still holds one row, named "Call mum", saying it is not done
- **AND** a one-off store opened afterwards at that place holds "Call mum" not done

#### Scenario: ticking a one-off row that the day view does not hold or that offers no tick changes nothing

- **WHEN** one-offs named "Call mum" on 25 September 2026 and "Pay fine" on 29 September 2026 are
  added at a one-off place; two day screens of no commitments at all are opened at that one-off
  place, the first as of Monday 28 September 2026 and the second as of Tuesday 29 September 2026,
  each at a record place and a roster place of its own where nothing has been kept; the second
  screen's row named "Call mum" is ticked on the first screen; and the first screen is then moved
  to the day after and its own row named "Pay fine", which offers no tick as of 28 September 2026,
  is ticked
- **THEN** neither ticking is refused with an error
- **AND** the first screen's One-offs group still holds one row, named "Pay fine", saying it is not
  done
- **AND** sent back to today, its One-offs group holds one row, named "Call mum", saying it is not
  done
- **AND** the content at that one-off place is byte-for-byte what it was before either was ticked

### Requirement: A day screen tells on the one-off row that was tapped that its change could not be kept

Where a one-off tick or removal cannot be kept, a day screen SHALL tell it on the one-off row tapped
as well as refusing it to the caller, and what it tells SHALL name no cause. A day screen SHALL tell
at most one row at a time, whether a commitment row or a one-off row: a refusal on a one-off row
SHALL move what is told onto that row and leave nothing told on any commitment row, and a refusal on
a commitment row SHALL leave nothing told on any one-off row. Telling on a one-off row MUST NOT
change what a day screen says about keeping one-offs.

#### Scenario: a refused one-off tick is told on its row and ends what was told on a commitment row

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place that is then
  made so that it can be read from but not written to; a day screen of a commitment named
  "Journaling" on a schedule listing all seven weekdays, kept from 1 January 2026, is opened at that
  one-off place as of Monday 28 September 2026, at a record place where nothing can be written — a
  path beneath an existing ordinary file — and a roster place where nothing has been kept; its one
  commitment row is ticked and refused; and its one one-off row is then ticked
- **THEN** ticking the one-off row is refused with an error
- **AND** it tells, on the one-off row, that the change could not be kept, naming no cause
- **AND** it tells nothing on the commitment row
- **AND** it still says it is keeping one-offs

#### Scenario: a refused commitment tick ends what was told on a one-off row

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place that is then
  made so that it can be read from but not written to; a day screen of a commitment named
  "Journaling" on a schedule listing all seven weekdays, kept from 1 January 2026, is opened at that
  one-off place as of Monday 28 September 2026, at a record place where nothing can be written — a
  path beneath an existing ordinary file — and a roster place where nothing has been kept; its one
  one-off row is ticked and refused; and its one commitment row is then ticked
- **THEN** it tells, on the commitment row, that the change could not be kept
- **AND** it tells nothing on the one-off row

#### Scenario: a one-off removal that cannot be kept is refused with an error and told on its row

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place that is then
  made so that it can be read from but not written to; a day screen of no commitments at all is
  opened at that one-off place as of Monday 28 September 2026, at a record place and a roster place
  where nothing has been kept; and removal is asked of its one one-off row
- **THEN** removing is refused with an error
- **AND** it tells, on that one-off row, that the change could not be kept, naming no cause
- **AND** its One-offs group still holds one row, named "Call mum"
- **AND** it tells nothing under its one-off entry

### Requirement: A day screen adds a one-off committed in its one-off entry on the day it is showing

A day screen SHALL add a one-off named what is committed in its one-off entry, with blank space at
both ends disregarded, dated the day it is showing and no other day. Where that day is earlier than
the today it was last handed, the one-off SHALL be added already done on that day; on that today or
a later day it SHALL be added not done. The addition SHALL be kept at the one-off place before the
day view says so, every day view then being formed again, and, as every change reaching that place
does, SHALL end what the screen tells on a row. A commit saying nothing SHALL add nothing, write
nothing and tell nothing, and SHALL leave whatever is already told as it was. A day screen not
keeping one-offs SHALL add nothing, throw nothing and tell nothing, whatever is committed.

#### Scenario: a one-off committed in the one-off entry on today is added not done on today

- **WHEN** a day screen of no commitments at all is opened as of Monday 28 September 2026, at a
  one-off place, a record place and a roster place where nothing has been kept, and "Call mum" is
  committed in its one-off entry
- **THEN** its One-offs group holds one row, named "Call mum", saying it is not done and saying
  nothing in the rhythm's place
- **AND** a one-off store opened afterwards at that one-off place holds "Call mum" on 28 September
  2026, standing on 5 October 2026 as of 5 October 2026
- **AND** nothing has been kept at its record place or its roster place

#### Scenario: a one-off committed on a later day is added not done on that day and offers no tick

- **WHEN** a day screen of no commitments at all is opened as of Monday 28 September 2026, at a
  one-off place, a record place and a roster place where nothing has been kept; it is moved to the
  day after; and "Send form" is committed in its one-off entry
- **THEN** its One-offs group holds one row, named "Send form", saying it is not done and offering no
  tick as of 28 September 2026
- **AND** sent back to today, its One-offs group holds no rows
- **AND** a one-off store opened afterwards at that one-off place holds "Send form" on 29 September
  2026, not done

#### Scenario: a one-off committed on a past day is added already done on that day and stays on it

- **WHEN** a day screen of no commitments at all is opened as of Monday 28 September 2026, at a
  one-off place, a record place and a roster place where nothing has been kept; it is moved to the
  day before; and "Call mum" is committed in its one-off entry
- **THEN** its One-offs group holds one row, named "Call mum", saying it is done
- **AND** sent back to today, its One-offs group holds no rows
- **AND** a one-off store opened afterwards at that one-off place holds "Call mum" on 27 September
  2026, standing on 27 September 2026 as of 5 October 2026

#### Scenario: blank space around a name committed in the one-off entry is not part of the one-off added

- **WHEN** a day screen of no commitments at all is opened as of Monday 28 September 2026, at a
  one-off place, a record place and a roster place where nothing has been kept, and a text of two
  spaces, then "Call mum", then one space is committed in its one-off entry
- **THEN** its One-offs group holds one row, named "Call mum"
- **AND** a one-off store opened afterwards at that one-off place holds a one-off named "Call mum" on
  28 September 2026 and none whose name has blank space at either end

#### Scenario: a commit saying nothing in the one-off entry adds nothing and tells nothing

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Monday 28 September 2026, at a record place where
  nothing can be written — a path beneath an existing ordinary file — and a one-off place and a
  roster place where nothing has been kept; its one commitment row is ticked and refused; and an
  empty text and then a text of blank space alone are committed in its one-off entry
- **THEN** its One-offs group holds no rows
- **AND** it tells nothing under its one-off entry
- **AND** it still tells, on its commitment row, that the change could not be kept
- **AND** nothing has been kept at its one-off place

#### Scenario: a day screen not keeping one-offs adds nothing whatever is committed in its one-off entry

- **WHEN** a day screen of no commitments at all is opened as of Monday 28 September 2026, at a
  one-off place holding a run of bytes that is not what one-offs are written as, at a record place
  and a roster place where nothing has been kept, and "Call mum" is committed in its one-off entry
- **THEN** committing is not refused with an error
- **AND** its day view holds no One-offs group, and it tells nothing under its one-off entry
- **AND** the content at that one-off place is byte-for-byte what it was before the screen was opened
- **AND** a day screen opened the same way at a one-off place holding a one-off store written in a
  form one later than the form this app writes says and keeps the same

#### Scenario: a one-off added ends what a day screen tells on a row

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Monday 28 September 2026, at a record place where
  nothing can be written — a path beneath an existing ordinary file — and a one-off place and a
  roster place where nothing has been kept; its one commitment row is ticked and refused; and
  "Call mum" is committed in its one-off entry
- **THEN** its One-offs group holds one row, named "Call mum"
- **AND** it tells nothing on any row

### Requirement: A day screen refuses an add or a rename it cannot make, and tells it under the field it was committed in

Where a one-off with the committed name, blank space at both ends disregarded, is already held on
the date an add or a rename would give, done or not and wherever it stands, the add or rename SHALL
be refused without an error and keep nothing, and the screen SHALL tell "Already on this day". Where
an add or a rename, a rename committed saying nothing included, cannot be kept at the one-off place,
it SHALL be refused to the caller with an error, keep nothing, and be told naming no cause. What is
told SHALL be told under the one-off entry for an add and under the row's name field for a rename,
and SHALL carry the text committed exactly as it was typed. It SHALL NOT be what the screen tells on
a row, and neither SHALL end, move or replace the other.

#### Scenario: an add of a name already held on the day shown is refused and told under the one-off entry

- **WHEN** a one-off named "Call mum" on 28 September 2026 is added at a one-off place; a day screen
  of no commitments at all is opened at that one-off place as of Monday 28 September 2026, at a
  record place and a roster place where nothing has been kept; and "Call mum" followed by one space
  is committed in its one-off entry
- **THEN** committing is not refused with an error
- **AND** its One-offs group holds one row, named "Call mum"
- **AND** it tells, under its one-off entry, "Already on this day", carrying the text "Call mum"
  followed by one space
- **AND** the content at that one-off place is byte-for-byte what it was before the commit
- **AND** where "Call mum" on 28 September 2026 was added there already done on that day, the commit
  is refused and told the same way

#### Scenario: an add is refused on a past day where a one-off of that name owed there now stands on today

- **WHEN** a one-off named "Call mum" on 25 September 2026, not done, is added at a one-off place; a
  day screen of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is opened at that one-off place as of Monday 28 September 2026, at a record place
  and a roster place where nothing has been kept; Friday 25 September 2026 is picked; and "Call mum"
  is committed in its one-off entry
- **THEN** it tells, under its one-off entry, "Already on this day"
- **AND** its One-offs group holds no rows
- **AND** sent back to today, with "Call mum" committed in its one-off entry again, its One-offs
  group holds two rows named "Call mum", the first saying "3 days late" and the second saying
  nothing in the rhythm's place

#### Scenario: an add that cannot be kept is refused with an error and told under the one-off entry beside what is told on a row

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Monday 28 September 2026, at a record place where
  nothing can be written — a path beneath an existing ordinary file — at a one-off place that can be
  read from but not written to and where nothing has been kept, and at a roster place where nothing
  has been kept; its one commitment row is ticked and refused; and "Call mum" is committed in its
  one-off entry
- **THEN** committing is refused with an error
- **AND** it tells, under its one-off entry, that the one-off could not be kept, naming no cause and
  carrying the text "Call mum"
- **AND** it still tells, on its commitment row, that the change could not be kept
- **AND** its One-offs group holds no rows

#### Scenario: a rename onto a one-off already held is refused and told under its row, which keeps its name

- **WHEN** one-offs named "Call mum" and then "Ring mum", both on 28 September 2026, are added at a
  one-off place; a day screen of no commitments at all is opened at that one-off place as of Monday
  28 September 2026, at a record place and a roster place where nothing has been kept; and
  "Ring mum" is committed in the name field of the row named "Call mum"
- **THEN** committing is not refused with an error
- **AND** its One-offs group holds rows named "Call mum" and then "Ring mum"
- **AND** it tells, under the name field of the row named "Call mum", "Already on this day",
  carrying the text "Ring mum"
- **AND** it tells nothing under its one-off entry
- **AND** the content at that one-off place is byte-for-byte what it was before the commit

#### Scenario: a rename that cannot be kept is refused with an error and told under its row

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place that is then
  made so that it can be read from but not written to; a day screen of no commitments at all is
  opened at that one-off place as of Monday 28 September 2026, at a record place and a roster place
  where nothing has been kept; and "Ring mum" is committed in the name field of its one one-off row
- **THEN** committing is refused with an error
- **AND** it tells, under that row's name field, that the one-off could not be kept, naming no cause
  and carrying the text "Ring mum"
- **AND** it tells nothing on any row
- **AND** its One-offs group still holds one row, named "Call mum"
- **AND** a text of blank space alone committed in that name field is refused and told the same way,
  and that row is still held

### Requirement: What a day screen tells under a one-off name field lasts until its text is edited, the day it is showing changes, or the app is shown again

What a day screen tells under its one-off entry or under a one-off row's name field SHALL stand
until the text in that field is edited, a commit from that field is kept, the day being shown
changes, or the app is shown again, and SHALL then be told no longer. The day changing, and never
the gesture made, SHALL end it, so a screen on its today sent back to today SHALL leave it standing.
Nothing else SHALL end it: a change kept on a row or from another field, a refusal told on a row,
and being returned to SHALL NOT, save being returned to from a commitments screen that has restored
a copy, which SHALL. A day screen SHALL tell under at most one one-off name field at a
time, and a refusal in another field SHALL replace what it was telling. What is told under a row's
name field SHALL also end when the day view no longer holds that row.

#### Scenario: what is told under the one-off entry stands when a change is kept on a row or from another field and when returned to

- **WHEN** one-offs named "Pay fine" on 25 September 2026 and "Call mum" on 28 September 2026 are
  added at a one-off place; a day screen of a commitment named "Journaling" on a schedule listing all
  seven weekdays, kept from 1 January 2026, is opened at that one-off place as of Monday
  28 September 2026, at a record place and a roster place where nothing has been kept; "Call mum" is
  committed in its one-off entry and refused; its commitment row is ticked; "Pay the fine" is
  committed in the name field of the row named "Pay fine"; and it is returned to
- **THEN** it still tells, under its one-off entry, "Already on this day"
- **AND** its day view says "Journaling" is kept on that date
- **AND** its One-offs group holds rows named "Pay the fine" and then "Call mum"

#### Scenario: what is told under a one-off name field ends when its text is edited or a commit from it is kept

- **WHEN** a one-off named "Call mum" on 28 September 2026 is added at a one-off place; a day screen
  of no commitments at all is opened at that one-off place as of Monday 28 September 2026, at a
  record place and a roster place where nothing has been kept; "Call mum" is committed in its one-off
  entry and refused; and the text in its one-off entry is then edited
- **THEN** it tells nothing under its one-off entry or under any one-off row's name field
- **AND** its One-offs group holds one row, named "Call mum"
- **AND** after "Call mum" is committed in its one-off entry and refused again, and "Call dad" is
  committed there with no edit told between, its One-offs group holds rows named "Call mum" and then
  "Call dad", and it tells nothing under its one-off entry

#### Scenario: what is told under a one-off name field ends when the day being shown changes and stands when today is sent back to today

- **WHEN** a one-off named "Call mum" on 28 September 2026 is added at a one-off place; a day screen
  of no commitments at all is opened at that one-off place as of Monday 28 September 2026, at a
  record place and a roster place where nothing has been kept; "Call mum" is committed in its one-off
  entry and refused; and it is sent back to today without having been moved
- **THEN** it still tells, under its one-off entry, "Already on this day"
- **AND** after it is moved to the day after, it tells nothing under its one-off entry
- **AND** a day screen opened the same way, on which "Call mum" is committed and refused and
  Wednesday 30 September 2026 is then picked, tells nothing under its one-off entry

#### Scenario: what is told under a one-off name field ends when the app is shown again

- **WHEN** a one-off named "Call mum" on 28 September 2026 is added at a one-off place; a day screen
  of no commitments at all is opened at that one-off place as of Monday 28 September 2026, at a
  record place and a roster place where nothing has been kept; "Call mum" is committed in its one-off
  entry and refused; and the app is shown again as of that same day
- **THEN** it tells nothing under its one-off entry
- **AND** its One-offs group holds one row, named "Call mum"

#### Scenario: a refusal under one one-off name field replaces what is told under another, and ends when its row is no longer held

- **WHEN** one-offs named "Call mum" and then "Ring mum", both on 28 September 2026, are added at a
  one-off place; a day screen of no commitments at all is opened at that one-off place as of Monday
  28 September 2026, at a record place and a roster place where nothing has been kept; "Call mum" is
  committed in its one-off entry and refused; and "Ring mum" is then committed in the name field of
  the row named "Call mum" and refused
- **THEN** it tells, under the name field of the row named "Call mum", "Already on this day"
- **AND** it tells nothing under its one-off entry
- **AND** after the row named "Call mum" is ticked, it tells nothing under its one-off entry or under
  any one-off row's name field

#### Scenario: a rename committed with its row's own name leaves a refusal already told under that row standing

- **WHEN** one-offs named "Call mum" and then "Ring mum", both on 28 September 2026, are added at a
  one-off place; a day screen of no commitments at all is opened at that one-off place as of Monday
  28 September 2026, at a record place and a roster place where nothing has been kept; "Ring mum" is
  committed in the name field of the row named "Call mum" and refused; and "Call mum" is then
  committed in that same name field
- **THEN** committing is not refused with an error
- **AND** it still tells, under the name field of the row named "Call mum", "Already on this day",
  carrying the text "Ring mum"
- **AND** its One-offs group holds rows named "Call mum" and then "Ring mum"

### Requirement: A day screen renames and removes the one-off a row holds, on any day and done or not

A day screen SHALL rename the one-off a one-off row holds to the text committed in that row's name
field, with blank space at both ends disregarded, and SHALL remove that one-off outright when removal
is asked of the row. Either SHALL be made on any one-off row its day view holds, done or not and
whether or not it offers its tick, and SHALL be kept at the one-off place before the day view says
so. A rename SHALL keep the one-off's date, whether it is done and the day it was done. A rename
committed saying nothing SHALL remove the one-off, and one whose text, so disregarded, is the row's
own name SHALL change nothing, write nothing and tell nothing. A one-off row the day view does not
hold SHALL change nothing, throw nothing and tell nothing, whether renamed or removed.

#### Scenario: a one-off renamed from its row on a past day keeps its date and stays done there

- **WHEN** a one-off named "Call mum" on 25 September 2026, ticked on 25 September 2026, and one
  named "Send form" on 30 September 2026, not done, are added at a one-off place; a day screen of a
  commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1 January 2026,
  is opened at that one-off place as of Monday 28 September 2026, at a record place and a roster
  place where nothing has been kept; Friday 25 September 2026 is picked; and "Ring mum" is committed
  in the name field of its one one-off row
- **THEN** its One-offs group holds one row, named "Ring mum", saying it is done
- **AND** a one-off store opened afterwards at that one-off place holds "Ring mum" on 25 September
  2026, standing on 25 September 2026 as of 5 October 2026, and none named "Call mum"
- **AND** after Wednesday 30 September 2026 is picked and "Send the form" is committed in the name
  field of its one one-off row, which offers no tick as of 28 September 2026, its One-offs group
  holds one row, named "Send the form"

#### Scenario: a rename committed with its row's own name changes nothing and writes nothing

- **WHEN** a one-off named "Call mum" on 28 September 2026 is added at a one-off place; a day screen
  of no commitments at all is opened at that one-off place as of Monday 28 September 2026, at a
  record place and a roster place where nothing has been kept; and "Call mum" followed by one space
  is committed in the name field of its one one-off row
- **THEN** committing is not refused with an error
- **AND** it tells nothing under that row's name field or under its one-off entry
- **AND** the content at that one-off place is byte-for-byte what it was before the commit

#### Scenario: a rename committed saying nothing removes the one-off

- **WHEN** one-offs named "Call mum" on 25 September 2026 and "Call dad" on 28 September 2026 are
  added at a one-off place; a day screen of no commitments at all is opened at that one-off place as
  of Monday 28 September 2026, at a record place and a roster place where nothing has been kept; and
  a text of blank space alone is committed in the name field of the row named "Call mum"
- **THEN** its One-offs group holds one row, named "Call dad"
- **AND** a one-off store opened afterwards at that one-off place holds "Call dad" alone
- **AND** it tells nothing under any one-off row's name field or under its one-off entry

#### Scenario: a one-off removed from its row is held no longer, done or not and whether or not it offers its tick

- **WHEN** one-offs named "Call mum" on 25 September 2026, not done, "Call dad" on 28 September 2026,
  ticked on 28 September 2026, and "Pay fine" on 30 September 2026, not done, are added at a one-off
  place; a day screen of no commitments at all is opened at that one-off place as of Monday
  28 September 2026, at a record place and a roster place where nothing has been kept; its rows
  named "Call mum" and "Call dad" are removed; it is moved to the day after twice; and its row named
  "Pay fine", which offers no tick as of 28 September 2026, is removed
- **THEN** its One-offs group holds no rows
- **AND** sent back to today, its One-offs group holds no rows
- **AND** a one-off store opened afterwards at that one-off place holds no one-offs

#### Scenario: renaming or removing a one-off row a day screen's day view does not hold changes nothing

- **WHEN** one-offs named "Call mum" on 25 September 2026 and "Pay fine" on 29 September 2026 are
  added at a one-off place; a day screen of no commitments at all is opened at that one-off place as
  of Monday 28 September 2026, at a record place and a roster place where nothing has been kept; and
  on the one one-off row of the day view it says of the day after, "Pay the fine" is committed in
  that row's name field and removal is asked
- **THEN** neither is refused with an error
- **AND** the day view it says of the day after still holds one one-off row, named "Pay fine"
- **AND** it tells nothing on any row, under any one-off row's name field or under its one-off entry
- **AND** the content at that one-off place is byte-for-byte what it was before either was asked

### Requirement: A day screen draws the commitments its roster had not stopped keeping on the day it is showing, and never one deleted

A day screen SHALL form every day view from the commitments the roster at its roster place had not
stopped keeping on the day shown, in the roster's groups and order. Every day view SHALL ask the
roster again for the day then shown: when the screen is opened, moved, sent back to today, shown
again or returned to, and when a tick is made or a shift is kept. The roster asked SHALL be the one read when the app
was last shown or the screen last returned to, whichever happened later, with any change kept since;
asking MUST NOT open the place. A commitment the roster stopped SHALL have a row up to and including
the day it was kept until, and none after. A commitment taken up again after a gap SHALL have no row
on a day of the gap, and SHALL have its rows again from the day its new era is kept from. A commitment the roster has deleted SHALL have a row on no day,
the days it was ticked on included. A group holding no row
produces no group, as *A day view is a value and nothing else* states.

#### Scenario: a day screen draws the commitments its roster keeps, in the order they were taken on

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays and then one
  named "Supplements and habits" on that same schedule, both kept from 1 January 2026, are taken on
  at a roster place; and a day screen of no commitments at all is opened at that roster place as of
  Monday 31 August 2026, at a record place where nothing has been kept
- **THEN** its day view holds two rows, named "Journaling" and then "Supplements and habits"
- **AND** it says it is keeping a roster

#### Scenario: a day screen draws a commitment on the day it was kept until and not on the day after it

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place and stopped as of Sunday 30 August 2026; a day screen
  of no commitments at all is opened at that roster place as of Monday 31 August 2026, at a record
  place where nothing has been kept; and it is moved to the day before
- **THEN** the day view it held when it was opened holds no rows, Monday 31 August 2026 being after
  the day the commitment was kept until
- **AND** after the move its day view holds one row, named "Journaling"

#### Scenario: moving a day screen does not read its roster again

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept; a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from that same
  day, is then taken on at that roster place by something else; and the day screen is moved to the
  day before and then to the day after
- **THEN** its day view holds one row, named "Journaling"
- **AND** it says it is keeping a roster, exactly as it did before the move

#### Scenario: a tick made on a day screen leaves what is kept at its roster place as it was

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Monday 31 August 2026 at a roster place and a record
  place where nothing has been kept, and its one row is ticked
- **THEN** its day view says the commitment is kept on that date
- **AND** the content at its roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a day screen draws its rows in the order its roster was moved into

- **WHEN** a commitment named "Journaling", then one named "Supplements and habits", then one named
  "Gym", all on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a
  roster place; "Gym" is moved there to the offset 0; and a day screen of no commitments at all is
  opened at that roster place as of Monday 31 August 2026, at a record place where nothing has been
  kept
- **THEN** its day view holds three rows, named "Gym", "Journaling" and then "Supplements and habits"
- **AND** it says it is keeping a roster

#### Scenario: a day screen draws its rows in the groups its roster puts them in

- **WHEN** a commitment named "Creatine", then one named "Gym", then one named "Magnesium", then one
  named "Journaling", all on a schedule listing all seven weekdays and kept from 1 January 2026, are
  taken on at a roster place; "Creatine" and "Magnesium" are put under the category "Supplements"
  there and "Gym" under "Sport"; and a day screen of no commitments at all is opened at that roster
  place as of Monday 31 August 2026, at a record place where nothing has been kept
- **THEN** its day view holds three groups: "Supplements" holding rows named "Creatine" and then
  "Magnesium", then "Sport" holding a row named "Gym", then a group with no category holding a row
  named "Journaling"
- **AND** it says it is keeping a roster

#### Scenario: a day screen draws a group again after a category is changed at its roster place

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; a day screen of no
  commitments at all is opened at that roster place as of Monday 31 August 2026, at a record place
  where nothing has been kept; "Creatine" is put under the category "Supplements" at that roster
  place by something else; and the app is shown again as of that same day
- **THEN** the day view it held when it was opened holds one group, with no category, holding rows
  named "Creatine" and then "Gym"
- **AND** afterwards its day view holds two groups, "Supplements" holding a row named "Creatine" and
  then a group with no category holding a row named "Gym"

#### Scenario: a day screen draws a deleted commitment on no day, the days it was ticked on included

- **WHEN** a commitment named "Journaling" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Journaling" is ticked on
  Sunday 30 August 2026 at a record place; a commitments screen opened at those places as of Monday
  31 August 2026 deletes "Journaling"; and a day screen of no commitments at all is opened at those
  places as of Monday 31 August 2026 and moved to the day before
- **THEN** its day view holds one row, named "Gym", saying the commitment is not kept
- **AND** moved back to Monday 31 August 2026 its day view holds one row, named "Gym"

#### Scenario: a day screen draws no row for a commitment on a day of a gap

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place, stopped there as of Sunday 23 August 2026 and taken
  up again there from Monday 31 August 2026; and a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept, and
  moved to the day before
- **THEN** the day view it held when it was opened holds one row, named "Journaling"
- **AND** after the move its day view holds no rows
- **AND** Sunday 23 August 2026, picked on its day picker, holds one row, named "Journaling"

### Requirement: A number entry is chosen from the values of a short range, and typed otherwise

A number entry SHALL be chosen where the range its row's commitment declares is short, and typed
otherwise, a commitment declaring no range included. A range SHALL be short where both its bounds
are whole numbers and it holds eleven whole numbers or fewer, both bounds counted. The commitment
SHALL be the one the row holds, the era holding the row's date, and never another.

A chosen entry SHALL say as its values every whole number from the lowest bound to the highest, both
included, lowest first, and SHALL say no hint. Neither whether an entry is chosen nor its values
SHALL depend on what the history holds, and a number the day holds that is not among them SHALL NOT
be added to them. Text committed in a chosen entry SHALL change nothing at all, a take-back
included, and SHALL end nothing already told.

#### Scenario: a number entry of a range of one to ten is chosen from the ten whole numbers in it

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Mood" of the number kind with a range of 1 to 10, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is asked as of that same
  day
- **THEN** the entry that row offers is chosen, and says the values 1, 2, 3, 4, 5, 6, 7, 8, 9 and 10
  in that order
- **AND** it says no hint and no number
- **AND** the entry of a row for a commitment alike in every way but with a range of 0 to 10 is
  chosen, and says the eleven values 0 to 10 in order
- **AND** the entry of one with a range of -2 to 2 says the values -2, -1, 0, 1 and 2 in that order
- **AND** the entry of one with a range of 4 to 4 says the one value 4

#### Scenario: a number entry of a range holding more than eleven whole numbers, or a bound that is not whole, is typed

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Hours" of the number kind with a range of 1 to 12, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is asked as of that same
  day
- **THEN** the entry that row offers is typed, says the hint "1–12" and says no values
- **AND** the entry of a row for a commitment alike in every way but with a range of 1 to 10.5 is
  typed and says the hint "1–10.5"
- **AND** the entry of one with a range of 0.5 to 5 is typed and says the hint "0.5–5"
- **AND** the entry of one with no range is typed and says no hint and no values

#### Scenario: a chosen entry on a day holding a number not among its values says that number, and its values as they are

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Mood" of the number
  kind with a range of 1 to 10, on a schedule listing Monday, Wednesday and Saturday, kept from 1
  January 2026, from a history holding a number of 5.5 for that commitment on that date, and its one
  row is asked as of that same day
- **THEN** the entry that row offers is chosen and says the number 5.5
- **AND** it says the values 1 to 10 in order, and no other
- **AND** the entry of a row of a day view formed the same way but from a history holding a number of
  7 instead says the number 7 and those same values

#### Scenario: a number entry is chosen or typed by the range of the era holding its day

- **WHEN** a commitment named "Mood" of the number kind with a range of 1 to 10, on a schedule
  listing all seven weekdays, kept from 1 January 2026, is taken on at a roster place; a
  commitments screen opened at that place as of Monday 31 August 2026 changes its range to 1 to 20;
  and a day screen of no commitments at all is then opened at that roster place and a record place
  where nothing has been kept, as of that same day
- **THEN** the entry its one row offers is typed and says the hint "1–20"
- **AND** once the screen is moved to the day before, the entry the row it then holds offers is
  chosen and says the values 1 to 10 in order
- **AND** where the range is changed the other way, from 1 to 20 to 1 to 10, the entry is chosen on
  Monday 31 August 2026 and typed on the day before

#### Scenario: text committed in a chosen entry changes nothing, whatever it holds

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a record in which a
  commitment named "Mood" of the number kind with a range of 1 to 10 holds the number 7 on that
  date, of a commitment named "Weight" of the number kind with a range of 40 to 150 and that
  commitment, in that order, both on a schedule listing Monday, Wednesday and Saturday and both kept
  from 1 January 2026; "300" is committed on the row named "Weight"; and each of "8", "5.5", "11",
  "abc" and nothing at all is then committed in turn on the row named "Mood"
- **THEN** the entry the row named "Mood" then offers says the number 7
- **AND** the day screen still tells, on the row named "Weight", that the number must be between 40
  and 150
- **AND** a day screen opened afterwards at the same place as of the same day says "Mood" holds 7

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

### Requirement: A typed number entry says the latest number its commitment holds before its day as its starting number

Except where it says none, a number entry SHALL say as its starting number the number its day
view's history holds for the row's commitment on the latest date before the row's date that holds
one, however much earlier. Every era of that commitment SHALL count alike, and no other commitment's
number SHALL count. A number held on the row's date or later, or one taken back, SHALL NOT be it. A
row SHALL give out its starting number only inside the entry it offers.

A starting number SHALL keep nothing until it is committed: the row SHALL say whether its day is kept
as the history does, and the entry SHALL say no number for it. Committed, it SHALL be entered on the
row's date as any committed number is, and the day it came from SHALL keep its own.

#### Scenario: a typed number entry on a day holding no number says the latest number held before that day as its starting number

- **WHEN** a day view is formed on Monday 31 August 2026 of a commitment named "Weight" of the number
  kind with a range of 40 to 150, on a schedule listing all seven weekdays, kept from 1 January 2026,
  from a history holding a number of 71.8 for that commitment on Saturday 29 August 2026 and one of
  72.4 on Sunday 30 August 2026, and its one row is asked as of that same day
- **THEN** the entry that row offers says the starting number 72.4
- **AND** it says 72.4 exactly, not 72 and not 73
- **AND** it says no number, and the hint "40–150"
- **AND** the row says the commitment is not kept

#### Scenario: a number held on the entry's day or on a later day is not its starting number

- **WHEN** a day view is formed on Monday 31 August 2026 of a commitment named "Weight" of the number
  kind with a range of 40 to 150, on a schedule listing all seven weekdays, kept from 1 January 2026,
  from a history holding a number of 71.8 for that commitment on Saturday 29 August 2026, one of 73.1
  on Tuesday 1 September 2026 and one of 73.5 on Wednesday 2 September 2026, and its one row is asked
  as of Wednesday 2 September 2026
- **THEN** the entry that row offers says the starting number 71.8
- **AND** the entry of the row of a day view formed the same way on Friday 28 August 2026 says no
  starting number

#### Scenario: a starting number is the latest number held however far back it lies

- **WHEN** a day view is formed on Monday 31 August 2026 of a commitment named "Weight" of the number
  kind with a range of 40 to 150, on a schedule listing all seven weekdays, kept from 1 January 2020,
  from a history holding a number of 68 for that commitment on Wednesday 1 January 2020 and no other,
  and its one row is asked as of that same day
- **THEN** the entry that row offers says the starting number 68

#### Scenario: a number taken back is not a starting number, and the latest one still held is

- **WHEN** a day view is formed on Monday 31 August 2026 of a commitment named "Weight" of the number
  kind with a range of 40 to 150, on a schedule listing all seven weekdays, kept from 1 January 2026,
  from a history holding a number of 71.8 for that commitment on Saturday 29 August 2026, to which a
  number of 72.4 on Sunday 30 August 2026 was added and then taken back, and its one row is asked as
  of that same day
- **THEN** the entry that row offers says the starting number 71.8
- **AND** the entry of a row of a day view formed the same way from a history that has had
  Saturday's number taken back as well says no starting number

#### Scenario: a starting number is its own commitment's number and never another's

- **WHEN** a day view is formed on Monday 31 August 2026 of a commitment named "Weight" of the number
  kind with a range of 40 to 150 and a commitment named "Sleep" of the number kind with a range of 0
  to 24, both on a schedule listing all seven weekdays and both kept from 1 January 2026, from a
  history holding a number of 72.4 for "Weight" on Saturday 29 August 2026 and one of 8 for "Sleep" on
  Sunday 30 August 2026, and both its rows are asked as of that same day
- **THEN** the entry the row named "Weight" offers says the starting number 72.4
- **AND** the entry the row named "Sleep" offers says the starting number 8
- **AND** the entry of a row for a third commitment, named "Waist" and alike "Weight" in every way
  but its name, formed from that same history, says no starting number

#### Scenario: a commitment sharing its name with another takes no starting number from it

- **WHEN** a day view is formed on Monday 31 August 2026 of two commitments, each formed on its own
  and neither an era of the other, both named "Weight", both of the number kind with a range of 40
  to 150, both on a schedule listing all seven weekdays and both kept from 1 January 2026, from a
  history holding a number of 72.4 for the first of them on Sunday 30 August 2026 and none for the
  second, and both its rows are asked as of that same day
- **THEN** the entry the first row offers says the starting number 72.4
- **AND** the entry the second row offers says no starting number

#### Scenario: a starting number is read across every era of its commitment

- **WHEN** a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing all seven weekdays, kept from 1 January 2026, is taken on at a roster place; a commitments
  screen opened at that place as of Monday 31 August 2026 changes its range to 40 to 200; and a day
  screen of no commitments at all is then opened at that roster place and a record place holding a
  record in which that commitment holds the number 72.4 on Sunday 30 August 2026, as of that same day
- **THEN** the entry its one row offers says the starting number 72.4 and the hint "40–200"
- **AND** where the commitments screen changes its schedule to Monday, Wednesday and Saturday instead,
  the entry says the starting number 72.4 and the hint "40–150"

#### Scenario: a starting number keeps nothing until it is committed, and committed as it is said is entered on the day being entered

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place where nothing has
  been kept and a record place holding a record in which a commitment named "Weight" of the number
  kind with a range of 40 to 150 holds the number 72.4 on Sunday 30 August 2026, of that commitment on
  a schedule listing all seven weekdays, kept from 1 January 2026, and the record place is read once
  the screen has been opened
- **THEN** its day view says the commitment is not kept on that date
- **AND** the entry its row offers says no number and the starting number 72.4
- **AND** the content at the record place is byte-for-byte what it was once the screen was opened
- **AND** once "72.4" is committed on that row, the day view says the commitment is kept on that date
  and the entry the row it then holds offers says the number 72.4 and no starting number
- **AND** a day screen opened afterwards at the same places as of Sunday 30 August 2026 says "Weight"
  holds the number 72.4 on that date

#### Scenario: a number entered on a day is the starting number of the day after it, and taking it back takes that away

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing all seven weekdays, kept from 1 January 2026; it is moved to the day before; "72.4" is
  committed on its one row; and it is then moved to the day after
- **THEN** the entry the row it then holds offers says the starting number 72.4
- **AND** once it is moved to the day before, nothing at all is committed on the row it then holds,
  and it is moved to the day after again, the entry the row it then holds offers says no starting
  number

### Requirement: A number entry says no starting number where its day holds a number, where it is chosen, or where it would refuse the last number held

A number entry SHALL say no starting number where its day holds a number, where it is chosen, and
where the number that would be its starting number lies outside the range its row's commitment
declares, both bounds lying inside that range. That commitment SHALL be the era holding the row's
date, never the era the number was held under. Where that number lies outside the range, the entry
MUST NOT say an earlier number instead, however many earlier ones lie inside it. No number SHALL lie
outside the range of a commitment declaring none. Whether an entry says a starting number SHALL NOT
change the hint it says, nor whether it is chosen or typed.

#### Scenario: a number entry on a day holding a number says that number and no starting number

- **WHEN** a day view is formed on Monday 31 August 2026 of a commitment named "Weight" of the number
  kind with a range of 40 to 150, on a schedule listing all seven weekdays, kept from 1 January 2026,
  from a history holding a number of 72.4 for that commitment on Sunday 30 August 2026 and one of 73.1
  on Monday 31 August 2026, and its one row is asked as of that same day
- **THEN** the entry that row offers says the number 73.1 and no starting number
- **AND** the entry of a row of a day view formed the same way from a history that has then had
  Monday's number taken back says no number and the starting number 72.4

#### Scenario: a chosen entry says no starting number

- **WHEN** a day view is formed on Monday 31 August 2026 of a commitment named "Mood" of the number
  kind with a range of 1 to 10, on a schedule listing all seven weekdays, kept from 1 January 2026,
  from a history holding a number of 7 for that commitment on Sunday 30 August 2026, and its one row
  is asked as of that same day
- **THEN** the entry that row offers is chosen and says no starting number
- **AND** it says no number, and the values 1 to 10 in order

#### Scenario: a latest number outside the range of the era holding the day is no starting number, and none earlier is said instead

- **WHEN** a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing all seven weekdays, kept from 1 January 2026, is taken on at a roster place; a commitments
  screen opened at that place as of Monday 31 August 2026 changes its range to 50 to 100; and a day
  screen of no commitments at all is then opened at that roster place and a record place holding a
  record in which that commitment holds the number 72.4 on Saturday 29 August 2026 and 45 on Sunday
  30 August 2026, as of that same day
- **THEN** the entry its one row offers says no starting number and no number
- **AND** it says the hint "50–100"
- **AND** where that record holds 120 on Sunday 30 August 2026 instead of 45, the entry says no
  starting number either
- **AND** where it holds 60 there instead, the entry says the starting number 60
- **AND** where it holds 50 there, or 100, the entry says that number as its starting number

#### Scenario: a commitment declaring no range takes any number held before its day as its starting number

- **WHEN** a day view is formed on Monday 31 August 2026 of a commitment named "Balance" of the number
  kind with no range, on a schedule listing all seven weekdays, kept from 1 January 2026, from a
  history holding a number of -12.75 for that commitment on Sunday 30 August 2026, and its one row is
  asked as of that same day
- **THEN** the entry that row offers says the starting number -12.75 and no hint
- **AND** where that history holds a whole number of thirty-eight nines on that date instead, the
  entry says that number as its starting number, digit for digit

### Requirement: A day screen draws the birthdays falling on each day as one group headed Birthdays, while birthdays are on

A day screen MAY be opened with a birthday switch and a calendar, which it asks for the birthdays
falling on a run of days and which says the order words are collated in. Birthdays SHALL be on for a
day screen exactly while it was handed both and that switch is on. While they are on, its day view
SHALL hold one group of birthday rows, headed "Birthdays" in this package's own words, holding a row
for each birthday the calendar hands that falls on its date, and SHALL hold no such group where none
falls there, the day views either side alike. That group SHALL NOT be one of its groups of
commitments, its rows SHALL NOT be among its commitment rows, and it SHALL come before every group
of commitments. A birthday row SHALL say its birthday's words exactly as the calendar handed them,
empty words included.

#### Scenario: a day screen with birthdays on draws the birthdays falling on its day in a group headed Birthdays

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Tuesday 20 January 2026 at a record place, a roster
  place, a one-off place and a birthday place where nothing has been kept, with birthdays on and a
  calendar holding the contact "kate"'s birthday worded "Kate Bell's 48th Birthday" on 20 January
  2026 and the contact "john"'s worded "John Appleseed's 46th Birthday" on 21 January 2026
- **THEN** its day view holds a Birthdays group headed "Birthdays", holding one row, saying "Kate
  Bell's 48th Birthday" and saying it is not ticked
- **AND** it holds one group of commitments, with no category, and its commitment rows are named
  "Journaling" alone
- **AND** the day view it says of the day after holds a Birthdays group holding one row, saying
  "John Appleseed's 46th Birthday"
- **AND** the day view it says of the day before holds no Birthdays group

#### Scenario: a birthday row says the calendar's words exactly, and empty words make a row that says nothing and still ticks

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at four
  places where nothing has been kept, with birthdays on and a calendar holding the contact "kate"'s
  birthday with empty words on 20 January 2026, and its one birthday row is ticked
- **THEN** its Birthdays group holds one row, saying nothing and saying it is ticked
- **AND** a day screen opened the same way of a calendar holding that birthday worded " Kate Bell's
  48th Birthday ", with blank space at both ends, holds one row saying exactly that

### Requirement: A birthday row is its birthday and whether it is ticked, and offers its tick where its day has arrived

A birthday row SHALL be its birthday and whether that birthday is ticked. Two birthday rows SHALL be
the same row exactly when both agree, and two day views SHALL be different day views where a
birthday row they hold differs. A birthday row SHALL give back its words, whether it is ticked and
whether it offers its tick, and MUST NOT give back its birthday's contact or day. It SHALL offer its
tick when asked as of a today no earlier than its date, however much later, whether or not it is
ticked, and SHALL offer none when asked as of an earlier today; the today SHALL be given to it. A
birthday row offering no tick SHALL still be held.

#### Scenario: a birthday row offers its tick on its day and on any day after it, and none before

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at four
  places where nothing has been kept, with birthdays on and a calendar holding the contact "kate"'s
  birthday worded "Kate Bell's 48th Birthday" on 20 January 2026 and the contact "john"'s worded
  "John Appleseed's 46th Birthday" on 21 January 2026
- **THEN** its one birthday row offers its tick asked as of 20 January 2026, and asked as of
  20 January 2036
- **AND** it offers none asked as of 19 January 2026
- **AND** the one birthday row of the day view it says of the day after offers none asked as of
  20 January 2026, and offers its tick asked as of 21 January 2026

#### Scenario: two birthday rows are the same row exactly when their birthdays and their ticks agree

- **WHEN** two day screens of no commitments at all are opened as of Tuesday 20 January 2026, each
  at four places of its own where nothing has been kept, with birthdays on and a calendar holding
  the contact "kate"'s birthday worded "Kate Bell's 48th Birthday" on 20 January 2026
- **THEN** their two birthday rows are the same row, and their two day views are the same day view
- **AND** after the second screen's birthday row is ticked, the two rows are different rows and the
  two day views are different day views
- **AND** a third opened the same way of a calendar holding that contact's birthday worded
  "Kate Smith's 48th Birthday" on that day holds a row that is a different row from the first's

### Requirement: A day screen follows its birthday switch, and asks the calendar nothing while birthdays are off

A day screen SHALL read whether its birthday switch is on each time it forms the day view of the day
it is showing, so a switch turned on or off while the screen is left SHALL be followed once it is
returned to. While birthdays are off, a day screen SHALL hold no Birthdays group on any day, SHALL
say birthdays are off, SHALL say nothing about its birthday ticks, and MUST NOT ask its calendar
anything. A day screen shown again SHALL show its birthday switch again before it forms its day view
or asks its calendar anything, so birthdays kept on where the phone no longer gives full calendar
access SHALL be off.

#### Scenario: a day screen with birthdays off asks the calendar nothing and draws no Birthdays group

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at a
  record place, a roster place and a one-off place where nothing has been kept and a birthday place
  holding a run of bytes that is not what birthday ticks are written as, with a birthday switch that
  is off, asking a phone that gives full calendar access, and a calendar holding the contact
  "kate"'s birthday worded "Kate Bell's 48th Birthday" on 20 January 2026
- **THEN** its day view holds no Birthdays group, and neither does the day view it says of the day
  before or of the day after
- **AND** it says birthdays are off, and says nothing about its birthday ticks
- **AND** its calendar has been asked nothing
- **AND** a day screen opened the same way with a birthday switch that is on and no calendar, and one
  opened with a calendar and no birthday switch, each say birthdays are off the same way

#### Scenario: a birthday switch turned on while a day screen is left is followed when it is returned to

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at four
  places where nothing has been kept, with a birthday switch that is off, asking a phone that gives
  full calendar access, and a calendar holding the contact "kate"'s birthday worded "Kate Bell's 48th
  Birthday" on 20 January 2026; the switch is then turned on; and the day screen is returned to
- **THEN** its day view holds a Birthdays group holding one row, saying "Kate Bell's 48th Birthday"
- **AND** it says birthdays are on
- **AND** after the switch is turned off and the day screen is returned to again, it holds no
  Birthdays group and says birthdays are off

#### Scenario: a day screen shown again after the phone withdraws calendar access says birthdays are off and asks the calendar nothing

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at four
  places where nothing has been kept, with birthdays on, its switch asking a phone that gives full
  calendar access, and a calendar holding the contact "kate"'s birthday worded "Kate Bell's 48th
  Birthday" on 20 January 2026; the phone then denies calendar access; and the app is shown again as
  of that same day
- **THEN** its day view holds no Birthdays group, and it says birthdays are off
- **AND** it does not say birthdays could not be read
- **AND** its birthday switch is off
- **AND** its calendar has been asked once in all, when the screen was opened

### Requirement: A day screen asks the calendar for the day it is showing and the day either side, each time it forms that day's view

While birthdays are on, a day screen SHALL ask its calendar once, for the days from the day before
the one it is showing through the day after, each time it forms the day view of the day it is
showing — being opened, shown again, returned to, moved, sent back to today or put on a picked day,
and after a change is kept — and SHALL form the day views either side from that same answer. Saying
either SHALL ask nothing. Where the day it is showing is the first or the last supported date, it
SHALL ask for the days that exist. A birthday the calendar hands on a day it was not asked for SHALL
NOT be drawn.

#### Scenario: a day screen asks the calendar once for the day it shows and the day either side, and never to say either

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at four
  places where nothing has been kept, with birthdays on and a calendar that records every ask and
  hands, whatever it is asked for, the contact "kate"'s birthday worded "Kate Bell's 48th Birthday"
  on 23 January 2026; the
  day views it says of the day before and of the day after are read; and it is moved to the day
  after
- **THEN** its calendar has been asked twice: for 19 January through 21 January 2026, and then for
  20 January through 22 January 2026
- **AND** neither its day view nor the day view it says of the day after holds a Birthdays group
- **AND** a day screen opened the same way as of Friday 31 December 9999 asks for 30 December
  through 31 December 9999, and one opened as of Saturday 1 January 1583 asks for 1 January through
  2 January 1583

### Requirement: A day screen whose calendar cannot be read draws no Birthdays group and says so

Where asking its calendar fails, a day screen SHALL hold no Birthdays group, neither on the day it is
showing nor on either side, and SHALL say birthdays could not be read, saying nothing about its
birthday ticks and telling no reason the calendar failed. It SHALL draw its commitments and its
one-offs exactly as it would otherwise, SHALL keep nothing, and what it says about its record, its
roster and its one-offs SHALL be untouched. What it says about birthdays SHALL be formed again at its
next ask, so an ask that succeeds SHALL draw the birthdays and end the saying.

#### Scenario: a day screen whose calendar cannot be read draws no Birthdays group and says birthdays could not be read

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Tuesday 20 January 2026 at a record place, a roster place
  and a one-off place where nothing has been kept and a birthday place holding a run of bytes that is
  not what birthday ticks are written as, with birthdays on and a calendar whose every ask fails
- **THEN** its day view holds one row, named "Journaling", and no Birthdays group, and neither day
  view it says either side holds one
- **AND** it says birthdays could not be read, and says nothing about its birthday ticks
- **AND** it says it is keeping a record, keeping a roster and keeping one-offs
- **AND** after the calendar holds the contact "kate"'s birthday worded "Kate Bell's 48th Birthday"
  on 20 January 2026 and answers, and the day screen is returned to, its Birthdays group holds one
  row saying those words and it says its birthday ticks could not be read

### Requirement: A day screen draws a day's birthdays in the order their words are collated in

A day screen SHALL hand each day view the birthdays falling on its date in the order its calendar
says their words are collated in, and MUST NOT keep the order the calendar handed them in. Two
birthdays whose words neither comes before the other SHALL be in the order of their contacts,
compared character by character. A day screen SHALL consult no locale of its own to order them, and
a day view SHALL draw its birthday rows in the order it was handed them.

#### Scenario: a day's birthdays are drawn in the order their words are collated in, whatever order the calendar hands them

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at four
  places where nothing has been kept, with birthdays on and a calendar collating words in
  alphabetical order with capitals and small letters alike, handing in this order the contact
  "zoe"'s birthday worded "Zoe Adams's Birthday", the contact "kate"'s worded "Kate Bell's 48th
  Birthday" and the contact "anna"'s worded "anna Haro's Birthday", all on 20 January 2026
- **THEN** its Birthdays group holds rows saying "anna Haro's Birthday", "Kate Bell's 48th Birthday"
  and then "Zoe Adams's Birthday"
- **AND** with a calendar collating words in the reverse of that order, the rows are in the reverse
  order
- **AND** of two birthdays both worded "Sam's Birthday" on that day, of the contacts "sam-2" and then
  "sam-1" handed in that order, ticking the first row ticks the contact "sam-1"'s birthday

### Requirement: A day screen keeps its birthday ticks at its own place, beside its other places

A day screen SHALL name the place it keeps its birthday ticks at, and MUST NOT leave that choice to
whatever draws it. The place SHALL be one file inside a directory belonging to this app, within the
directory the platform reserves for an application's own supporting data, and MUST NOT be inside
the caches directory or the temporary directory. It SHALL be the same place every time it is asked
for, and SHALL be none of the places the day screen keeps its record, its roster and its one-offs at,
nor the place a birthday switch is kept at by default. A day screen SHALL open its birthday place
when it is opened or the app is shown again, and when returned to from a commitments screen that
restored a copy, whether or not birthdays are on, and at no other moment; opening it SHALL write
nothing there.

#### Scenario: the place a day screen keeps its birthday ticks is a file of the app's own under Application Support, the same every time

- **WHEN** the place a day screen keeps its birthday ticks at is asked for twice
- **THEN** the two are the same place
- **AND** it is one file inside a directory of this app's own within the platform's
  application-support directory, rather than directly inside it
- **AND** it is not inside the platform's caches directory, and not inside the temporary directory

#### Scenario: the place a day screen keeps its birthday ticks is none of its other places

- **WHEN** the places a day screen keeps its birthday ticks, its record, its roster and its one-offs
  at, and the place a birthday switch is kept at by default, are all asked for
- **THEN** the five are five different places

#### Scenario: a day screen reads its birthday place again when shown and not when returned to or moved

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at four
  places where nothing has been kept, with birthdays on and a calendar holding the contact "kate"'s
  birthday worded "Kate Bell's 48th Birthday" on 20 January 2026; that birthday is then ticked at
  its birthday place by something else; and the day screen is returned to, moved to the day after
  and moved back
- **THEN** its Birthdays group holds one row, saying it is not ticked
- **AND** after the app is shown again as of that same day, that row says it is ticked
- **AND** a day screen opened the same way and never ticked leaves nothing kept at its birthday
  place

#### Scenario: a day screen returned to after a restore draws the birthday ticks the copy holds

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at four
  places where nothing has been kept, with birthdays on and a calendar holding the contact "kate"'s
  birthday worded "Kate Bell's 48th Birthday" on 20 January 2026; a commitments screen is opened at
  the same places and a copy is made through it as of that day at 14:32; the day screen's one
  birthday row is then ticked; the commitments screen restores that copy; and the day screen is
  returned to from it
- **THEN** its Birthdays group holds one row, saying it is not ticked
- **AND** ticking that row then keeps its tick, and a birthday store opened afterwards at its birthday
  place holds that birthday ticked

### Requirement: A day screen that cannot read its birthday ticks draws its birthdays unticked and keeps no tick

Opening a day screen at a birthday place holding something that cannot be read as birthday ticks
SHALL give a day screen rather than an error. While birthdays are on, it SHALL draw its Birthdays
group as it would otherwise, every row saying its birthday is not ticked, and SHALL say its birthday
ticks were written by a later version of DayByDay where that is why, and otherwise only that they
could not be read; it MUST NOT tell any other reason apart. A tick asked of a birthday row on it
SHALL change nothing, keep nothing anywhere, throw nothing and be told on no row. It SHALL leave what
is at that place exactly as it was, and what it says about its record, its roster and its one-offs
SHALL NOT be read off that place.

#### Scenario: a day screen whose birthday place cannot be read draws its birthdays unticked and keeps no tick

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at a record
  place, a roster place and a one-off place where nothing has been kept and a birthday place holding
  a run of bytes that is not what birthday ticks are written as, with birthdays on and a calendar
  holding the contact "kate"'s birthday worded "Kate Bell's 48th Birthday" on 20 January 2026; and
  its one birthday row is ticked
- **THEN** ticking is not refused with an error, and it tells nothing on any row
- **AND** its Birthdays group holds one row, saying "Kate Bell's 48th Birthday" and saying it is not
  ticked
- **AND** it says its birthday ticks could not be read, and does not say they were written by a later
  version of DayByDay
- **AND** it says it is keeping a record, keeping a roster and keeping one-offs
- **AND** the content at that birthday place is byte-for-byte what it was before the screen was
  opened
- **AND** a day screen opened the same way at a birthday place that is a directory holding nothing
  says the same, and that place is still a directory holding nothing

#### Scenario: birthday ticks written in a later form make a day screen that says they are from a later version

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at a record
  place, a roster place and a one-off place where nothing has been kept and a birthday place holding
  birthday ticks written in a form one later than the form this app writes, holding no ticks, with
  birthdays on and a calendar holding the contact "kate"'s birthday worded "Kate Bell's 48th
  Birthday" on 20 January 2026
- **THEN** it says its birthday ticks were written by a later version of DayByDay
- **AND** its Birthdays group holds one row, saying it is not ticked
- **AND** the content at that birthday place is byte-for-byte what it was before the screen was
  opened

### Requirement: A day screen makes and takes back a birthday row's tick, and keeps the change before the day view says so

A day screen SHALL make the tick a birthday row offers where its birthday is not ticked, and SHALL
take that tick back where it is; which of the two SHALL be read off the row. The tick SHALL be held
against the row's birthday on that birthday's own day, whatever today the screen was handed. The
change SHALL be kept at the birthday place before the day view says so, every day view then being
formed again. A change that cannot be kept SHALL be refused to the caller and SHALL leave the day
view as it was. A birthday row the screen's day view does not hold, and one offering no tick as of
the screen's today, SHALL change nothing and throw nothing. A birthday change MUST NOT write to the
record's place, the roster's or the one-off place.

#### Scenario: ticking a birthday row keeps its tick, and ticking it again takes the tick back

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at four
  places where nothing has been kept, with birthdays on and a calendar holding the contact "kate"'s
  birthday worded "Kate Bell's 48th Birthday" on 20 January 2026; and its one birthday row is ticked
- **THEN** ticking is not refused, and its Birthdays group holds one row saying it is ticked
- **AND** a birthday store opened afterwards at its birthday place holds that birthday ticked
- **AND** nothing has been kept at its record place, its roster place or its one-off place
- **AND** after that row is ticked again, it says it is not ticked, and a birthday store opened
  afterwards at its birthday place holds no ticks

#### Scenario: a birthday row on a past day is ticked against its own day, not the today

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2020, is opened as of Tuesday 20 January 2026 at four places where nothing has
  been kept, with birthdays on and a calendar holding the contact "anna"'s birthday worded "Anna
  Haro's 40th Birthday" on 29 August 2025; Friday 29 August 2025 is picked; and its one birthday row
  is ticked
- **THEN** that row says it is ticked
- **AND** a birthday store opened afterwards at its birthday place holds the contact "anna"'s
  birthday on 29 August 2025 ticked, and holds no tick on 20 January 2026

#### Scenario: a birthday tick that cannot be kept is refused and leaves the day view as it was

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at a record
  place, a roster place and a one-off place where nothing has been kept and a birthday place where
  nothing can be written — a path beneath an existing ordinary file — with birthdays on and a
  calendar holding the contact "kate"'s birthday worded "Kate Bell's 48th Birthday" on 20 January
  2026; and its one birthday row is ticked
- **THEN** ticking is refused with an error
- **AND** its Birthdays group still holds one row, saying it is not ticked
- **AND** a birthday store opened afterwards at that place holds no ticks

#### Scenario: ticking a birthday row that the day view does not hold or that offers no tick changes nothing

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at four
  places where nothing has been kept, with birthdays on and a calendar holding the contact "john"'s
  birthday worded "John Appleseed's 46th Birthday" on 21 January 2026; the birthday row of the day
  view it says of the day after is ticked; and it is then moved to the day after and its own birthday
  row, which offers no tick as of 20 January 2026, is ticked
- **THEN** neither ticking is refused with an error, and it tells nothing on any row
- **AND** its Birthdays group holds one row, saying it is not ticked
- **AND** nothing has been kept at its birthday place

### Requirement: A day screen tells on the birthday row that was tapped that its change could not be kept

Where a birthday tick cannot be kept, a day screen SHALL tell it on the birthday row tapped as well
as refusing it to the caller, and what it tells SHALL name no cause. A day screen SHALL tell at most
one row at a time, whatever its kind: a refusal on a birthday row SHALL move what is told onto that
row and leave nothing told on any commitment or one-off row, and a refusal on a commitment row or a
one-off row SHALL leave nothing told on any birthday row. Telling on a birthday row MUST NOT change
what a day screen says about birthdays.

#### Scenario: a refused birthday tick is told on its row and ends what was told on a commitment row

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Tuesday 20 January 2026 at a record place and a birthday
  place where nothing can be written — each a path beneath an existing ordinary file — and a roster
  place and a one-off place where nothing has been kept, with birthdays on and a calendar holding
  the contact "kate"'s birthday worded "Kate Bell's 48th Birthday" on 20 January 2026; its one
  commitment row is ticked and refused; and its one birthday row is then ticked
- **THEN** ticking the birthday row is refused with an error
- **AND** it tells, on the birthday row, that the change could not be kept, naming no cause
- **AND** it tells nothing on the commitment row
- **AND** it still says birthdays are on

#### Scenario: a refused commitment or one-off tick ends what was told on a birthday row

- **WHEN** a one-off named "Call mum" on 20 January 2026 is added at a one-off place that is then
  made so that it can be read from but not written to; a day screen of a commitment named
  "Journaling" on a schedule listing all seven weekdays, kept from 1 January 2026, is opened at that
  one-off place as of Tuesday 20 January 2026, at a record place and a birthday place where nothing
  can be written — each a path beneath an existing ordinary file — and a roster place where nothing
  has been kept, with birthdays on and a calendar holding the contact "kate"'s birthday worded "Kate
  Bell's 48th Birthday" on 20 January 2026; its one birthday row is ticked and refused; and its one
  commitment row is then ticked and refused
- **THEN** it tells, on the commitment row, that the change could not be kept
- **AND** it tells nothing on the birthday row
- **AND** after the birthday row is ticked and refused again and the one-off row is then ticked and
  refused, it tells on the one-off row and nothing on the birthday row

### Requirement: A day screen pages to the week before and the week after, keeping the weekday it is showing

A day screen SHALL page to the week after the week the day being shown lies in, and to the week
before it, making the day being shown that week's day of the same weekday, whether or not that week
holds the today. Where that day lies outside the calendar, the page SHALL land instead on whichever
of the calendar's first and last dates that week holds; where that week holds no date, it SHALL
leave the screen exactly as it was. A page SHALL give what a move gives: the day
view of the day landed on, formed from the commitments its roster had not stopped keeping there and
the record held. It SHALL read neither place again nor move the today. A page that moves the day
SHALL be a change of the day being shown wherever this capability speaks of one.

#### Scenario: a day screen paged to the week after lands on the same weekday of that week

- **WHEN** a day screen is opened as of Wednesday 16 September 2026, at a place where nothing has
  been kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is paged to the week after
- **THEN** its day view is the same day view as one formed directly of that commitment and of
  one-offs holding nothing, on Wednesday 23 September 2026 as of Wednesday 16 September 2026, from a
  history that has taken no tick, and it offers the way back to today
- **AND** its week strip holds Monday 21 September 2026 to Sunday 27 September 2026, with Wednesday
  23 September 2026 marked as shown and no day marked as the today
- **AND** paged to the week after again, its day picker opens on Wednesday 30 September 2026

#### Scenario: a day screen paged to the week before lands on the same weekday of that week

- **WHEN** a day screen is opened as of Wednesday 16 September 2026, at a place where nothing has
  been kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is paged to the week before
- **THEN** its day picker opens on Wednesday 9 September 2026, and it offers the way back to today
- **AND** paged to the week before again, its day picker opens on Wednesday 2 September 2026
- **AND** sent back to today from there, its day picker opens on Wednesday 16 September 2026

#### Scenario: a day screen paged to the week before passes the earliest day anything on its roster is kept from, keeping the weekday

- **WHEN** a day screen is opened as of Wednesday 16 September 2026, at a place where nothing has
  been kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  Friday 4 September 2026, and it is paged to the week before three times
- **THEN** its day picker opens on Wednesday 26 August 2026, and its day view holds no rows
- **AND** its week strip holds Monday 24 August 2026 to Sunday 30 August 2026, with Wednesday
  26 August 2026 marked as shown, and offers every other day it holds
- **AND** paged to the week before again, its day picker opens on Wednesday 19 August 2026

#### Scenario: a day screen paged into the week holding its today lands on the same weekday and not on the today

- **WHEN** a day screen is opened as of Wednesday 16 September 2026, at a place where nothing has
  been kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day after twice; and it is paged to the week after and then to
  the week before
- **THEN** its day picker opens on Friday 18 September 2026, and it offers the way back to today
- **AND** its week strip marks Friday 18 September 2026 as shown and Wednesday 16 September 2026 as
  the today
- **AND** a second day screen opened the same way, moved to the day before twice and paged to the
  week before and then to the week after, has its day picker open on Monday 14 September 2026

#### Scenario: a day screen paged to the week after from the last week of the calendar is left exactly as it was

- **WHEN** a day screen is opened as of Thursday 30 December 9999, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is paged to the week after
- **THEN** its day view is the same day view as the one it held when it was opened, and its day
  picker opens on Thursday 30 December 9999
- **AND** a second day screen opened the same way as of Wednesday 22 December 9999 and paged to the
  week after has its day picker open on Wednesday 29 December 9999

#### Scenario: a day screen paged to the week after onto a day past the calendar lands on its last date

- **WHEN** a day screen is opened as of Saturday 25 December 9999, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is paged to the week after
- **THEN** its day picker opens on Friday 31 December 9999, and it offers the way back to today
- **AND** its week strip marks Friday 31 December 9999 as shown, and no day as the today

#### Scenario: a day screen paged back into the week of the first supported date lands on that date

- **WHEN** a day screen is opened as of Wednesday 5 January 1583, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 1583, and it is paged to the week before
- **THEN** its day picker opens on Saturday 1 January 1583
- **AND** paged to the week before again, its day view is the same day view as the one it held
  before that page, and its day picker still opens on Saturday 1 January 1583

#### Scenario: paging a day screen does not read its roster or its record again

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place as of Wednesday 16 September 2026, at a record place where nothing has been
  kept; a commitment named "Gym" on that same schedule, kept from 1 January 2026, is then taken on
  at that roster place by something else, and a tick for "Journaling" on Wednesday 9 September 2026
  is kept at that record place by something else; and it is paged to the week before
- **THEN** its day view holds one row, named "Journaling"
- **AND** that row says the commitment is not kept on Wednesday 9 September 2026
- **AND** it says it is keeping a record and a roster, exactly as it did before it was paged

#### Scenario: a day screen paged to another week draws the commitments its roster had not stopped keeping on the day it lands on

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and both kept from 1 January 2026, are taken on at a roster place in that order; "Gym" is
  stopped there as of Thursday 10 September 2026; and a day screen of no commitments at all is
  opened at that roster place as of Wednesday 16 September 2026, at a record place where nothing
  has been kept
- **THEN** paged to the week before, its day view holds two rows, named "Gym" and then "Journaling"
- **AND** paged to the week after from there, its day view holds one row, named "Journaling"

#### Scenario: a day screen stops telling what it was telling when a page moves the day it is showing

- **WHEN** a day screen is opened as of Wednesday 16 September 2026, at a record place that can be
  read from but not written to and where nothing has been kept, of a commitment named "Gym" on a
  schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026; its one row is ticked
  and refused; and it is paged to the week after
- **THEN** it tells nothing on any row
- **AND** a one-off named "Call mum" on 16 September 2026 being added at a one-off place, a day
  screen of no commitments at all opened at that one-off place as of Wednesday 16 September 2026, at
  a record place and a roster place where nothing has been kept, on which "Call mum" is committed in
  its one-off entry and refused and which is then paged to the week after, tells nothing under its
  one-off entry

### Requirement: A total entry says the day's sum, the commitment's target and its usual amounts, and says nothing else

A total entry SHALL say exactly two things: the day's sum and the commitment's target, as the one
phrase `<sum> of <target>`, and the usual amounts its commitment declares. The sum SHALL be the one
the `record` capability answers for that commitment on that date, and MUST NOT be recomputed here; a
day that holds no addition SHALL say a sum of zero. The target SHALL be said as the commitment
declared it, with no digit added and none dropped, and the sum SHALL be said the same way. A total
entry SHALL say the true sum whether or not the sum has passed the target. The words SHALL be this
package's own English and no locale's. Each usual amount SHALL be said as declared, its amount with
no digit added or dropped and its name or no name, in the order a roster answers them and whichever
era holds the day; an entry SHALL say none where its commitment declares none. A total entry SHALL
say no hint. Its field is not prefilled, and this capability SHALL NOT say a value for one to be
prefilled from. A row SHALL NOT say the sum itself.

#### Scenario: a total entry says the day's sum and the commitment's target

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Protein" of the
  total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, from a history holding additions of 30 and 45.5 for that commitment on that date,
  and its one row is asked as of that same day
- **THEN** the entry that row offers says "75.5 of 120"
- **AND** the entry of a row for a commitment alike in every way but with a target of 0.5, asked as
  of that same day, says "75.5 of 0.5"

#### Scenario: a total entry of a day holding no addition says a sum of zero

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Protein"
  of the total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 January 2026, the first from a history that has taken no record and the second from a
  history an addition of 30 for that commitment on that date was added to and then taken back from,
  and each one's row is asked as of that same day
- **THEN** the entry the first row offers says "0 of 120"
- **AND** the entry the second row offers says "0 of 120"

#### Scenario: a total entry says the true sum once it has passed the target

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Protein" of the
  total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, from a history holding additions of 120 and 30 for that commitment on that date,
  and its one row is asked as of that same day
- **THEN** the entry that row offers says "150 of 120"
- **AND** that row says the commitment is kept

#### Scenario: a row for a total commitment says its name, its rhythm and whether the day is kept, and never its sum

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Protein" of the
  total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, from a history holding an addition of 30 for that commitment on that date
- **THEN** the day view holds one row named "Protein"
- **AND** that row says "Mon, Wed, Sat"
- **AND** it says the commitment is not kept
- **AND** a row of a day view formed the same way but from a history holding an addition of 90
  instead says all three of those things identically

#### Scenario: a total entry says the usual amounts its commitment declares, smallest first and as declared

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place where nothing has
  been kept and a roster place holding a commitment named "Protein" of the total kind with a target
  of 120, declaring usual amounts of 45 named "Chicken breast", 35 named "Müesli", 20 with no name,
  35 with no name and 0.5 named "Salt", and one named "Creatine" alike in every way but declaring
  none, both on a schedule listing all seven weekdays and kept from 1 January 2026
- **THEN** the entry its "Protein" row offers says "0 of 120" and the usual amounts "0.5" named
  "Salt", "20" with no name, "35" with no name, "35" named "Müesli" and "45" named "Chicken breast",
  in that order
- **AND** the entry its "Creatine" row offers says no usual amounts

#### Scenario: a total entry on a day of an earlier era says the usual amounts its commitment declares now

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place where nothing has
  been kept and a roster place holding a commitment named "Protein" of the total kind with a target
  of 100, on a schedule listing all seven weekdays, kept from 1 January 2026, with a later era of it
  with a target of 120 kept from Monday 31 August 2026, declaring a usual amount of 20 with no name;
  and Monday 3 August 2026 is picked on its day picker
- **THEN** the entry its one row offers says "0 of 100"
- **AND** it says the usual amount "20" with no name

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

### Requirement: A day screen refuses a usual amount too large to add, and changes nothing for one a row's entry does not say

A day screen SHALL refuse a usual amount whose amount would take the day's sum, as arithmetic gives
it, past thirty-eight significant digits: it SHALL keep nothing, SHALL leave every addition the day
holds standing, and SHALL tell on the row that it is too large to add, as a typed amount is told. It
SHALL change nothing — nothing kept, nothing shown, nothing told — for a usual amount the total entry
of the row it is added on does not say, on a row its day view does not hold, on a row that offers no
total entry, a row for a day that has not arrived included, or on a screen that is not keeping a
record.

#### Scenario: a usual amount that would take the day's sum past what can be kept exactly is refused and told on the row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place where nothing has
  been kept and a roster place holding a commitment named "Protein" of the total kind with a target
  of 120, on a schedule listing all seven weekdays, kept from 1 January 2026, declaring a usual amount
  of 20 with no name; a whole number of thirty-eight nines is committed on its one row; and the usual
  amount of 20 is added on the row it then holds
- **THEN** the entry the row the day screen then holds offers says the day's sum as that whole number
  of thirty-eight nines, of 120
- **AND** the day screen tells, on that row, that it is too large to add
- **AND** a day screen opened afterwards at the same places as of the same day says the same sum

#### Scenario: a usual amount a day screen cannot add on a row changes nothing and tells nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place where nothing has
  been kept and a roster place holding a commitment named "Protein" of the total kind with a target
  of 120 declaring a usual amount of 20 with no name, one named "Creatine" of the total kind with a
  target of 5 declaring one of 5 with no name, and one named "Gym" of the tick kind, all on a
  schedule listing all seven weekdays and kept from 1 January 2026; and the usual amount of 5 its
  "Creatine" row's entry says is added on its "Protein" row, and the usual amount of 20 its "Protein"
  row's entry says is added on its "Gym" row
- **THEN** the entry its "Protein" row offers says "0 of 120" and its "Creatine" row's says "0 of 5"
- **AND** the day view says "Gym" is not kept, and the day screen tells nothing on any row
- **AND** the usual amount of 20, added on the "Protein" row of the day after once the screen is
  moved there, or on a "Protein" row of a day screen whose record place holds a run of bytes that is
  not what a record is written as, keeps nothing and tells nothing

### Requirement: A day screen reads its happenings beside its record, when opened, shown or returned to

A day screen given no happening place SHALL keep its happenings in the file of the happening
place's name beside its record place, the file a commitments screen given none keeps them in. It
SHALL read that place when it is opened, when the app is shown again and whenever it is returned
to, each a fresh opening that sees every change made there since, and what it says about its
happenings SHALL be formed again each time from what is then there. Reading it SHALL write nothing
there. A day screen SHALL list the happenings it holds that are not stopped, in the order they were
made, a resumed one in its place among them.

#### Scenario: a day screen lists the happenings beside its record place in the order they were made

- **WHEN** happenings named "Augenmigräne" and then "Kopfweh" are added to a happening store at the
  file of the happening place's name beside a record place, and a day screen of no commitments at
  all is opened at that record place as of Friday 2 October 2026, given no happening place
- **THEN** it lists "Augenmigräne" and then "Kopfweh", and says it is keeping happenings
- **AND** the content at that happening place is byte-for-byte what it was before it was opened
- **AND** a day screen opened the same way beside a record place with no happening store beside it
  lists no happening, says it is keeping happenings, and leaves nothing at that happening place

#### Scenario: a day screen returned to or shown again reads its happening place afresh

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place where nothing has been kept; a commitments screen opened at that place makes a happening
  named "Kopfweh"; and the day screen is returned to from it
- **THEN** the day screen lists "Kopfweh"
- **AND** once that place then holds a run of bytes that is not a happening store and the app is
  shown again on that day, it lists no happening and says it is not keeping happenings

#### Scenario: a day screen lists no stopped happening, and lists one resumed in its place

- **WHEN** happenings named "Augenmigräne", "Kopfweh" and "Schlecht geschlafen" are added to a
  happening store at a happening place and "Kopfweh" is stopped there, and a day screen of no
  commitments at all is opened at that place as of Friday 2 October 2026
- **THEN** it lists "Augenmigräne" and then "Schlecht geschlafen", and says it is keeping happenings
- **AND** once "Kopfweh" is resumed through a commitments screen at that place and the day screen is
  returned to from it, it lists "Augenmigräne", "Kopfweh" and then "Schlecht geschlafen"
- **AND** a day screen opened as of that day at a happening place holding "Kopfweh" alone, stopped,
  lists no happening, says it is keeping happenings, and does not offer noting a happening, nor with
  the day it is showing moved to Wednesday 30 September 2026

### Requirement: A day screen offers noting a happening on today or a past day, while it lists one

A day screen SHALL offer noting an occurrence of a happening exactly while the day it is showing is
the today it was handed or a day before it, and it lists at least one happening. It MUST NOT offer
it on a day after its today, nor while it lists no happening, nor while it is not keeping
happenings. Whether it offers it SHALL read no place and change nothing, and SHALL NOT depend on
what the screen says about its record, its roster, its one-offs or its birthdays.

#### Scenario: a day screen offers noting a happening on today and a past day, and not on a later day

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh"
- **THEN** it offers noting a happening
- **AND** with the day it is showing moved to Wednesday 30 September 2026 it offers it
- **AND** with the day it is showing moved to Saturday 3 October 2026 it does not

#### Scenario: a day screen that lists no happening offers no noting, whatever its other places hold

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place where nothing has been kept
- **THEN** it does not offer noting a happening
- **AND** a day screen opened as of that day at a happening place holding "Kopfweh", a record place
  holding a run of bytes that is not a record and a one-off place holding a run of bytes that is not
  one-offs offers it

### Requirement: A day screen starts an occurrence's time at the time now on today, and at none on any other day

Asked what time an occurrence it would note starts at, and handed the moment it is now, a day screen
SHALL answer the hour and the minute of that moment where the day it is showing is that moment's
date, and no time where it is showing any other day, its own today included where that moment is on
a later date. Asking SHALL read no place and change nothing.

#### Scenario: an occurrence's time starts at now on today and at none on a past day

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh", and is asked what time an occurrence starts at, it being Friday
  2 October 2026 at 18:52
- **THEN** it answers 18:52
- **AND** with the day it is showing moved to Wednesday 30 September 2026, asked at the same moment,
  it answers no time
- **AND** a day screen opened as of Friday 2 October 2026 and showing that day, asked on Saturday
  3 October 2026 at 00:10, answers no time

### Requirement: A day screen refuses an occurrence on a day or at a time that has not come, and one it cannot keep

Noting an occurrence SHALL be refused as not yet come where the day the screen is showing is later
than its today or than the date of the moment it is handed as now, or where the time given, on the
day shown, is later than that moment; a time at that very minute SHALL NOT be refused. It SHALL be
refused as not kept where the happening place cannot be written, where the screen is not keeping
happenings, and where the happening is not one it lists. A refused occurrence SHALL write nothing,
and SHALL leave the day view and what the screen tells on a row as they were.

#### Scenario: an occurrence at a time later than now, or on a day that has not come, is refused as not yet come

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh", and "Kopfweh" is noted through it at 18:53 with no note, it being 18:52
  on that day
- **THEN** noting it is refused as not yet come
- **AND** a happening store opened at that place holds no occurrence, and its day view holds no
  happening row
- **AND** "Kopfweh" noted at 18:52 at that same moment is not refused
- **AND** with the day it is showing moved to Saturday 3 October 2026, "Kopfweh" noted with no time is
  refused as not yet come

#### Scenario: an occurrence the happening place cannot take is refused as not kept

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh" that is then made so that it can be read from but not written to, and
  "Kopfweh" is noted through it at 09:10, it being 18:52 on that day
- **THEN** noting it is refused as not kept
- **AND** its day view holds no happening row
- **AND** at a happening place that can be written, a happening named "Schlecht geschlafen", made on
  its own and never listed, noted through it is refused as not kept, and the content at that place is
  byte-for-byte what it was before

### Requirement: A day view holds a row for each happening that came on its date, saying the times it came

A day view SHALL hold one happening row for each happening with at least one occurrence on its date,
and none for a happening without one, in the order the happenings were made. A row SHALL say the
happening's name as it is now held, and the times its occurrences on that date came: each timed
occurrence's hour and minute as two digits each on the twenty-four-hour clock, joined by a colon,
earliest first, then "no time" for each occurrence without one, all joined by a comma and a space,
every occurrence said once however many are alike. A row SHALL say no note. The day views a day
screen says for the day either side SHALL hold their rows as a move there would.

#### Scenario: a happening row says its times earliest first, then each occurrence with no time

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh", and "Kopfweh" is noted through it with no time, then at 18:40, then at
  09:10, it being 18:52 on that day
- **THEN** its day view holds one happening row, named "Kopfweh", saying "09:10, 18:40, no time"

#### Scenario: a day view holds rows only for the happenings that came, in the order they were made

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Augenmigräne", "Kopfweh" and "Schlecht geschlafen", and "Kopfweh" is noted through
  it at 09:10 and then "Augenmigräne" with no time, it being 18:52 on that day
- **THEN** its day view holds two happening rows: "Augenmigräne" saying "no time", then "Kopfweh"
  saying "09:10"
- **AND** the day view it says for the day before holds no happening row
- **AND** with the day it is showing moved to Saturday 3 October 2026, the day view it says for the
  day before holds the same two rows
- **AND** once "Kopfweh" is renamed "Spannungskopfweh" through a commitments screen at that place and
  the day screen, moved back to Friday 2 October 2026, is returned to from it, its second row is named
  "Spannungskopfweh"

### Requirement: A day screen that cannot read its happening place lists none, offers no noting and holds no happening row

A day screen whose happening place cannot be read SHALL list no happening, SHALL offer no noting,
SHALL hold no happening row on any day, and SHALL say that it is not keeping happenings, telling
apart one cause, a store written by a later version of DayByDay, from every other. It MUST NOT write
over what is at the place. It SHALL draw its commitments, its one-offs and its birthdays as ever,
and what it says about its record, its roster and its one-offs SHALL NOT be read off that place.

#### Scenario: a day screen that cannot read its happening place lists none and leaves the place as it was

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a run of bytes that is not a happening store is
  written at a happening place; and a day screen is opened at both as of Friday 2 October 2026
- **THEN** it lists no happening, says it is not keeping happenings, and does not say they were
  written by a later version of DayByDay
- **AND** it does not offer noting a happening, and its day view holds one row, named "Gym", and no
  happening row
- **AND** it says it is keeping a record, a roster and one-offs
- **AND** the content at that happening place is byte-for-byte what it was before

#### Scenario: a happening place written by a later version makes a day screen that says so

- **WHEN** a happening store declaring a form later than this app writes is written at a happening
  place, and a day screen of no commitments at all is opened at that place as of Friday
  2 October 2026
- **THEN** it lists no happening and says its happenings were written by a later version of DayByDay
- **AND** it does not offer noting a happening
- **AND** the content at that happening place is byte-for-byte what it was before

### Requirement: A day screen answers a happening row's occurrences on the day it is showing, in the row's order

Asked for a happening row's occurrences, a day screen SHALL answer every occurrence, on the day it
is showing, of the happening it holds under that row's name, stopped or not, and no other: those
with a time first, earliest first, then those with none, those at one time and those with none each
in the order noted. Each SHALL hold its note and say its time as a happening row says it: the hour
and the minute as two digits each on the twenty-four-hour clock, joined by a colon, or "no time". A
row naming no happening the screen holds, or one with no occurrence on that day, SHALL be answered
with none. Asking SHALL read no place and change nothing.

#### Scenario: a happening row's occurrences are answered in the row's order, each with its time and its note

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh", and "Kopfweh" is noted through it with no time and the note "Schwindel",
  at 18:40 with no note, at 09:10 with the note "Hinter dem Auge", and at 09:10 with the note
  "links", in that order, it being 18:52 on that day
- **THEN** asked for the occurrences of its day view's one happening row, it answers four: 09:10
  with the note "Hinter dem Auge", 09:10 with "links", 18:40 with no note, and one with no time and
  the note "Schwindel", in that order
- **AND** their times say "09:10", "09:10", "18:40" and "no time"

#### Scenario: a happening row's occurrences are those of the day the screen is showing

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh"; "Kopfweh" is noted through it at 09:10; the day it is showing is moved to
  Thursday 1 October 2026 and "Kopfweh" is noted at 07:00; and the day is moved back, it being 18:52
  on Friday 2 October 2026
- **THEN** asked for the occurrences of its day view's one happening row, it answers the one at 09:10
- **AND** with the day it is showing moved to Thursday 1 October 2026, the same row answers the one
  at 07:00, and moved to Wednesday 30 September 2026 it answers none
- **AND** once "Kopfweh" is renamed "Spannungskopfweh" through a commitments screen at that place
  and the day screen is returned to from it, the row taken before the rename answers none

### Requirement: A day screen takes an occurrence back, and keeps that before the day view says so

A day screen SHALL take back an occurrence held at its happening place, whatever day it is on,
removing that one alone where several held are alike, and SHALL keep that at the happening place
before the day view is formed again from what is then kept there. A happening whose last
occurrence on a day is taken back SHALL have no row on that day, and SHALL still be listed. A kept
take-back SHALL end what the screen tells on a row, and SHALL write nothing at the record, roster,
one-off or birthday place.

#### Scenario: an occurrence taken back through a day screen is gone from the place and from the row

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh"; "Kopfweh" is noted through it at 18:40, at 09:10 and at 18:40, each with
  no note; and an occurrence alike to the first is taken back through it, it being 18:52 on that day
- **THEN** taking it back is not refused
- **AND** its day view holds one happening row, named "Kopfweh", saying "09:10, 18:40"
- **AND** a happening store opened at that place holds two occurrences: at 09:10, then at 18:40
- **AND** once those two are taken back its day view holds no happening row, and it still lists
  "Kopfweh" and offers noting a happening
- **AND** with the day it is showing moved to Wednesday 30 September 2026, "Kopfweh" noted there with
  no time and then taken back is not refused, and that day's view holds no happening row

### Requirement: A day screen refuses a change to a time that has not come, and a change or take-back it cannot keep

Changing an occurrence SHALL be refused as not yet come where its day is later than the screen's
today or than the date of the moment handed as now, or where it is on that moment's date and the
time given is later than that moment; a time at that very minute SHALL NOT be refused, nor any time
on an earlier day. Changing and taking back SHALL each be refused as not kept where the happening
place cannot be written, where the screen is not keeping happenings, and where no occurrence alike
to the one given is held there. A refused change or take-back SHALL write nothing, and SHALL leave
the day view and what the screen tells on a row as they were.

#### Scenario: a change to a time later than now is refused as not yet come

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh"; "Kopfweh" is noted through it at 09:10 with no note; and that occurrence
  is changed through it to 18:53 with no note, it being 18:52 on that day
- **THEN** changing it is refused as not yet come
- **AND** a happening store opened at that place holds it at 09:10, and the row says "09:10"
- **AND** the same occurrence changed to 18:52 at that same moment is not refused
- **AND** with the day it is showing moved to Wednesday 30 September 2026, "Kopfweh" noted there with
  no time and changed to 23:59 is not refused
- **AND** an occurrence of "Kopfweh" on Saturday 3 October 2026 with no time, noted at a happening
  store at that place before the screen is opened, changed through it with the day it is showing
  moved there is refused as not yet come

#### Scenario: a change or a take-back the happening place cannot take is refused as not kept

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh"; "Kopfweh" is noted through it at 09:10 with no note; the place is then
  made so that it can be read from but not written to; and that occurrence is changed through it to
  10:00 with no note, it being 18:52 on that day
- **THEN** changing it is refused as not kept
- **AND** taking it back through it is refused as not kept
- **AND** its day view holds one happening row, named "Kopfweh", saying "09:10"
- **AND** at a happening place that can be written, an occurrence of "Kopfweh" on that day at 11:11,
  never noted, changed or taken back through it is refused as not kept, and the content at that
  place is byte-for-byte what it was before
- **AND** a day screen whose happening place holds a run of bytes that is not a happening store
  refuses as not kept both a change and a take-back of an occurrence of a happening named "Kopfweh",
  made on its own, and the content at that place is byte-for-byte what it was before

### Requirement: A day screen still draws a stopped happening's rows and opens its occurrences, and notes none of it

A day screen SHALL hold a happening row for a stopped happening on each day it came, as for any
other happening, and SHALL change and take back that happening's occurrences under the rules every
occurrence's change and take-back are under. Noting an occurrence of a stopped happening through it
SHALL be refused as not kept, and SHALL write nothing. A happening deleted at its happening place
SHALL be listed by none and have no row on any day once the screen has read that place again, and
changing or taking back an occurrence of it SHALL be refused as not kept.

#### Scenario: a stopped happening's row is still drawn on the days it came, and its occurrences are changed and taken back

- **WHEN** a happening named "Kopfweh" is added to a happening store at a happening place,
  occurrences of it are noted there on 30 September 2026 at 09:10 and at 18:40, each with no note,
  and "Kopfweh" is stopped there; and a day screen of no commitments at all is opened at that place
  as of Friday 2 October 2026, with the day it is showing moved to Wednesday 30 September 2026, it
  being 18:52 on Friday 2 October 2026
- **THEN** its day view holds one happening row, named "Kopfweh", saying "09:10, 18:40"
- **AND** asked for that row's occurrences, it answers the two
- **AND** the first changed through it to 08:00 with the note "links" is not refused, and the row
  says "08:00, 18:40"
- **AND** the second taken back through it is not refused, and the row says "08:00"
- **AND** a happening store opened at that place holds "Kopfweh" stopped, with one occurrence, on
  30 September 2026 at 08:00 with the note "links"

#### Scenario: noting a stopped happening through a day screen is refused as not kept

- **WHEN** happenings named "Augenmigräne" and "Kopfweh" are added to a happening store at a
  happening place and "Kopfweh" is stopped there; a day screen of no commitments at all is opened at
  that place as of Friday 2 October 2026; and "Kopfweh" is noted through it at 09:10, it being 18:52
  on that day
- **THEN** noting it is refused as not kept
- **AND** a happening store opened at that place holds no occurrence, and its day view holds no
  happening row
- **AND** "Augenmigräne" noted through it at 09:10 is not refused

#### Scenario: a happening deleted through a commitments screen has no row on the days it came

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Augenmigräne" and "Kopfweh"; "Kopfweh" is noted through it at 09:10 and
  "Augenmigräne" with no time, it being 18:52 on that day; "Kopfweh" is deleted through a
  commitments screen opened at that place as of that day, its name typed back; and the day screen is
  returned to from it
- **THEN** it lists "Augenmigräne" alone
- **AND** its day view holds one happening row, named "Augenmigräne", saying "no time"
- **AND** the occurrence of "Kopfweh" at 09:10, taken back through it, is refused as not kept

### Requirement: A day screen notes an occurrence on the day it is showing, keeping it at the happening place before the day view says so

A day screen SHALL note an occurrence of a happening it lists on the day it is showing, at the time
it is given or at none, with what is committed as its note: blank space at the start and the end
disregarded, everything between kept exactly as written, and a note that says nothing noted as no
note. The occurrence SHALL be kept at the happening place before the day view is formed again from
what is then kept there. Two occurrences noted alike SHALL each be kept. A kept occurrence SHALL end
what the screen tells on a row, and SHALL write nothing at the record, roster, one-off or birthday
place.

#### Scenario: an occurrence noted on today is kept at the happening place and drawn on the day

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh", and "Kopfweh" is noted through it at 18:40 with the note of two spaces,
  "Hinter dem Auge", a line break, "links" and two spaces, it being 18:52 on that day
- **THEN** noting it is not refused
- **AND** its day view holds one happening row, named "Kopfweh", saying "18:40"
- **AND** a happening store opened at that place holds one occurrence of "Kopfweh" on 2 October 2026
  at 18:40 with the note "Hinter dem Auge", a line break and "links"
- **AND** "Kopfweh" noted again at 18:40 with an empty note is not refused, the store then holds two
  occurrences, and the row says "18:40, 18:40"

#### Scenario: an occurrence noted with no time holds its day alone, on a past day and on today

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh", the day it is showing is moved to Wednesday 30 September 2026, and
  "Kopfweh" is noted through it with no time and a note of three spaces, it being Friday
  2 October 2026 at 18:52
- **THEN** noting it is not refused
- **AND** a happening store opened at that place holds one occurrence of "Kopfweh" on
  30 September 2026 with no time and no note
- **AND** its day view holds one happening row, named "Kopfweh", saying "no time"
- **AND** with the day it is showing moved back to Friday 2 October 2026, "Kopfweh" noted with no
  time is not refused

#### Scenario: noting an occurrence leaves the other places as they were and ends a notice

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026,
  is taken on at a roster place; a day screen is opened at that roster place, at a happening place
  holding "Kopfweh", and at a record place, a one-off place and a birthday place where nothing has
  been kept, as of Friday 2 October 2026, keeping its copy place at a place of its own and asking a
  clock that answers a later minute each time it is asked, from that day at 14:32; a directory of
  its own is given to it as its copy place; and "Kopfweh" is noted through it at 14:00, it being
  14:40 on that day
- **THEN** noting it is not refused
- **AND** the content at the roster place is byte-for-byte what it was before "Kopfweh" was noted,
  and nothing is kept at the record place, the one-off place or the birthday place
- **AND** a day screen whose tick on "Gym" was refused at a record place where nothing can be
  written tells nothing on that row once "Kopfweh" is noted through it

### Requirement: A day screen changes an occurrence's time and note, keeping the change at the happening place before the day view says so

A day screen SHALL change an occurrence held at its happening place to the time it is given or to
none, and to what is committed as its note, judged exactly as a note committed when noting is
judged. The change SHALL be kept at the happening place before the day view is formed again from
what is then kept there. A change to exactly the time and the note the occurrence holds, the
committed note judged first, SHALL ask for no change: it SHALL write nothing, change nothing and
SHALL NOT be refused. A kept change SHALL end what the screen tells on a row, and SHALL write nothing
at the record, roster, one-off or birthday place.

#### Scenario: an occurrence changed through a day screen is kept at the happening place and drawn on the day

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh"; "Kopfweh" is noted through it at 09:10 with the note "links" and at 18:40
  with no note; and the first is changed through it to 07:30 with the note of two spaces, "rechts"
  and two spaces, it being 18:52 on that day
- **THEN** changing it is not refused
- **AND** its day view holds one happening row, named "Kopfweh", saying "07:30, 18:40"
- **AND** a happening store opened at that place holds "Kopfweh" on 2 October 2026 at 07:30 with the
  note "rechts", then at 18:40 with no note
- **AND** that occurrence then changed to no time and a note of three spaces is not refused, the store
  holds it first with no time and no note, and the row says "18:40, no time"

#### Scenario: a change to the time and note an occurrence holds asks for no change

- **WHEN** a day screen of no commitments at all is opened as of Friday 2 October 2026 at a happening
  place holding "Kopfweh"; "Kopfweh" is noted through it at 09:10 with the note "links"; the place
  is then made so that it can be read from but not written to; and that occurrence is changed
  through it to 09:10 with the note "links" and a space, it being 18:52 on that day
- **THEN** changing it is not refused
- **AND** the content at that happening place is byte-for-byte what it was before it was changed
- **AND** its day view holds one happening row, named "Kopfweh", saying "09:10"

#### Scenario: changing or taking back an occurrence leaves the other places as they were and ends a notice

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026,
  is taken on at a roster place; a day screen is opened at that roster place, at a happening place
  holding "Kopfweh", and at a record place, a one-off place and a birthday place where nothing has
  been kept, as of Friday 2 October 2026, keeping its copy place at a place of its own and asking a
  clock that answers a later minute each time it is asked, from that day at 14:32; a directory of
  its own is given to it as its copy place; "Kopfweh" is noted through it at 14:00 and at 14:05; the
  first is changed to 14:10; and the second is taken back, it being 14:40 on that day
- **THEN** neither the change nor the take-back is refused
- **AND** the content at the roster place is byte-for-byte what it was before "Kopfweh" was noted,
  and nothing is kept at the record place, the one-off place or the birthday place
- **AND** a day screen whose tick on "Gym" was refused at a record place where nothing can be
  written, after an occurrence was noted through it, tells nothing on that row once that occurrence
  is changed, and the same once it is taken back after a second refused tick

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

### Requirement: A day screen marks no row of a day other than the today it was last handed

A day screen SHALL answer no mark for a row whose date is not the today it was last handed, whatever
that row's week owes: neither for a row of a day before that today nor for one of a day after it,
whether the row is of the day the screen is showing or of the day either side of it as the screen
says that day. A row of that today SHALL be answered as the requirement on marking a weekly-quota
row says, whichever day the screen is showing. Its today SHALL be the one it was opened as of until
the app is shown again, and the one it is then handed after that; the day it is showing MUST NOT
stand in for it, and no clock SHALL be read.

#### Scenario: a day screen marks no row of the day before or the day after its today

- **WHEN** a day screen is opened as of Thursday 8 October 2026, at a place where nothing has been
  kept, of a commitment named "Yuno" on a weekly quota of 5 times a week, kept from 1 January 2026,
  and it is moved to the day before
- **THEN** its one row says "0/5x a week", says it is not kept and carries no mark
- **AND** a day screen opened the same way at a record place holding ticks for "Yuno" on Monday 5
  and Tuesday 6 October 2026 answers no mark for the row of the day view it says of the day after,
  which says "2/5x a week"
- **AND** a day screen opened the same way at a record place holding a tick for "Yuno" on Monday 5
  October 2026 alone, and moved to the day before, answers "Needed today" for the row of the day
  view it says of the day after, which says "1/5x a week"

#### Scenario: a day screen marks by the today it was last handed, not by the day it is showing

- **WHEN** a day screen is opened as of Wednesday 7 October 2026, at a record place holding a tick
  for "Yuno" on Monday 5 October 2026, of a commitment named "Yuno" on a weekly quota of 5 times a
  week, kept from 1 January 2026, and it is moved to the day after
- **THEN** its one row says "1/5x a week" and carries no mark
- **AND** once it is shown again as of Thursday 8 October 2026, it is still showing that Thursday
  and answers "Needed today" for the row it then holds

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

### Requirement: A day view draws its rows in the groups it was handed, and draws no group holding no row

A day view SHALL be handed its commitments in groups — a category, or none, with its commitments —
and SHALL hold one for each group handed with a row on its date, in the order handed, each
holding its commitments' rows in that order. Its rows SHALL be every row its groups hold, in the
order drawn, and a row in a group SHALL say what one under no category says. A day view SHALL sort
neither the groups nor within one, SHALL NOT decide where commitments under no category go, and
SHALL NOT combine two groups under one category. A group holding no row SHALL NOT be drawn, and
one handed only such groups SHALL hold no groups and no rows. A day view MAY be handed no grouping,
and SHALL then hold one group with no category, or none where it holds no row.

#### Scenario: a day view holds one group for each group it was handed that has something due

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  a group under "Supplements" holding a commitment named "Creatine" and then one named "Magnesium",
  then a group under "Sport" holding one named "Gym", then a group with no category holding one
  named "Journaling", all four on a schedule listing all seven weekdays and all kept from
  1 January 2026
- **THEN** the day view holds three groups, under "Supplements", then "Sport", then no category
- **AND** its rows, read across its groups, are named "Creatine", "Magnesium", "Gym" and then
  "Journaling", in that order

#### Scenario: a day view draws no group whose commitments are none of them due on the date

- **WHEN** a day view is formed on Tuesday 1 September 2026, from a history that has taken no tick,
  of a group under "Money" holding a commitment named "Finances" on a schedule on the 25th of the
  month, then a group under "Sport" holding one named "Gym" on a schedule listing all seven
  weekdays, both kept from 1 January 2026
- **THEN** the day view holds one group, under "Sport", holding one row named "Gym"
- **AND** no group is drawn under "Money"

#### Scenario: a day view handed only groups with nothing due holds no groups at all

- **WHEN** a day view is formed on Tuesday 1 September 2026, from a history that has taken no tick,
  of a group under "Money" holding a commitment named "Finances" on a schedule on the 25th of the
  month, kept from 1 January 2026
- **THEN** the day view holds no groups and no rows
- **AND** it is the same day view as one formed on that date, from that same history, of no
  commitments at all

#### Scenario: a day view drops the commitments that are not due and keeps the group its due ones are in

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  a group under "Supplements" holding a commitment named "Creatine" on a schedule listing all seven
  weekdays and then one named "Vitamin D" on a schedule on the 25th of the month, both kept from
  1 January 2026
- **THEN** the day view holds one group, under "Supplements", holding one row named "Creatine"

#### Scenario: a day view handed commitments with no grouping holds one group with no category

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, then one named
  "Run" on a schedule listing Monday and Thursday, both kept from 1 January 2026, handed over with
  no grouping at all
- **THEN** the day view holds one group, with no category, holding rows named "Gym" and then "Run"
- **AND** it is the same day view as one formed on that date, from that same history, of one group
  with no category holding those same two commitments in that same order

#### Scenario: a day view does not combine two groups under the same category

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick, of
  a group under "Supplements" holding a commitment named "Creatine", then a group under "Sport"
  holding one named "Gym", then a second group under "Supplements" holding one named "Magnesium",
  all three on a schedule listing all seven weekdays and all kept from 1 January 2026
- **THEN** the day view holds three groups, under "Supplements", then "Sport", then "Supplements"
- **AND** its rows, read across its groups, are named "Creatine", "Gym" and then "Magnesium"

#### Scenario: a row in a group says whether its commitment is kept, exactly as a row under no category does

- **WHEN** a day view is formed on Monday 31 August 2026, of a group under "Supplements" holding a
  commitment named "Creatine" and then one named "Magnesium", both on a schedule listing all seven
  weekdays and both kept from 1 January 2026, from a history holding a tick for "Magnesium" on that
  date
- **THEN** the day view holds one group, under "Supplements", holding two rows named "Creatine" and
  then "Magnesium"
- **AND** only the second row says its commitment is kept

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

### Requirement: A day screen shifts a row's due day to a day it offers, and keeps the shift at its roster place before the day view says so

A day screen SHALL shift the due day of a row its day view holds onto a day it offers that row,
keeping the shift at its roster place before its day view says so, and SHALL then form its day view
and the day views either side from its roster as it then stands. A day it does not offer that row,
and a row its day view does not hold, SHALL change nothing, keep nothing at any place and tell
nothing. A shift that cannot be kept at the roster place SHALL be refused with an error and told on
its row, as *A day screen tells on the row that was tapped that its change could not be kept*
requires, its day view staying as it was.

#### Scenario: a row's due day shifted to a day offered is kept at the roster place, and the day view says where it went

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and its one row is shifted to Tuesday 1 September 2026
- **THEN** nothing is refused, and its day view holds one row, named "Gym", saying "to Tue 1 Sep"
  and offering nothing
- **AND** the day view it says of the day after holds a row named "Gym" saying "from Mon 31 Aug"
- **AND** the commitment a roster store opened afterwards at that roster place keeps is due on
  Tuesday 1 September 2026 and not on Monday 31 August 2026
- **AND** a day screen opened as of Monday 7 September 2026, at places where nothing has been kept,
  of a commitment named "Pool" on a schedule listing Friday, kept from 1 January 2026, moved to
  Friday 4 September 2026, whose one row is shifted to Monday 7 September 2026, holds one row, named
  "Pool", saying "to Mon 7 Sep", and the commitment a roster store opened afterwards at that roster
  place keeps is due on Monday 7 September 2026 and not on Friday 4 September 2026

#### Scenario: a day shifted back to the day it came from leaves both days as they were

- **WHEN** a roster place holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Monday 31 August 2026 is shifted to Tuesday
  1 September 2026; a day screen is opened at it as of Tuesday 1 September 2026, at a record place
  where nothing has been kept; and its one row is shifted to Monday 31 August 2026
- **THEN** nothing is refused, and its day view holds no row
- **AND** the day view it says of the day before holds one row, named "Gym", saying "Mon, Wed, Sat"
  and offering its tick
- **AND** the commitment a roster store opened afterwards at that roster place keeps is due on
  Monday 31 August 2026 and not on Tuesday 1 September 2026
- **AND** a day screen opened as of Monday 7 September 2026, at a record place where nothing has
  been kept and a roster place holding a commitment named "Pool" on a schedule listing Friday, kept
  from 1 January 2026, whose due day on Friday 4 September 2026 is shifted to that Monday, whose one
  row is shifted to Friday 4 September 2026, holds no row, and the commitment a roster store opened
  afterwards at that roster place keeps is due on Friday 4 September 2026 and not on Monday
  7 September 2026

#### Scenario: shifting a row to a day not offered changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and its one row is shifted to Wednesday 2 September 2026
- **THEN** nothing is refused and nothing is told on any row
- **AND** its day view still holds one row, named "Gym", saying "Mon, Wed, Sat"
- **AND** shifting it to Tuesday 8 September 2026, a day past its next due day, changes nothing either,
  and the content at every place is byte-for-byte what it was immediately after it was opened
- **AND** a day screen opened the same way of a commitment named "Run" on a schedule listing Tuesday
  and Thursday, kept from 1 January 2026, changes nothing and tells nothing when the row of the day
  view it says of the day after is shifted to Wednesday 2 September 2026

#### Scenario: a shift the roster place cannot keep is refused and told on its row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and one
  named "Journaling" on a schedule listing all seven weekdays, in that order and both kept from
  1 January 2026; what is at its roster place is then made impossible to write; and the "Gym" row
  is shifted to Tuesday 1 September 2026
- **THEN** shifting is refused with an error
- **AND** the day screen tells, on the "Gym" row, that the change could not be kept, and nothing on
  the "Journaling" row
- **AND** its day view still holds the "Gym" row saying "Mon, Wed, Sat" and offering its tick

#### Scenario: an every-N-days row shifted through a day screen runs its count on from the day it landed

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been
  kept, of a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August
  2026, kept from that day; it is moved to the day before; and its one row is shifted to Monday 31
  August 2026
- **THEN** nothing is refused, and its day view holds one row, named "Nails", offering nothing
- **AND** once the screen is moved to Thursday 3 September 2026 its day view holds no row, and once
  moved on to Friday 4 September 2026 it holds one row, named "Nails", saying "Every 4 days"
- **AND** the commitment a roster store opened afterwards at that roster place keeps is due on
  Monday 31 August 2026 and not on Sunday 30 August 2026

### Requirement: A day screen offers declining a row whose day holds nothing, and a declined row its reason and its take-back

A day screen SHALL offer the decline of a row its day view holds where that row offers its tick or
entry as of the today it was handed, its commitment is not on a weekly quota, and its day
holds no record but a decline — no tick, number, note or addition, a total short of its target
included: on a row whose day holds nothing, as declining, and on a declined row, as changing its
reason and taking the decline back. It SHALL offer none where it is not keeping its record, and none
for a row only a day view either side holds. Asking SHALL change nothing at the screen or its places.
A declined row SHALL offer its tick or entry, a record made through it replacing the
decline as *A history holds a decline in its day's place, and never beside another record* requires.

#### Scenario: a day screen offers declining a row of every kind but a weekly quota's whose day holds nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" of the tick kind, one named "Weight" of the number kind with a range of
  40 to 150, one named "Journal" of the note kind and one named "Protein" of the total kind with a
  target of 120, each on a schedule listing Monday, Wednesday and Saturday, and one named "Yuno" on a
  weekly quota of 2 times a week, all five kept from 1 January 2026
- **THEN** the day screen offers the decline of the rows of "Gym", "Weight", "Journal" and "Protein",
  and not of the row of "Yuno"
- **AND** once moved to Saturday 29 August 2026, a day already past, it offers the decline of that
  day's "Gym" row
- **AND** once moved to Wednesday 2 September 2026, a day not yet arrived, it offers the decline of
  no row
- **AND** the content at every place is byte-for-byte what it was immediately after it was opened

#### Scenario: a day screen offers no decline for a row whose day holds a record

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" of the tick kind, one named "Weight" of the number kind with no range,
  one named "Journal" of the note kind and one named "Protein" of the total kind with a target of
  120, all four on a schedule listing Monday, Wednesday and Saturday and kept from 1 January 2026;
  its "Gym" row is ticked; and "70.5" is entered on "Weight", "Ran 8k." on "Journal" and "30" on
  "Protein"
- **THEN** the day screen offers the decline of none of the four rows its day view then holds, though
  the row of "Protein" says its commitment is not kept
- **AND** once the "Gym" row is ticked again, it offers the decline of the row its day view then holds

#### Scenario: a day screen offers no decline where it is not keeping its record, for a row of a day either side, or for a row a shift took its due day from

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place where nothing has
  been kept and a record place holding a run of bytes that is not what a record is written as, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026
- **THEN** the day screen offers the decline of no row
- **AND** a day screen opened as of Monday 31 August 2026, at places where nothing has been kept, of
  a commitment named "Run" on a schedule listing Tuesday and Thursday, kept from 1 January 2026,
  offers the decline of no row of the day view it says of the day after
- **AND** a day screen opened as of Tuesday 1 September 2026 at a roster place holding "Gym" whose
  due day on Monday 31 August 2026 is shifted to that Tuesday, and a record place where nothing has
  been kept, offers the decline of its one row, saying "from Mon 31 Aug", and, once moved to the day before,
  not of that day's row, saying "to Tue 1 Sep"

#### Scenario: a declined row offers its tick or entry, and a record made through it replaces the decline

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" of the tick kind, one named "Weight" of the number kind with no range,
  one named "Journal" of the note kind and one named "Protein" of the total kind with a target of
  120, all four on a schedule listing Monday, Wednesday and Saturday and kept from 1 January 2026;
  each of its four rows is declined with the reason "Away"; and then the "Gym" row is ticked, "70.5"
  is entered on "Weight", "Ran 8k." on "Journal" and "30" on "Protein"
- **THEN** nothing is refused, and no row its day view then holds says it is declined
- **AND** the rows of "Gym", "Weight" and "Journal" say their commitments are kept, and the row of
  "Protein" says its commitment is not, its entry saying "30 of 120"
- **AND** on a day screen opened the same way whose declined "Weight" and "Journal" rows are each
  committed blank in their entries, both rows still say they are declined, with the reason "Away"

### Requirement: A day screen declines a row with the reason committed, and keeps it before the day view says so

A day screen SHALL decline a row whose decline it offers, with the reason committed, blank space at
its start and end disregarded, and with no reason where what is committed is blank; asked of a
declined row, it SHALL give the decline that reason, or none, in place of the one it had, the
decline standing. It SHALL keep the change at its record place before its day view says so, the day
view then being formed again from the record as it stands. A row whose decline it does not offer
SHALL change nothing, keep nothing at any place and tell nothing. A change that cannot be kept SHALL
be refused with an error and told on its row naming no cause, as *A day screen tells on the row that
was tapped that its change could not be kept* requires, its day view staying as it was.

#### Scenario: a row declined with a reason is kept at the record place, and its row says it is declined with that reason

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Run" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and its one row is declined with "  Knee still sore.  "
- **THEN** nothing is refused, and the row its day view then holds says it is declined, with the
  reason "Knee still sore.", and that its commitment is not kept
- **AND** the day screen offers that row its decline
- **AND** a record store opened afterwards at that record place answers that "Run" is declined on
  Monday 31 August 2026, with the reason "Knee still sore."

#### Scenario: a row declined with a blank reason is declined with none

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" and one named "Run", both on a schedule listing Monday, Wednesday and
  Saturday and kept from 1 January 2026; the "Gym" row is declined with the empty text; and the
  "Run" row is declined with three spaces and a line break
- **THEN** nothing is refused, and both rows its day view then holds say they are declined
- **AND** neither gives back a reason

#### Scenario: a declined row's reason is changed or cleared, and the decline stands

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026; its one row is declined with "Away"; the row its day view then holds is declined
  with "Away at a wedding"; and the row its day view then holds is declined with the empty text
- **THEN** nothing is refused
- **AND** after the second, its row says it is declined, with the reason "Away at a wedding"
- **AND** after the third, its row says it is declined and gives back no reason, and a record store
  opened afterwards at that record place answers that "Gym" is declined on Monday 31 August 2026,
  with no reason

#### Scenario: declining a row whose decline is not offered changes nothing and tells nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, one named "Run"
  on a schedule listing Tuesday and Thursday and one named "Yuno" on a weekly quota of 2 times a
  week, all three kept from 1 January 2026; its "Gym" row is ticked; and the "Gym" row its day view
  then holds and the "Yuno" row are each declined with "Away"
- **THEN** nothing is refused and nothing is told on any row
- **AND** the "Gym" row says its commitment is kept, and neither row says it is declined
- **AND** declining the "Run" row of the day view it says of the day after, and, once moved to
  Wednesday 2 September 2026, a day not yet arrived, that day's "Gym" row, changes nothing and tells
  nothing either
- **AND** the content at every place is byte-for-byte what it was immediately after "Gym" was ticked

#### Scenario: a decline the record place cannot keep is refused and told on its row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and one named
  "Journaling" on a schedule listing all seven weekdays, in that order and both kept from 1 January
  2026; what is at its record place is then made impossible to write; and the "Gym" row is declined
  with "Away"
- **THEN** declining is refused with an error
- **AND** the day screen tells, on the "Gym" row, that the change could not be kept, naming no cause,
  and nothing on the "Journaling" row
- **AND** its day view still holds the "Gym" row, not declined
- **AND** once the place is made writable again and the "Journaling" row is declined with no reason,
  nothing is refused and the day screen tells nothing on any row

### Requirement: A day screen takes a declined row's decline back, and keeps that before the day view says so

A day screen SHALL take back the decline of a declined row whose decline it offers, keeping that at
its record place before its day view says so, the row's day then holding no record and the day view
being formed again from the record as it stands. A row that is not declined, and a row whose decline
it does not offer, SHALL change nothing, keep nothing at any place and tell nothing. A take-back that
cannot be kept SHALL be refused with an error and told on its row naming no cause, its day view
staying as it was.

#### Scenario: a declined row's decline taken back leaves its day holding nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026; its one row is declined with "Away"; and the decline of the row its day view then
  holds is taken back
- **THEN** nothing is refused, and the row its day view then holds says neither that it is declined
  nor that its commitment is kept
- **AND** the day screen offers that row its decline, and that row offers its tick
- **AND** a record store opened afterwards at that record place holds a history that has taken no
  record

#### Scenario: taking back the decline of a row that is not declined changes nothing and tells nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" and one named "Run", both on a schedule listing Monday, Wednesday and
  Saturday and kept from 1 January 2026; its "Gym" row is ticked; and the decline of the "Gym" row
  its day view then holds and of the "Run" row is each taken back
- **THEN** nothing is refused and nothing is told on any row
- **AND** the "Gym" row says its commitment is kept
- **AND** the content at every place is byte-for-byte what it was immediately after "Gym" was ticked

#### Scenario: a decline's take-back or new reason the record place cannot keep is refused and told on its row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026; its one row is declined with "Away"; what is at its record place is then made
  impossible to write; and the decline of the row its day view then holds is taken back
- **THEN** taking it back is refused with an error, and the day screen tells, on that row, that the
  change could not be kept, naming no cause
- **AND** declining that row with "Ill" is refused with an error and told on it the same way
- **AND** its day view still holds the "Gym" row, declined with the reason "Away"

### Requirement: A row says the amount its take-back would remove

A row SHALL say, when asked as of a calendar date, the words of the take-back it offers:
"Take back last", a space, and the amount of its day's last addition in round brackets, as in
"Take back last (35)". It SHALL say them exactly where it offers taking its day's last addition
back as of that day, and SHALL say no such words where it offers none. The amount SHALL be the last
addition its day holds in the history its day view was formed from, and SHALL be said as its total
entry says the day's sum, with no digit added and none dropped. The words SHALL name the amount
alone and MUST NOT name a usual amount's name, and SHALL be this package's own English and no
locale's. A day view formed again after a take-back SHALL say the addition made before the one
taken back.

#### Scenario: a row says the amount of its day's last addition in its take-back

- **WHEN** a day view is formed on Monday 31 August 2026, of a commitment named "Protein" of the
  total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, from a history holding additions of 35 and then 20 for that commitment on that
  date, and its one row is asked as of that same day
- **THEN** that row says the take-back words "Take back last (20)"
- **AND** a row of a day view formed the same way but from a history holding additions of 20 and
  then 35 says "Take back last (35)"

#### Scenario: a take-back on a day screen leaves its row saying the addition made before it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026; "35" and then "20" are committed
  on the row it holds each time; and that row's last addition is then taken back
- **THEN** the row the day screen then holds, asked as of that same day, says the take-back words
  "Take back last (35)"
- **AND** the entry it offers says "35 of 120"
- **AND** taking back the last addition of the row it then holds leaves a row that says no
  take-back words, whose entry says "0 of 120"
- **AND** on a second such day screen at a fresh place, "30" committed twice and the last addition
  taken back once leaves its row saying "Take back last (30)" and its entry "30 of 120"

#### Scenario: a take-back says a decimal amount as the day's sum says it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, and "12.5" is committed on its
  one row
- **THEN** the row the day screen then holds, asked as of that same day, says the take-back words
  "Take back last (12.5)", and its entry says "12.5 of 120"
- **AND** committing "0000030.50" on the row it then holds leaves it saying "Take back last (30.5)"
  and its entry "43 of 120"
- **AND** committing "45,5" on the row it then holds leaves it saying "Take back last (45.5)" and
  its entry "88.5 of 120"
- **AND** on a second such day screen at a fresh place, a whole number of thirty-eight nines
  committed leaves its row saying "Take back last (", that whole number of thirty-eight nines, and
  ")"

#### Scenario: a take-back says a usual amount by its amount and never by its name

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place where nothing has
  been kept and a roster place holding a commitment named "Protein" of the total kind with a target
  of 120, on a schedule listing all seven weekdays, kept from 1 January 2026, declaring a usual
  amount of 20 with no name and one of 35 named "Müesli"; "12" is committed on its one row; and the
  usual amount of 35 named "Müesli" the entry of the row it then holds says is added on that row
- **THEN** the row the day screen then holds, asked as of that same day, says the take-back words
  "Take back last (35)"
- **AND** adding the usual amount of 20 with no name on the row it then holds leaves it saying
  "Take back last (20)"

#### Scenario: a row that offers no take-back says no take-back words

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no record,
  of a commitment named "Protein" of the total kind with a target of 120, on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and its one row is asked as of that same
  day
- **THEN** that row says no take-back words
- **AND** neither does a row of a day view formed the same way from a history an addition of 30 for
  that commitment on that date was added to and then taken back from
- **AND** neither do the rows of a day view formed on that date of a commitment named "Gym" of the
  tick kind, one named "Weight" of the number kind with a range of 40 to 150 and one named
  "Journal" of the note kind, alike in schedule and day kept from, from a history holding a tick
  for "Gym", a number of 70.5 for "Weight" and a note holding "Ran 8k." for "Journal" on that date
- **AND** the row of a day view formed on Wednesday 2 September 2026 from a history holding an
  addition of 30 for "Protein" on that date says none asked as of Monday 31 August 2026, and says
  "Take back last (30)" asked as of Wednesday 2 September 2026

### Requirement: A day view says the days away its date lies in, one line each, by name or Away

A day screen SHALL say, on every day view it forms, the day either side of the one shown included,
one line for each days away its roster holds whose days include that view's date, in the order of
their first days, days away sharing a first day in the order they were said. Each line SHALL be the
name of those days away, or "Away" where they have none, and SHALL name no commitment. The lines SHALL
be said on every day of those days away, whatever rows that day holds, days before the today
included and a day on which a commitment picked holds a record, and so shows its row, included, and on
no other day.

#### Scenario: a day screen says the name of days away on each of their days, and nothing either side

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and one named
  "Creatine" on a schedule listing all seven weekdays, both kept from 1 January 2026, are taken on at
  a roster place; days away named "Mallorca" from Tuesday 13 through Sunday 18 October 2026 are said
  over "Gym" through a commitments screen opened at that roster place as of Monday 12 October 2026;
  and a day screen is opened at that roster place, a record place and a one-off place where nothing
  has been kept, as of Thursday 15 October 2026
- **THEN** its day view says one line, "Mallorca", and holds one row, named "Creatine"
- **AND** the day views it says of the day before and of the day after each say "Mallorca"
- **AND** a day screen opened the same way as of Monday 12 October 2026, and one as of Monday
  19 October 2026, says no line

#### Scenario: days away with no name are said as Away, and two on one day in the order of their first days

- **WHEN** commitments named "Gym" and "Creatine" on schedules listing all seven weekdays, kept from
  1 January 2026, are taken on at a roster place; days away with no name from Thursday 15 through
  Friday 16 October 2026 over "Creatine", and then days away named "Mallorca" from Tuesday 13 through
  Sunday 18 October 2026 over "Gym", are said through a commitments screen opened at that roster
  place as of Monday 12 October 2026; and a day screen is opened at that roster place, a record place
  and a one-off place where nothing has been kept, as of Thursday 15 October 2026
- **THEN** its day view says two lines, "Mallorca" and then "Away", and holds no row
- **AND** a day screen opened the same way as of Saturday 17 October 2026 says "Mallorca" alone

#### Scenario: days away are said on days already gone, and on a first day a commitment is kept through

- **WHEN** commitments named "Creatine" and "Magnesium" on schedules listing all seven weekdays, kept
  from 1 January 2026, are taken on at a roster place; a tick for "Creatine" on Monday 12 October 2026
  is kept at a record place; days away from that Monday through Wednesday 14 October 2026 are said
  over both through a commitments screen opened at those places as of that Monday; and a day screen
  is opened at those places and a one-off place where nothing has been kept, as of Friday 16 October
  2026, and moved to the day before three times
- **THEN** its day view, of Tuesday 13 October 2026, says one line, "Away", and holds no row
- **AND** moved to the day before once more, its day view says "Away" and holds one row, named
  "Creatine", saying it is kept

### Requirement: A day screen's week strip marks each day of days away, on every week strip it says

A day screen SHALL mark as away each day of every week strip it says, its own and those a page either
way would give, that days away its roster holds include, whatever commitments those days away are
over, and SHALL mark no other day so. The mark SHALL follow the days away its roster holds as last read
or kept, and MUST NOT depend on the record or on the rows of any day.

#### Scenario: a day screen's week strip marks each day of days away as away, whatever is recorded

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and one named
  "Creatine" on a schedule listing all seven weekdays, both kept from 1 January 2026, are taken on at
  a roster place; days away named "Mallorca" from Tuesday 13 through Sunday 18 October 2026 are said
  over "Gym" through a commitments screen opened at that roster place as of Monday 12 October 2026;
  and a day screen is opened at that roster place, a record place and a one-off place where nothing
  has been kept, as of that day
- **THEN** its week strip marks Tuesday 13 to Sunday 18 October 2026 as away, and Monday 12 October
  2026 not
- **AND** that week strip is the same once its row named "Creatine" is ticked
- **AND** a day screen opened the same way as of Wednesday 21 October 2026 says, as the week strip a
  page to the week before would give, Tuesday 13 to Sunday 18 October 2026 marked as away, and marks
  no day of its own week strip as away

### Requirement: A day screen's day picker opens on the day it is showing and reaches back to the first supported date

A day screen SHALL say its day picker as one answer of two days: the day it opens on and the earliest
day it reaches. The day it opens on SHALL be the day being shown, whatever put it there. The earliest
day it reaches SHALL be the first supported date, 1 January 1583, whatever its roster, its record and
its one-offs hold, whether or not any of them can be read, and whatever day is being shown or was
last handed as the today; it SHALL never move. The answer SHALL take no day from the caller and read
no clock, and MUST NOT give out the today the screen was last handed, under any name. Nothing SHALL
be answered about whether the day picker is offered.

#### Scenario: a day screen's day picker opens on the day it is showing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is not moved
- **THEN** its day picker opens on Monday 31 August 2026
- **AND** moved to the day before, its day picker opens on Sunday 30 August 2026
- **AND** moved from there to the day after twice, its day picker opens on Tuesday 1 September 2026

#### Scenario: a day screen's day picker reaches back to the first supported date and opens on the last

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026
- **THEN** its day picker reaches back to 1 January 1583
- **AND** a second day screen opened the same way as of Friday 31 December 9999 opens on Friday
  31 December 9999 and reaches back to 1 January 1583
- **AND** a third opened the same way as of Saturday 1 January 1583 opens on Saturday 1 January 1583
  and reaches back to Saturday 1 January 1583

#### Scenario: a day screen's day picker reaches back to the first supported date whatever its roster holds

- **WHEN** a commitment named "Gym" kept from 1 January 2026 and one named "Run" kept from 1 March
  2026, both on a schedule listing all seven weekdays, are taken on at a roster place; "Gym" is
  deleted there; and a day screen of no commitments at all is opened at that roster place as of
  Monday 31 August 2026, at a record place where nothing has been kept
- **THEN** its day picker reaches back to 1 January 1583
- **AND** a day screen opened as of that same day at a roster place holding a run of bytes that is
  not what a roster is written as, and one at a roster place holding nothing at all and handed no
  commitments at all, each reach back to 1 January 1583
- **AND** after a commitment named "Journaling" on that same schedule, kept from 1 January 2010, is
  then taken on at the first one's roster place by something else and the app is shown again as of
  that same day, the first one still reaches back to 1 January 1583

### Requirement: A day screen's week strip marks the earliest day anything on its roster is kept from, on every week strip it says

A day screen SHALL mark, on every week strip it says, its own and those a page either way would
give, the earliest day anything on its roster is kept from, and SHALL mark no other day so. That day
SHALL be the `commitment` capability's answer for the roster the screen last read or kept, stopped
commitments counting and deleted ones not; a day screen MUST NOT recompute it. It SHALL be marked
wherever it falls, before, on or after the today, the day being shown included. Where the roster
answers no such day, because it holds no commitment or cannot be read, no day SHALL be so marked.
The mark SHALL follow the roster each time it is read again, SHALL NOT move the day being shown, and
MUST NOT depend on the record, the one-offs, the happenings or the rows of any day.

#### Scenario: a day screen's week strip marks the earliest day anything on its roster is kept from, though nothing is due on it

- **WHEN** a day screen is opened as of Wednesday 2 September 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  Tuesday 1 September 2026, and one named "Journaling" on a schedule listing all seven weekdays,
  kept from Friday 4 September 2026
- **THEN** its week strip marks Tuesday 1 September 2026 as the earliest day anything on its roster
  is kept from, and no other day so
- **AND** it offers Tuesday 1 September 2026

#### Scenario: a day screen's week strip marks the earliest day kept from where it lies after the today

- **WHEN** a day screen is opened as of Wednesday 2 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  Friday 4 September 2026
- **THEN** its week strip marks Friday 4 September 2026 as the earliest day anything on its roster
  is kept from, and no other day so
- **AND** it marks Wednesday 2 September 2026 as shown and as the today

#### Scenario: a day screen's week strip marks the earliest day kept from where it is the day shown and the today

- **WHEN** a day screen is opened as of Friday 4 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  Friday 4 September 2026
- **THEN** its week strip marks Friday 4 September 2026 as shown, as the today and as the earliest
  day anything on its roster is kept from
- **AND** moved to the day after, its week strip marks Saturday 5 September 2026 as shown, and still
  marks Friday 4 September 2026 as the today and as that earliest day

#### Scenario: a day screen's week strip marks the earliest day kept from on the week strip a page either way would give

- **WHEN** a day screen is opened as of Wednesday 9 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  Friday 4 September 2026
- **THEN** the week strip it says of the week before marks Friday 4 September 2026 as the earliest
  day anything on its roster is kept from, and its own week strip marks no day so
- **AND** a day screen opened the same way as of Wednesday 26 August 2026 marks Friday 4 September
  2026 so on the week strip it says of the week after, and no day so on its own

#### Scenario: a day screen's week strip marks the earliest day kept from of a commitment its roster has stopped keeping, and not of one it has deleted

- **WHEN** a commitment named "Gym" kept from Tuesday 1 September 2026 and one named "Journaling"
  kept from Friday 4 September 2026, both on a schedule listing all seven weekdays, are taken on at
  a roster place; "Gym" is stopped there as of Thursday 3 September 2026; and a day screen of no
  commitments at all is opened at that roster place as of Saturday 5 September 2026, at a record
  place where nothing has been kept
- **THEN** its week strip marks Tuesday 1 September 2026 as the earliest day anything on its roster
  is kept from
- **AND** a day screen opened the same way at a roster place of its own, where "Gym" is deleted
  rather than stopped, marks Friday 4 September 2026 so, and not Tuesday 1 September 2026

#### Scenario: a day screen whose roster holds nothing or cannot be read marks no day as the earliest kept from

- **WHEN** a day screen is opened as of Wednesday 2 September 2026, at a roster place holding a run
  of bytes that is not what a roster is written as, at a record place where nothing has been kept,
  of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from Tuesday
  1 September 2026
- **THEN** its week strip marks no day as the earliest day anything on its roster is kept from, and
  nor does either week strip it says of the week before and the week after
- **AND** a day screen opened as of that same day at a roster place holding nothing at all, at a
  record place where nothing has been kept, handed no commitments at all, marks no day so

#### Scenario: a day screen's week strip follows the earliest day kept from once its roster is read again

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  Friday 4 September 2026, is taken on at a roster place; a day screen of no commitments at all is
  opened at that roster place as of Wednesday 2 September 2026, at a record place where nothing has
  been kept; a commitment named "Gym" on that same schedule, kept from Tuesday 1 September 2026, is
  then taken on at that roster place by something else; and the screen is returned to
- **THEN** its week strip marks Tuesday 1 September 2026 as the earliest day anything on its roster
  is kept from, and not Friday 4 September 2026
- **AND** before it was returned to, its week strip marked Friday 4 September 2026 so
- **AND** its day picker still opens on Wednesday 2 September 2026

#### Scenario: a day screen's week strip marks the earliest day kept from whatever its record and its one-offs hold

- **WHEN** a one-off named "Renew passport" on 31 August 2026 is added at a one-off place, and a day
  screen of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  Friday 4 September 2026, is opened at that one-off place as of Wednesday 2 September 2026, at a
  record place holding a run of bytes that is not what a record is written as and a roster place
  where nothing has been kept
- **THEN** its week strip marks Friday 4 September 2026 as the earliest day anything on its roster
  is kept from, and not Monday 31 August 2026
- **AND** its One-offs group holds one row, named "Renew passport", and it says it is not keeping a
  record

### Requirement: A day screen shows any day picked on its day picker

A day screen SHALL show any calendar date it is given, a date earlier than anything on its roster
is kept from included, and SHALL refuse none, whatever its roster holds and whether or not it can
be read. Showing a picked day SHALL give what a move gives: the day view formed for the
day landed on, from the commitments its roster had not stopped keeping there and the record held. It
SHALL NOT read the record or the roster again, and SHALL leave what it says of either as it was. The
today SHALL NOT move, and every question asked as of that today SHALL still be, the way back to
today included. A pick that leaves the day being shown unchanged SHALL change nothing. Showing a
picked day SHALL be asked of the screen and handed one thing, the day to show.

#### Scenario: a day screen shows a day picked between the earliest day its picker reaches and the day it was showing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and one
  named "Journaling" on a schedule listing all seven weekdays, in that order and both kept from
  1 January 2026; and Monday 15 June 2026 is picked
- **THEN** its day view is the same day view as one formed directly of those two commitments, in
  that order and of one-offs holding nothing, on Monday 15 June 2026 as of that same day, from a
  history that has taken no tick
- **AND** its day picker opens on Monday 15 June 2026

#### Scenario: a day screen shows a day picked after the today it was handed

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; and Friday 25 December 2026 is picked
- **THEN** its day picker opens on Friday 25 December 2026
- **AND** a second day screen opened the same way, on which Friday 31 December 9999 is picked, has
  its day picker open on Friday 31 December 9999

#### Scenario: a day screen shows the earliest day its day picker reaches when that day is picked

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; and Saturday 1 January 1583, the earliest day its day picker reaches, is picked
- **THEN** its day picker opens on Saturday 1 January 1583 and reaches back to Saturday 1 January
  1583
- **AND** its day view holds no rows, and it offers the way back to today

#### Scenario: a day screen shows a day picked earlier than anything on its roster is kept from

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; and Wednesday 31 December 2025 is picked
- **THEN** its day view is the same day view as one formed directly of that commitment and of
  one-offs holding nothing, on Wednesday 31 December 2025 as of Monday 31 August 2026, from a
  history that has taken no tick, and it holds no rows
- **AND** its day picker opens on Wednesday 31 December 2025, and it offers the way back to today
- **AND** a day screen opened the same way but at a roster place holding a run of bytes that is not
  what a roster is written as, on which Wednesday 31 December 2025 is picked, has its day picker
  open on Wednesday 31 December 2025

#### Scenario: a day screen picking the day it is already showing changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place that can be read
  from but not written to and where nothing has been kept, of a commitment named "Gym" on a
  schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026; its one row is ticked
  and refused; and Monday 31 August 2026 is picked
- **THEN** its day picker still opens on Monday 31 August 2026, and it offers no way back to today
- **AND** it is still telling on that row that the change could not be kept
- **AND** its day view is the same day view as the one it held before that day was picked

#### Scenario: a day screen picking a day draws the commitments its roster had not stopped keeping on that day

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and both kept from 1 January 2026, are taken on at a roster place in that order; "Gym" is
  stopped there as of Monday 15 June 2026; and a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept
- **THEN** picking Wednesday 10 June 2026 gives a day view holding two rows, named "Gym" and then
  "Journaling"
- **AND** picking Saturday 20 June 2026 from there gives a day view holding one row, named
  "Journaling"

#### Scenario: picking a day on a day screen does not read its roster or its record again

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept; a
  commitment named "Gym" on that same schedule and kept from that same day is then taken on at that
  roster place by something else, and a tick for "Journaling" on Monday 15 June 2026 is kept at
  that record place by something else; and Monday 15 June 2026 is picked
- **THEN** its day view holds one row, named "Journaling"
- **AND** that row says the commitment is not kept on Monday 15 June 2026
- **AND** it says it is keeping a record and a roster, exactly as it did before that day was picked

#### Scenario: picking a day on a day screen does not change the today it was handed

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; and Monday 15 June 2026 is picked
- **THEN** its day picker opens on Monday 15 June 2026, and it offers the way back to today
- **AND** sent back to today, its day picker opens on Monday 31 August 2026 and it offers no way
  back

#### Scenario: a day screen stops telling what it was telling on a row when a picked day changes the day it is showing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place that can be read
  from but not written to and where nothing has been kept, of a commitment named "Gym" on a
  schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026; its one row is ticked
  and refused; and Monday 15 June 2026 is picked
- **THEN** it tells nothing on any row
- **AND** its day picker opens on Monday 15 June 2026

#### Scenario: a day screen offers the way back to today once a day other than that today is picked

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and Monday 15 June 2026 is picked
- **THEN** it offers the way back to today
- **AND** picking Monday 31 August 2026 from there, it offers no way back to today

### Requirement: A day screen draws the one-offs held at its one-off place as of the today it was handed

A day screen SHALL form its day view, and the day views either side of it, from the one-offs held at
its one-off place as of the today it was last handed, and never as of the day it is showing. It
SHALL open that place when it is opened and when the app is shown again, and at no other moment:
being moved, being sent back to today, a day being picked, being returned to and saying the day
either side SHALL NOT open it, save being returned to from a commitments screen that has restored a
copy, which SHALL. Opening it SHALL write nothing there and take nothing on. A day
screen that could read its one-offs SHALL say it is keeping them.

#### Scenario: a day screen draws the one-offs kept at its one-off place on the today it was handed

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place, and a day
  screen of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is opened at that one-off place as of Monday 28 September 2026, at a record place
  and a roster place where nothing has been kept
- **THEN** its day view holds one row named "Journaling" and a One-offs group holding one row named
  "Call mum", saying "3 days late"
- **AND** it says it is keeping one-offs

#### Scenario: a day screen moved off today draws no undone late one-off and draws one owed ahead on its date

- **WHEN** one-offs named "Call mum" on 25 September 2026 and "Pay fine" on 30 September 2026 are
  added at a one-off place, and a day screen of a commitment named "Journaling" on a schedule
  listing all seven weekdays, kept from 1 January 2026, is opened at that one-off place as of Monday
  28 September 2026, at a record place and a roster place where nothing has been kept; and it is
  moved to the day before
- **THEN** its One-offs group holds no rows
- **AND** the day view it says of the day after holds a One-offs group holding one row, named
  "Call mum"
- **AND** after Wednesday 30 September 2026 is picked, its One-offs group holds one row, named
  "Pay fine", saying nothing in the rhythm's place and offering no tick as of 28 September 2026

#### Scenario: a day screen opened where no one-offs have been kept writes nothing at its one-off place

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Monday 28 September 2026, at a one-off place, a record
  place and a roster place where nothing has been kept
- **THEN** its day view holds a One-offs group holding no rows
- **AND** it says it is keeping one-offs
- **AND** nothing has been kept at its one-off place

#### Scenario: a day screen reads its one-off place again when shown and not when returned to

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened as of Monday 28 September 2026, at a one-off place, a record
  place and a roster place where nothing has been kept; a one-off named "Call mum" on 25 September
  2026 is then added at that one-off place by something else; and the day screen is returned to
- **THEN** its One-offs group holds no rows
- **AND** after the app is shown again as of that same day, its One-offs group holds one row, named
  "Call mum"

#### Scenario: a day screen shown again on a later day draws a one-off that has followed today

- **WHEN** a one-off named "Call mum" on 25 September 2026 is added at a one-off place; a day screen
  of no commitments at all is opened at that one-off place as of Friday 25 September 2026, at a
  record place and a roster place where nothing has been kept; and the app is shown again as of
  Monday 28 September 2026
- **THEN** its One-offs group holds one row, named "Call mum", saying "3 days late"
- **AND** before it was shown again, that group's one row said nothing in the rhythm's place

### Requirement: A day screen's week strip offers every day holding a date but the one it is showing

A day of a day screen's week strip SHALL be offered exactly where it holds a date and is not the day
being shown; no other day SHALL be offered. A day after the today, and a day earlier than anything
on the screen's roster is kept from, SHALL each be offered as any other day is, whatever the roster
holds and whether or not it can be read. Showing a day the strip offers SHALL be showing a picked
day, as *A day screen shows any day picked on its day picker* states.

#### Scenario: a day screen's week strip offers every day of its week but the one it is showing

- **WHEN** a day screen is opened as of Wednesday 2 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026
- **THEN** its week strip offers Monday 31 August, Tuesday 1, Thursday 3, Friday 4, Saturday 5 and
  Sunday 6 September 2026
- **AND** it does not offer Wednesday 2 September 2026

#### Scenario: a day screen's week strip offers the days of its week before anything on its roster is kept from

- **WHEN** a day screen is opened as of Saturday 5 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  Friday 4 September 2026
- **THEN** its week strip offers Monday 31 August to Friday 4 September 2026 and Sunday 6 September
  2026, and does not offer Saturday 5 September 2026
- **AND** a day screen opened the same way as of Wednesday 2 September 2026, but at a roster place
  holding a run of bytes that is not what a roster is written as, offers every day of its week but
  Wednesday 2 September 2026
- **AND** showing the day the first one's week strip holds as Monday 31 August 2026 gives a day view
  holding no rows, and its week strip then marks that day as shown

#### Scenario: a day screen's week strip offers no day outside the calendar

- **WHEN** a day screen is opened as of Saturday 1 January 1583, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026
- **THEN** its week strip offers Sunday 2 January 1583, and no other day
- **AND** a day screen opened the same way as of Friday 31 December 9999 offers Monday 27 to
  Thursday 30 December 9999, and no other day

#### Scenario: a day screen shows a day tapped on its week strip

- **WHEN** a day screen is opened as of Thursday 3 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and the day its week strip holds as Monday 31 August 2026 is shown
- **THEN** its day view is the same day view as one formed directly of that commitment and of
  one-offs holding nothing, on Monday 31 August 2026 as of Thursday 3 September 2026, from a history
  that has taken no tick, and it offers the way back to today
- **AND** its week strip marks Monday 31 August 2026 as shown and Thursday 3 September 2026 as the
  today
- **AND** showing the day its week strip holds as Sunday 6 September 2026 from there marks that day
  as shown

### Requirement: A day screen says the week strip a page either way would give, of the week that page would land in

A day screen SHALL say two further week strips, one for each way it pages, each of the week that
page would land in. Each SHALL hold
the days that page would leave its week strip holding, SHALL mark the today where that week holds
it, and SHALL mark no day as shown. Each SHALL offer what that page would leave its week strip
offering and, besides, the day that page would land on. Each SHALL be said where that page would
move the day being shown, and SHALL be absent exactly where that page would leave the screen as it
was. Saying either SHALL read neither place again and SHALL change nothing about the screen, what
it is telling included. Both SHALL follow the day being shown, the today and the roster as they
stand.

#### Scenario: a day screen's week strip either side holds the week a page there would land in and marks no day as shown

- **WHEN** a day screen is opened as of Wednesday 16 September 2026, at a place where nothing has
  been kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  Friday 4 September 2026, and it is paged to the week before
- **THEN** the week strip it says of the week before holds Monday 31 August 2026 to Sunday
  6 September 2026, marks no day as shown and none as the today, and offers every day it holds
- **AND** the week strip it says of the week after holds Monday 14 September 2026 to Sunday
  20 September 2026, marks Wednesday 16 September 2026 as the today and no day as shown, and offers
  every day it holds

#### Scenario: a day screen says no week strip either side where a page there would leave it as it was

- **WHEN** a day screen is opened as of Saturday 1 January 1583, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026
- **THEN** it says no week strip of the week before, and says one of the week after
- **AND** a day screen opened the same way as of Thursday 30 December 9999 says no week strip of the
  week after, and says one of the week before

#### Scenario: saying the week strip either side leaves a day screen exactly as it was

- **WHEN** a day screen is opened as of Wednesday 16 September 2026, at a record place that can be
  read from but not written to and where nothing has been kept, of a commitment named "Gym" on a
  schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026; its one row is ticked
  and refused; and the week strips it says of the week before and of the week after are both read
- **THEN** its day view is the same day view as the one it held before they were read, and its day
  picker opens on Wednesday 16 September 2026
- **AND** it is still telling on that row that the change could not be kept, and it offers no way
  back to today

### Requirement: A day screen offers a row the free days its due day can be shifted to, each said with its date

Asked about a row its day view holds, a day screen SHALL offer exactly the days its roster would
shift that row's due day onto, in date order, each with its date, said as the three-letter name of its
weekday, the day of the month and the three-letter month name, as "Thu 27 Aug", whatever rhythm the
row's commitment runs on. It SHALL offer none where the row's day holds
any record — a tick, a number, a note, an addition or a decline, a total short of its target
included — none
on every N days while a later day holds one of its commitment, none where it is not keeping its
record or its roster, and none for a row only a day view either side holds. Asking SHALL change nothing the screen holds and nothing at any of its
places.

#### Scenario: a day screen offers a weekday-set row the free days of its week and of its due days either side, each said with its date

- **WHEN** a day screen is opened as of Wednesday 2 September 2026, at places where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and is moved to the day before twice
- **THEN** the day screen offers its one row, of Monday 31 August 2026, the days Sunday
  30 August, Tuesday 1, Thursday 3, Friday 4 and Sunday 6 September 2026, in that order, said "Sun
  30 Aug", "Tue 1 Sep", "Thu 3 Sep", "Fri 4 Sep" and "Sun 6 Sep"
- **AND** once moved to Saturday 5 September 2026, a day not yet arrived, it offers that day's row
  Tuesday 1, Thursday 3, Friday 4 and Sunday 6 September 2026 alike
- **AND** the content at every place is byte-for-byte what it was immediately after it was opened

#### Scenario: a day screen offers a row a shift put its due day on the free days of the day it came from, and that day

- **WHEN** a roster place holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Monday 31 August 2026 is shifted to Thursday
  3 September 2026, and a day screen is opened at it as of Thursday 3 September 2026, at a record
  place where nothing has been kept
- **THEN** the day screen offers its one row the days Sunday 30 August, Monday 31 August,
  Tuesday 1, Friday 4 and Sunday 6 September 2026, in that order, said "Sun 30 Aug", "Mon 31 Aug",
  "Tue 1 Sep", "Fri 4 Sep" and "Sun 6 Sep"
- **AND** a day screen opened as of Monday 7 September 2026, at a record place where nothing has
  been kept and a roster place holding a commitment named "Pool" on a schedule listing Friday, kept
  from 1 January 2026, whose due day on Friday 4 September 2026 is shifted to Monday 7 September
  2026, offers its one row 12 days, Friday 4 September 2026 among them, the first Saturday
  29 August 2026, said "Sat 29 Aug", and the last Thursday 10 September 2026, said "Thu 10 Sep"

#### Scenario: a day screen offers no day to shift a row whose day holds a record

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and its one row is ticked
- **THEN** the day screen offers the row its day view then holds no day to shift to
- **AND** once that row is ticked again, it offers the row its day view then holds Sunday
  30 August, Tuesday 1, Thursday 3, Friday 4 and Sunday 6 September 2026
- **AND** a row of a commitment named "Protein" of the total kind with a target of 120, on the same
  schedule, whose day holds an addition of 35, is offered no day, though it says its commitment is
  not kept

#### Scenario: a day screen offers no day to shift a row where it is not keeping its record, nor a row of a day either side

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place where nothing has
  been kept and a record place holding a run of bytes that is not what a record is written as, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026
- **THEN** the day screen offers its one row no day to shift to
- **AND** a day screen opened as of Monday 31 August 2026, at places where nothing has been kept, of
  a commitment named "Run" on a schedule listing Tuesday and Thursday, kept from 1 January 2026,
  offers the row of the day view it says of the day after no day to shift to

#### Scenario: a day screen offers an every-N-days row the days between its due days either side, each said with its date

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been
  kept, of a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August
  2026, kept from that day, and is moved to the day before
- **THEN** the day screen offers its one row, of Sunday 30 August 2026, the days Thursday 27, Friday
  28 and Saturday 29 August, Monday 31 August, Tuesday 1 and Wednesday 2 September 2026, in that
  order, said "Thu 27 Aug", "Fri 28 Aug", "Sat 29 Aug", "Mon 31 Aug", "Tue 1 Sep" and "Wed 2 Sep"
- **AND** a day screen opened as of Tuesday 8 September 2026, at places where nothing has been kept,
  of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday
  25 August 2026, kept from that day, offers its one row 26 days, the first Wednesday 26 August
  2026, said "Wed 26 Aug", and the last Monday 21 September 2026, said "Mon 21 Sep"

#### Scenario: a day screen offers an every-N-days row a shift put its due day on the days of the day it came from, that day included

- **WHEN** a roster place holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026, and a day screen is opened at it as of Monday 31 August 2026, at a record
  place where nothing has been kept
- **THEN** the day screen offers its one row the days Thursday 27, Friday 28, Saturday 29 and Sunday
  30 August, Tuesday 1 and Wednesday 2 September 2026, in that order, said "Thu 27 Aug", "Fri
  28 Aug", "Sat 29 Aug", "Sun 30 Aug", "Tue 1 Sep" and "Wed 2 Sep"

#### Scenario: a day screen offers no day to shift an every-N-days row while a later day holds a record of it

- **WHEN** a day screen is opened as of Thursday 3 September 2026, at places where nothing has been
  kept, of a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August
  2026, kept from that day, and of a commitment named "Gym" on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026; its "Nails" row is ticked; it is moved to the day before
  and its "Gym" row is ticked; and it is moved to Sunday 30 August 2026
- **THEN** the day screen offers its "Nails" row no day to shift to
- **AND** once moved to Monday 31 August 2026, it offers its "Gym" row Sunday 30 August, Tuesday 1,
  Thursday 3, Friday 4 and Sunday 6 September 2026

#### Scenario: a day screen offers no day to shift a declined row

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and its one row is declined with no reason
- **THEN** the day screen offers the row its day view then holds no day to shift to
- **AND** once that row's decline is taken back, it offers the row its day view then holds Sunday
  30 August, Tuesday 1, Thursday 3, Friday 4 and Sunday 6 September 2026

#### Scenario: a day screen offers a one-weekday row the days between its due days either side, and a day-of-month row about a month each way, each said with its date

- **WHEN** a day screen is opened as of Friday 4 September 2026, at places where nothing has been
  kept, of a commitment named "Pool" on a schedule listing Friday, kept from 1 January 2026
- **THEN** the day screen offers its one row 12 days, every day from Saturday 29 August through
  Thursday 10 September 2026 but Friday 4 September, in date order, the first said "Sat 29 Aug" and
  the last "Thu 10 Sep"
- **AND** a day screen opened as of Monday 31 August 2026, at places where nothing has been kept, of
  a commitment named "Finances" on a schedule on the 31st of the month, kept from 1 January 2026,
  offers its one row 59 days, the first Saturday 1 August 2026, said "Sat 1 Aug", and the last
  Tuesday 29 September 2026, said "Tue 29 Sep"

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

### Requirement: A day screen says every row's words in the rhythm's place while its rhythm switch is on

While its rhythm switch is on, a day screen SHALL answer, in the rhythm's place of every row, exactly
the words the row itself says. A switch turned on or off SHALL be followed by the day screen's next
answer, without the screen being returned to or shown again. Turning the switch SHALL leave every day
view the screen holds or says the same day view, SHALL leave what the screen is telling on a row as it
was, and SHALL change nothing at its record place or its roster place.

#### Scenario: every row says its own words in the rhythm's place while the rhythm switch is on

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  with a rhythm switch that is on, of a commitment named "Creatine" on a schedule listing all seven
  weekdays, one named "Gym" on a schedule listing Monday, Wednesday and Saturday, one named "Contact
  lenses" on a schedule of every 14 days starting on 31 August 2026, one named "Finances" on a
  schedule on the 31st of the month and one named "Reading" on a weekly quota of 3 times a week, all
  kept from 1 January 2026
- **THEN** it says "Every day", "Mon, Wed, Sat", "Every 14 days", "The 31st" and "0/3x a week" in the
  rhythm's place of its five rows, in that order
- **AND** once its "Gym" row is shifted to Tuesday 1 September 2026 through the screen, it says "to
  Tue 1 Sep" there for the "Gym" row it then holds, and "from Mon 31 Aug" for the "Gym" row of the day
  view it says of the day after

#### Scenario: a rhythm switch turned on or off is followed at once, and changes nothing else a day screen holds

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  with a rhythm switch that is off, of a commitment named "Weight" of the number kind with a range of
  40 to 150, on a schedule listing all seven weekdays, kept from 1 January 2026; "200" is committed on
  its one row; and the switch is turned on
- **THEN** it says "Every day" in the rhythm's place of its one row, and of the row of the day view it
  says of the day before and of the one it says of the day after
- **AND** its day view is the same day view as the one it held before the switch was turned on, and it
  still tells "Must be between 40 and 150" on its one row
- **AND** the content at its record place and at its roster place is byte-for-byte what it was before
  the switch was turned on
- **AND** once the switch is turned off again, it says nothing in the rhythm's place of any of the
  three

### Requirement: A rhythm switch is kept at a place of its own, off until it is turned on

A rhythm switch SHALL be opened at a place, and whether it is turned on SHALL be kept there each time
it changes. A switch opened there afterwards SHALL be on exactly when it was left on. A switch opened
where nothing has been kept, or where what is kept cannot be read as a switch, including one written
in a later form than this app writes, SHALL be off, SHALL NOT be refused and SHALL leave that place as
it was. Turning on a switch already on, or turning off one already off, SHALL change nothing at its
place. Where its place cannot be written, a switch SHALL still be on or off as it was last turned for
as long as it is open. The place a switch is kept at by default SHALL be none of the places this app
keeps anything else at by default.

#### Scenario: a rhythm switch opened where nothing has been kept is off

- **WHEN** a rhythm switch is opened at a place where nothing has ever been kept
- **THEN** it opens without error, and it is off
- **AND** nothing has been kept at that place by opening it
- **AND** the place a rhythm switch is kept at by default is none of the record place, the roster
  place, the one-off place, the birthday place, the happening place, the present-idea place, the place
  a birthday switch is kept at and the place the copy place is kept at

#### Scenario: a rhythm switch opened again is on or off as it was left

- **WHEN** a rhythm switch is opened at a place where nothing has been kept and is turned on, and a
  second switch is then opened at the same place
- **THEN** the second switch is on
- **AND** with the first switch turned off before a third is opened at that place, the third is off

#### Scenario: a rhythm switch opened where what is kept cannot be read is off, and leaves it as it was

- **WHEN** a rhythm switch is opened at a place holding a run of bytes that is not what a rhythm
  switch writes
- **THEN** it opens without error, it is off, and the content at that place is byte-for-byte what it
  was before
- **AND** a switch opened at a place holding a switch turned on, written in a form one later than the
  form this app writes, is off and leaves that place as it was the same way
- **AND** the first switch, then turned on, is on, and a switch opened again at its place is on

#### Scenario: a rhythm switch turned the way it already is changes nothing at its place

- **WHEN** a rhythm switch is opened at a place holding a run of bytes that is not what a rhythm
  switch writes, and is turned off
- **THEN** it is off, and the content at that place is byte-for-byte what it was before
- **AND** one opened at a place where nothing has been kept and turned off has kept nothing there
- **AND** one turned on and then turned on again is on, and the content at its place is byte-for-byte
  what it was after it was first turned on

#### Scenario: a rhythm switch whose place cannot be written is still turned for as long as it is open

- **WHEN** a rhythm switch is opened at a place where nothing can be written — a path beneath an
  existing ordinary file — and is turned on
- **THEN** it is on, without an error
- **AND** turned off, it is off
- **AND** turned on again, it is on, and a switch opened afterwards at the same place is off

### Requirement: A rhythm switch is in no copy, and a restore leaves it as it was

A copy SHALL hold nothing of a rhythm switch: two copies asked for as of the same moment, one with a
switch on and one with it off and nothing else changed between them, SHALL be the same copy. Confirming
a restore SHALL leave whether a rhythm switch is turned on exactly as it was, whichever way it stood
when the copy was made.

#### Scenario: a restore confirmed leaves the rhythm switch as it was before the restore

- **WHEN** a rhythm switch is opened at a place of its own where nothing has been kept and is turned
  on; a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, is
  taken on at a roster place; a commitments screen is opened at that roster place, a record place and
  a one-off place where nothing has been kept as of Monday 31 August 2026, and a copy is asked for as
  of that day at 14:32, written into a directory of its own; the switch is turned off; a second copy
  is asked for as of that same moment, written into another directory; and the commitments screen is
  asked to restore from the first copy and the restore is confirmed
- **THEN** the two copies are byte-for-byte the same
- **AND** a rhythm switch opened again at the switch's place is off
- **AND** with the switch turned on again before the same copy is restored and confirmed once more, a
  rhythm switch opened again at its place is on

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

#### Scenario: a waiting day-of-month row a shift had moved offers every day its due day's own row offers

- **WHEN** a roster place holds a commitment named "Finances" on a schedule on the 25th of the month,
  kept from 1 January 2026, whose due day on Friday 25 December 2026 is shifted to Wednesday 20
  January 2027, and a day screen is opened at it as of Friday 22 January 2027, at a record place where
  nothing has been kept
- **THEN** its one row says "since Wed 20 Jan", and it offers it 59 days, the first Thursday 26
  November 2026, said "Thu 26 Nov", and the last Sunday 24 January 2027, said "Sun 24 Jan"
- **AND** once moved to Wednesday 20 January 2027, it offers its one row the same 59 days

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

### Requirement: A day screen says whether the app shown again is to stand on the day

Told that the app has been shown, a day screen SHALL answer whether the app is to stand on the day
screen. It SHALL answer that it is where the day shown on is later than the today the screen held
before it was told and nothing is open in front of the app, whatever day the screen was showing. It
SHALL answer that it is not in every other case: on the same day or an earlier one, and while
something is open, over the day or over another page. The answer SHALL be about that one showing and
MUST NOT be held back for a later one.

#### Scenario: the app shown again on a later day with nothing open is to stand on the day, on that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1 January
  2026; it is moved to the day before twice; and the app is then shown again as of Wednesday
  2 September 2026 with nothing open
- **THEN** it answers that the app is to stand on the day
- **AND** its day picker opens on Wednesday 2 September 2026, and it offers no way back to today

#### Scenario: the app shown again on the same day or an earlier one is to stand where it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1 January
  2026; it is moved to the day before twice; and the app is then shown again as of that same Monday,
  and then as of Sunday 30 August 2026, each time with nothing open
- **THEN** it answers both times that the app is not to stand on the day
- **AND** after each its day picker opens on Saturday 29 August 2026

#### Scenario: the app shown again on a later day with something open over the day stays on that day, and what is entered is kept on it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Weight" on a schedule listing all seven weekdays, kept from 1 January 2026,
  whose days take a number; the app is shown again as of Tuesday 1 September 2026 with something open
  over the day; and "70.5" is then entered on the row the screen held before that
- **THEN** it answers that the app is not to stand on the day, its day picker opens on Monday 31 August
  2026, and it offers the way back to today
- **AND** a record store opened afterwards at its record place answers 70.5 for that commitment on
  Monday 31 August 2026 and no number on Tuesday 1 September 2026
- **AND** shown once more as of that same Tuesday with nothing open, it answers the same and still
  shows Monday 31 August 2026

#### Scenario: the app shown again on a later day with something open over another page shows that day behind it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1 January
  2026; it is moved to the day before; and the app is then shown again as of Wednesday 2 September
  2026 with something open over another page
- **THEN** it answers that the app is not to stand on the day
- **AND** its day picker opens on Wednesday 2 September 2026, and it offers no way back to today

### Requirement: A change made on a day screen leaves what has been kept at its places since it read them

A day screen SHALL keep every change made on it on what the record, the roster and the happenings
hold at their places when the change is made, whatever something else has kept there since the screen
read them. Everything kept there SHALL hold afterwards but for what the change itself changes, and
nothing taken away there since SHALL be brought back.

#### Scenario: a tick and a shift made on a day screen bring back no deleted commitment's record and lose no commitment defined since

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of commitments named "Gym" and "Journaling" on a schedule listing all seven weekdays and "Run" on a
  schedule listing Monday, all kept from 1 January 2026, and "Gym" is ticked; a commitments screen is
  opened at the same places as of that day, deletes "Gym" with its records and defines a commitment
  named "Swim"; and on the day screen, neither shown nor returned to since, "Journaling" is ticked and
  "Run" is shifted to Tuesday 1 September 2026
- **THEN** a roster store opened afterwards at the roster place answers "Journaling", "Run" and "Swim",
  in that order, "Run" holding that shift
- **AND** a record store opened afterwards at the record place answers a record of "Journaling" on
  that Monday and none of "Gym"

#### Scenario: an occurrence noted on a day screen loses no happening made since the screen was opened

- **WHEN** a happening named "Kopfweh" is kept at a happening place; a day screen is opened at that
  place as of Monday 31 August 2026; a commitments screen opened at the same place makes a happening
  named "Augenmigräne"; and an occurrence of "Kopfweh" with no time and no note is then noted on the
  day screen, neither shown nor returned to since
- **THEN** a happening store opened afterwards at that place answers both happenings, in the order
  made, and that one occurrence

### Requirement: A day screen says the seven days of the week its day lies in as its week strip

A day screen SHALL say its week strip: the seven days of the week the day being shown lies in,
Monday to Sunday. Each day SHALL say its letter, "M", "T", "W", "T", "F", "S" and "S" in that order,
and its date; a day outside the calendar SHALL keep its letter and hold no date. The letters SHALL
be this capability's own English and MUST NOT come from the device's language, region, locale or
calendar. The strip SHALL mark the day being shown as shown and the today last handed where that
week holds it, and SHALL mark nothing else but days away and the earliest kept-from day. It SHALL
follow the day being shown and the today, read no clock and take no day from the caller, and what
it holds and marks MUST NOT depend on the record or on the rows of any day.

#### Scenario: a day screen says the seven days of its week, Monday first, each by its letter

- **WHEN** a day screen is opened as of Wednesday 2 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026
- **THEN** its week strip holds Monday 31 August 2026 to Sunday 6 September 2026, in that order,
  saying "M", "T", "W", "T", "F", "S" and "S"
- **AND** Wednesday 2 September 2026 is marked as shown and as the today, and no other day is marked

#### Scenario: a day screen's week strip marks the today apart from the day it is showing

- **WHEN** a day screen is opened as of Thursday 3 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day before twice
- **THEN** its week strip still holds Monday 31 August 2026 to Sunday 6 September 2026
- **AND** Tuesday 1 September 2026 is marked as shown and Thursday 3 September 2026 as the today, and
  no other day is marked

#### Scenario: a day screen moved into another week holds that week in its strip and marks no day as the today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day before
- **THEN** its week strip holds Monday 24 August 2026 to Sunday 30 August 2026, with Sunday 30 August
  2026 marked as shown and no day marked as the today
- **AND** moved to the day after, its week strip holds Monday 31 August 2026 to Sunday 6 September
  2026, with Monday 31 August 2026 marked as shown and as the today

#### Scenario: a day screen's week strip runs across the turn of a month and a year

- **WHEN** a day screen is opened as of Thursday 31 December 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026
- **THEN** its week strip holds Monday 28 December 2026 to Sunday 3 January 2027, in that order,
  saying "M", "T", "W", "T", "F", "S" and "S"

#### Scenario: a day screen's week strip holds no date for a day outside the calendar

- **WHEN** a day screen is opened as of Saturday 1 January 1583, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 1583
- **THEN** its week strip holds seven days saying "M", "T", "W", "T", "F", "S" and "S", the first
  five holding no date and none of them marked, then Saturday 1 January 1583 marked as shown and as
  the today, then Sunday 2 January 1583
- **AND** a day screen opened the same way as of Friday 31 December 9999 holds Monday 27 December
  9999 to Friday 31 December 9999, then two days saying "S" and holding no date

#### Scenario: a day screen shown again on a later day holds in its week strip the week of the day it then shows

- **WHEN** a day screen is opened as of Sunday 6 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and the app is then shown again as of Monday 7 September 2026
- **THEN** its week strip holds Monday 7 September 2026 to Sunday 13 September 2026, with Monday 7
  September 2026 marked as shown and as the today
- **AND** a second day screen opened the same way, moved to the day before and then shown again as
  of Monday 7 September 2026, holds that same week with those same marks
- **AND** a third, moved to the day before and then shown again as of Monday 7 September 2026 with
  something open over the day, holds Monday 31 August 2026 to Sunday 6 September 2026, with Saturday
  5 September 2026 marked as shown and no day marked as the today

#### Scenario: a day screen's week strip is the same whatever its record holds and whatever is ticked

- **WHEN** a day screen is opened as of Wednesday 2 September 2026, at a record place holding a run
  of bytes that is not what a record is written as, of a commitment named "Journaling" on a schedule
  listing all seven weekdays, kept from 1 January 2026
- **THEN** its week strip is the same week strip as that of a day screen opened the same way at a
  place where nothing has been kept
- **AND** that second day screen's week strip is the same after its one row is ticked as before

### Requirement: A day screen offers a look-back from every commitment's row of the day it is showing

A day screen SHALL offer a look-back from every row of a commitment its day view holds, whatever that
row says: open, kept, short of its target, declined, waiting, a weekly quota's, or one whose due day a
shift took away or brought. It SHALL do so whether the day it is showing is past, today or to come. It
SHALL offer none, and SHALL open none, where it is not keeping its record, and none from a row only a
day view either side holds. Asking SHALL change nothing at the screen or its places.

#### Scenario: a day screen offers a look-back from every row, whatever the row says and whichever day it is on

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of
  commitments named "Gym" of the tick kind, "Weight" of the number kind with no range, "Journal" of the
  note kind and "Protein" of the total kind with a target of 120, each on a schedule listing all seven
  weekdays, "Run" on a schedule listing Monday and "Yuno" on a weekly quota of 2 times a week, all kept
  from 1 January 2026, and "Nails" every 4 days, kept from 25 August 2026; "Gym" is ticked, "Weight" is
  declined with the reason "Away", "30" is entered on "Protein", and "Run" is shifted to Tuesday
  1 September 2026
- **THEN** it offers a look-back from each of the seven rows its day view then holds, "Run" saying "to
  Tue 1 Sep" and "Nails" saying "since Sat 29 Aug" among them
- **AND** once moved to Sunday 30 August 2026, a day already past, it offers one from every row, and so
  it does once moved to Tuesday 1 September 2026, a day not yet arrived, "Run" there saying "from Mon
  31 Aug"
- **AND** the content at every place is byte-for-byte what it was before it was asked

#### Scenario: a day screen offers and opens no look-back where it is not keeping its record, nor from a row of a day either side

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place where nothing has been
  kept and a record place holding a run of bytes that is not what a record is written as, of a commitment
  named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026
- **THEN** it offers no look-back from its one row, and asked to open one it opens none
- **AND** a day screen opened as of that Monday, at places where nothing has been kept, of a commitment
  named "Run" on a schedule listing Tuesday, kept from 1 January 2026, neither offers nor opens one from
  the row of the day view it says of the day after

### Requirement: A day screen opens a row's look-back as of the today it was last handed, over its own places

Where it offers a look-back from a row, a day screen SHALL open it by handing out the row's commitment
and a commitments screen to look back on. That screen SHALL be opened as of the today the day screen was
last handed, never the day it is showing, at the day screen's own places, and copying to its copy place
where it was handed one. What that screen answers at the commitment SHALL be what any commitments screen
opened there as of that today answers, for a commitment changed or stopped since the day shown as for any
other. Opening one SHALL leave the day the day screen is showing as it was.

#### Scenario: a look-back opened from a past day's row, and from a row of a day to come, is the look-back of today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, whose days
  take a tick; "Gym" is ticked; the day screen is moved to Monday 3 August 2026; and a look-back is opened
  from its row there
- **THEN** it is the look-back a commitments screen opened at the same places as of that 31 August answers
  at "Gym", its whole saying "1/243"
- **AND** the day screen still shows Monday 3 August 2026
- **AND** one opened from the row of Wednesday 2 September 2026, once moved there, is that same look-back

#### Scenario: a look-back opened from a past day's row says a commitment renamed and stopped since as it now is

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of a
  commitment named "Gym" on a schedule listing Monday, kept from 1 January 2026; a commitments screen
  opened at the same places as of that day renames it "Strength" and stops keeping it; the day screen is
  returned to and moved to Monday 24 August 2026; and a look-back is opened from its row there
- **THEN** it says the name "Strength", the day kept from "1 January 2026" and the day kept until
  "30 August 2026"

#### Scenario: a commitment changed on a look-back opened from a row is kept at the day screen's places and in its copy

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, and with a
  copy place whose directory is given; a look-back is opened from its row; and the commitment is renamed
  "Strength" on the screen it was opened on
- **THEN** the change is not refused, and a roster store opened afterwards at the day screen's roster place
  holds one commitment, named "Strength"
- **AND** the copy at the copy place's directory holds one commitment, named "Strength"

### Requirement: A look-back opened from a row, its day screen and a commitments screen each say and keep what the others have kept

A day screen, the commitments screen it opened a look-back on, and one opened at the same places by
anything else SHALL each keep a change on what the others have kept, in whatever order they change and
whether or not they were returned to. Each, once returned to, SHALL say what the others have kept. The
look-back SHALL go on being answered while the roster at those places holds its commitment, kept or
stopped, after a restore as after a change. Once it holds that commitment no longer none SHALL be
answered, and a change then asked of it SHALL keep nothing and bring nothing back. A day screen returned
to SHALL tell whatever has read its day view to read it again, whether or not that day view compares
equal to the one read.

#### Scenario: a commitment renamed on a look-back opened from its row is said by its new name there, on the day and on a commitments screen

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at places where
  nothing had been kept, of a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026; "Gym" is ticked; a look-back is opened from its row; the commitment is renamed "Strength"
  on the screen it was opened on; and the day screen and the commitments screen are returned to
- **THEN** the look-back says the name "Strength" and the whole "1/243"
- **AND** the day view holds one row, named "Strength", saying its commitment was kept
- **AND** the commitments screen keeps one commitment, named "Strength"

#### Scenario: what has read a day screen's day view is told to read it again when the screen is returned to after a rename

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026; a look-back
  is opened from its row and the commitment renamed "Strength" there; the day view is read; and the day
  screen is returned to
- **THEN** what read the day view is told to read it again, though the day view then held compares equal
  to the one read

#### Scenario: changes made in turn on a look-back opened from a row, on its day screen and on a commitments screen all stand, none of the three returned to

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at places where
  nothing had been kept, of commitments named "Gym" and "Run" on a schedule listing Monday, kept from
  1 January 2026; a look-back is opened from the row of "Gym"; it is renamed "Strength" on the screen that
  was opened on; "Gym" is ticked and "Run" shifted to Tuesday 1 September 2026 on the day screen; "Swim",
  on a schedule listing all seven weekdays, is defined on the commitments screen; and "Strength" is put
  under a category "Sport" on the screen the look-back was opened on
- **THEN** a roster store opened afterwards at the roster place answers "Strength" under "Sport", "Run"
  holding that shift, and "Swim", in that order
- **AND** a record store opened afterwards at the record place answers a record of "Strength" on that
  Monday

#### Scenario: a look-back opened from a row stands for a commitment stopped on a commitments screen, and says the day it was kept until

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at places where
  nothing had been kept, of a commitment named "Gym" on a schedule listing Monday, kept from 1 January
  2026; a look-back is opened from its row, saying no day kept until; the commitments screen stops keeping
  "Gym"; and the screen the look-back was opened on is returned to
- **THEN** it still answers a look-back at "Gym", saying the day kept until "30 August 2026"

#### Scenario: a commitment deleted on a commitments screen has no look-back left, and a change asked of it brings nothing back

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at places where
  nothing had been kept, of commitments named "Gym" and "Run" on a schedule listing all seven weekdays,
  kept from 1 January 2026; "Gym" is ticked; a look-back is opened from its row and one from the row of
  "Run"; the commitments screen deletes "Gym", its name typed back; the screen the look-back at "Gym" was
  opened on, not returned to, is asked to rename it "Strength"; and all three are returned to
- **THEN** a roster store opened afterwards at the roster place holds "Run" alone, and a record store
  opened afterwards at the record place answers no record of "Gym"
- **AND** no look-back at "Gym" is answered, and the one at "Run" still is

#### Scenario: after a restore, a look-back opened from a row is answered for a commitment the restored copy holds and for no other

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at places where
  nothing had been kept, of a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026; a copy is made; "Swim" is then defined on the commitments screen and the day screen
  returned to; a look-back is opened from each of its two rows; and the commitments screen restores that
  copy, the day screen and the two screens the look-backs were opened on then being returned to
- **THEN** the look-back at "Gym" is still answered, and none at "Swim"
- **AND** the day view holds one row, named "Gym"

### Requirement: A day screen says which groups of its today are finished, and whether each stands open or folded

Asked about a group, a day screen SHALL answer that it is folded, that it stands open and can be folded,
or that folding is not offered. A group SHALL be finished where it is under a category and every row of it
has nothing left to do. Folding SHALL be offered for the finished groups of the today the screen was last
handed and for no other, whichever day the screen is showing.

A row SHALL have nothing left to do where it says its commitment is kept, where it is declined, where a
shift took its due day away, and where its commitment is on a weekly quota whose standing is at least what
the week owes. Every other row SHALL have something left to do: an open tick, a number or a note not
entered, a total short of its target, and a waiting row.

#### Scenario: a group is finished where every row is kept, declined, moved to another day or of a weekly quota already reached

- **WHEN** at places where nothing had been kept, on Thursday 8 October 2026, commitments kept from
  1 January 2026 and on a schedule listing all seven weekdays unless said otherwise are left so: under
  "Sport" "Gym" ticked and "Run", on a schedule listing Monday and Thursday, shifted to Friday 9 October
  2026; under "Rest" "Stretch" declined with the reason "Sore"; under "Body" "Weight", with a range of 40 to
  150, at 70.5, "Pulse", with no range, at 60, "Protein", with a target of 120, at 120 and "Water", with a
  target of 8, at 9; under "Evening" "Journal" holding the note "Calm"; under "Habits" "Yuno", on a weekly
  quota of 3 times a week, ticked on that Monday, Tuesday and Wednesday alone; and under "Pool" "Swim", on a
  weekly quota of 5 times a week, ticked on that day alone; and a day screen is opened there as of that day
- **THEN** each of its six groups is folded, "Yuno" saying "3/3x a week" and "Swim" "1/5x a week"
- **AND** a day screen opened as of Saturday 10 October 2026, at a record place where nothing has been kept, of
  a commitment "Dance" under "Fun" on a weekly quota of once a week, kept from that day, holds its group
  folded, "Dance" saying "0/0x a week"

#### Scenario: a group with one row left to do is not finished, whatever is left

- **WHEN** a day screen is opened as of Thursday 8 October 2026, at a record place holding a tick on that day
  for one commitment under each of seven categories, each category holding beside it one of these, with
  nothing recorded on that day but what is said: "Gym", open; "Weight", with no number; "Journal", with no
  note; "Protein", with a target of 120, at 30; "Yuno", on a weekly quota of 3 times a week, ticked on that
  Monday and Tuesday alone; "Contact lenses", every 14 days from Tuesday 22 September 2026, waiting since
  Tuesday 6 October 2026; and "Run", on a schedule listing Monday and Wednesday, whose due day on that
  Wednesday was shifted to that Thursday
- **THEN** folding is offered for none of the seven groups
- **AND** a day screen opened as of that day at the same roster place, and at a record place holding a run of
  bytes that is not what a record is written as, offers it for none either

#### Scenario: a group under no category is never folded, with every row of it kept

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding ticks on that day for
  "Creatine" and "Gym", of commitments "Creatine", under "Supplements", and "Gym", under no category, both on
  a schedule listing all seven weekdays and kept from 1 January 2026
- **THEN** the group under "Supplements" is folded, and folding is not offered for the other

#### Scenario: only the today's groups are folded, and the today's are said alike from the day beside it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding ticks for "Creatine"
  on Sunday 30 and Monday 31 August 2026, of that commitment under "Supplements" on a schedule listing all
  seven weekdays, kept from 1 January 2026
- **THEN** its group is folded, and folding is not offered for the group of the day view it says of the day
  before
- **AND** once moved to the day before, folding is not offered for the group it then holds, and the group of
  the day view it says of the day after is folded, as its own is once it is moved there

### Requirement: A day screen folds its finished groups when it is opened, when the app is left and when it is shown on another day

A day screen SHALL fold every finished group of its today, and no other, at three moments: when it is
opened; when it is told that the app is left, with nothing open in front of the app; and when it is shown
on another day than the today it held, with nothing open. It SHALL do so whichever day it is showing. Told
that the app is left with something open, over the day or over another page, it SHALL fold none and leave
every group as it is. Shown on another day it SHALL carry over nothing folded before, and with something
open it SHALL hold every group of the new today open.

At no other moment SHALL a group fold unasked: not as the last row of it is done, and not as the app is
shown again on the same day.

#### Scenario: a group whose last row is done stands open until the app is left, and is folded once it is shown again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of
  commitments "Creatine" and "Magnesium" under "Supplements" on a schedule listing all seven weekdays, kept
  from 1 January 2026, and both are ticked, one after the other
- **THEN** folding is not offered for their group after the first, and it stands open after the second
- **AND** once the app is left with nothing open and shown again as of that Monday, it is folded
- **AND** a day screen opened and ticked the same way, moved to the day before, left and shown again, says the
  group of the day view it says of the day after is folded

#### Scenario: the app shown again without having been left folds no group

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of a
  commitment "Creatine" under "Supplements" on a schedule listing all seven weekdays, kept from 1 January
  2026; it is ticked; and the app is shown again as of that Monday with nothing open
- **THEN** its group stands open

#### Scenario: a day screen opened folds a finished group that the one before it held open

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding a tick on that day for
  "Creatine", under "Supplements" on a schedule listing all seven weekdays, kept from 1 January 2026; its
  group is unfolded; and another day screen is opened at the same places as of that day
- **THEN** the group stands open on the first and is folded on the second

#### Scenario: an app left with something open folds no group, nor once that is closed

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of a
  commitment "Creatine" under "Supplements" on a schedule listing all seven weekdays, kept from 1 January
  2026; it is ticked; and the app is left with something open over the day and shown again as of that Monday
  with the same still open
- **THEN** its group stands open, and still does once the app is shown again with nothing open, not having
  been left in between
- **AND** it still does once the app is left with something open over another page and shown again, and is
  folded once the app is left with nothing open

#### Scenario: a day screen shown on a later day folds the groups finished on that day and no other

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding ticks on that day for
  "Creatine", under "Supplements" on a schedule listing all seven weekdays, and "Yuno", under "Habits" on a
  weekly quota of once a week, both kept from 1 January 2026; the group under "Habits" is unfolded; and the app,
  not having been left, is shown as of Tuesday 1 September 2026 with nothing open
- **THEN** the group under "Habits" is folded, "Yuno" saying "1/1x a week" and not kept, and folding is not
  offered for the one under "Supplements"
- **AND** once moved to the day before, folding is offered for neither of that day's groups
- **AND** once back on that Tuesday and "Creatine" ticked there, the group under "Supplements" stands open

#### Scenario: a day screen shown on a later day with something open holds that day's groups open

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding a tick on that day for
  "Yuno", under "Habits" on a weekly quota of once a week, kept from 1 January 2026, and the app is shown as of
  Tuesday 1 September 2026 with something open over the day
- **THEN** folding is not offered for the group of the Monday it still shows, and the group of the day view it
  says of the day after stands open
- **AND** that group is folded once the app is left with nothing open

### Requirement: A day screen folds and unfolds a finished group when asked

Asked to turn a group of the day view it is showing, a day screen SHALL fold it where it stands open and
unfold it where it is folded, at once and touching no other group. It SHALL do nothing where folding is not
offered for that group, or where the day view it is showing does not hold it.

A finished group SHALL stay as it was last left, folded or open, while the screen is moved to another day,
returned to, and shown again on the same day, until the next of the moments at which finished groups are
folded unasked. Folding SHALL change neither the day view nor anything at any place: what is folded is kept
nowhere.

#### Scenario: a folded group is unfolded when asked and folded when asked again, and nothing is kept of it

- **WHEN** a day screen is opened as of Monday 31 August 2026, with a copy place whose directory is given, at a
  record place holding ticks on that day for "Creatine", under "Supplements", and "Gym", under "Sport", both on
  a schedule listing all seven weekdays and kept from 1 January 2026, and the group under "Supplements" is
  turned
- **THEN** it stands open and the one under "Sport" is still folded, and turned again it is folded
- **AND** after each turn the day view is the same day view, holding both groups with their rows
- **AND** the content at every place is byte-for-byte what it was, and no copy has been written

#### Scenario: a group folded and one unfolded by hand stand as they were after another day and another tab, until the app is left

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding a tick on that day for
  "Gym", of commitments "Creatine", under "Supplements", and "Gym", under "Sport", both on a schedule listing
  all seven weekdays and kept from 1 January 2026; the group under "Sport" is unfolded; "Creatine" is ticked and
  its group folded; and the screen is moved to the day before, sent back to today, returned to, and shown again
  as of that Monday
- **THEN** the group under "Supplements" is folded and the one under "Sport" stands open after each of the four
- **AND** once the app is left with nothing open, both are folded

#### Scenario: asked to fold a group that is not finished, one under no category or one of another day, a day screen changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding ticks for "Creatine" on
  Sunday 30 and Monday 31 August 2026 and for "Journaling" on that Monday, of commitments "Creatine", under
  "Supplements", "Gym", under "Sport", and "Journaling", under no category, all on a schedule listing all seven
  weekdays and kept from 1 January 2026; and the groups of "Gym" and "Journaling" and the group under
  "Supplements" of the day view it says of the day before are each turned
- **THEN** folding is offered for none of the three, and the group under "Supplements" is still folded
- **AND** once "Gym" is ticked, the group under "Sport" stands open
- **AND** once moved to the day before, turning the group under "Supplements" of the day view it says of the day
  after leaves that group folded

### Requirement: A folded group with something left to do in it again stands open, and stays open once nothing is left

Whatever leaves something to do in a folded group of the today, on this day or another, on this screen or, once
it is returned to, on another over the same places, SHALL leave that group open with folding not offered. Once
nothing is left to do in it again it SHALL stand open, as any group finished while the screen is open does,
whether its last row was done or went from it.

A group is its category. A folded group SHALL stay folded while it is finished, whichever rows it gains or
loses and whatever a commitment in it is renamed to; a group under a word that no folded group was under
SHALL stand open. After a restore the same SHALL hold of what the restored copy makes of each group.

#### Scenario: a folded group left short by a tick taken back on another day stands open, and still does once the tick is made again

- **WHEN** a day screen is opened as of Tuesday 1 September 2026, at a record place holding a tick for "Yuno" on
  Monday 31 August 2026, of that commitment under "Habits" on a weekly quota of once a week, kept from 1 January
  2026; it is moved to the day before; and the tick there is taken back
- **THEN** folding is not offered for the group of the day view it says of the day after, "Yuno" there saying
  "0/1x a week"
- **AND** once the tick is made again, that group stands open, and still does once the screen is moved there

#### Scenario: a commitment put into a folded group opens it where its day is open, and leaves it folded where its day is kept

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at a record place holding
  ticks on that day for "Creatine", under "Supplements", "Gym", under "Sport", and "Run", under no category, all
  on a schedule listing all seven weekdays and kept from 1 January 2026; on the commitments screen "Magnesium", on
  that schedule, is defined under "Supplements" and "Run" is put under "Sport"; and the day screen is returned to
- **THEN** folding is not offered for the group under "Supplements", and the one under "Sport", now holding "Run"
  too, is folded
- **AND** once "Magnesium" is ticked, the group under "Supplements" stands open

#### Scenario: a group whose only row left to do is deleted, stopped or put under days away is finished and stands open

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at places where nothing had
  been kept but ticks on that day for "Creatine", "Gym" and "Read", of commitments "Creatine" and "Magnesium" under
  "Supplements", "Gym" and "Run" under "Sport", and "Read" and "Write" under "Evening", all on a schedule listing all
  seven weekdays and kept from 1 January 2026; on the commitments screen "Magnesium" is deleted, "Run" is stopped and
  days away on that day are said over "Write"; and the day screen is returned to
- **THEN** each of the three groups holds one row and stands open

#### Scenario: a folded group stays folded when a commitment in it is renamed, and stands open under another word

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at a record place holding ticks
  on that day for "Creatine", under "Supplements", and "Gym", under "Sport", both on a schedule listing all seven
  weekdays and kept from 1 January 2026; on the commitments screen "Creatine" is renamed "Creatine 5 g" and the
  category of "Gym" is changed to "Training"; and the day screen is returned to
- **THEN** the group under "Supplements" is folded, holding "Creatine 5 g", and the one under "Training" stands open

#### Scenario: after a restore a folded group stands open where the copy leaves something to do in it, and a group the copy finishes stands open too

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at a record place holding ticks
  on that day for "Gym" and "Read", of commitments "Creatine", under "Supplements", "Gym", under "Sport", and "Read",
  under "Evening", all on a schedule listing all seven weekdays and kept from 1 January 2026; a copy is made;
  "Creatine" is ticked and "Gym" unticked on the day screen, and the app is left with nothing open and shown again as
  of that Monday; the commitments screen restores that copy; and the day screen is returned to from it
- **THEN** folding is not offered for the group under "Supplements", folded until then
- **AND** the group under "Sport" stands open and the one under "Evening" is still folded
- **AND** once "Creatine" is ticked, the group under "Supplements" stands open
