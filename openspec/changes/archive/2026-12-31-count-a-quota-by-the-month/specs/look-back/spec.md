## ADDED Requirements

### Requirement: A month owes a weekly quota in proportion to the days of it the look-back counts

A month of a tick commitment's look-back SHALL owe, for each day of it the look-back counts that an era
running on a weekly quota holds, that era's times a week over seven; the parts SHALL be summed over the
month, whichever quota eras hold its days, and rounded once to the nearest whole number. The month in
progress SHALL owe through today and no further. A day of a gap, and a day days away over the commitment
hide, SHALL owe nothing. What a month owes SHALL be added to its days due against any other era, and the
days of it kept against every era SHALL be counted together, as one fraction. The days kept SHALL NOT be
capped at what is owed, and a month owing nothing SHALL still be said. Such a look-back SHALL say no week
and no week's count beside its rhythm in words.

#### Scenario: a weekly quota's month says its kept days out of its quota in proportion to the month's days

- **WHEN** a look-back is asked for at a commitment named "Yuno" on a schedule of five times a week, kept
  from 1 November 2026, whose days take a tick, kept on each day from 1 through 19 December 2026 and on no
  other day, as of 31 December 2026
- **THEN** its lines are the months December 2026 and November 2026, in that order, saying "19/22" and
  "0/21"

#### Scenario: a weekly quota's month in progress owes through today and no further

- **WHEN** a look-back is asked for at a commitment named "Yuno" on a schedule of five times a week, kept
  from 1 November 2026, whose days take a tick, kept on no day at all, as of 10 December 2026
- **THEN** its line for December 2026 says the fraction "0/7"
- **AND** as of 1 December 2026 it says "0/1"

#### Scenario: a weekly quota's months owe nothing before the day it is kept from or after the day it was kept until

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule of three times a week, kept
  from 23 February 2026 and kept until 3 March 2026, whose days take a tick, kept on 2 March 2026 and on
  4 March 2026 and on no other day, as of 15 March 2026
- **THEN** its lines are the months March 2026 and February 2026, in that order, saying "1/1" and "0/3"

#### Scenario: a month kept past its quota says the days kept, uncapped

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule of three times a week, kept
  from 23 February 2026, whose days take a tick, kept on each day from 1 through 15 March 2026 and on no
  other day, as of 15 March 2026
- **THEN** its line for March 2026 says the fraction "15/6"

#### Scenario: a month a weekly quota owes nothing in is still said, and a day kept in it counts

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule of three times a week, kept
  from 28 February 2026, whose days take a tick, kept on that day, as of 28 February 2026
- **THEN** its one line is the month February 2026, saying "1/0"
- **AND** its whole says "1/0"

#### Scenario: a month two weekly quotas share owes both their parts, summed and rounded once

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule of three times a week from 23 February 2026 until 3 March 2026 and
  whose newest runs on a schedule of five times a week from 4 March 2026, kept on 2 March 2026 and
  5 March 2026, as of 5 March 2026
- **THEN** its lines are the months March 2026 and February 2026, in that order, saying "2/3" and "0/3"

#### Scenario: a month a weekly quota and a weekday set share says one count of both

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule of three times a week from 23 February 2026 until 3 March 2026 and
  whose newest runs on a schedule listing Monday, Wednesday and Saturday from 4 March 2026, kept on
  23, 25 and 27 February 2026, on 2 March 2026 and on 4, 7 and 9 March 2026, as of 15 March 2026
- **THEN** its lines are the months March 2026 and February 2026, in that order, saying "4/6" and "3/3"
- **AND** its calendar for March 2026 says 2, 4, 7 and 9 March 2026 kept, 11 and 14 March 2026 missed, and
  1 and 3 March 2026 not due

#### Scenario: a weekly quota's month owes nothing for the days days away cover

- **WHEN** a commitment named "Yuno" on a schedule of five times a week, kept from 1 January 2026, whose
  days take a tick, is taken on at a roster place; ticks for "Yuno" on Monday 12 and Tuesday 13 October
  2026 are kept at a record place; days away from Friday 16 through Sunday 18 October 2026 are said
  over it through a commitments screen opened at those places as of Monday 12 October 2026; and a
  commitments screen opened at those places as of Saturday 31 October 2026 is asked for a look-back at
  "Yuno"
- **THEN** its line for October 2026 says the fraction "2/20"

### Requirement: A look-back's whole is taken from every day it counts at once

