# look-back Specification

## Purpose
One commitment seen on its own, over everything since the day it was kept from: the page reached
from a commitment on the commitments screen, kept or stopped alike, which shows and enters nothing.
It is where a person reads how a commitment has gone, month by month, rather than what today asks.

## Requirements

### Requirement: A commitments screen answers a look-back at a commitment on either of its lists

A commitments screen SHALL answer a **look-back** at any commitment on its kept list or its stopped
list, whatever kind that commitment's days take. A look-back SHALL say the commitment's name, the
rhythm it runs on in words, the day it is kept from and, where the roster has stopped keeping that
commitment, the day it was kept until; where the roster is keeping it, the look-back SHALL say no
day kept until. The screen SHALL answer no look-back at a commitment on neither list, and none at
all while it cannot read its roster or cannot read its record. The commitment SHALL be
read as the roster then holds it. A look-back SHALL be a value: asking
for the same commitment twice SHALL answer the same look-back, and asking SHALL change nothing the
screen holds and SHALL write nothing at either place it keeps.

#### Scenario: a commitments screen answers a look-back at a commitment it keeps

- **WHEN** a commitments screen keeping a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, as of 15 March 2026, is
  asked for a look-back at it
- **THEN** it answers one, saying the name "Gym", the rhythm "Mon, Wed, Sat" and the day kept from
  "1 January 2026"
- **AND** the look-back says no day kept until

#### Scenario: a commitments screen answers a look-back at a commitment it has stopped, saying the day it was kept until

- **WHEN** a commitments screen that has stopped keeping a commitment named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026 and kept until 28 February 2026,
  whose days take a tick, as of 15 March 2026, is asked for a look-back at it
- **THEN** it answers one, saying the name "Gym", the rhythm "Mon, Wed, Sat", the day kept from
  "1 January 2026" and the day kept until "28 February 2026"

#### Scenario: a commitments screen answers no look-back at a commitment on neither of its lists

- **WHEN** a commitments screen keeping a commitment named "Gym" is asked for a look-back at a
  commitment named "Journaling" that its roster does not hold
- **THEN** it answers no look-back
- **AND** asked for a look-back at a commitment it has deleted, it answers none either

#### Scenario: a commitments screen that cannot read its roster or its record answers no look-back

- **WHEN** a commitments screen whose roster place holds a run of bytes that is not a roster is
  asked for a look-back at any commitment
- **THEN** it answers no look-back
- **AND** a commitments screen that reads its roster but whose record place holds a run of bytes
  that is not a record answers no look-back either

#### Scenario: asking a commitments screen for a look-back changes nothing and writes nothing

- **WHEN** a commitments screen keeping a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, as of 15 March 2026, is
  asked for a look-back at it twice
- **THEN** both answers are the same look-back
- **AND** the lists it draws, the change it last refused and the bytes at its roster place and at
  its record place are exactly what they were before the first ask

#### Scenario: a look-back asked for with a commitment read before a shift counts the shift

- **WHEN** a commitment named "Gym" on a schedule listing Monday, kept from 1 January 2026, whose days
  take a tick, is taken on at a roster place; a commitments screen and a day screen are opened there
  as of Monday 31 August 2026; that Monday's "Gym" is shifted to Tuesday 1 September 2026 on the day
  screen; and the commitments screen, returned to, is asked for a look-back with the commitment it
  listed before the shift
- **THEN** it answers the same look-back as one asked for with the commitment it lists now
- **AND** the whole that look-back says counts one due day fewer than one asked for before the shift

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

### Requirement: A number commitment's look-back says a graph of the numbers its days hold

A look-back at a commitment whose days take a number SHALL say a **graph**, and SHALL say no line
and no whole. The graph SHALL say one **point** for each day the look-back counts that holds a
number: that number, as a value and said in words, and the day it was kept on. The number a day
holds SHALL be the one the record holds for the era that holds that day. The graph SHALL say its
points oldest first and SHALL say nothing at all about a day that holds no number. Where no day it
counts holds a number, the look-back SHALL say no graph at all, and SHALL still say the
commitment's name, the rhythm it runs on in words, the day it is kept from and, where the roster has
stopped keeping it, the day it was kept until.

#### Scenario: a number commitment's look-back says a point for each day that holds a number

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding 72.5 on 1 March 2026, 71 on 3 March
  2026 and 70.8 on 4 March 2026 and no number on any other day, as of 5 March 2026
- **THEN** its graph says three points, the first saying "72.5" on 1 March 2026, the second "71" on
  3 March 2026 and the third "70.8" on 4 March 2026
- **AND** its graph says nothing at all about 2 March 2026 and 5 March 2026
- **AND** the look-back says no line at all and no whole

#### Scenario: a number commitment's look-back says no graph where no day holds a number

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding no number at all, as of 5 March 2026
- **THEN** it says no graph, no line at all and no whole
- **AND** it says the name "Weight", the rhythm and the day kept from "1 March 2026" as any other
  look-back does
- **AND** a look-back at such a commitment kept from 1 April 2026 says no graph either

#### Scenario: a number commitment's look-back says one point where one day holds a number

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding 72.5 on 3 March 2026 and no number on
  any other day, as of 5 March 2026
- **THEN** its graph says one point, saying "72.5" on 3 March 2026

#### Scenario: a number commitment's look-back says the number the era holding a day kept

- **WHEN** a look-back is asked for at a commitment named "Weight" whose days take a number, whose
  earlier era ran on a schedule listing Monday from 2 March 2026 until 3 March 2026 and whose newest
  runs on a schedule listing every day from 4 March 2026, the older era holding 80 on 2 March 2026
  and the newer holding 70 on 4 March 2026, as of 4 March 2026
- **THEN** its graph says two points, the first saying "80" on 2 March 2026 and the second "70" on 4
  March 2026

### Requirement: A number commitment's graph runs from the day it is kept from through the last day it counts

A graph SHALL say one day for each calendar day from the earliest era of the chain's day kept from
through the last day the look-back counts, oldest first, each said as a day; the last day it counts
SHALL be the day the commitment was kept until where the roster has stopped keeping it and today
otherwise. A graph SHALL also say one month for each calendar month holding one of those days,
oldest first, each saying that month and the place among those days of the first of its days. Every
point a graph says SHALL name the place of its own day among those days. A graph SHALL say no point
for a number the record holds on a day after the last day the look-back counts.

#### Scenario: a number commitment's graph says a day for every day from the day it is kept from through today

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding 72.5 on 1 March 2026, as of 5 March 2026
- **THEN** its graph says five days, "1 March 2026" first and "5 March 2026" last
- **AND** its one point names the first of those days

#### Scenario: a number commitment's graph says a month for each calendar month its days run through

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 20 February 2026, whose days take a number, holding 72.5 on 20 February 2026, as of 3
  March 2026
- **THEN** its graph says two months, "February 2026" naming the first of its days and "March 2026"
  naming the tenth

#### Scenario: a stopped number commitment's graph runs through the day it was kept until

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 25 February 2026 and kept until 28 February 2026, whose days take a number, holding 72.5
  on 25 February 2026, as of 5 March 2026
- **THEN** its graph says four days, "25 February 2026" first and "28 February 2026" last

#### Scenario: a number commitment's graph says no point for a number kept after the day it was kept until

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 25 February 2026 and kept until 28 February 2026, whose days take a number, holding 72.5
  on 27 February 2026 and 71 on 4 March 2026, as of 5 March 2026
- **THEN** its graph says one point, saying "72.5" on 27 February 2026

### Requirement: A number commitment's graph says the lowest and the highest its values run between

A number commitment's graph SHALL say a lowest and a highest value for the days shown, each as a
value and said in words, and SHALL say no value between them. Where the newest era of the chain
declares a short range, one its number entry is chosen from, the lowest SHALL be that range's lowest
and the highest SHALL be its highest; where a point on a day shown says a value below that lowest or
above that highest, that value SHALL take the bound's place. Where the newest era declares any other
range, or none, the lowest SHALL be the least value any point on a day shown says and the highest
SHALL be the greatest, and neither SHALL be taken from the range. Neither SHALL be rounded, and
neither SHALL be taken from a trend point.

#### Scenario: a number commitment's graph runs between the range its newest era declares

- **WHEN** a look-back is asked for at a commitment named "Mood" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number between 1 and 10, holding 6 on 1 March 2026 and 7
  on 2 March 2026, as of 2 March 2026
- **THEN** with every one of its days shown, its graph says the lowest "1" and the highest "10"
- **AND** alike with a range of 0 to 10, it says the lowest "0" and the highest "10"

#### Scenario: a number commitment's graph with a range too wide to pick from runs between the values its points say

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number between 60 and 90, holding 74.9 on 1 March 2026
  and 73.6 on 2 March 2026, as of 2 March 2026
- **THEN** with every one of its days shown, its graph says the lowest "73.6" and the highest "74.9"
- **AND** alike with a range of 1 to 12 and holding 6 and 7, it says the lowest "6" and the highest
  "7"
- **AND** alike with a range of 0.5 to 5 and holding 2 and 3, it says the lowest "2" and the highest
  "3"
