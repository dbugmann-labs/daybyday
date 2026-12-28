## MODIFIED Requirements

### Requirement: A roster shifts a weekday-set or day-of-month due day onto a free day of its week or between its due days either side

A roster SHALL shift a due day of a commitment it holds, kept or stopped, where the era holding it
runs on a weekday set or a day of the month, only onto a free day, and SHALL refuse, changing
nothing, every other such shift, a weekly-quota day, a day not due and a commitment not held.

A free day SHALL be held by that era, due by neither its schedule nor any shift, and in the due
day's Monday-to-Sunday week or between its schedule's due days either side, days away lying between
the two refusing nothing. A day a shift put a due day on SHALL be shifted as the day it
came from would be unshifted, keeping that day, which SHALL be free only where an era holding it
has a schedule due on it; shifted to it, no shift SHALL remain. This SHALL bind no keeping's shift.

#### Scenario: a roster shifts a weekday-set due day onto a free day and leaves the rest of its rhythm as it was

- **WHEN** a roster holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, and is asked to shift its due day on Monday 31 August 2026 to
  Tuesday 1 September 2026
- **THEN** the roster answers that it shifted it
- **AND** it still holds one era of "Gym", kept from 1 January 2026 and saying "Mon, Wed, Sat"
- **AND** the commitment it keeps is due on Wednesday 2 and Saturday 5 September 2026 and on Monday
  7 September 2026

#### Scenario: a roster shifts a day-of-month due day across the end of its month, inside its week

- **WHEN** a roster holds a commitment named "Finances" on a schedule on the 31st of the month, kept
  from 1 January 2026, and is asked to shift its due day on Monday 31 August 2026 to Tuesday
  1 September 2026
- **THEN** the roster answers that it shifted it
- **AND** the commitment it keeps is due on Tuesday 1 September 2026 and not on Monday 31 August
  2026
- **AND** it is due on Wednesday 30 September 2026, the last day of a month too short for its day

#### Scenario: a roster refuses to shift a due day onto one of its own days, a day another shift put a due day on, or a day past both its week and its due days either side

- **WHEN** a roster holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Wednesday 2 September 2026 is shifted to
  Thursday 3 September 2026, and is asked to shift its due day on Monday 31 August 2026 to Wednesday
  2 September 2026, to Thursday 3 September 2026, to Saturday 5 September 2026, to Tuesday
  8 September 2026 and to Monday 31 August 2026 itself
- **THEN** the roster refuses each of the five
- **AND** the commitment it keeps is still due on Monday 31 August and Thursday 3 September 2026,
  and not on Wednesday 2 September 2026

#### Scenario: a roster refuses to shift a due day onto a day the era holding it does not hold

- **WHEN** a roster holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from Wednesday 2 September 2026, and is asked to shift its due day on that day to
  Tuesday 1 September 2026
- **THEN** the roster refuses it
- **AND** a roster holding "Gym" kept from 1 January 2026, stopped as of the day it was kept until,
  Wednesday 2 September 2026, and taken up again from Saturday 5 September 2026, refuses to shift
  its due day on Wednesday 2 September 2026 to Thursday 3, Friday 4 or Sunday 6 September 2026
- **AND** that roster shifts the same day to Tuesday 1 September 2026

#### Scenario: a roster refuses to shift a day the commitment is not due on, and a weekly-quota day

- **WHEN** a roster holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Monday 31 August 2026 is shifted to Tuesday
  1 September 2026, and is asked to shift Monday 31 August 2026 to Thursday 3 September 2026, and
  Friday 4 September 2026 to Sunday 6 September 2026
- **THEN** the roster refuses both
- **AND** a roster holding a commitment named "Reading" on a weekly quota of 3 times a week, kept
  from 1 January 2026, refuses to shift its day on Monday 31 August 2026 to Tuesday 1 September 2026

#### Scenario: a roster shifts a day of a commitment it has stopped, and refuses one it does not hold

- **WHEN** a roster holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026 and stopped as of the day it was kept until, Saturday 5
  September 2026, and is asked to shift its due day on Monday 31 August 2026 to Tuesday 1 September
  2026