A look-back SHALL say a **whole**: one fraction across everything it counts, from the day the commitment
is kept from through the last day it counts, and never a percentage. It SHALL say every day the look-back
counts kept, out of the days it counts due and what a weekly quota owes across all of them: for each day
an era running on a weekly quota holds, that era's times a week over seven, summed over all those days,
whichever months they fall in and whichever quota eras hold them, and rounded once to the nearest whole
number. It SHALL NOT add up what the month lines owe, and so can differ from their sum; where no weekly
quota holds a day it counts, it SHALL be that sum. A look-back that counts no day due, owed for or kept
SHALL say a whole of nothing out of nothing.

#### Scenario: a look-back's whole counts every kept day out of every due day since the day it is kept from

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on eleven days of
  February 2026 and on no other day, as of 15 March 2026
- **THEN** its whole says "11/31", the eleven days kept out of the thirty-one days due across
  January, February and March 2026 through 15 March 2026

#### Scenario: a look-back's whole is the sum of the months it says

- **WHEN** a look-back is asked for at a commitment named "Sharpen knives" on a schedule of every
  40 days from 1 January 2026, kept from 1 January 2026, whose days take a tick, kept on 10
  February 2026 and on no other day, as of 31 May 2026
- **THEN** its whole says the sum of its months' kept days out of the sum of their due days, "1/4"

#### Scenario: a weekly quota's whole is owed for all its days at once, and can differ from the sum of its months

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule of three times a week, kept
  from 1 January 2026, whose days take a tick, kept on 5 January and 3 February 2026 and on no other day,
  as of 31 March 2026
- **THEN** its lines are the months March 2026, February 2026 and January 2026, in that order, saying
  "0/13", "1/12" and "1/13"
- **AND** its whole says "2/39", one more owed than the thirty-eight its three lines add up to

#### Scenario: a whole takes in a weekly quota's days and a weekday set's alike

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule of five times a week from 7 January 2026 until 12 February 2026 and
  whose newest runs on a schedule listing Monday, Wednesday and Saturday from 13 February 2026, kept on
  8 January, 12 and 14 February and 2 March 2026 and on no other day, as of 31 March 2026
- **THEN** its lines are the months March 2026, February 2026 and January 2026, in that order, saying
  "1/13", "2/16" and "1/18"
- **AND** its whole says "4/46", one fewer owed than the forty-seven its three lines add up to

#### Scenario: a whole two weekly quotas share owes for both their days, summed and rounded once

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule of three times a week from 1 January 2026 until 5 March 2026 and
  whose newest runs on a schedule of five times a week from 6 March 2026, kept on 5 and 6 March 2026
  and on no other day, as of 18 March 2026
- **THEN** its lines are the months March 2026, February 2026 and January 2026, in that order, saying
  "2/11", "0/12" and "0/13"
- **AND** its whole says "2/37"

#### Scenario: a look-back that counts no due day at all says a whole of nothing out of nothing

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 April 2026, whose days take a tick, as of 15 March 2026
- **THEN** its whole says "0/0"

### Requirement: A look-back counts nothing in a gap, and says its months unbroken through it

A look-back SHALL count no day of a **gap**, the days between one era's day kept until and the next
era's day kept from, and SHALL say nothing a record holds for a gap day: no kept day, no point and
no note. A day days away over the commitment hide SHALL be counted as a day of a gap, and a day
under them holding a record of it as any other day. It SHALL run its month lines unbroken through a gap,
whatever rhythms the eras either side of it run on, so a month holding only gap days SHALL say a
fraction of nothing out of nothing. A graph SHALL say every day of a gap among its days, and a
total's target rule SHALL owe a gap day the target of the era before the gap.

#### Scenario: a tick commitment's look-back says a month in a gap as nothing out of nothing and counts no tick a gap day holds

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule listing Monday, Wednesday and Saturday from 1 January 2026 until
  31 January 2026 and whose newest runs on that schedule from 1 April 2026, kept on 4 February 2026
  and on no other day, as of 15 April 2026
- **THEN** its lines are the months April 2026, March 2026, February 2026 and January 2026, in that
  order, saying "0/7", "0/0", "0/0" and "0/13"
- **AND** its whole says "0/20"

#### Scenario: a weekly quota's look-back says a month in a gap as nothing out of nothing

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule of three times a week from 1 January 2026 until 31 January 2026 and
  whose newest runs on that schedule from 16 March 2026, kept on 7 January and 17 March 2026 and on no
  other day, as of 22 March 2026
- **THEN** its lines are the months March 2026, February 2026 and January 2026, in that order, saying
  "1/3", "0/0" and "1/13"