- **AND** a look-back at a commitment named "Mood" on a schedule listing every day, whose earlier era
  from 1 March 2026 until 3 March 2026 took a number between 1 and 10 and whose newest takes one
  between 1 and 20 from 4 March 2026, holding 6 on 2 March 2026 and 7 on 4 March 2026, as of 4 March
  2026, says with every one of its days shown the lowest "6" and the highest "7"

#### Scenario: a number commitment's graph with no range runs between the values its points say

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number and declare no range, holding 72.5 on 1 March
  2026, 70.8 on 2 March 2026 and 71 on 3 March 2026, as of 3 March 2026
- **THEN** with every one of its days shown, its graph says the lowest "70.8" and the highest "72.5"

#### Scenario: a number commitment's graph with one point says that value as its lowest and its highest

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number and declare no range, holding 72.5 on 2 March
  2026, as of 3 March 2026
- **THEN** with every one of its days shown, its graph says the lowest "72.5" and the highest "72.5"

#### Scenario: a number commitment's graph widens to hold a value outside its newest era's range

- **WHEN** a look-back is asked for at a commitment named "Mood" on a schedule listing every day,
  kept from 4 March 2026, whose days take a number between 1 and 5, whose earlier era ran on a schedule listing every day from 1 March 2026 until
  3 March 2026 taking a number between 1 and 10, the older era holding 8 on 2 March 2026 and
  the newer holding 4 on 4 March 2026, as of 4 March 2026
- **THEN** with every one of its days shown, its graph says the lowest "1" and the highest "8"

#### Scenario: a number commitment's graph widens a short range only while a point outside it is on a day shown

- **WHEN** a look-back is asked for at a commitment named "Mood" on a schedule listing every day,
  whose earlier era from 1 March 2026 until 31 March 2026 took a number between 1 and 10 and whose
  newest takes one between 1 and 5 from 1 April 2026, the older era holding 8 on 20 March 2026 and
  the newer holding 4 on 5 April 2026, as of 30 April 2026
- **THEN** with 1 April 2026 through 30 April 2026 shown, its graph says the lowest "1" and the
  highest "5"
- **AND** with 15 March 2026 through 14 April 2026 shown, the lowest "1" and the highest "8"

#### Scenario: a number commitment's graph takes neither its lowest nor its highest from its trend

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number and declare no range, holding 80 on 5 March 2026,
  70 on 8 March 2026 and 71 on 9 March 2026 and no number on any other day, as of 6 April 2026
- **THEN** with 7 March 2026 through 6 April 2026 shown, its graph says the lowest "70" and the
  highest "71"
- **AND** its trend point on 8 March 2026 is valued 75

### Requirement: A look-back says a number as its digits, in the app's own words

A look-back SHALL say a number as its digits and nothing else: the digits of its whole part, with no
separator between thousands, then — where it has a fraction — a full stop and the digits of that
fraction. A number below zero SHALL be said with a leading minus and no space after it. The digits
SHALL be the Western Arabic ones, 0 through 9, and a look-back SHALL NOT follow the device's
language, region, locale or calendar preferences in saying a number.

#### Scenario: a look-back says a number with a fraction as its digits either side of a full stop

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number and declare no range, holding 72.5 on 1 March
  2026 and 0.08 on 2 March 2026, as of 2 March 2026
- **THEN** its points say "72.5" and "0.08", and with every one of its days shown its graph says the
  lowest "0.08" and the highest "72.5"

#### Scenario: a look-back says a whole number with no separator between thousands

- **WHEN** a look-back is asked for at a commitment named "Steps" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number and declare no range, holding 100000 on 1 March
  2026, as of 1 March 2026
- **THEN** its one point says "100000"

#### Scenario: a look-back says a number below zero with a leading minus

- **WHEN** a look-back is asked for at a commitment named "Balance" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number between -10 and 10, holding -3 on 1 March 2026,
  as of 1 March 2026
- **THEN** its one point says "-3", and with every one of its days shown its graph says the lowest
  "-3" and the highest "-3"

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

### Requirement: A look-back reads a commitment's eras off the roster by its identity

A look-back SHALL read a commitment's chain of eras off the roster as the eras carrying that
commitment's identity, newest first, and SHALL reach no era of any other commitment however alike it
is in name, kind, rhythm or day. It SHALL count each day it counts against the era that holds that
day, SHALL say the newest era's rhythm in words, and SHALL say the earliest era's day kept from as
the day the commitment is kept from. A commitment of one era SHALL be counted exactly as one of
many, and what a chain says SHALL depend on nothing else the roster holds.

#### Scenario: a look-back counts the era behind the one it was asked about

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule listing Monday, Wednesday and Saturday from 1 January 2026 until
  3 March 2026 and whose newest runs on a schedule listing Tuesday and Thursday from 4 March 2026,
  kept on no day at all, as of 31 March 2026
- **THEN** its lines are the months March 2026, February 2026 and January 2026
- **AND** the line for March 2026 says the fraction "0/9", the one day the older era was due
  through 3 March 2026 and the eight days the newer era was due from 4 March 2026

#### Scenario: a look-back says the newest era's rhythm and the earliest era's day kept from

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule listing Monday, Wednesday and Saturday from 1 January 2026 until
  3 March 2026 and whose newest runs on a schedule listing Tuesday and Thursday from 4 March 2026,
  as of 31 March 2026
- **THEN** it says the rhythm "Tue, Thu" and the day kept from "1 January 2026"

#### Scenario: a look-back chains every era of the commitment it was asked about

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, with three
  eras — the first from 1 January 2026 until 31 January 2026, the second from 1 February 2026 until
  28 February 2026, and the newest from 1 March 2026 — as of 31 March 2026
- **THEN** it says the day kept from "1 January 2026"
- **AND** its lines are the months March 2026, February 2026 and January 2026

#### Scenario: a look-back reaches no era of another commitment however alike it is

- **WHEN** a look-back is asked, as of 31 March 2026, at a commitment named "Gym" of one era, on a
  schedule listing all seven weekdays, kept from 4 March 2026, whose days take a tick, on a roster
  folded from one written in the form used before a commitment had an identity, whose entries are
  that "Gym"; "Gym 2" on that same schedule, kept from 4 March 2026 and kept; "Gym 2" on that same
  schedule, kept from 1 January 2026, removed and kept until 3 March 2026; and "Gym 2" on that same
  schedule, kept from 1 January 2026 and stopped as of 3 March 2026
- **THEN** it says the day kept from "4 March 2026" and its one line is the month March 2026
- **AND** a look-back at the commitment the fold left stopped, alike in every way to the earlier era
  of "Gym 2", says the day kept from "1 January 2026"

#### Scenario: a look-back chains an era whose range or target differs behind the one it was asked about

- **WHEN** a look-back is asked for at a commitment named "Mood" whose days take a number, whose
  earlier era carried a range of 1 to 10 from 1 January 2026 until 3 March 2026 and whose newest
  carries a range of 1 to 5 from 4 March 2026, as of 31 March 2026
- **THEN** it says the day kept from "1 January 2026"
- **AND** a look-back at a commitment named "Protein" whose days take a total, whose earlier era
  carried a target of 120 from 1 January 2026 until 3 March 2026 and whose newest carries a target
  of 100 from 4 March 2026, says the day kept from "1 January 2026" too
- **AND** a look-back at one named "Weight" whose days take a number, whose earlier era carried a
  range of 40 to 150 and whose newest carries none, says the same

### Requirement: A total commitment's look-back says a graph of the sums its days hold

A look-back at a commitment whose days take a total SHALL say a **graph**, and SHALL say no line
and no whole. The graph SHALL say one **point** for each day the look-back counts that holds an
addition: that day's sum, as a value, and the day it was kept on. The sum a day holds SHALL be the
one the record holds for the era that holds that day. The graph SHALL say its points oldest first,
SHALL say nothing at all about a day that holds no addition, and SHALL say its days and its months
by the rule a number commitment's graph says them by. Where no day it counts holds an addition, the
look-back SHALL say no graph at all, and SHALL still say the commitment's name, its rhythm in
words, the day it is kept from and any day it was kept until.

#### Scenario: a total commitment's look-back says a point for each day that holds an addition

- **WHEN** a look-back is asked for at a commitment named "Protein" on a schedule listing every
  day, kept from 1 March 2026, whose days take a total with a target of 120, holding additions of
  100 and 50 on 1 March 2026, 87.5 on 3 March 2026 and 120 on 4 March 2026 and no addition on any
  other day, as of 5 March 2026
- **THEN** its graph says three points, the first at the sum 150 on 1 March 2026, the second at
  87.5 on 3 March 2026 and the third at 120 on 4 March 2026
- **AND** its graph says nothing at all about 2 March 2026 and 5 March 2026
- **AND** its graph says five days, "1 March 2026" first and "5 March 2026" last
- **AND** the look-back says no line at all and no whole

#### Scenario: a total commitment's look-back says no graph where no day holds an addition

- **WHEN** a look-back is asked for at a commitment named "Protein" on a schedule listing every
  day, kept from 1 March 2026, whose days take a total with a target of 120, holding no addition at
  all, as of 5 March 2026