- **THEN** the roster answers that it shifted it
- **AND** a roster asked the same of a commitment named "Run" it never held, or of "Gym" once it has
  deleted it, refuses it and is left as it was

#### Scenario: a day a shift put a due day on, shifted again, keeps the day it came from

- **WHEN** a roster holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Monday 31 August 2026 is shifted to Tuesday
  1 September 2026, and is asked to shift Tuesday 1 September 2026 to Thursday 3 September 2026
- **THEN** the roster answers that it shifted it
- **AND** the commitment it keeps is due on Thursday 3 September 2026, and on neither Monday
  31 August nor Tuesday 1 September 2026
- **AND** the roster then shifts Thursday 3 September 2026 to Monday 31 August 2026, leaving the
  commitment due on Monday 31 August 2026 and on neither Tuesday 1 nor Thursday 3 September 2026

#### Scenario: a day a shift put a due day on, shifted to the day it came from, leaves no shift

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at two roster places; and at the first, its due day on Monday
  31 August 2026 is shifted to Tuesday 1 September 2026 and Tuesday 1 September 2026 is then shifted
  to Monday 31 August 2026
- **THEN** both shifts are answered as shifted
- **AND** the commitment the first place's roster store keeps is due on Monday 31 August 2026 and
  not on Tuesday 1 September 2026
- **AND** the content at the first place is byte-for-byte the content at the second

#### Scenario: a roster refuses to shift a due day back to the day it came from once no era is due on that day

- **WHEN** a roster holds a commitment named "Run" on a schedule listing Tuesday and Thursday, kept
  from 1 January 2026, whose due day on Tuesday 1 September 2026 is shifted to Monday 31 August
  2026, and which is then stopped as of the day it was kept until, Monday 31 August 2026; and it is
  asked to shift Monday 31 August 2026 to Tuesday 1 September 2026
- **THEN** the roster refuses it, and the commitment it holds is still due on Monday 31 August 2026
- **AND** a roster holding "Run" shifted the same way, not stopped but given a further era on a
  schedule listing Wednesday and Friday, kept from Tuesday 1 September 2026, refuses the same shift
  and is still due on Monday 31 August 2026
- **AND** a roster holding "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, whose due day on Monday 31 August 2026 is shifted to Tuesday 1 September 2026 and
  which is then given a further era on a schedule listing Wednesday and Friday, kept from Tuesday
  1 September 2026, shifts Tuesday 1 September 2026 to Monday 31 August 2026, leaving it due on
  Monday 31 August 2026 and not on Tuesday 1 September 2026

#### Scenario: a roster shifts a weekday-set or day-of-month due day across days away, inside its week or past it, and onto none of their days

- **WHEN** a commitment named "Pool" on a schedule listing Friday, kept from 1 January 2026, is taken
  on at a roster place; days away from Saturday 17 through Sunday 18 October 2026 are said over it
  through a commitments screen opened at that roster place as of Monday 12 October 2026; and a
  roster store opened afterwards at that place is asked to shift its due day on Friday 16 October
  2026 to Sunday 18 October 2026, and then to Monday 19 October 2026
- **THEN** it refuses the first and shifts the second
- **AND** the roster store then shifts Monday 19 October 2026 back to Friday 16 October 2026
- **AND** where a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 January 2026, is taken on at a roster place of its own and days away from Tuesday 13
  through Tuesday 13 October 2026 are said over it alike, a roster store opened afterwards there
  shifts its due day on Monday 12 October 2026 to Thursday 15 October 2026

#### Scenario: a roster shifts a one-weekday due day onto any day between its due days either side, a week crossed or not

- **WHEN** five rosters each hold a commitment named "Pool" on a schedule listing Friday, kept from
  1 January 2026, and each is asked to shift its due day on Friday 4 September 2026 to one of
  Saturday 29 August, Thursday 3 September, Saturday 5 September, Monday 7 September and Thursday
  10 September 2026
- **THEN** each of the five answers that it shifted it
- **AND** each still holds one era of "Pool", kept from 1 January 2026 and saying "Fri"
- **AND** the commitment the one shifted to Monday 7 September 2026 keeps is due on Monday 7 and
  Friday 11 September 2026, and not on Friday 4 September 2026

