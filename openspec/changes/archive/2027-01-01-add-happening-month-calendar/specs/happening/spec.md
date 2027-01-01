## ADDED Requirements

### Requirement: A happening's look-back says a month calendar for each month it counts

A happening's look-back SHALL say one month calendar for each month line it says, in the lines' order, a
month holding no occurrence included, whether or not the happening is stopped. Each SHALL name its month as
its line does. It SHALL say every day of that month once, in rows of seven running Monday through Sunday,
each day in its own weekday's place, a place outside the month holding no day and no row holding none.

#### Scenario: a happening's look-back says a month calendar for each month it counts, one with no occurrence among them

- **WHEN** a happening named "Kopfweh" is held, and occurrences of it are noted on 14 July 2026 at 18:00, on
  12 August 2026 at 09:00 and on 2 October 2026 at 18:40, each with no note; and a commitments screen opened
  as of 3 October 2026 is asked for a look-back at it
- **THEN** its month calendars name October 2026, September 2026, August 2026 and July 2026, in that order
- **AND** its calendar for September 2026 says thirty days and an occurrence on none of them
- **AND** once "Kopfweh" is stopped through that screen, a look-back asked for at it says the same four

#### Scenario: a happening's month calendar says every day of its month in the place of its weekday, Monday first

- **WHEN** a happening named "Kopfweh" is held, and one occurrence of it is noted on 12 August 2026 at 09:00
  with no note; and a commitments screen opened as of 3 October 2026 is asked for a look-back at it
- **THEN** its calendar for October 2026 says thirty-one days in five rows, 1 October 2026 in the fourth
  place of the first row after three holding no day, and 31 October 2026 in the sixth place of the fifth
  with no day after it
- **AND** its calendar for August 2026 says thirty-one days in six rows, 1 August 2026 in the sixth place of
  the first and 31 August 2026 in the first place of the sixth, the only day of that row

### Requirement: A happening's month calendar says how many times the happening came on each day

On each of its days a happening's month calendar SHALL say how many occurrences its look-back says on that
day, each alike one counted once for every time it is held, and SHALL say none on a day it says no
occurrence on, an occurrence of another happening there included. These counts SHALL add up to the count
that month's line says. A happening's month calendar SHALL say no outcome on any day: none is kept, missed,
declined or not due.

#### Scenario: a happening's month calendar says how many times the happening came on each day

- **WHEN** happenings named "Augenmigräne" and "Kopfweh" are held; occurrences of "Kopfweh" are noted on 2, 5
  and 19 October 2026, one on each, on 8 and 25 October 2026, two on each, at 07:15 and at 18:40, and on
  10 October 2026, three, all three with no time and no note; one of "Augenmigräne" is noted on 6 October
  2026; and a commitments screen opened as of 25 October 2026 is asked for a look-back at "Kopfweh"
- **THEN** its calendar for October 2026 says one on 2, 5 and 19 October, two on 8 and 25 October and three on
  10 October 2026
- **AND** it says none on any other day, 6 October 2026 among them
- **AND** that month's line says "10 times"

### Requirement: A happening's month calendar says which of its days are still to come

A happening's month calendar SHALL say which day is today, the day the screen holds, and no other. It SHALL
say a day as **still to come** where that day is after today and holds no occurrence the look-back says, and
SHALL say no other day so: neither a day before the earliest occurrence nor a day after today that holds an
occurrence. Days away SHALL change nothing it says.

#### Scenario: a happening's month calendar says the days after today as still to come, and none before the earliest occurrence

- **WHEN** a happening named "Kopfweh" is held, and one occurrence of it is noted on 14 July 2026 at 18:00
  with no note; and a commitments screen opened as of 20 July 2026 is asked for a look-back at it
- **THEN** its calendar for July 2026 says each day from 21 through 31 July 2026 still to come
- **AND** it says no day from 1 through 20 July 2026 still to come, and 20 July 2026 alone as today
- **AND** one asked for through a commitments screen opened as of 1 August 2026 at that place says no day of
  July 2026 still to come and none of them as today, and each day from 2 through 31 August 2026 still to come