- **THEN** it says no graph, no line at all and no whole
- **AND** it says the name "Protein", the rhythm and the day kept from "1 March 2026" as any other
  look-back does
- **AND** a look-back at such a commitment whose one addition, of 50 on 3 March 2026, was taken
  back says no graph either

#### Scenario: a total commitment's look-back says the sum the era holding a day kept

- **WHEN** a look-back is asked for at a commitment named "Protein" whose days take a total, whose
  earlier era ran on a schedule listing every day with a target of 120 from 1 March 2026 until 3
  March 2026 and whose newest runs on a schedule listing every day with a target of 100 from 4 March
  2026, the older era holding an addition of 90 on 2 March 2026 and the newer one of 110 on 5 March
  2026, as of 5 March 2026
- **THEN** its graph says two points, the first at the sum 90 on 2 March 2026 and the second at 110
  on 5 March 2026

### Requirement: A total commitment's graph marks each point kept or not, and says it as its sum of its target

Each point of a total commitment's graph SHALL say whether it is **kept**. A point SHALL be kept
where its sum reaches the **target** of the era holding its day, exactly or past it, and SHALL NOT
be kept where its sum falls short of that target. The target a point is judged against SHALL be
that era's and never the newest era's where the two differ. Each point SHALL be said in words as
its sum, a single space, the word "of", a single space and that target, the sum and the target
each said as a look-back says a number.

#### Scenario: a total commitment's graph marks a point kept where its sum passes its target, and not where it falls short

- **WHEN** a look-back is asked for at a commitment named "Protein" on a schedule listing every
  day, kept from 1 March 2026, whose days take a total with a target of 120, holding 150 on 1 March
  2026 and 87.5 on 3 March 2026 and no addition on any other day, as of 5 March 2026
- **THEN** its point on 1 March 2026 says "150 of 120" and is kept
- **AND** its point on 3 March 2026 says "87.5 of 120" and is not kept

#### Scenario: a total commitment's graph marks a point kept where its sum reaches its target exactly

- **WHEN** a look-back is asked for at a commitment named "Protein" on a schedule listing every
  day, kept from 1 March 2026, whose days take a total with a target of 120, holding additions of
  100 and 20 on 4 March 2026 and no addition on any other day, as of 5 March 2026
- **THEN** its one point says "120 of 120" and is kept

#### Scenario: a total commitment's graph judges each point against the target the era holding its day declared

- **WHEN** a look-back is asked for at a commitment named "Protein" whose days take a total, whose
  earlier era ran on a schedule listing every day with a target of 120 from 1 March 2026 until 3
  March 2026 and whose newest runs on a schedule listing every day with a target of 100 from 4 March
  2026, the older era holding an addition of 110 on 2 March 2026 and the newer one of 110 on 5 March
  2026, as of 5 March 2026
- **THEN** its point on 2 March 2026 says "110 of 120" and is not kept
- **AND** its point on 5 March 2026 says "110 of 100" and is kept

### Requirement: A total commitment's graph says a target rule across the whole of its days

A total commitment's graph SHALL say a **target rule**: the target each of its days was owed,
which SHALL be the target of the era holding that day. The rule SHALL say one stretch for each run
of consecutive days owed one target, oldest first, and its stretches together SHALL cover every day
the graph says, from the first through the last, a day holding no addition included. Each stretch
SHALL say the place among the graph's days of its first day and of its last, and its target as a
value and in words, said as a look-back says a number. A number commitment's graph SHALL say no
target rule.

#### Scenario: a total commitment's target rule runs across every day of its graph, a day holding no addition included

- **WHEN** a look-back is asked for at a commitment named "Protein" on a schedule listing every
  day, kept from 1 March 2026, whose days take a total with a target of 120, holding 150 on 3 March
  2026 and no addition on any other day, as of 5 March 2026
- **THEN** its target rule says one stretch, from the first of its five days through the fifth,
  saying "120"
- **AND** a look-back at a commitment named "Weight" on a schedule listing every day, kept from 1
  March 2026, whose days take a number, holding 72.5 on 1 March 2026, as of 5 March 2026, says a
  graph with no target rule

#### Scenario: a total commitment's target rule steps where the target changed

- **WHEN** a look-back is asked for at a commitment named "Protein" whose days take a total, whose
  earlier era ran on a schedule listing every day with a target of 120 from 1 March 2026 until 3
  March 2026 and whose newest runs on a schedule listing every day with a target of 100 from 4 March
  2026, the older era holding an addition of 90 on 2 March 2026 and the newer one of 110 on 5 March
  2026, as of 8 March 2026
- **THEN** its target rule says two stretches, the first from the first of its eight days through
  the third saying "120", and the second from the fourth through the eighth saying "100"

### Requirement: A total commitment's graph runs its values from zero to its greatest sum or target

A total commitment's graph SHALL say a lowest value of zero, and a highest value that is the
greatest of every sum its points say and every target its target rule says, each bound as a value
and said in words as a look-back says a number. It SHALL say no value between them. Neither bound
SHALL be taken from the least sum its points say, and the highest SHALL NOT be taken from the
newest era's target alone where an older era's target is greater. It SHALL say the same lowest and
the same highest whichever of its days are shown.

#### Scenario: a total commitment's graph runs from zero to its greatest sum where a sum passes every target

- **WHEN** a look-back is asked for at a commitment named "Protein" on a schedule listing every
  day, kept from 1 March 2026, whose days take a total with a target of 120, holding 150 on 1 March
  2026 and 87.5 on 3 March 2026 and no addition on any other day, as of 5 March 2026
- **THEN** its graph says the lowest "0" and the highest "150"

#### Scenario: a total commitment's graph runs from zero to its greatest target where every sum falls short

- **WHEN** a look-back is asked for at a commitment named "Protein" whose days take a total, whose
  earlier era ran on a schedule listing every day with a target of 120 from 1 March 2026 until 3
  March 2026 and whose newest runs on a schedule listing every day with a target of 100 from 4 March
  2026, the older era holding an addition of 30 on 2 March 2026 and the newer one of 40 on 5 March
  2026, as of 5 March 2026
- **THEN** its graph says the lowest "0" and the highest "120"

#### Scenario: a total commitment's graph says the same lowest and highest whichever of its days are shown

- **WHEN** a look-back is asked for at a commitment named "Protein" on a schedule listing every
  day, kept from 1 January 2026, whose days take a total with a target of 120, holding an addition of
  150 on 5 January 2026 and one of 40 on 20 March 2026 and no addition on any other day, as of 31
  March 2026
- **THEN** with 1 March 2026 through 31 March 2026 shown, its graph says the lowest "0" and the
  highest "150"
- **AND** with 1 February 2026 through 28 February 2026 shown, days holding no addition, and with
  every one of its days shown, it says the same two

### Requirement: A note commitment's look-back says the notes its days hold, newest first

A look-back at a commitment whose days take a note SHALL say its **notes**, and no line, no whole
and no graph. It SHALL say one note for each day it counts that holds one, the note the record
holds for the era holding that day: that day, said as a look-back says a day, and the note's text
exactly as the record holds it, every line break kept and nothing left out. It SHALL say its notes
newest first, among them nothing at all about a day holding no note, and no note held on a day after
the last day it counts. Where no day it counts holds a note it SHALL say no note, and SHALL still say the
commitment's name, rhythm and dates as any other look-back does. A look-back at a commitment whose
days take anything but a note SHALL say no note.

#### Scenario: a note commitment's look-back says each day's note under its day, newest first

- **WHEN** a look-back is asked for at a commitment named "Journal" on a schedule listing every day,
  kept from 1 March 2026, whose days take a note, holding "Quiet day." on 1 March 2026, "Long walk."
  on 3 March 2026 and "Read in the evening." on 4 March 2026 and no note on any other day, as of 5
  March 2026
- **THEN** it says three notes, the first saying "Read in the evening." under the day "4 March
  2026", the second "Long walk." under "3 March 2026" and the third "Quiet day." under "1 March 2026"
- **AND** its notes say nothing at all about 2 March 2026 and 5 March 2026
- **AND** it says no line at all, no whole and no graph

#### Scenario: a note commitment's look-back says a note's text exactly as the record holds it, line breaks included

- **WHEN** a look-back is asked for at a commitment named "Journal" on a schedule listing every day,
  kept from 1 March 2026, whose days take a note, holding on 4 March 2026 a note of the four lines
  "Three things today:", "– finished the draft", "– called Anna" and "– early night", joined by one
  line break each, and no note on any other day, as of 5 March 2026
- **THEN** its one note says those four lines in that order, joined by one line break each, and
  nothing else
- **AND** a look-back at such a commitment holding on 4 March 2026 a note of one line 600
  characters long says that note whole

#### Scenario: a note commitment's look-back says no note where no day holds one

- **WHEN** a look-back is asked for at a commitment named "Journal" on a schedule listing every day,
  kept from 1 March 2026, whose days take a note, holding no note at all, as of 5 March 2026
- **THEN** it says no note, no line at all, no whole and no graph
- **AND** it says the name "Journal", the rhythm "Every day" and the day kept from "1 March 2026" as
  any other look-back does
- **AND** a look-back at such a commitment whose one note, on 3 March 2026, was taken back says no
  note either, and so does one at such a commitment kept from 1 April 2026
