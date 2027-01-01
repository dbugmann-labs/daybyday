## ADDED Requirements

### Requirement: A month calendar says which way a due day went, on the day a shift took it from

On each day a shift took a due day from, a month calendar SHALL say which way that due day **went**:
**later** where the day the shift took it to is after that day, and **earlier** where it is before it,
whatever the commitment's kind and whoever made the shift. It SHALL say so of a day the look-back counts
and of a day after today that an era of the commitment holds, and of no other day, one a person's shift
moved a due day on from among them.

It SHALL leave a day's outcome, its words, aloud too, and its read-out as they are, and a day after today
SHALL stay not counted and read out nothing. Two look-backs that say it differently of any day SHALL NOT
be the same, and neither SHALL the two month calendars holding that day be.

#### Scenario: a month calendar says a due day went later from the day a shift took it from, and nothing of the day it landed on

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 August 2026, whose days take a tick, is taken on at a roster place and its due day on Monday
  31 August 2026 is shifted there to Tuesday 1 September 2026; and a look-back is asked for at "Gym"
  through a commitments screen opened at that roster place and a record place where nothing has been kept
  as of Sunday 6 September 2026
- **THEN** its calendar for August 2026 says of 31 August 2026 that its due day went later, and of no
  other day that one went
- **AND** its calendar for September 2026 says it of no day, 1 September 2026 among them
- **AND** it still says 31 August 2026 not due, in the words "31 August 2026, not due"
- **AND** alike of a commitment whose days take a number, one whose days take a total and one whose days
  take a note

#### Scenario: a month calendar says a due day went earlier from a day it was shifted back from, into the month before too

- **WHEN** a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, whose days take a tick, is taken on at a roster place and its due day
  on Tuesday 8 September 2026 is shifted there to Saturday 5 September 2026; and a look-back is asked for
  at it through a commitments screen opened at that roster place and a record place where nothing has been
  kept as of Wednesday 30 September 2026
- **THEN** its calendar for September 2026 says of 8 September 2026 that its due day went earlier, and of
  no other day that one went, 5 and 22 September 2026 among them
- **AND** of a commitment named "Finances" on a schedule on the 1st of the month, kept from 1 January 2026,
  whose due day on Tuesday 1 September 2026 is shifted to Monday 31 August 2026, its calendar for September
  2026 says of 1 September 2026 that its due day went earlier, and its calendar for August 2026 says it of
  no day

#### Scenario: a month calendar says which way a due day went from each of two days it left one after the other

- **WHEN** a commitment named "Contact lenses" on a schedule of every 14 days starting on Monday 7
  September 2026, kept from that day, whose days take a tick, is taken on at a roster place and its due day
  on that Monday is shifted there to Wednesday 9 September 2026; the waiting row of a day screen opened at
  that roster place and an empty record place as of Friday 11 September 2026 is ticked; and a look-back is
  asked for at it through a commitments screen opened at those places as of that Friday
- **THEN** its calendar for September 2026 says of 7 and of 9 September 2026 that its due day went later,
  and of no other day that one went
- **AND** it says 11 September 2026 kept
- **AND** alike on a schedule of every 14 days starting on Tuesday 25 August 2026, kept from that day, whose
  due day on Tuesday 8 September 2026 is shifted to Saturday 5 September 2026 and whose waiting row is ticked
  as of Wednesday 9 September 2026, it says of 8 September 2026 that its due day went earlier, of
  5 September 2026 that it went later, and of no other day that one went

#### Scenario: a month calendar says nothing of a day a due day came back to, or a person shifted it on from

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 August 2026, whose days take a tick, is taken on at a roster place; its due day on Monday 31 August 2026
  is shifted there to Tuesday 1 September 2026 and from there to Thursday 3 September 2026; and a look-back
  is asked for at "Gym" through a commitments screen opened at that roster place and a record place where
  nothing has been kept as of Sunday 6 September 2026
- **THEN** its calendars say of 31 August 2026 that its due day went later, and of no other day that one
  went, 1 and 3 September 2026 among them
- **AND** once the due day on 3 September 2026 is shifted there back to 31 August 2026, a look-back asked for
  alike says it of no day
- **AND** of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, whose due day on Tuesday 8 September 2026 is shifted to Saturday
  5 September 2026 and whose waiting row is ticked as of that Tuesday, a look-back as of that Tuesday says
  of 5 September 2026 that its due day went later and of 8 September 2026 that none went

#### Scenario: a month calendar says which way a due day went from a day after today, which stays not counted

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 August 2026, whose days take a tick, is taken on at a roster place; its due days on Saturday 12 and
  Monday 14 September 2026 are shifted there to Thursday 10 and Tuesday 15 September 2026; and a look-back is
  asked for at "Gym" through a commitments screen opened at that roster place and a record place where nothing
  has been kept as of Wednesday 9 September 2026
- **THEN** its calendar for September 2026 says of 12 September 2026 that its due day went earlier, of
  14 September 2026 that it went later, and of no other day that one went
- **AND** it says both days not counted, with no outcome, and reads out nothing on either
- **AND** it says 12 September 2026 as "12 September 2026", and aloud the same
- **AND** as of Monday 14 September 2026 it says that day is today and not due, that its due day went later,
  and reads out "to Tue 15 Sep" on it