#### Scenario: a day after today that holds an occurrence is not still to come in a happening's month calendar

- **WHEN** a happening named "Kopfweh" is held, and occurrences of it are noted on 20 October 2026 and on
  4 November 2026, each at 09:00 with no note; and a commitments screen opened as of 31 October 2026 is asked
  for a look-back at it
- **THEN** its calendar for November 2026 says one on 4 November 2026 and does not say that day still to come
- **AND** it says each of the other twenty-nine days of November 2026 still to come, and none as today

#### Scenario: days away change nothing a happening's month calendar says

- **WHEN** a happening named "Kopfweh" is held, and one occurrence of it is noted on Tuesday 13 October 2026
  at 09:00 with no note; a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 October 2026, whose days take a tick, is taken on at a roster place; days away from Monday 12 through
  Sunday 18 October 2026 are said over it through a commitments screen opened at those places as of that
  Monday; and a commitments screen opened at those places as of Thursday 15 October 2026 is asked for a
  look-back at "Kopfweh"
- **THEN** its calendar for October 2026 says one on 13 October 2026, and says each day from 16 through
  31 October 2026 still to come and no other
- **AND** that look-back is the same as one asked for through a commitments screen opened as of that Thursday
  at that happening place and at a roster place holding nothing

### Requirement: A happening's month calendar reads out the occurrences of a day, earliest first

A happening's month calendar SHALL **read out** each day its look-back says an occurrence on, a day after
today included, and SHALL read out no other day. A read-out SHALL say its day as a look-back says a day, and
every occurrence of that happening on that day and no other: each with its time said as the look-back says
it, and its note exactly as held, every line break kept and nothing left out, or no note. It SHALL say those
with a time first, the earliest time first, and then those with no time, whatever order the look-back lists
them in. Those whose times are alike, and those with no time, SHALL each stand in the order noted.

#### Scenario: a happening's month calendar reads out a day's occurrences earliest first, those with no time last

- **WHEN** a happening named "Kopfweh" is held, and occurrences of it are noted on 8 October 2026, in this
  order: with no time and the note "first", at 18:40 with the note "Behind the left eye", at 07:15 with the
  note "Woke up with it.", at 18:40 with the note "links", and with no time and no note; and a commitments
  screen opened as of 25 October 2026 is asked for a look-back at it
- **THEN** its calendar for October 2026 reads out "8 October 2026" and five occurrences on that day, in this
  order: "07:15" with "Woke up with it.", "18:40" with "Behind the left eye", "18:40" with "links", "no time"
  with "first", and "no time" with no note
- **AND** the look-back lists the same five in this order: "18:40" with "links", "18:40" with "Behind the left
  eye", "07:15" with "Woke up with it.", "no time" with no note, and "no time" with "first"

#### Scenario: a happening's month calendar reads out an occurrence's note whole, every line break kept

- **WHEN** a happening named "Kopfweh" is held, and one occurrence of it is noted on 8 October 2026 at 07:15
  with a note of five lines, "One." through "Five."; and a commitments screen opened as of 25 October 2026 is
  asked for a look-back at it
- **THEN** its calendar for October 2026 reads out on that day one occurrence, at "07:15", with that note, all
  five lines of it

#### Scenario: a happening's month calendar reads out the days the happening came on and no other, one after today included

- **WHEN** happenings named "Augenmigräne" and "Kopfweh" are held; occurrences of "Kopfweh" are noted on
  2 October 2026 at 18:40 and on 20 October 2026 at 09:00, and one of "Augenmigräne" on 1 October 2026 at
  09:00, each with no note; and a commitments screen opened as of 3 October 2026 is asked for a look-back at
  "Kopfweh"
- **THEN** its calendar for October 2026 reads out one occurrence on 2 October 2026, at "18:40", and one on
  20 October 2026, at "09:00"
- **AND** it reads out nothing on any other day of that month, 1 October 2026 and 3 October 2026 among them

### Requirement: A happening's month calendar says a day in words, and aloud with what it reads out