- **AND** a look-back at a commitment named "Gym" on a schedule listing every day, kept from 1 March
  2026, whose days take a tick, kept on 3 March 2026, says no note

#### Scenario: a stopped note commitment's look-back says no note after the day it was kept until

- **WHEN** a look-back is asked for at a commitment named "Journal" on a schedule listing every day,
  kept from 25 February 2026 and kept until 28 February 2026, whose days take a note, holding "Quiet
  day." on 27 February 2026 and "Long walk." on 4 March 2026, as of 5 March 2026
- **THEN** it says one note, "Quiet day." under the day "27 February 2026"
- **AND** it says the day kept until "28 February 2026"

#### Scenario: a note commitment's look-back says the notes of every era of its chain

- **WHEN** a look-back is asked for at a commitment named "Journal" whose days take a note, whose
  earlier era ran on a schedule listing every day from 1 March 2026 until 3 March 2026 and whose
  newest runs on a schedule listing Tuesday and Thursday from 4 March 2026, the older era holding
  "Quiet day." on 2 March 2026 and the newer "Long walk." on 5 March 2026, as of 8 March 2026
- **THEN** it says exactly two notes, "Long walk." under the day "5 March 2026" and then "Quiet day."
  under "2 March 2026"
- **AND** it says the day kept from "1 March 2026"

### Requirement: A note commitment's look-back counts the notes it says

A look-back at a commitment whose days take a note SHALL say a **count** of the notes it says: that
number said as a look-back says a number, a single space and the word "notes", except that where it
says exactly one note the count SHALL be "1 note". The count SHALL be the number of notes the
look-back says and nothing else, and SHALL NOT be a fraction, a percentage or a number out of the
days the commitment was due. A look-back that says no note SHALL say no count, and a look-back at a
commitment whose days take anything but a note SHALL say no count either.

#### Scenario: a note commitment's look-back counts the notes it says

- **WHEN** a look-back is asked for at a commitment named "Journal" on a schedule listing every day,
  kept from 1 March 2026, whose days take a note, holding "Quiet day." on 1 March 2026, "Long walk."
  on 3 March 2026 and "Read in the evening." on 4 March 2026 and no note on any other day, as of 5
  March 2026
- **THEN** its count says "3 notes"

#### Scenario: a note commitment's look-back that says one note counts it in the singular

- **WHEN** a look-back is asked for at a commitment named "Journal" on a schedule listing every day,
  kept from 25 February 2026 and kept until 28 February 2026, whose days take a note, holding "Quiet
  day." on 27 February 2026 and "Long walk." on 4 March 2026, as of 5 March 2026
- **THEN** its count says "1 note"

#### Scenario: a look-back that says no note says no count

- **WHEN** a look-back is asked for at a commitment named "Journal" on a schedule listing every day,
  kept from 1 March 2026, whose days take a note, holding no note at all, as of 5 March 2026
- **THEN** it says no count
- **AND** a look-back at a commitment named "Gym" on a schedule listing every day, kept from 1 March
  2026, whose days take a tick, kept on 3 March 2026, says no count either

### Requirement: A number commitment's graph says a trend point on each day it says a point

A number commitment's graph SHALL say a **trend**: one trend point for each point the graph says,
naming the place of that point's own day among the graph's days, and saying a value. The graph SHALL
say its trend points oldest first, and SHALL say no trend point naming a day it says no point on,
whichever day the look-back counts last. A total commitment's graph SHALL say no trend point at all,
and a look-back that says no graph SHALL say no trend.

#### Scenario: a number commitment's graph says a trend point on each day it says a point, and on no other day

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding 70 on 1 March 2026, 72 on 3 March 2026
  and 74 on 4 March 2026 and no number on any other day, as of 6 March 2026
- **THEN** its graph says three trend points, naming the first, the third and the fourth of its six
  days, in that order
- **AND** it says no trend point naming the second, the fifth or the sixth of those days

#### Scenario: a number commitment's graph with one point says one trend point of that point's value

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding 72.5 on 3 March 2026 and no number on
  any other day, as of 5 March 2026
- **THEN** its graph says one trend point, naming the third of its days and valued 72.5

#### Scenario: a total commitment's graph says no trend

- **WHEN** a look-back is asked for at a commitment named "Protein" on a schedule listing every day
  with a target of 120, kept from 1 March 2026, whose days take a total, holding an addition of 150
  on 1 March 2026 and one of 90 on 2 March 2026, as of 2 March 2026
- **THEN** its graph says two points and no trend point at all

### Requirement: A trend point averages the points its graph says in the seven calendar days ending on its day

A trend point's value SHALL be the average of the values of every point the graph says whose day
falls within the seven calendar days ending on the trend point's own day, that day included: their
sum divided by how many they are, however few, so the earliest trend point's value SHALL be its own
point's. The average SHALL take in the points either side of a boundary between eras alike, and
SHALL take in no number the record holds for a day the graph says no point on, a day of a gap among
them. The value SHALL be carried as exactly as a number is held, and rounded by no rule of the
look-back's own.

#### Scenario: a trend point averages the points its window holds however few, the first being its own point's value

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding 70 on 1 March 2026, 72 on 3 March 2026
  and 74 on 4 March 2026 and no number on any other day, as of 4 March 2026
- **THEN** its graph says three trend points, valued 70, 71 and 72, in that order

#### Scenario: a trend point averages only the points held in the seven calendar days ending on its day

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding 80 on 1 March 2026, 74 on 7 March 2026
  and 70 on 8 March 2026 and no number on any other day, as of 8 March 2026
- **THEN** its graph says three trend points, valued 80, 77 and 72, in that order

#### Scenario: a trend point averages the points either side of a boundary between eras

- **WHEN** a look-back is asked for at a commitment named "Weight" whose days take a number, whose
  earlier era ran on a schedule listing every day from 1 March 2026 until 3 March 2026 and whose
  newest runs on a schedule listing Tuesday and Thursday from 4 March 2026, the older era holding
  80 on 2 March 2026 and the newer holding 70 on 5 March 2026, as of 8 March 2026
- **THEN** its graph says two trend points, valued 80 and 75, in that order

#### Scenario: a trend point takes in no number the record holds for a day of a gap

- **WHEN** a look-back is asked for at a commitment named "Weight" whose days take a number, whose
  earlier era ran on a schedule listing every day from 1 March 2026 until 3 March 2026 and whose
  newest runs on that schedule from 6 March 2026, the record holding 72 on 2 March 2026, 90 on
  4 March 2026 and 70 on 7 March 2026, as of 8 March 2026
- **THEN** its graph says two trend points, naming the second and the seventh of its days and valued
  72 and 71, in that order

#### Scenario: a trend point's average is carried unrounded

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding 80 on 1 March 2026, 81 on 2 March 2026
  and 83 on 3 March 2026, as of 3 March 2026
- **THEN** its third trend point is valued 244 divided by 3, to every digit a number is held to and
  rounded to no fewer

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

### Requirement: A number or a total commitment's graph says an average over each span of its newest days

A number or a total commitment's graph SHALL say an **average** over each of four **spans** of its
days: a month, the newest 31 days the graph says; three months, the newest 92; a year, the newest
366; and all, every day the graph says. A span longer than the days the graph says SHALL take in
every one of them. The average over a span SHALL be the values of the points whose days fall within
that span, a total's points at their sums, summed and divided by how many they are. It SHALL take
in no day the graph says no point on, a day of a gap among them, and SHALL take in points either
side of a boundary between eras alike. Where a span holds no point, the graph SHALL say no average
over it. A look-back that says no graph SHALL say no average.

#### Scenario: a graph averages the points among each span's newest days

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 January 2025, whose days take a number, holding 60 on 30 March 2025, 70 on 31 March
  2025, 74 on 29 December 2025, 80 on 30 December 2025, 79 on 28 February 2026, 82 on 1 March 2026
  and 85 on 31 March 2026 and no number on any other day, as of 31 March 2026
- **THEN** its average over a month says "83.5"
- **AND** its average over three months says "81.5", over a year "78.3" and over all "75.7"

#### Scenario: a span longer than its graph's days averages every point the graph says

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding 70 on 1 March 2026 and 73 on 5 March
  2026 and no number on any other day, as of 10 March 2026
- **THEN** its averages over a month, over three months, over a year and over all each say "71.5"

#### Scenario: a stopped commitment's spans end on the day it was kept until

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 January 2026 and kept until 31 January 2026, whose days take a number, holding 80 on
  15 January 2026 and 90 on 4 March 2026, as of 31 March 2026
- **THEN** its average over a month says "80"

#### Scenario: a graph says no average over a span holding no point

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 January 2026, whose days take a number, holding 80 on 15 January 2026 and no number on
  any other day, as of 31 March 2026
- **THEN** its graph says no average over a month
- **AND** its averages over three months, over a year and over all each say "80"

#### Scenario: a total commitment's average takes in each day's sum across a change of target, and says no target