#### Scenario: a roster refuses to shift a one-weekday due day onto its due day either side or a day beyond them

- **WHEN** a roster holds a commitment named "Pool" on a schedule listing Friday, kept from 1 January
  2026, and is asked to shift its due day on Friday 4 September 2026 to Thursday 27 August, Friday
  28 August, Friday 11 September and Saturday 12 September 2026
- **THEN** the roster refuses each of the four
- **AND** the commitment it keeps is still due on Friday 4 and Friday 11 September 2026

#### Scenario: a weekday-set due day is shifted past its own due days inside its week, and outside it only up to them

- **WHEN** three rosters each hold a commitment named "Gym" on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026, and each is asked to shift its due day on Monday 31 August
  2026 to one of Sunday 30 August, Thursday 3 September and Friday 4 September 2026
- **THEN** each of the three answers that it shifted it
- **AND** a roster holding "Gym" alike shifts its due day on Saturday 5 September 2026 to Tuesday
  1 September 2026
- **AND** a roster holding "Gym" alike refuses to shift its due day on Monday 31 August 2026 to
  Friday 28 August 2026, and its due day on Saturday 5 September 2026 to Tuesday 8 September 2026

#### Scenario: a roster shifts a day-of-month due day onto any day between its due days either side, about a month each way

- **WHEN** two rosters each hold a commitment named "Finances" on a schedule on the 31st of the
  month, kept from 1 January 2026, and the first is asked to shift its due day on Monday 31 August
  2026 to Saturday 1 August 2026 and the second to Tuesday 29 September 2026
- **THEN** both answer that they shifted it
- **AND** the commitment the second keeps is due on Tuesday 29 and Wednesday 30 September 2026, and
  not on Monday 31 August 2026
- **AND** a roster holding "Finances" alike refuses to shift its due day on Monday 31 August 2026 to
  Friday 31 July 2026, to Wednesday 30 September 2026 and to Thursday 1 October 2026

#### Scenario: a day a shift put into another week, shifted again, is judged from the day it came from

- **WHEN** a roster holds a commitment named "Pool" on a schedule listing Friday, kept from 1 January
  2026, whose due day on Friday 4 September 2026 is shifted to Monday 7 September 2026, and is asked
  to shift Monday 7 September 2026 to Saturday 12 September 2026 and then to Saturday 29 August 2026
- **THEN** it refuses the first and shifts the second
- **AND** the commitment it keeps is due on Saturday 29 August 2026, and on neither Friday 4 nor
  Monday 7 September 2026
- **AND** the roster then shifts Saturday 29 August 2026 to Friday 4 September 2026, leaving the
  commitment due on Friday 4 September 2026 and on neither Saturday 29 August nor Monday 7 September
  2026

#### Scenario: the due days either side of a day are its schedule's, never where another shift put one

- **WHEN** a roster holds a commitment named "Pool" on a schedule listing Friday, kept from 1 January
  2026, whose due day on Friday 4 September 2026 is shifted to Monday 7 September 2026, and is asked
  to shift its due day on Friday 11 September 2026 to Monday 7 September 2026 and then to Saturday
  5 September 2026
- **THEN** it refuses the first and shifts the second
- **AND** the commitment it keeps is due on Saturday 5 and Monday 7 September 2026, and on neither
  Friday 4 nor Friday 11 September 2026

#### Scenario: a keeping moves a day-of-month due day past the days a person may shift it to

- **WHEN** a commitment named "Finances" on a schedule on the 25th of the month, kept from 1 January
  2026, is taken on at a roster place; days away from Wednesday 20 through Sunday 31 January 2027 are
  said over it through a commitments screen opened at that roster place as of Sunday 10 January 2027;
  and a roster store opened afterwards at that place is asked to shift its due day on Friday 25
  December 2026 to Monday 1 February 2027, and then, against a history that has taken no record, to
  move the day waiting there by a keeping
- **THEN** it refuses the first and moves the second
- **AND** a roster store opened afterwards at that place holds "Finances" due on Monday 1 and Thursday
  25 February 2027 and not on Friday 25 December 2026