#### Scenario: a month calendar says of no day the commitment is not kept on that a due day went from it

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 August 2026, whose days take a tick, is taken on at a roster place; its due day on Monday 7 September 2026
  is shifted there to Tuesday 8 September 2026; "Gym" is changed to be kept from that Tuesday through a
  commitments screen opened at that roster place and a record place where nothing has been kept as of Sunday
  13 September 2026; and that screen is asked for a look-back at "Gym"
- **THEN** its calendar for September 2026 says 7 September 2026 not counted, and of no day that a due day
  went from it
- **AND** alike with the day kept from left alone, and "Gym" stopped as of the day it was kept until, Sunday
  6 September 2026, and taken up again from Wednesday 9 September 2026
- **AND** with the day kept from left alone, its due day on Monday 14 September 2026 shifted to Tuesday
  15 September 2026 instead, and "Gym" stopped as of the day it was kept until, Wednesday 9 September 2026, it
  says as of that Wednesday 14 September 2026 not counted, and of no day that a due day went from it

#### Scenario: two look-backs that say differently which way a due day went are not the same, and neither are their calendars

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 August 2026, whose days take a tick, whose due day on Saturday 12 September 2026 is
  shifted to Thursday 10 September 2026, as of Wednesday 9 September 2026, and another at that commitment alike,
  that due day shifted to Sunday 13 September 2026
- **THEN** the two are not the same look-back, and their calendars for September 2026 are not the same
- **AND** two whose due day is shifted to that Thursday are the same

## MODIFIED Requirements

### Requirement: A look-back counts a shifted due day where it landed, and the day it came from not at all

A look-back SHALL count the day a shift of the commitment put a due day on as due, in the month that
day falls in, and as kept where the history keeps the commitment on it, and SHALL NOT count the day
the shift took that due day from as due. On a weekday set or a day of the month, a month a due day
is shifted into SHALL count it beside its own due days, and the month it left SHALL count one due day
fewer, however few that leaves. On every N days, every due day after the shift SHALL be counted
where the count running on from the day it landed puts it, in whichever month that falls. A
look-back SHALL say a shift itself on the days of its month calendars alone. A due day shifted again
SHALL be counted only where it last landed.

#### Scenario: a weekday-set day shifted into the next month is counted due and kept there

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, whose days take a tick, is taken on at a roster place and its due day on Monday
  31 August 2026 is shifted there to Tuesday 1 September 2026; a tick for it on Tuesday 1 September
  2026 is kept at a record place; and a look-back is asked for at "Gym" through a commitments screen
  opened at those places as of Sunday 6 September 2026
- **THEN** the line for September 2026 says the fraction "1/3"
- **AND** the line for August 2026 says the fraction "0/13"

#### Scenario: a day-of-month day shifted into the month before leaves that month owing two days and its own none

- **WHEN** a commitment named "Finances" on a schedule on the 1st of the month, kept from 1 January
  2026, whose days take a tick, is taken on at a roster place and its due day on Tuesday 1 September
  2026 is shifted there to Monday 31 August 2026; and a look-back is asked for at "Finances" through
  a commitments screen opened at that roster place and a record place where nothing has been kept as
  of Wednesday 30 September 2026
- **THEN** the line for August 2026 says the fraction "0/2"
- **AND** the line for September 2026 says the fraction "0/0"

#### Scenario: an every-N-days day shifted back into the month before moves every later due day with it

- **WHEN** a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday
  25 August 2026, kept from that day, whose days take a tick, is taken on at a roster place and its
  due day on Tuesday 8 September 2026 is shifted there to Monday 31 August 2026; ticks for it on
  Tuesday 25 August and Monday 31 August 2026 are kept at a record place; and a look-back is asked
  for at "Contact lenses" through a commitments screen opened at those places as of Wednesday
  30 September 2026
- **THEN** the line for August 2026 says the fraction "2/2"
- **AND** the line for September 2026 says the fraction "0/2"

#### Scenario: a due day shifted more than once is counted once, where it last landed

- **WHEN** a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, whose days take a tick, is taken on at a roster place and its due
  day on Tuesday 8 September 2026 is shifted there to Saturday 5 September 2026; a day screen is
  opened at that roster place and a record place where nothing has been kept as of Tuesday 8
  September 2026, and its one row, which is waiting, is ticked; and a look-back is asked for at
  "Contact lenses" through a commitments screen opened at those places as of Wednesday 30 September
  2026
- **THEN** the line for September 2026 says the fraction "1/2"
- **AND** the line for August 2026 says the fraction "0/1"
- **AND** alike of a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6
  August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to Monday 31
  August 2026 and whose waiting row is ticked as of Thursday 3 September 2026, as of Thursday 10
  September 2026, the line for August 2026 says "0/6" and the line for September 2026 says "1/2"

#### Scenario: a day-of-month due day kept from its waiting row in the next month is counted there, and where it was due once unticked

- **WHEN** a day screen is opened as of Tuesday 5 January 2027, at places where nothing has been kept,
  of a commitment named "Finances" on a schedule on the 25th of the month, kept from 1 January 2026,
  whose days take a tick; its one row, which is waiting, is ticked; and a look-back is asked for at
  "Finances" through a commitments screen opened at those places as of Sunday 31 January 2027
- **THEN** the line for January 2027 says the fraction "1/2"
- **AND** the line for December 2026 says the fraction "0/0"
- **AND** once the row the day screen then holds is ticked again, a look-back asked for alike says
  "0/1" for each of the two