- **WHEN** a look-back is asked for at a commitment named "Protein" whose days take a total, whose
  earlier era ran on a schedule listing every day with a target of 120 from 1 March 2026 until 3
  March 2026 and whose newest runs on a schedule listing every day with a target of 100 from 4 March
  2026, the older era holding additions of 100 and 50 on 2 March 2026 and the newer one of 85 on 5
  March 2026, as of 8 March 2026
- **THEN** its average over a month says "117.5"

#### Scenario: a graph's average takes in no number the record holds for a day of a gap

- **WHEN** a look-back is asked for at a commitment named "Weight" whose days take a number, whose
  earlier era ran on a schedule listing every day from 1 March 2026 until 3 March 2026 and whose
  newest runs on that schedule from 6 March 2026, the record holding 72 on 2 March 2026, 90 on
  4 March 2026 and 70 on 7 March 2026, as of 8 March 2026
- **THEN** its average over a month says "71"

### Requirement: A look-back says an average to one decimal place, in the app's own words

A look-back SHALL say an average rounded to one decimal place: to the nearest tenth, a value lying
exactly halfway between two tenths rounding away from zero. It SHALL round only once, the average
itself, carried until then as exactly as a number is held. It SHALL then say the rounded value as
a look-back says a number, so a rounded value with no tenths SHALL be said with no full stop and no
fraction, and no average SHALL be said with more than one digit after its full stop. An average
that rounds to zero SHALL be said "0", with no minus. An average SHALL be said as its digits alone,
with no target, no unit and no word beside them.

#### Scenario: a look-back says an average to one decimal place

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding 80 on 1 March 2026, 81 on 2 March 2026
  and 83 on 3 March 2026, as of 3 March 2026
- **THEN** its average over a month says "81.3"
- **AND** alike holding 100, 101 and 101, it says "100.7"
- **AND** alike holding 72.2 on 1 March 2026 and 72.3 on 2 March 2026 and no other number, it says
  "72.3"

#### Scenario: a look-back says an average rounding to a whole number with no fraction and no separator between thousands

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding 74.9 on 1 March 2026 and 75.02 on 2 March
  2026, as of 2 March 2026
- **THEN** its average over a month says "75"
- **AND** a look-back at a commitment named "Steps" alike, holding 12000 on 1 March 2026 and 12002
  on 2 March 2026, says its average over a month "12001"

#### Scenario: a look-back rounds a halfway average below zero away from zero, and says one rounding to zero as 0

- **WHEN** a look-back is asked for at a commitment named "Balance" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number between -10 and 10, holding -1 on 1 March 2026
  and -2.5 on 2 March 2026, as of 2 March 2026
- **THEN** its average over a month says "-1.8"
- **AND** alike holding 0.02 on 1 March 2026 and -0.1 on 2 March 2026, it says "0"

### Requirement: A look-back counts the days declined since the day the commitment is kept from

A look-back at a commitment of any kind SHALL say a **declined count**: how many of the days it
counts, from the day the commitment is kept from through the last day it counts, hold a decline of
that commitment on a day the era holding it is due on and does not run on a weekly quota. It SHALL
count no other decline, one on a day of a gap or after the last day it counts included. It SHALL
say the count as a look-back says a number, and SHALL say no declined count where it counts none. A
declined day SHALL stay among the due days of every fraction and out of its kept days. A graph SHALL
say a declined day as it says a day holding nothing, and a look-back SHALL say a decline's reason in
the read-out of its day and nowhere else.

#### Scenario: a look-back counts every day declined since the day it is kept from, and its whole still counts them due and unkept

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on eleven days of
  February 2026 and declined on 7 January, 4 March, 7 March and 9 March 2026, holding no other
  record, as of 15 March 2026
- **THEN** its declined count says "4"
- **AND** its whole says "11/31"

#### Scenario: a number commitment's look-back counts a day declined however long ago, and its graph says no point on one

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 January 2026, whose days take a number, holding 72.5 on 1 March 2026 and declined on
  2 January 2026 and 10 March 2026, holding no other record, as of 15 March 2026
- **THEN** its declined count says "2"
- **AND** its graph says one point, "72.5" on 1 March 2026, and its average over a month says "72.5"
- **AND** a look-back at a commitment named "Protein" on a schedule listing every day, kept from 1
  March 2026, whose days take a total with a target of 120, holding an addition of 150 on 1 March
  2026 and declined on 3 March 2026, as of 5 March 2026, says the declined count "1" and one point
- **AND** a look-back at a commitment named "Journal" on a schedule listing every day, kept from 1
  March 2026, whose days take a note, holding "Quiet day." on 1 March 2026 and declined on 3 March
  2026, as of 5 March 2026, says the declined count "1", one note and the count "1 note"

#### Scenario: a look-back that says no graph or no note still counts its declined days

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding no number and declined on 3 March 2026,
  as of 5 March 2026
- **THEN** it says no graph, and its declined count says "1"
- **AND** a look-back at a commitment named "Journal" on a schedule listing every day, kept from 1
  March 2026, whose days take a note, holding no note and declined on 3 March 2026, as of 5 March
  2026, says no note and no count of notes, and its declined count says "1"

#### Scenario: a look-back counts no decline on a day it does not count due

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026 and kept until 28 February 2026, whose days take
  a tick, declined on 4 March 2026 and on no other day, as of 15 March 2026
- **THEN** it says no declined count, and no line says one
- **AND** a look-back at a commitment named "Gym" whose days take a tick, whose earlier era ran on
  a schedule listing Monday, Wednesday and Saturday from 1 January 2026 until 31 January 2026 and
  whose newest runs on that schedule from 1 April 2026, holding a decline of its earlier era on
  4 February 2026, as of 15 April 2026, says no declined count
- **AND** so does one whose earlier era ran on that schedule from 1 January 2026 until 3 March 2026
  and whose newest runs on a schedule listing Tuesday and Thursday from 4 March 2026, holding a
  decline of its earlier era on 4 March 2026, as of 31 March 2026
- **AND** so does one whose earlier era ran on that schedule from 1 January 2026 until 3 March 2026
  and whose newest runs on a schedule of three times a week from 4 March 2026, holding a decline of
  its earlier era on 7 March 2026, as of 15 March 2026

#### Scenario: a look-back that counts no declined day says no declined count

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on eleven days of
  February 2026 and on no other day, holding no decline, as of 15 March 2026
- **THEN** it says no declined count, and no line says one
- **AND** alike, one declined on 4 March 2026 and then given a tick on that day says no declined
  count, and its line for March 2026 says the fraction "1/6"
- **AND** a look-back at such a commitment kept from 1 April 2026 says no declined count

### Requirement: A graph's lowest and highest are said for whichever of its days are shown

The **days shown** SHALL be any run of consecutive days a graph is asked for, its first and its last
included, wherever among the graph's days that run lies. A day shown that the graph does not say,
before its first day or after its last, SHALL count for nothing and SHALL NOT be refused. Where a
day shown holds a point, a point on a day not shown SHALL move neither the lowest nor the highest a
number commitment's graph says. Where no day shown holds one, a number commitment's graph whose
newest era declares no short range SHALL take both from every point it says.

#### Scenario: a number commitment's graph says the lowest and the highest of the points on the days shown

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 January 2026, whose days take a number between 60 and 90, holding 85 on 28 January
  2026, 76.2 on 29 January 2026, 80 on 28 February 2026, 74.9 on 1 March 2026 and 73.6 on 31 March
  2026 and no number on any other day, as of 31 March 2026
- **THEN** with 1 March 2026 through 31 March 2026 shown, its graph says the lowest "73.6" and the
  highest "74.9"
- **AND** with 29 January 2026 through 28 February 2026 shown, the lowest "76.2" and the highest
  "80"
- **AND** with every one of its days shown, the lowest "73.6" and the highest "85"

#### Scenario: a number commitment's graph with no point on the days shown says the lowest and the highest of every point it says

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 January 2026, whose days take a number between 60 and 90, holding 78 on 5 January 2026
  and 74 on 20 March 2026 and no number on any other day, as of 31 May 2026
- **THEN** with 1 February 2026 through 3 March 2026 shown, its graph says the lowest "74" and the
  highest "78"
- **AND** with 1 May 2026 through 31 May 2026 shown, it says the same two

#### Scenario: a number commitment's graph keeps a short range whole on days shown that hold no point

- **WHEN** a look-back is asked for at a commitment named "Mood" on a schedule listing every day,
  kept from 1 January 2026, whose days take a number between 1 and 10, holding 6 on 2 January 2026
  and no number on any other day, as of 31 March 2026
- **THEN** with 1 March 2026 through 31 March 2026 shown, its graph says the lowest "1" and the
  highest "10"
- **AND** with 1 January 2026 through 31 January 2026 shown, it says the same two

#### Scenario: a number commitment's graph with fewer days than are shown says the lowest and the highest of the points it has

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 22 March 2026, whose days take a number and declare no range, holding 74.9 on 22 March
  2026 and 73.6 on 31 March 2026, as of 31 March 2026
- **THEN** with 1 March 2026 through 31 March 2026 shown, its graph says the lowest "73.6" and the
  highest "74.9"
- **AND** with 22 March 2026 through 21 April 2026 shown, it says the same two

### Requirement: A look-back says a month calendar for every month since the day the commitment is kept from