- **AND** where its newest era runs instead on a schedule listing Monday, Wednesday and Saturday, and it is
  kept on no day at all, they say "0/3", "0/0" and "0/13"

#### Scenario: a number commitment's graph says the days of a gap and no number a gap day holds

- **WHEN** a look-back is asked for at a commitment named "Weight" whose days take a number, whose
  earlier era ran on a schedule listing every day from 1 March 2026 until 3 March 2026 and whose
  newest runs on that schedule from 6 March 2026, the record holding 72.5 on 2 March 2026, 71 on
  4 March 2026 and 70 on 7 March 2026, as of 8 March 2026
- **THEN** its graph says eight days, "1 March 2026" first and "8 March 2026" last
- **AND** it says two points, "72.5" naming the second of those days and "70" naming the seventh

#### Scenario: a total commitment's target rule runs through a gap at the target of the era before it

- **WHEN** a look-back is asked for at a commitment named "Protein" whose days take a total, whose
  earlier era ran on a schedule listing every day with a target of 120 from 1 March 2026 until
  3 March 2026 and whose newest runs on that schedule with a target of 100 from 6 March 2026, the
  older era holding an addition of 150 on 2 March 2026, as of 8 March 2026
- **THEN** its target rule says two stretches, the first from the first of its eight days through
  the fifth saying "120", and the second from the sixth through the eighth saying "100"

#### Scenario: a note commitment's look-back says no note a gap day holds

- **WHEN** a look-back is asked for at a commitment named "Journal" whose days take a note, whose
  earlier era ran on a schedule listing every day from 1 March 2026 until 3 March 2026 and whose
  newest runs on that schedule from 6 March 2026, the record holding "Ran 8k." on 2 March 2026,
  "Rested." on 4 March 2026 and "Swam." on 7 March 2026, as of 8 March 2026
- **THEN** it says two notes, "Swam." on "7 March 2026" first and "Ran 8k." on "2 March 2026" second
- **AND** it says "2 notes"

#### Scenario: a tick commitment's look-back counts no day days away hide, and counts a day under them holding a record

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from Thursday
  1 October 2026, whose days take a tick, is taken on at a roster place; a tick for "Gym" on Monday
  12 October 2026 is kept at a record place; days away from that Monday through Wednesday 14 October
  2026 are said over it through a commitments screen opened at those places as of that Monday; and a
  commitments screen opened at those places as of Thursday 15 October 2026 is asked for a look-back at
  "Gym"
- **THEN** its one line is the month October 2026, saying "1/13"

#### Scenario: an every-N-days commitment's look-back counts its due days on the count begun again after days away

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 1 October
  2026, kept from that day, whose days take a tick, is taken on at a roster place; days away from
  Tuesday 13 through Wednesday 14 October 2026 are said over it through a commitments screen opened at
  that roster place as of Monday 12 October 2026; ticks for "Nails" on Thursday 15 and Monday
  19 October 2026 are then kept at a record place; and a commitments screen opened at those places as
  of Saturday 31 October 2026 is asked for a look-back at "Nails"
- **THEN** its one line is the month October 2026, saying "2/8"

### Requirement: A month line says how many of its days were declined

A tick commitment's look-back SHALL say a declined count on each month line whose days hold a day
it counts declined, as *A look-back counts the days declined since the day the commitment is kept
from* counts one: that number, said as a look-back says a number, a single space and the word
"declined", which SHALL take no plural. A month line whose days hold no such day SHALL say no
declined count. The declined counts a look-back's month lines say SHALL sum to its declined count.

#### Scenario: a month line says how many of its days were declined beside its fraction

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on eleven days of
  February 2026 and declined on 7 January, 4 March, 7 March and 9 March 2026, holding no other
  record, as of 15 March 2026
- **THEN** its line for March 2026 says the fraction "0/6" and the declined count "3 declined"
- **AND** its line for January 2026 says the fraction "0/13" and the declined count "1 declined"
- **AND** its line for February 2026 says the fraction "11/12" and no declined count

#### Scenario: a month a weekly quota and a weekday set share says its declined days beside its one count

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule of three times a week from 23 February 2026 until 3 March 2026 and
  whose newest runs on a schedule listing Monday, Wednesday and Saturday from 4 March 2026, kept on
  23, 25 and 27 February 2026, on 2 March 2026 and on 7 and 9 March 2026, and declined on 4 March
  2026, as of 15 March 2026
- **THEN** its line for March 2026 says the fraction "3/6" and the declined count "1 declined"
- **AND** its line for February 2026 says the fraction "3/3" and no declined count, and the look-back's
  declined count says "1"

