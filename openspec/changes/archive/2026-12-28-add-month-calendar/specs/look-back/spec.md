## ADDED Requirements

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

### Requirement: A month calendar holds the month line of its month and the week lines that stand in it

Every line a look-back says SHALL be held by exactly one of its month calendars, and one holding no line
SHALL still be said. A month line SHALL be held by the calendar of its own month. A week line SHALL be
held by the calendar of the month its **last counted day** falls in: the last day of that week that the
look-back counts and an era running on a weekly quota holds or, where there is none, the last of its days
the look-back says in weeks. A calendar SHALL say its month line first and then its week lines, newest
week first, and a look-back's lines SHALL run in that order through its calendars, newest month first.

#### Scenario: a week two months share stands in the month its last counted day falls in, and is said once

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule of three times a week,
  kept from 1 January 2026, whose days take a tick, kept on no day at all, as of 5 March 2026
- **THEN** its calendar for March 2026 holds the weeks "2–8 Mar 2026" and "23 Feb – 1 Mar 2026", in that
  order
- **AND** the one for February 2026 holds the weeks "16–22 Feb 2026", "9–15 Feb 2026", "2–8 Feb 2026" and
  "26 Jan – 1 Feb 2026", in that order
- **AND** as of Saturday 28 February 2026, the last day of that month, the newest week line its calendar
  for February 2026 holds is the running week "23 Feb – 1 Mar 2026", and no calendar names March 2026
- **AND** as of Sunday 1 March 2026 its calendar for March 2026 holds that week alone, and the newest week
  line the one for February 2026 holds is "16–22 Feb 2026"

#### Scenario: a month a weekday set and a weekly quota share holds its month line and its week lines

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule of three times a week from 23 February 2026 until 3 March 2026 and
  whose newest runs on a schedule listing Monday, Wednesday and Saturday from 4 March 2026, kept on
  2 March 2026 and on 7 and 9 March 2026, and declined on 4 March 2026, as of 15 March 2026
- **THEN** its calendar for March 2026 holds the month line saying "2/5" and "1 declined" and the weeks
  "2–8 Mar 2026" saying "1/1" and "23 Feb – 1 Mar 2026" saying "0/3", in that order
- **AND** that calendar says 7 and 9 March 2026 kept, 4 March 2026 declined and 11 and 14 March 2026
  missed, the five days its month line counts, and 2 March 2026 kept, which its week line counts
- **AND** its calendar for February 2026 is said and holds no line

#### Scenario: a week a gap cuts short stands in the month of its last counted day, and a week a gap fills in the month of its last day

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule of three times a week from 16 February 2026 until Saturday 28 February
  2026 and whose newest runs on that schedule from Wednesday 8 April 2026, kept on no day at all, as of
  12 April 2026
- **THEN** its calendar for April 2026 holds the weeks "6–12 Apr 2026" saying "0/2" and "30 Mar – 5 Apr
  2026" saying "0/0"
- **AND** the one for March 2026 holds the weeks "23–29 Mar 2026", "16–22 Mar 2026", "9–15 Mar 2026" and
  "2–8 Mar 2026", each saying "0/0"
- **AND** the one for February 2026 holds the weeks "23 Feb – 1 Mar 2026" and "16–22 Feb 2026", each saying
  "0/3"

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

## MODIFIED Requirements

### Requirement: A look-back says nothing where one era gives way to the next

A look-back SHALL say nothing at all wherever one era of its chain gives way to the next. Its lines
SHALL be month lines and week lines only, running in the order its month calendars hold them,
unbroken across every boundary, with no line and no mark between the lines either side of it. A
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
  15 March 2026, says exactly the month March 2026, the weeks "9–15 Mar 2026" and "2–8 Mar 2026" and
  the months February 2026 and January 2026, in that order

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

### Requirement: A weekly quota era's look-back counts each week's kept days out of what the week owes