A look-back at a commitment of any kind SHALL say one **month calendar** for each calendar month,
from the month of the last day it counts back to the month of the day the commitment is kept from,
newest first, leaving no month between them out. Where the commitment is kept from a day after today
it SHALL say none. It SHALL say them alike whether or not it says a graph or a note. Each SHALL name
its month as a look-back says a month, and SHALL say every day of that month once, in rows of seven
running Monday through Sunday, each day in its own weekday's place, a place outside the month holding
no day and no row holding none.

#### Scenario: a look-back at a commitment of any kind says a month calendar for each month since the day it is kept from, newest first

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, holding no record at all,
  as of 15 March 2026
- **THEN** its month calendars name March 2026, February 2026 and January 2026, in that order
- **AND** a look-back at a commitment kept from that day on a schedule of three times a week, whose
  days take a tick, names the same three
- **AND** so does one at a commitment kept from that day on a schedule listing every day whose days take
  a number, one whose days take a total with a target of 120 and one whose days take a note, none of
  them holding a record, and none of these three says a graph, a note or a line

#### Scenario: a month calendar says every day of its month in the place of its weekday, Monday first

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 February 2026, whose days take a tick, as of 15 March 2026
- **THEN** its calendar for March 2026 says thirty-one days in six rows, 1 March 2026 alone in the last
  place of the first row and 30 and 31 March 2026 in the first two places of the sixth
- **AND** its calendar for February 2026 says twenty-eight days in five rows, 1 February 2026 alone in
  the last place of the first and no day in the last place of the fifth
- **AND** the calendar of one kept from 1 June 2026, as of 30 June 2026, says thirty days in five rows,
  1 June 2026 in the first place of the first

#### Scenario: a stopped commitment's month calendars end with the month of the day it was kept until

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026 and kept until 28 February 2026, whose days take a
  tick, as of 15 March 2026
- **THEN** its month calendars name February 2026 and January 2026, in that order, and none names March
  2026

#### Scenario: a look-back at a commitment kept from a day after today says no month calendar

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 April 2026, whose days take a tick, as of 15 March 2026
- **THEN** it says no month calendar
- **AND** a look-back at a commitment named "Weight" on a schedule listing every day, kept from 1 April
  2026, whose days take a number, says none either

### Requirement: A month calendar says each day the look-back counts as kept, missed, declined or not due

For each day the look-back counts, a month calendar SHALL say one **outcome**, read against the era
holding that day. It SHALL say a day the commitment is not due on as **not due**, and a due day as
**kept** where its record keeps it, as **declined** where it holds a decline, and as **missed** where
it holds neither and is earlier than today, a total short of its era's target among them. It SHALL say
a day held by an era running on a weekly quota as kept where the history keeps it, and as not due
otherwise. The day a shift put a due day on SHALL be due, and the day it took it from SHALL NOT.

#### Scenario: a month calendar says each day of a weekday set as kept, missed, declined or not due

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on 2 and 7 March 2026
  and declined on 4 March 2026, holding no other record, as of 15 March 2026
- **THEN** its calendar for March 2026 says 2 and 7 March 2026 kept, 4 March 2026 declined and 9, 11 and
  14 March 2026 missed
- **AND** it says every other day from 1 through 15 March 2026 not due

#### Scenario: a month calendar says a due day of a number or a note that holds nothing as missed

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number, holding 72.5 on 1 March 2026 and declined on 3
  March 2026, holding no other record, as of 4 March 2026
- **THEN** its calendar says 1 March 2026 kept, 2 March 2026 missed and 3 March 2026 declined
- **AND** a look-back at a commitment named "Journal" alike, whose days take a note, holding "Quiet
  day." on 1 March 2026 in the number's place, says the same three

#### Scenario: a month calendar says a day short of its own era's target as missed, whatever the newest target is

- **WHEN** a look-back is asked for at a commitment named "Protein" whose days take a total, whose
  earlier era ran on a schedule listing every day with a target of 120 from 1 March 2026 until 3
  March 2026 and whose newest runs on a schedule listing every day with a target of 100 from 4 March
  2026, the older era holding an addition of 110 on 2 March 2026 and the newer one of 110 on 5 March
  2026 and one of 90 on 6 March 2026, as of 8 March 2026
- **THEN** its calendar says 2 March 2026 missed, 5 March 2026 kept and 6 March 2026 missed
- **AND** it says 3 March 2026, a day holding no addition, missed

#### Scenario: a month calendar says an unkept day of a weekly quota as not due and never as missed

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule of three times a week,
  kept from 23 February 2026, whose days take a tick, kept on 9 and 11 March 2026 and on no other day,
  as of 15 March 2026
- **THEN** its calendar for March 2026 says 9 and 11 March 2026 kept and every other day from 1 through
  15 March 2026 not due
- **AND** its calendar for February 2026 says 23 through 28 February 2026 not due

#### Scenario: a month calendar reads each day against the rhythm of the era that holds it

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule listing Monday, Wednesday and Saturday from 1 January 2026 until
  3 March 2026 and whose newest runs on a schedule listing Tuesday and Thursday from 4 March 2026,
  the older era kept on 2 March 2026 and the newer on 5 March 2026, as of 11 March 2026
- **THEN** its calendar for March 2026 says 2 and 5 March 2026 kept and 10 March 2026 missed
- **AND** it says 3, 4, 7 and 9 March 2026 not due
- **AND** one whose earlier era ran on a schedule of three times a week from 23 February 2026 until
  3 March 2026, kept on no day, and whose newest runs on a schedule listing Monday, Wednesday and
  Saturday from 4 March 2026, kept on no day, says 2 and 3 March 2026 not due and 4, 7 and 9 March 2026
  missed

#### Scenario: a month calendar says a shifted due day on the day it landed and the day it came from as not due

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 August 2026, whose days take a tick, is taken on at a roster place and its due day on Monday
  31 August 2026 is shifted there to Tuesday 1 September 2026; a tick for it on Tuesday 1 September
  2026 is kept at a record place; and a look-back is asked for at "Gym" through a commitments screen
  opened at those places as of Sunday 6 September 2026
- **THEN** its calendar for September 2026 says 1 September 2026 kept and 2 and 5 September 2026 missed
- **AND** its calendar for August 2026 says 31 August 2026 not due and 29 August 2026 missed
- **AND** of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day and on no day, whose due day on Tuesday 8 September 2026 is shifted to
  Monday 31 August 2026, as of Wednesday 30 September 2026, the calendars say 25 and 31 August and 14
  and 28 September 2026 missed, and 8 and 22 September 2026 not due

#### Scenario: a month calendar says a waiting row's due day as missed until it is kept, and then not due

- **WHEN** a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, whose days take a tick, is taken on at a roster place where no other
  commitment is, and a look-back is asked for at it through a commitments screen opened at that place and
  a record place where nothing has been kept as of Thursday 10 September 2026
- **THEN** its calendar for September 2026 says 8 September 2026 missed and 10 September 2026 not due
- **AND** once the one row of a day screen opened at those places as of that day, which is waiting, is
  ticked, a look-back asked for alike says 8 September 2026 not due and 10 September 2026 kept
- **AND** both say 25 August 2026 missed

### Requirement: A month calendar says no outcome on a day the look-back does not count

A month calendar SHALL say every day of its month the look-back does not count as **not counted**,
with no outcome, whatever the schedule names and whatever the record holds there: a day before the day
the commitment is kept from, a day after the last day the look-back counts, a day of a gap, and a day
days away over the commitment hide. A day under days away that holds a record of the commitment SHALL
be said as any other day, and a due day after days away SHALL be read on the count they began again. A
month calendar SHALL say no day the look-back counts as not counted.

#### Scenario: a month calendar counts no day before the day the commitment is kept from, and none after today

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 4 March 2026, whose days take a tick, kept on no day at all, as of
  12 March 2026
- **THEN** its calendar for March 2026 says 1 through 3 March and 13 through 31 March 2026 not counted,
  with no outcome
- **AND** it says 4 March 2026 missed and 12 March 2026 counted

#### Scenario: a stopped commitment's month calendar counts no day after the day it was kept until, a tick there included

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026 and kept until 10 February 2026, whose days take a
  tick, kept on 14 February 2026 and on no other day, as of 15 February 2026
- **THEN** its calendar for February 2026 says 11 through 28 February 2026 not counted, with no
  outcome, 14 February 2026 among them
- **AND** it says 9 February 2026 missed and 10 February 2026 not due

#### Scenario: a month calendar counts no day of a gap, a record there included

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule listing Monday, Wednesday and Saturday from 1 January 2026 until
  31 January 2026 and whose newest runs on that schedule from 16 March 2026, kept on 4 February 2026
  and on no other day, as of 20 March 2026
- **THEN** its month calendars name March 2026, February 2026 and January 2026, in that order
- **AND** the one for February 2026 says all twenty-eight days not counted, with no outcome
- **AND** the one for March 2026 says 1 through 15 March 2026 not counted and 16 March 2026 missed