## MODIFIED Requirements

### Requirement: A tick commitment's look-back counts each calendar month's kept days out of its due days

A tick commitment's look-back SHALL say one line for each calendar month from the month of the last day
it counts back to the month of the day the commitment is kept from, newest first, leaving out no month
between them, one with no due day included; each month calendar SHALL hold its own month's line. Each line
SHALL say its month in words and a **fraction**: the days of that month it counts kept, out of those it
counts due and what a weekly quota owes there, and never a percentage. A look-back SHALL count only the
days from the day the commitment is kept from through the last day it counts, which SHALL be the day the
commitment was kept until where the roster has stopped keeping it and today otherwise. A look-back at a
commitment kept from a day after today SHALL say no line at all.

#### Scenario: a look-back says a month's kept days out of the days that month was due

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on eleven of the
  twelve days of February 2026 it was due, as of 15 March 2026
- **THEN** the line for February 2026 says "February 2026" and the fraction "11/12"

#### Scenario: a look-back says its months newest first, and leaves none between out

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, as of 15 March 2026
- **THEN** its lines are the months March 2026, February 2026 and January 2026, in that order

#### Scenario: a look-back says a month the commitment was due on no day with nothing due

- **WHEN** a look-back is asked for at a commitment named "Sharpen knives" on a schedule of every
  40 days from 1 January 2026, kept from 1 January 2026, whose days take a tick, as of 31 May 2026
- **THEN** its lines are the months May 2026 through January 2026, April 2026 among them
- **AND** the line for April 2026 says the fraction "0/0"

#### Scenario: a look-back counts the month in progress through today and no further

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on no day at all,
  as of 15 March 2026
- **THEN** the line for March 2026 says the fraction "0/6", counting the six days through 15 March
  2026 it was due and none of the days after it

#### Scenario: a stopped commitment's look-back counts through the day it was kept until

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026 and kept until 28 February 2026, whose days take
  a tick, kept on no day at all, as of 15 March 2026
- **THEN** its lines are the months February 2026 and January 2026, and no line for March 2026
- **AND** the line for February 2026 says the fraction "0/12"

#### Scenario: a look-back counts no day after the day a commitment was kept until

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026 and kept until 28 February 2026, whose days take
  a tick, kept on 4 March 2026 and on no other day, as of 15 March 2026
- **THEN** the line for February 2026 says the fraction "0/12" and no line names March 2026

#### Scenario: a look-back counts no day before the day a commitment is kept from

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 16 February 2026, whose days take a tick, kept on no day at
  all, as of 28 February 2026
- **THEN** its one line is February 2026, saying the fraction "0/6", counting the six days from 16
  February 2026 onwards it was due and none of the six before it its schedule also names

#### Scenario: a look-back at a commitment kept from a day after today says no month at all

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 April 2026, whose days take a tick, as of 15 March 2026
- **THEN** it says no line at all
- **AND** it says the name, the rhythm and the day kept from as any other look-back does

### Requirement: A look-back says its months, its days and its fractions in the app's own words

A look-back SHALL say a month as that month's name and its year, and a day as the day of the month,
that month's name and the year, each part separated by a single space, but for the other day of a moved
due day, which a read-out says as the day screen does. The twelve month names SHALL
be this package's own English — January through December — and SHALL NOT follow the device's
language, region, locale or calendar preferences. A look-back SHALL say a fraction as the count of
days kept, a slash with no space on either side, and the count of what is due and
owed.

#### Scenario: a look-back says a month as that month's name and its year

- **WHEN** a look-back is asked for at a commitment kept from 1 January 2026 whose days take a
  tick, as of 31 December 2026
- **THEN** its twelve month lines say "December 2026", "November 2026", "October 2026", "September
  2026", "August 2026", "July 2026", "June 2026", "May 2026", "April 2026", "March 2026", "February
  2026" and "January 2026", in that order

#### Scenario: a look-back says a day as the day of the month, that month's name and the year

- **WHEN** a look-back is asked for at a commitment kept from 1 January 2026 and kept until 9 March
  2026, whose days take a tick, as of 31 March 2026
- **THEN** it says the day kept from "1 January 2026" and the day kept until "9 March 2026"

### Requirement: A look-back says nothing where one era gives way to the next