A happening's month calendar SHALL say each of its days in words: the day as a look-back says a day; then, on
today, a comma, a single space and the word "today"; then, where the happening came on it, a comma, a single
space and how many times, said as a month line says its count. It SHALL say nothing in the place of any part
that does not hold, and no word for a day still to come. It SHALL say each day it reads out in words to be
read aloud: those words, and then, in the read-out's order, each occurrence's time and, where it holds one,
its whole note, each after a comma and a single space. A day it does not read out it SHALL say aloud in its
own words alone.

#### Scenario: a happening's month calendar says a day in words as its date, whether it is today, and how many times it came

- **WHEN** a happening named "Kopfweh" is held, and occurrences of it are noted on 2 October 2026 at 07:15 and
  at 18:40, and on 3 October 2026 at 09:00, each with no note; and a commitments screen opened as of 3 October
  2026 is asked for a look-back at it
- **THEN** its calendar for October 2026 says those days "2 October 2026, 2 times" and "3 October 2026, today,
  1 time"
- **AND** it says "1 October 2026" on the day before them and "4 October 2026" on the day after
- **AND** one asked for through a commitments screen opened as of 4 October 2026 at that place says "3 October
  2026, 1 time" and "4 October 2026, today"

#### Scenario: a happening's month calendar says a day read out aloud with each occurrence's time and note

- **WHEN** a happening named "Kopfweh" is held, and occurrences of it are noted on 8 October 2026, in this
  order: with no time and the note "links", at 18:40 with no note, and at 07:15 with the note "Woke up with
  it"; and a commitments screen opened as of 25 October 2026 is asked for a look-back at it
- **THEN** its calendar for October 2026 says that day aloud "8 October 2026, 3 times, 07:15, Woke up with it,
  18:40, no time, links"
- **AND** it says 9 October 2026 aloud "9 October 2026", and 25 October 2026 "25 October 2026, today"

### Requirement: A happening's month calendars are part of what its look-back is

Two month calendars of a happening SHALL NOT be the same where they say any day differently, however alike
their months and their lines: a different number of occurrences on it, a different read-out, or a different
answer to whether it is today or still to come. Two look-backs at a happening holding calendars that differ
SHALL NOT be the same look-back.

#### Scenario: two of a happening's month calendars that say a day differently are not the same, however alike their lines

- **WHEN** a happening named "Kopfweh" is held at each of three happening places, its occurrences noted at
  09:00 on 3 and 5 October 2026 at the first, at 09:00 on 3 and 6 October 2026 at the second, and at 09:00 on
  3 and 5 October 2026 at the third, where the one on 5 October alone holds the note "links"; and a
  commitments screen opened at each as of 10 October 2026 is asked for a look-back at it
- **THEN** each of the three says one month line, "October 2026" saying "2 times"
- **AND** no two of the three calendars for October 2026 are the same, and no two of the three look-backs are
- **AND** one asked for at the first place as of 11 October 2026 says a calendar for October 2026 that is not
  the same as the one as of 10 October 2026, and one asked for there again as of 10 October 2026 says the same

## MODIFIED Requirements

### Requirement: A happening's look-back with nothing noted says its name and nothing else

Where its happening place holds no occurrence of a happening, that happening's look-back SHALL say
the happening's name, and SHALL say no occurrence, no count, no month line, no month calendar and no
day it counts since. It SHALL say the same where every occurrence of the happening has been taken
back, and the occurrences of another happening SHALL NOT change it.

#### Scenario: a happening's look-back with nothing noted says its name and nothing else

- **WHEN** happenings named "Augenmigräne" and "Kopfweh" are held, and one occurrence of
  "Augenmigräne" is noted on 1 October 2026 at 09:00 with no note; and a commitments screen opened
  as of 3 October 2026 is asked for a look-back at "Kopfweh"
- **THEN** it says the name "Kopfweh"
- **AND** it says no occurrence, no count, no month line, no month calendar and no day it counts since
- **AND** a look-back at "Augenmigräne" once its one occurrence has been taken back says the same