#### Scenario: a month calendar counts no day days away hide, and says one holding a record

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from Thursday
  1 October 2026, whose days take a tick, is taken on at a roster place; a tick for "Gym" on Monday
  12 October 2026 is kept at a record place; days away from that Monday through Wednesday 14 October
  2026 are said over it through a commitments screen opened at those places as of that Monday; and a
  commitments screen opened at those places as of Thursday 15 October 2026 is asked for a look-back at
  "Gym"
- **THEN** its calendar says 12 October 2026 kept, 13 and 14 October 2026 not counted, with no outcome,
  and 11 October 2026 missed

#### Scenario: a month calendar says an every-N-days commitment's due days on the count begun again after days away

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 1 October
  2026, kept from that day, whose days take a tick, is taken on at a roster place; days away from
  Tuesday 13 through Wednesday 14 October 2026 are said over it through a commitments screen opened at
  that roster place as of Monday 12 October 2026; ticks for "Nails" on Thursday 15 and Monday
  19 October 2026 are then kept at a record place; and a commitments screen opened at those places as
  of Saturday 31 October 2026 is asked for a look-back at "Nails"
- **THEN** its calendar says 15 and 19 October 2026 kept, and 9, 23 and 27 October 2026 missed
- **AND** it says 13 and 14 October 2026 not counted, and 17 and 21 October 2026 not due

### Requirement: A month calendar says no outcome on a due today until it is kept or declined

A month calendar SHALL say which of its days is **today**, whether or not the look-back counts it, and
SHALL say no other day so. Where today is counted and due and neither kept nor declined, a total short
of its target included, the calendar SHALL say no outcome on it, and SHALL say it counted. Once today is
kept or declined, and where the commitment is not due on it, the calendar SHALL say its outcome as on
any other day. A month line SHALL count as due such a today, and each day of its month its calendar says
kept, missed or declined against an era not running on a weekly quota, and no other day.

#### Scenario: a month calendar says no outcome on a due today until it is kept or declined

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on no day at all, as of
  Saturday 14 March 2026
- **THEN** its calendar for March 2026 says 14 March 2026 is today and counted, with no outcome, and
  says 11 March 2026 missed
- **AND** no other day of its month calendars is today
- **AND** its line for March 2026 says the fraction "0/6", 14 March 2026 among the six
- **AND** alike, kept on 14 March 2026 it says that day kept, and declined on it, declined
- **AND** a look-back at a commitment named "Protein" on a schedule listing every day, kept from 1 March
  2026, whose days take a total with a target of 120, holding an addition of 50 on 14 March 2026, says
  no outcome on that day as of it

#### Scenario: a month calendar says a today the commitment is not due on as not due

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, as of Sunday 15 March 2026
- **THEN** its calendar for March 2026 says 15 March 2026 is today and not due
- **AND** alike on a schedule of three times a week, kept on no day at all, it says the same

#### Scenario: a stopped commitment's month calendar still says which day is today

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026 and kept until 10 February 2026, whose days take a
  tick, as of Monday 16 February 2026
- **THEN** its calendar for February 2026 says 16 February 2026 is today and not counted, with no
  outcome

### Requirement: A month calendar says a day in words as its date, whether it is today, and its outcome

A month calendar SHALL say each of its days in words: the day as a look-back says a day; then, on
today, a comma, a single space and the word "today"; then, where it says an outcome on that day, a
comma, a single space and the outcome, "kept", "missed", "declined" or "not due". It SHALL say a day with
no outcome with no word in its place, so that a day not counted is its date alone, with "today" where
it is today. These words SHALL be this package's own English and SHALL NOT follow the device's
language, region, locale or calendar preferences.

#### Scenario: a month calendar says a day in words as its date and its outcome

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on 2 March 2026 and
  declined on 4 March 2026, holding no other record, as of 15 March 2026
- **THEN** its calendar for March 2026 says those days "2 March 2026, kept" and "4 March 2026, declined"
- **AND** it says "7 March 2026, missed", "3 March 2026, not due" and, for a day after today, "16 March
  2026"

#### Scenario: a month calendar says today in words after its date, and an outcome only where it has one

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on no day at all, as of
  Saturday 14 March 2026
- **THEN** its calendar for March 2026 says that day "14 March 2026, today"
- **AND** alike, kept on 14 March 2026 it says "14 March 2026, today, kept"
- **AND** kept until 10 March 2026 and on no day, it says "14 March 2026, today"

### Requirement: A month calendar reads out what each day the look-back counts was or held

A month calendar SHALL **read out** each day the look-back counts, and SHALL read out no other day,
whatever the record holds there. A read-out SHALL say its day as a look-back says a day and, against the
era holding that day, what the day was: its outcome in the word the calendar says it by, or "due today"
on a due today the calendar says no outcome on. In that word's place it SHALL say, on a day whose record
holds a number, that number as a look-back says a number; on one holding additions, their sum of that
era's target in the words a total commitment's graph says a point in, whether or not the sum reached it;
and on one holding a note, the note exactly as the record holds it, every line break kept and nothing
left out.

#### Scenario: a month calendar reads out a tick's day as what it was, with its date

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on 2 March 2026 and on
  no other day, as of 15 March 2026
- **THEN** its calendar for March 2026 reads out "kept" and "2 March 2026" on that day, "missed" and
  "11 March 2026" on that one, and "not due" and "3 March 2026" on that one, and each of them says no
  reason, no note and no day a due day came from
- **AND** a look-back at a commitment on a schedule of three times a week, kept from 23 February 2026,
  whose days take a tick, kept on 9 March 2026 and on no other day, as of 15 March 2026, reads out "kept"
  on 9 March 2026 and "not due" on 10 March 2026

#### Scenario: a month calendar reads out a number's day as the number it holds, whatever its range is now

- **WHEN** a look-back is asked for at a commitment named "Weight" whose days take a number, whose
  earlier era ran on a schedule listing every day with a range of 40 to 200 from 1 March 2026 until
  3 March 2026 and whose newest runs on that schedule with a range of 40 to 150 from 4 March 2026, the
  older era holding 160.5 on 2 March 2026 and the newer 72 on 5 March 2026, as of 8 March 2026
- **THEN** its calendar for March 2026 reads out "160.5" on 2 March 2026 and "72" on 5 March 2026, and
  neither says "kept"
- **AND** it reads out "missed" on 6 March 2026, a day holding no number

#### Scenario: a month calendar reads out a total's day as its sum of its own era's target, reached or not

- **WHEN** a look-back is asked for at a commitment named "Protein" whose days take a total, whose
  earlier era ran on a schedule listing every day with a target of 120 from 1 March 2026 until 3 March
  2026 and whose newest runs on that schedule with a target of 100 from 4 March 2026, the older era
  holding additions of 60 and 35 on 2 March 2026 and the newer one of 110 on 5 March 2026, as of 8 March
  2026
- **THEN** its calendar for March 2026 reads out "95 of 120" on 2 March 2026 and "110 of 100" on 5 March
  2026
- **AND** it reads out "missed" on 3 March 2026, a day holding no addition
- **AND** a look-back at a commitment on a schedule of three times a week, kept from 23 February 2026,
  whose days take a total with a target of 120, holding an addition of 50 on 9 March 2026 and no other,
  as of 15 March 2026, reads out "50 of 120" on 9 March 2026 and "not due" on 10 March 2026

#### Scenario: a month calendar reads out a note's day as the whole note, every line break kept

- **WHEN** a look-back is asked for at a commitment named "Journal" on a schedule listing every day,
  kept from 1 March 2026, whose days take a note, holding on 2 March 2026 a note of eight lines, "One."
  through "Eight.", and no other note, as of 5 March 2026
- **THEN** its calendar for March 2026 reads out on 2 March 2026 that note, all eight lines of it, and
  neither "kept" nor any other word for what the day was
- **AND** it reads out "missed" on 3 March 2026

#### Scenario: a month calendar reads out a due today as due today until it holds something

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on no day at all, as of
  Saturday 14 March 2026
- **THEN** its calendar for March 2026 reads out "due today" on 14 March 2026
- **AND** alike, kept on 14 March 2026 it reads out "kept", and declined on it, "declined"
- **AND** as of Sunday 15 March 2026 it reads out "not due" on that day
- **AND** a look-back at a commitment named "Protein" on a schedule listing every day, kept from 1 March
  2026, whose days take a total with a target of 120, holding an addition of 50 on 14 March 2026, reads
  out "50 of 120" on that day as of it

#### Scenario: a month calendar reads out no day the look-back does not count, a record there included

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 4 March 2026, whose days take a tick, as of 12 March 2026
- **THEN** its calendar for March 2026 reads out nothing on 3 March and on 13 March 2026, and reads out
  "missed" on 4 March 2026
- **AND** one kept from 1 January 2026 and kept until 10 February 2026, holding a tick on 14 February
  2026, as of 15 February 2026, reads out nothing on 14 February 2026
- **AND** one whose earlier era ran on that schedule from 1 January 2026 until 31 January 2026 and whose
  newest runs on it from 16 March 2026, holding a tick on 4 February 2026, as of 20 March 2026, reads out
  nothing on 4 February 2026
- **AND** one on a schedule listing every day, kept from 1 October 2026, holding a tick on 12 October
  2026, with days away from that day through 14 October 2026 over it, as of 15 October 2026, reads out
  "kept" on 12 October 2026 and nothing on 13 October 2026