A look-back SHALL say nothing at all wherever one era of its chain gives way to the next. Its lines
SHALL be month lines only, unbroken across every boundary, with no line and no mark between the lines
either side of it, and a month two eras share SHALL be said once. A
number commitment's graph SHALL say no rule and no mark at a boundary, and SHALL say the same days,
the same months and the same points across one that it says where no era gives way. A total
commitment's graph SHALL say no mark at a boundary and the same across one, and its target rule
SHALL step there only where the target itself changed. A boundary SHALL go unmarked whatever ended
the older era, a rhythm changed, an interval's count begun again or a range or a target changed
alike.

#### Scenario: a look-back says nothing between the lines either side of a boundary

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule listing Monday, Wednesday and Saturday from 1 January 2026 until
  3 March 2026 and whose newest runs on a schedule listing Tuesday and Thursday from 4 March 2026,
  as of 31 March 2026
- **THEN** its lines are exactly the months March 2026, February 2026 and January 2026, in that
  order, and it says no other line
- **AND** a look-back at a commitment named "Gym" whose days take a tick, whose earlier era ran on a
  schedule listing Monday, Wednesday and Saturday from 1 January 2026 until 3 March 2026 and whose
  newest runs on a schedule of three times a week from 4 March 2026, kept on no day at all, as of
  15 March 2026, says exactly the months March 2026, February 2026 and January 2026, in that order

#### Scenario: a number commitment's graph says nothing where one era gives way to the next

- **WHEN** a look-back is asked for at a commitment named "Weight" whose days take a number, whose
  earlier era ran on a schedule listing every day from 1 March 2026 until 3 March 2026 and whose
  newest runs on a schedule listing Tuesday and Thursday from 4 March 2026, the older era holding
  72.5 on 2 March 2026 and the newer holding 71 on 5 March 2026, as of 8 March 2026
- **THEN** its graph says eight days, "1 March 2026" first and "8 March 2026" last, one month
  "March 2026" naming the first of them, and two points, "72.5" naming the second of those days and
  "71" naming the fifth
- **AND** it says nothing else naming a day, and nothing at all about 4 March 2026, the day the
  newer era is kept from

#### Scenario: a total commitment's graph says nothing where only the rhythm changed

- **WHEN** a look-back is asked for at a commitment named "Protein" whose days take a total, whose
  earlier era ran on a schedule listing every day with a target of 120 from 1 March 2026 until 3
  March 2026 and whose newest runs on a schedule listing Tuesday and Thursday with a target of 120
  from 4 March 2026, the older era holding an addition of 150 on 2 March 2026 and the newer one of
  90 on 5 March 2026, as of 8 March 2026
- **THEN** its graph says eight days, "1 March 2026" first and "8 March 2026" last, one month
  "March 2026" naming the first of them, two points, "150 of 120" naming the second of those days
  and "90 of 120" naming the fifth, and a target rule of one stretch from the first of those days
  through the eighth, saying "120"
- **AND** it says nothing else naming a day, and nothing at all about 4 March 2026, the day the
  newer era is kept from

## REMOVED Requirements

### Requirement: A look-back says one whole across everything since the day the commitment is kept from

**Reason:** the whole summed month lines and week lines, and a look-back says no week line any more.
**Migration:** *A look-back's whole is taken from every day it counts at once*, with two scenarios replaced.

### Requirement: A look-back says a week as the span of its days, in short month names

**Reason:** a look-back says no week. The words are the week screen's alone.
**Migration:** *A week screen says its week as the span of its days, in short month names*, in `week`.

### Requirement: A look-back counts nothing in a gap, and says its lines unbroken through it

**Reason:** a gap was said in the unit of the era before it, and a look-back has one unit now, the month.
**Migration:** *A look-back counts nothing in a gap, and says its months unbroken through it*.

### Requirement: A week a weekly quota era holds owes its quota in proportion to the days held

**Reason:** the rule stands, unchanged, for the day screen's row and the week screen's figure, and a
look-back no longer says it.
**Migration:** *A week owes a weekly quota in proportion to the days it holds*, in `week`.

### Requirement: A weekly quota era's look-back counts each week's kept days out of what the week owes

**Reason:** a weekly quota's look-back counts by the month, as every other tick's does.
**Migration:** *A month owes a weekly quota in proportion to the days of it the look-back counts*.

### Requirement: A tick commitment's month line says how many of its days were declined

**Reason:** it said what a week line says of a declined day, and there is no week line.
**Migration:** *A month line says how many of its days were declined*, its second scenario replaced.

### Requirement: A month calendar holds the month line of its month and the week lines that stand in it

**Reason:** no week line is left to place in a month.
**Migration:** *A tick commitment's look-back counts each calendar month's kept days out of its due days*
says that each month calendar holds the line of its month.