A tick commitment's look-back SHALL say one line for each week holding a day it counts against an
era running on a weekly quota, newest week first, leaving no such week between the newest and the
oldest out. A week SHALL be a Monday through the following Sunday, and its line SHALL say that
whole span whatever days are counted. Each week's line SHALL say a **fraction**: the days of that
week it counts kept against any era running on a weekly quota, out of what that week owes, as *A
week a weekly quota era holds owes its quota in proportion to the days held* says, which SHALL
neither cap the days kept nor be a percentage.

#### Scenario: a look-back says a week's kept days out of its quota

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule of three times a
  week, kept from 23 February 2026, whose days take a tick, kept on 9 March 2026 and 11 March 2026
  and on no other day, as of 15 March 2026
- **THEN** the line for the week of 9 March 2026 says "9–15 Mar 2026" and the fraction "2/3"

#### Scenario: a look-back says its weeks newest first, and leaves none between out

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule of three times a
  week, kept from 23 February 2026, whose days take a tick, kept on no day at all, as of 15 March
  2026
- **THEN** its lines are the weeks "9–15 Mar 2026", "2–8 Mar 2026" and "23 Feb – 1 Mar 2026", in
  that order
- **AND** each of them says the fraction "0/3"

#### Scenario: a look-back counts the week in progress against the whole quota

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule of three times a
  week, kept from 1 January 2026, whose days take a tick, kept on 9 March 2026 and on no other day,
  as of 11 March 2026
- **THEN** its newest line is the week "9–15 Mar 2026", saying the fraction "1/3"
- **AND** it says no line for the week after it

#### Scenario: a look-back counts the week a commitment is kept from against its part of the quota

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule of three times a
  week, kept from 1 January 2026, whose days take a tick, kept on 2 January 2026 and on no other
  day, as of 15 March 2026
- **THEN** its oldest line is the week "29 Dec 2025 – 4 Jan 2026", saying the fraction "1/2"
- **AND** it says no line for the week before it

#### Scenario: a look-back says a week kept past its quota as the days kept, uncapped

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule of three times a
  week, kept from 23 February 2026, whose days take a tick, kept on 9, 10, 11 and 12 March 2026 and
  on no other day, as of 15 March 2026
- **THEN** the line for the week "9–15 Mar 2026" says the fraction "4/3"

#### Scenario: a stopped quota commitment's look-back counts its last week through the day it was kept until

- **WHEN** a look-back is asked for at a commitment named "Gym" on a schedule of three times a
  week, kept from 1 January 2026 and kept until 3 March 2026, whose days take a tick, kept on 2
  March 2026 and on 4 March 2026 and on no other day, as of 15 March 2026
- **THEN** its newest line is the week "2–8 Mar 2026", saying the fraction "1/1"
- **AND** it says no line for the week after it

#### Scenario: a look-back says a weekday era's months and a quota era's weeks, each in its own unit

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule of three times a week from 23 February 2026 until 3 March 2026 and
  whose newest runs on a schedule listing Monday, Wednesday and Saturday from 4 March 2026, kept on
  23, 25 and 27 February 2026, on 2 March 2026 and on 4, 7 and 9 March 2026, as of 15 March 2026
- **THEN** its lines are, in order, the month "March 2026" saying "3/5", the week "2–8 Mar 2026"
  saying "1/1" and the week "23 Feb – 1 Mar 2026" saying "3/3"

#### Scenario: a week two quota eras share says its kept days out of both eras' parts of their quotas

- **WHEN** a look-back is asked for at a commitment named "Gym" whose days take a tick, whose
  earlier era ran on a schedule of three times a week from 23 February 2026 until 3 March 2026 and
  whose newest runs on a schedule of five times a week from 4 March 2026, kept on 2 March 2026 and
  5 March 2026, as of 8 March 2026
- **THEN** the week "2–8 Mar 2026" is said once and says the fraction "2/4"
- **AND** the week "23 Feb – 1 Mar 2026" says the fraction "0/3"