### Requirement: A month calendar reads out a declined day with its reason, and a decline nowhere else

On a day the calendar says declined, a read-out SHALL say, after "declined", the reason the decline
holds, exactly as the record holds it and nothing of it left out, and SHALL say no reason where the
decline holds none. On a day the calendar says otherwise, a read-out SHALL say no decline and no reason,
whatever the record holds there. A decline made from a waiting row SHALL be read out on the due day it
declined, and the today that row waited on SHALL be read out as any other day not due.

#### Scenario: a month calendar reads out a declined day with its whole reason, and with none where none was given

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, declined on 4 March 2026
  with the reason "Sore knee", on 7 March 2026 with no reason and on 9 March 2026 with a reason of more
  than seven hundred characters and a line break, as of 15 March 2026
- **THEN** its calendar for March 2026 reads out "declined" and the reason "Sore knee" on 4 March 2026,
  "declined" and no reason on 7 March 2026, and "declined" and that whole reason on 9 March 2026

#### Scenario: a month calendar reads out neither a decline nor its reason on a day it says not due

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule listing Monday, Wednesday and Saturday from 1 January 2026 until 3 March
  2026 and whose newest runs on a schedule of three times a week from 4 March 2026, holding a decline of
  its earlier era on 7 March 2026 with the reason "Ill", as of 15 March 2026
- **THEN** its calendar for March 2026 reads out "not due" and no reason on 7 March 2026

#### Scenario: a month calendar reads out a decline made from a waiting row on the due day it declined

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, whose days take a tick; its one row, which is waiting, is declined
  with the reason "Ran out"; and a look-back is asked for at "Contact lenses" through a commitments
  screen opened at those places as of that day
- **THEN** its calendar for September 2026 reads out "declined" and the reason "Ran out" on 8 September
  2026
- **AND** it reads out "not due" and no reason on 10 September 2026

### Requirement: A month calendar reads out where a moved due day went and where it came from

On the day a shift took a due day from, a read-out SHALL say, in place of "not due", the word "to", a
single space and the day the due day went to. On the day a shift put one on, it SHALL say what it says on
any other day and, besides, "from", a single space and the day the due day came from. Of a day a due day
landed on and left again it SHALL say "to" alone, and of a day its due day came back to, "from". That
other day SHALL be said in the words the day screen's row says it in, its year never said, whether or not
the look-back counts it. A shift a keeping made SHALL be read out as one a person made.

#### Scenario: a month calendar reads out a moved due day as where it went, and the day it landed on with where it came from

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 August 2026, whose days take a tick, is taken on at a roster place and its due day on Monday
  31 August 2026 is shifted there to Tuesday 1 September 2026; a tick for it on Tuesday 1 September
  2026 is kept at a record place; and a look-back is asked for at "Gym" through a commitments screen
  opened at those places as of Sunday 6 September 2026
- **THEN** its calendar for August 2026 reads out "to Tue 1 Sep" on 31 August 2026, and not "not due"
- **AND** its calendar for September 2026 reads out "kept" and "from Mon 31 Aug" on 1 September 2026
- **AND** alike with no tick kept, it reads out "missed" and "from Mon 31 Aug" on 1 September 2026

#### Scenario: a month calendar reads out a waiting row kept later on the day it was due and on the day it was kept

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, whose days take a tick; its one row, which is waiting, is ticked; and
  a look-back is asked for at "Contact lenses" through a commitments screen opened at those places as of
  that day
- **THEN** its calendar for September 2026 reads out "to Thu 10 Sep" on 8 September 2026
- **AND** it reads out "kept" and "from Tue 8 Sep" on 10 September 2026

#### Scenario: a month calendar reads out a day a due day landed on and left again as where it went alone

- **WHEN** a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, whose days take a tick, is taken on at a roster place and its due day
  on Tuesday 8 September 2026 is shifted there to Saturday 5 September 2026; the waiting row of a day
  screen opened at that roster place and an empty record place as of Wednesday 9 September 2026 is
  ticked; and a look-back is asked for at "Contact lenses" through a commitments screen opened at those
  places as of Wednesday 30 September 2026
- **THEN** its calendar for September 2026 reads out "to Wed 9 Sep" on 5 September 2026, and no day the
  due day came from
- **AND** it reads out "to Sat 5 Sep" on 8 September 2026, and "kept" and "from Sat 5 Sep" on 9 September
  2026

#### Scenario: a month calendar reads out a due day that came back with where it came back from

- **WHEN** a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, whose days take a tick, is taken on at a roster place and its due day
  on Tuesday 8 September 2026 is shifted there to Saturday 5 September 2026; the waiting row of a day
  screen opened at that roster place and an empty record place as of that Tuesday is ticked; and a
  look-back is asked for at "Contact lenses" through a commitments screen opened at those places as of
  Wednesday 30 September 2026
- **THEN** its calendar for September 2026 reads out "kept" and "from Sat 5 Sep" on 8 September 2026
- **AND** it reads out "to Tue 8 Sep" on 5 September 2026

#### Scenario: a month calendar reads out a moved due day's other day with no year, counted or not

- **WHEN** a day screen is opened as of Tuesday 5 January 2027, at places where nothing has been kept,
  of a commitment named "Finances" on a schedule on the 25th of the month, kept from 1 January 2026,
  whose days take a tick; its one row, which is waiting, is ticked; and a look-back is asked for at
  "Finances" through a commitments screen opened at those places as of Sunday 31 January 2027
- **THEN** its calendar for December 2026 reads out "to Tue 5 Jan" on 25 December 2026
- **AND** its calendar for January 2027 reads out "kept" and "from Fri 25 Dec" on 5 January 2027
- **AND** a look-back at a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday,
  kept from 1 August 2026, whose due day on Monday 31 August 2026 is shifted to Tuesday 1 September 2026,
  as of that Monday, reads out "to Tue 1 Sep" on 31 August 2026

### Requirement: A month calendar says a day read out aloud in its own words and then what they leave out

A month calendar SHALL say each day it reads out in words to be read aloud: the words it says that day in
and then, each after a comma and a single space and in this order, what the read-out says and those words
do not: the number, the sum, "due today" or where a moved due day went; the reason or the note; and where
a moved due day came from. It SHALL say neither the day nor its outcome a second time, and SHALL say a
reason and a note whole. A day it does not read out it SHALL say in its own words alone.

#### Scenario: a month calendar says a day read out aloud as its own words and then what they leave out

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, kept on 2 March 2026 and
  declined on 4 March 2026 with the reason "Sore knee", as of Saturday 14 March 2026
- **THEN** its calendar for March 2026 says those days aloud "2 March 2026, kept" and "4 March 2026,
  declined, Sore knee", and today "14 March 2026, today, due today"
- **AND** it says 16 March 2026 aloud "16 March 2026"
- **AND** a "Weight" holding 72 on 5 March 2026 says that day aloud "5 March 2026, kept, 72", a "Protein"
  with a target of 120 holding additions of 60 and 35 on 2 March 2026 "2 March 2026, missed, 95 of 120"
  and a "Journal" holding "Quiet day." on 2 March 2026 "2 March 2026, kept, Quiet day."

#### Scenario: a month calendar says a moved due day aloud with where it went, and the day it landed on with where it came from

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 August 2026, whose days take a tick, is taken on at a roster place and its due day on Monday
  31 August 2026 is shifted there to Tuesday 1 September 2026; a tick for it on Tuesday 1 September
  2026 is kept at a record place; and a look-back is asked for at "Gym" through a commitments screen
  opened at those places as of Sunday 6 September 2026
- **THEN** its calendar for August 2026 says 31 August 2026 aloud "31 August 2026, not due, to Tue 1 Sep"
- **AND** its calendar for September 2026 says 1 September 2026 aloud "1 September 2026, kept, from Mon
  31 Aug"

### Requirement: A look-back's read-outs are part of what it is

A look-back SHALL read its days out as the roster and the record stood when it was asked for, whatever
is kept, declined, shifted or changed afterwards. Two look-backs that read out any day differently SHALL
NOT be the same look-back, however alike their outcomes, their lines, their counts and their graphs, and
neither SHALL the two month calendars holding that day be the same.

#### Scenario: two look-backs that read out a day differently are not the same, and neither are their calendars

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, declined on 4 March 2026
  with the reason "Ill", as of 15 March 2026, and another at that commitment alike, declined on that day
  with the reason "Sore knee"
- **THEN** the two are not the same look-back, and their calendars for March 2026 are not the same
- **AND** two at a commitment named "Weight", one holding 72.5 on 4 March 2026 and one 73, say calendars
  for March 2026 that are not the same
- **AND** two at "Gym" both declined on that day with the reason "Ill" are the same

#### Scenario: a look-back goes on reading its days out as they stood when it was asked for

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, whose days take a tick, through a commitments screen
  opened as of Wednesday 4 March 2026, and its row on a day screen opened at the same places as of that
  day is then declined with the reason "Ill"
- **THEN** that look-back still reads out "due today" on 4 March 2026
- **AND** one asked for afresh at those places reads out "declined" and the reason "Ill" on it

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
