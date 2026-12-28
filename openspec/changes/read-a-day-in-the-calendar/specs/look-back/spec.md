## ADDED Requirements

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

## MODIFIED Requirements

### Requirement: A look-back says its months, its days and its fractions in the app's own words

A look-back SHALL say a month as that month's name and its year, and a day as the day of the month,
that month's name and the year, each part separated by a single space, but for the other day of a moved
due day, which a read-out says as the day screen does. The twelve month names SHALL
be this package's own English — January through December — and SHALL NOT follow the device's
language, region, locale or calendar preferences. A look-back SHALL say a fraction as the count of
days kept, a slash with no space on either side, and the count of days due.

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

### Requirement: A look-back says a week as the span of its days, in short month names

A look-back SHALL say a week as the span of its seven days. Where both ends fall in one calendar
month it SHALL say the two days separated by an en dash with no space either side, then that
month's name and the year. Where they fall in different months it SHALL say each end as its day and
that month's name, separated by an en dash with a single space either side, and the year once after
the second end — or, where the two ends fall in different years, each end's own year after its own
month. The month names on a week SHALL be the three-letter ones, "Jan" through "Dec", and only
a week and the other day of a moved due day SHALL say a month short. They SHALL be this
package's own English and SHALL NOT follow the device's language, region, locale or calendar preferences.

#### Scenario: a look-back says a week inside one month as its two days, that month's short name and the year

- **WHEN** a look-back is asked for at a commitment on a schedule of three times a week, kept from
  1 September 2026, whose days take a tick, as of 13 September 2026
- **THEN** its newest line says the week "7–13 Sep 2026"

#### Scenario: a look-back says a week across two months as each end's day and short month, and the year once

- **WHEN** a look-back is asked for at a commitment on a schedule of three times a week, kept from
  1 September 2026, whose days take a tick, as of 13 September 2026
- **THEN** its oldest line says the week "31 Aug – 6 Sep 2026"

#### Scenario: a look-back says a week across two years as each end's day, short month and year

- **WHEN** a look-back is asked for at a commitment on a schedule of three times a week, kept from
  29 December 2025, whose days take a tick, as of 4 January 2026
- **THEN** its one line says the week "29 Dec 2025 – 4 Jan 2026"

### Requirement: A look-back counts a shifted due day where it landed, and the day it came from not at all

A look-back SHALL count the day a shift of the commitment put a due day on as due, in the month that
day falls in, and as kept where the history keeps the commitment on it, and SHALL NOT count the day
the shift took that due day from as due. On a weekday set or a day of the month, a month a due day
is shifted into SHALL count it beside its own due days, and the month it left SHALL count one due day
fewer, however few that leaves. On every N days, every due day after the shift SHALL be counted
where the count running on from the day it landed puts it, in whichever month that falls. A
look-back SHALL say a shift itself in its two days' read-outs alone. A due day shifted again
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
