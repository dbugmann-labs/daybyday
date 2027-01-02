# week Specification

## Purpose
Describes the Week screen, where a person sees how a whole week went: every commitment against the seven
days of one week, each day kept, missed, declined, not due or still to come. It is a screen for looking and
enters nothing.

## Requirements

### Requirement: A week screen shows one week, its seven days by letter and date

A **week screen** SHALL be opened on a today, over a record place and a roster place, and SHALL show one
week, Monday through Sunday. It SHALL say that week in words as the span of its days, and SHALL say
each of its seven days, Monday first, by its letter, "M", "T", "W", "T", "F", "S" and "S", and by its date.
It SHALL mark the today it was last handed and no other day. A day of the week that lies past either end of
the supported calendar SHALL keep its letter and hold no date, and the week SHALL then be said from the
first through the last of its days that hold one.

#### Scenario: a week screen says its week in words, and each day by its letter and its date

- **WHEN** a week screen is opened as of Thursday 24 December 2026, at places where nothing has been kept
- **THEN** it says its week as "21–27 Dec 2026", and its days, in order, as M 21, T 22, W 23, T 24, F 25,
  S 26 and S 27 December 2026
- **AND** it marks 24 December 2026 as today, and no other day
- **AND** one opened as of Friday 1 January 2027 says "28 Dec 2026 – 3 Jan 2027", its first day on
  28 December 2026 and its last on 3 January 2027

#### Scenario: a week at either end of the calendar holds seven letters, and no date past that end

- **WHEN** a week screen is opened as of Saturday 1 January 1583, at places where nothing has been kept
- **THEN** it says its week as "1–2 Jan 1583", says the seven letters, holds no date on the first five days,
  and holds 1 and 2 January 1583 on the last two
- **AND** one opened as of Friday 31 December 9999 says "27–31 Dec 9999" and holds no date on the last two
- **AND** neither offers another week

### Requirement: A week screen says of each day what the month calendar says of it

For each commitment with a row and each day of its week that is today or earlier, a week screen SHALL say
the **outcome** the month calendar of that commitment's look-back says on that day, whatever the
commitment's kind, and SHALL say none where that calendar says none. On every day later than today it SHALL
say no outcome, whatever the schedule names and whatever the record holds there. It SHALL say each such day
in the words that calendar says a day in, a day with no outcome being its date alone, with "today" where it
is today.

Of each day of its week, one later than today or in a month with no calendar yet included, it SHALL say
which way a due day went, or that none did, by the rule a month calendar says it by.

#### Scenario: the week says what the month calendar says of a shifted day, a declined one and one that waited

- **WHEN** "Gym", on a schedule listing Monday, Wednesday and Saturday, and "Contact lenses", on a schedule
  of every 14 days starting on Tuesday 25 August 2026, both kept from 25 August 2026 and taking a tick, are
  taken on at a roster place; Gym's due day on Monday 7 September 2026 is shifted to Tuesday 8 September
  2026; Gym is kept on that Tuesday and declined on Wednesday 9 September 2026; the waiting row of "Contact
  lenses" is ticked on a day screen opened at those places as of Thursday 10 September 2026; and a week
  screen is opened at them as of Sunday 13 September 2026
- **THEN** it says Gym kept on 8, declined on 9, missed on 12 and not due on 7, 10, 11 and 13 September 2026
- **AND** it says "Contact lenses" kept on 10 September 2026 and not due on every other day of that week
- **AND** on each of the seven days it says of each of the two what the month calendar of its look-back
  says, asked for through a commitments screen opened at those places as of that Sunday
- **AND** a week screen opened as of that Thursday, before that tick, says "Contact lenses" missed on 8 and
  not due on 10 September 2026, as that calendar does then

#### Scenario: the week says what the month calendar says of a week two rhythms share, one a gap cuts and one whose target changed

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding "Run", on a schedule
  listing Monday, Wednesday and Saturday from 1 August 2026 until Tuesday 8 September 2026 and on one listing
  Tuesday and Thursday from the day after, kept on 7 September 2026; "Journal", on a schedule listing every
  day, whose days take a note, kept from 1 August 2026 until Tuesday 8 September 2026 and again from Friday
  11 September 2026, holding a note on 7, 9 and 11 September 2026; and "Protein", on a schedule listing every
  day, whose days take a total, with a target of 120 from 1 August 2026 until Tuesday 8 September 2026 and of
  100 from the day after, holding 110 on 7 and 9 September and 90 on 10 September 2026
- **THEN** it says Run kept on 7, missed on 10 and not due on the other five days
- **AND** it says Journal kept on 7 and 11, missed on 8 and 12, and no outcome on 9, 10 and 13 September 2026
- **AND** it says Protein missed on 7, 8, 10, 11 and 12, kept on 9 and no outcome on 13 September 2026
- **AND** on each of the seven days it says of each of the three what the month calendar of its look-back
  says, asked for through a commitments screen opened at those places as of that Sunday

#### Scenario: the week says what the month calendar says of a weekly quota's part week, and of days away with and without a record

- **WHEN** "Yuno", on a schedule of five times a week, kept from Wednesday 9 September 2026, and "Creatine",
  on a schedule listing every day, kept from 1 August 2026, both taking a tick, are taken on at a roster
  place; days away from Tuesday 8 through Thursday 10 September 2026 are said over Creatine; ticks for
  Creatine on 7 and 9 and for Yuno on 9 and 11 September 2026 are then kept at a record place; and a week
  screen is opened at those places as of Sunday 13 September 2026
- **THEN** it says Yuno kept on 9 and 11, not due on 10, 12 and 13, and no outcome on 7 and 8 September 2026
- **AND** it says Creatine kept on 7 and 9, missed on 11 and 12, and no outcome on 8, 10 and 13 September 2026
- **AND** on each of the seven days it says of each of the two what the month calendar of its look-back
  says, asked for through a commitments screen opened at those places as of that Sunday

#### Scenario: a week screen says no outcome on a due today until it is kept or declined, and none on a day to come

- **WHEN** a week screen is opened as of Wednesday 9 September 2026 at places holding "Gym", on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 August 2026, whose days take a tick, the record holding
  a tick for it on Saturday 12 September 2026 and no other
- **THEN** it says 7 September 2026 missed, 8 September 2026 not due, and no outcome on 9 through 13 September
  2026
- **AND** alike, kept on 9 September 2026 it says that day kept, and declined on it, declined
- **AND** of "Protein", on a schedule listing every day, whose days take a total with a target of 120,
  holding an addition of 50 on 9 September 2026, it says no outcome on that day

#### Scenario: a week screen says a day in the words the month calendar says it in

- **WHEN** a week screen is opened as of Wednesday 9 September 2026 at places holding "Gym", on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 August 2026, whose days take a tick, kept on 7 September
  2026 and on no other day
- **THEN** it says the first four days of Gym's row as "7 September 2026, kept", "8 September 2026, not due",
  "9 September 2026, today" and "10 September 2026"

#### Scenario: the week says which way a due day went from a day, one to come included, as the month calendar does

- **WHEN** "Gym", on a schedule listing Monday, Wednesday and Saturday, kept from 1 August 2026 and taking a
  tick, is taken on at a roster place; its due days on Monday 7 and Saturday 12 September 2026 are shifted there
  to Tuesday 8 and Friday 11 September 2026; and a week screen is opened at that roster place and a record place
  where nothing has been kept as of Wednesday 9 September 2026
- **THEN** it says of 7 September 2026 that its due day went later, of 12 September 2026 that it went earlier, and
  of no other day that one went
- **AND** it says 7 September 2026 not due, and 12 September 2026 with no outcome, as "12 September 2026"
- **AND** on each of the seven days it says of Gym what the month calendar of its look-back says, asked for
  through a commitments screen opened at those places as of that Wednesday
- **AND** of "Contact lenses", on a schedule of every 14 days starting on that Monday, kept from that day, whose
  due day on it is shifted to that Wednesday and whose waiting row is ticked as of Friday 11 September 2026, a week
  screen opened as of that Friday says of 7 and of 9 September 2026 that its due day went later, and 11 September
  2026 kept, with none gone from it

#### Scenario: the week says which way a due day went from a day in a month that has no calendar yet

- **WHEN** "Gym", on a schedule listing Monday, Wednesday and Saturday, kept from 1 August 2026 and taking a
  tick, is taken on at a roster place; its due day on Saturday 3 October 2026 is shifted there to Friday 2 October
  2026; and a week screen is opened at that roster place and a record place where nothing has been kept as of
  Wednesday 30 September 2026
- **THEN** it says "28 Sep – 4 Oct 2026", and of 3 October 2026 that its due day went earlier, and of no other day
  that one went
- **AND** a look-back at Gym, asked for through a commitments screen opened at those places as of that Wednesday,
  says no month calendar for October 2026

#### Scenario: the week says no due day went from a day after the one a commitment was kept until

- **WHEN** "Gym", on a schedule listing Monday, Wednesday and Saturday, kept from 1 August 2026 and taking a
  tick, is taken on at a roster place; its due day on Saturday 12 September 2026 is shifted there to Friday
  11 September 2026; it is then stopped there as of the day it was kept until, Wednesday 9 September 2026; and a
  week screen is opened at that roster place and a record place where nothing has been kept as of that Wednesday
- **THEN** it holds a row for Gym, which says 7 September 2026 missed and of no day that a due day went from it

### Requirement: A week screen gives a row to each commitment a day of its week counts for

A week screen SHALL hold one row for each commitment on its roster, kept or stopped, whose look-back counts
at least one day of the week shown, today or earlier, and SHALL hold no row for any other: one kept from a
later day, one kept until a day before that week, one that days away hide on each of those days, and one
deleted. A commitment SHALL have one row in a week, also where its rhythm changed within it or it was
stopped and taken up again within it. A row SHALL say the name the roster now has for its commitment, in
every week.

#### Scenario: a commitment has a row only in a week that counts a day of it

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding seven commitments on a
  schedule listing every day, kept from 1 August 2026 where nothing else is said: "Gym", kept from Monday
  14 September 2026; "Run", kept from that Sunday; "Pool", kept until Sunday 6 September 2026; "Sauna", kept
  until Monday 7 September 2026; "Walk", with days away from 7 through 13 September 2026; "Swim", with days
  away from 7 through 12 September 2026; and "Bike", since deleted
- **THEN** it holds a row for Run, Sauna and Swim, and for no other
- **AND** paged to the week before, it holds a row for Pool, Sauna, Walk and Swim, and for no other

#### Scenario: a commitment stands once in a week its rhythm changed in or it was stopped and taken up again in, under its present name

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding "Run", kept from 1 August
  2026 and given another rhythm as of Wednesday 9 September 2026, then renamed "Jog"; and "Journal", on a
  schedule listing every day, kept from 1 August 2026 until Tuesday 8 September 2026 and again from Friday
  11 September 2026
- **THEN** it holds two rows, "Jog" and "Journal"
- **AND** paged to the week before, it holds the same two, by the same names

### Requirement: A week screen draws its rows in the day screen's groups and order

A week screen SHALL hold its rows in groups: each row under the category the day screen shows its commitment
under on the last day of that week, today or earlier, that its look-back counts. It SHALL hold no group
without a row, and the group of the rows under no category SHALL come last. Groups and rows SHALL stand in
the order the day screen draws them in on the last day of that week, or on today where today is earlier; a
commitment not kept on that day, or away on it, SHALL be taken in at the place the roster holds it.

#### Scenario: a week screen's groups and rows stand in the day screen's order, those under no category last

- **WHEN** a roster place takes on, in this order and on a schedule listing every day, "Zinc" under
  "Supplements", kept from Monday 21 September 2026; "Sweep" under no category; "Gym" under "Sport";
  "Creatine" under "Supplements"; and "Run" under "Sport", the last four kept from 1 August 2026; and a week
  screen is opened at it as of Sunday 13 September 2026
- **THEN** its groups are "Supplements" holding Creatine, "Sport" holding Gym and Run, and one under no
  category holding Sweep, in that order
- **AND** a day screen opened at those places as of that day draws those groups and those rows in that order

#### Scenario: a commitment stands in the group the day screen shows it in on the last day of the week it was kept on

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding, each kept from 1 August
  2026 on a schedule listing every day, "Gym" under "Sport", given another rhythm under "Body" as of Wednesday
  9 September 2026; "Run" under "Sport", kept until Tuesday 8 September 2026; and "Yoga", put under "Body"
  from "Sport" with no other change
- **THEN** it holds Gym and Yoga under "Body", and Run under "Sport"
- **AND** paged to the week before, it holds Gym and Run under "Sport", and Yoga under "Body"

### Requirement: A weekly quota's row says its figure of the week shown

A week screen SHALL say a **figure** on the row of a commitment that a weekly quota holds on a day of the
week shown its look-back counts, whatever the commitment's kind: the days of that week, through today, on
which it was kept while a weekly quota held them, a solidus, and what that week owes, in proportion to the
days a weekly quota holds, days to come included. It SHALL say more days kept than are owed as they are. It
SHALL say no figure on any other row.

#### Scenario: a weekly quota's row says the days kept out of what the week owes

- **WHEN** a week screen is opened as of Tuesday 8 September 2026 at places holding "Yuno", on a schedule of
  five times a week, kept from 1 August 2026, whose days take a tick, kept on each day from Monday 24 through
  Sunday 30 August, on 31 August, on 1, 3 and 4 September and on Monday 7 September 2026, the record holding
  a tick for it on Thursday 10 September 2026 as well
- **THEN** its row says the figure "1/5"; paged to the week before, "4/5"; and to the one before that, "7/5"
- **AND** the row of "Weight", on a schedule of three times a week, kept from 1 August 2026, whose days take
  a number, holding 72.5 on 7 September 2026, says "1/3"

#### Scenario: a part week's figure is out of the part it owes, and a row no weekly quota holds says none

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding, each taking a tick,
  "Yuno", on a schedule of five times a week, kept from Wednesday 9 September 2026 and on 9 and 11 September
  2026; "Swim", on a schedule of three times a week from 1 August 2026 until Tuesday 8 September 2026 and on
  one listing Monday, Wednesday and Saturday from the day after, kept on 7 and 9 September 2026; and "Gym", on
  a schedule listing Monday, Wednesday and Saturday, kept from 1 August 2026 and on 7 September 2026
- **THEN** Yuno's row says "2/4", Swim's says "1/1" and Gym's says no figure
- **AND** with days away over Yuno from Saturday 12 through Sunday 13 September 2026, its row says "2/2"
- **AND** paged to the week before, Swim's row says "0/3"

### Requirement: A week screen answers the week on either side whole, before it is paged there

A week screen SHALL answer the week before the one shown and the week after it, each where it offers it and
none where it does not. It SHALL answer such a week exactly as it would show it once paged there: its words,
its days, its groups and rows, its happening lines, and every outcome, count and figure on them, with nothing
left to be read or added later. Being asked for either SHALL change nothing about the screen.

#### Scenario: the week on either side is answered whole, and paging there shows that same week

- **WHEN** a week screen opened as of Sunday 13 September 2026, at places holding "Gym", on a schedule listing
  Monday, Wednesday and Saturday, and "Yuno", on a schedule of five times a week, both kept from 1 August 2026,
  Gym kept on 24 August and 7 September 2026 and Yuno on 25 August and 8 September 2026, is paged to the week
  before
- **THEN** the week it answers before that one says "24–30 Aug 2026", with Gym kept on 24 and missed on 26 and
  29 August 2026 and Yuno's figure "1/5"
- **AND** the week it answers after it says "7–13 Sep 2026", with Gym kept on 7 September 2026 and Yuno's
  figure "1/5"
- **AND** it still shows "31 Aug – 6 Sep 2026"
- **AND** paged before, it shows the first of the two, equal in every part to what it answered, and paged
  after twice, the second

#### Scenario: the week on either side is answered with its happening lines, before it is paged there

- **WHEN** a week screen opened as of Sunday 13 September 2026, at places holding no commitment and "Kopfweh", noted
  twice on Tuesday 25 August 2026 and once on Tuesday 8 September 2026, is paged to the week before
- **THEN** the week it answers before that one holds a happening line for Kopfweh that says two on 25 August 2026,
  and the week it answers after it one that says one on 8 September 2026
- **AND** the week it shows holds no happening line
- **AND** paged before, it shows the first of the two, equal in every part to what it answered

### Requirement: A week screen keeps its week when returned to, and stands on the present week on a later day

Told that a person has returned to it, a week screen SHALL read its places again and go on showing the week
it shows, with what they then hold. Told that the app is shown on a day, it SHALL take that day as its
today and read its places again; it SHALL then show the present week where that day is later than its last
today or where the week shown would be after the present one, and otherwise the week it showed. Asked for the
present week, it SHALL show it, and SHALL be left as it was where it shows it already.

#### Scenario: a week screen returned to keeps its week and says what has been kept since

- **WHEN** a week screen opened as of Sunday 13 September 2026, at places holding "Gym", "Run" and "Pool", each
  on a schedule listing every day, kept from 1 August 2026 and taking a tick, is paged to the week before; a
  day screen opened at those places ticks Gym on Saturday 5 September 2026; Run is deleted at the roster place
  and "Pool" renamed "Swim" there; and the week screen is then returned to
- **THEN** it says "31 Aug – 6 Sep 2026" and holds rows for Gym and Swim alone, Gym kept on 5 September 2026
- **AND** paged before and after again just before it was returned to, it still said Gym missed on that day and
  held rows for Gym, Run and Pool

#### Scenario: a week screen returned to after its earliest commitment was deleted keeps its week and offers only the one after

- **WHEN** a week screen opened as of Sunday 13 September 2026, at places holding "Pool", kept from Monday
  3 August 2026, and "Gym", kept from Tuesday 1 September 2026, is paged back to "3–9 Aug 2026"; Pool is deleted
  at the roster place; and the week screen is then returned to
- **THEN** it says "3–9 Aug 2026", holds no row, offers no week before and offers the week after

#### Scenario: a week screen shown again on the same day keeps its week, and on a later day stands on the present one

- **WHEN** a week screen opened as of Sunday 13 September 2026, at places holding "Gym", on a schedule listing
  every day, kept from 1 August 2026, is paged to the week before and shown again as of that Sunday
- **THEN** it says "31 Aug – 6 Sep 2026"
- **AND** shown again as of Monday 14 September 2026, it says "14–20 Sep 2026", marks 14 September 2026 as
  today, and offers no week after
- **AND** shown then as of Sunday 13 September 2026, a day before the one it held, it says "7–13 Sep 2026" and
  offers no week after

#### Scenario: a week screen asked for the present week shows it, and stays where it shows it already

- **WHEN** a week screen opened as of Sunday 13 September 2026, at a roster place holding "Gym", kept from
  1 August 2026, is paged before three times and asked for the present week
- **THEN** it says "7–13 Sep 2026" and offers no week after
- **AND** asked for it again it says the same

#### Scenario: a week screen returned to says what has happened since, and keeps its week once nothing is left in it

- **WHEN** a week screen opened as of Sunday 13 September 2026, at places holding no commitment and "Kopfweh", noted on
  Tuesday 1 September 2026, is paged to the week before; a day screen opened at those places notes Kopfweh on Thursday
  3 September 2026; Kopfweh is renamed "Migräne" at the happening place; and the week screen is then returned to
- **THEN** it says "31 Aug – 6 Sep 2026" and holds one happening line, "Migräne", which says one on 1 and one on
  3 September 2026
- **AND** paged after and before again just before it was returned to, it still said "Kopfweh", with one on
  1 September 2026 and none on 3 September 2026
- **AND** once both occurrences are taken back and it is returned to, it says "31 Aug – 6 Sep 2026", holds no happening
  line, offers no week before and offers the week after

### Requirement: A week screen that cannot read its record or its roster says which, and shows no row

A week screen SHALL say of its record and of its roster each whether it can be read and, where it cannot,
whether a later version wrote it, in the terms a day screen says so in. Where either cannot be read, it SHALL
hold no row in any week, SHALL offer a week before the one shown for an occurrence alone, and SHALL still say
the week and its days. While a restore in progress stands beside its record place it SHALL say that neither
can be read, and while a save in progress does, that its record cannot. It SHALL say that a copy can be
restored exactly where one of the two, or its happenings, cannot be read for a cause other than a later
version. Returned to once both can be read, it SHALL show its rows.

#### Scenario: a week screen that cannot read its record or its roster says which, as the day screen does, and shows no row

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at a roster place holding "Gym", on a schedule
  listing every day, kept from 1 August 2026, and a record place holding a run of bytes that is not a record
- **THEN** it says its record cannot be read and its roster is kept, holds no row, says "7–13 Sep 2026" and
  offers no week before, and says that a copy can be restored
- **AND** where the record place holds a record written by a later version instead, it says that of its record,
  holds no row, and does not say that a copy can be restored
- **AND** with a record that can be read and a roster place holding, in turn, such bytes and a roster written by
  a later version, it says of its roster what a day screen opened at those places says of it, and holds no row
- **AND** once both places can be read and it is returned to, it holds a row for Gym and offers the week before

#### Scenario: a week screen shows no row while a restore or a save left unfinished stands beside its record

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding "Gym", kept from 1 August
  2026, while a restore in progress that cannot be read stands beside the record place
- **THEN** it says its record cannot be read and its roster is not kept, and holds no row
- **AND** with a save in progress that cannot be read there instead, it says its record cannot be read and its
  roster is kept, and holds no row
- **AND** a day screen opened at those places says the same of both, each time

### Requirement: A week screen writes nothing

A week screen SHALL write nothing at any place and SHALL make no file where there is none, whatever it is
asked, whatever it reads and whatever it cannot read. It SHALL take on no commitment where its roster holds
none, SHALL leave a record or a roster in an earlier form in that form, and SHALL leave a save in progress or
a restore in progress standing exactly as it stood.

#### Scenario: a week screen leaves every place byte for byte as it was, one it cannot read among them

- **WHEN** a week screen is opened at a record place and a roster place in one directory, paged before and
  after, asked for the present week, returned to, and shown on the same day and on a later one, in turn where
  both places can be read; where the record place holds a run of bytes that is not a record; where the roster
  place does not hold a roster; where the roster was written in an earlier form; and where a save in progress
  and a restore in progress stand beside them
- **THEN** each time the directory holds the same files as before, each byte for byte as it was
- **AND** where neither place holds anything, no file and no directory has been made there

### Requirement: A week screen says its week as the span of its days, in short month names

A week screen SHALL say its week from the first through the last of its days that hold a date. Where both
fall in one calendar month it SHALL say the two days separated by an en dash with no space either side,
then that month's name and the year. Where they fall in different months it SHALL say each end as its day
and that month's name, separated by an en dash with a single space either side, and the year once after
the second end — or, where the two ends fall in different years, each end's own year after its own month.
The month names SHALL be the three-letter ones, "Jan" through "Dec", this package's own English, and SHALL
NOT follow the device's language, region, locale or calendar preferences.

#### Scenario: a week screen says a week inside one month, across two months and across two years

- **WHEN** a week screen is opened as of Sunday 13 September 2026, at places where nothing has been kept
- **THEN** it says its week as "7–13 Sep 2026"
- **AND** one opened as of Wednesday 2 September 2026 says "31 Aug – 6 Sep 2026"
- **AND** one opened as of Sunday 4 January 2026 says "29 Dec 2025 – 4 Jan 2026"

### Requirement: A week owes a weekly quota in proportion to the days it holds

A week SHALL owe, for each era of a commitment running on a weekly quota that holds a day of it,
that era's quota times the number of the week's days it holds, over seven; the parts SHALL be summed
and rounded once to the nearest whole number. An era SHALL hold every day from its day kept from
through the day it was kept until, and every day from its day kept from on where it carries no day
kept until, days after today included. No era SHALL hold a day of a gap, nor a day days away over the
commitment hide. What a week owes SHALL be the same number wherever it is said, a week screen's figure and
a day screen's row alike, and a week owing nothing SHALL still say its figure.

#### Scenario: a part week's figure rounds what the week owes to the nearest whole number

- **WHEN** a week screen is opened as of Sunday 8 March 2026 at places holding "Gym", on a schedule of 1
  time a week, kept from Tuesday 3 March 2026, whose days take a tick, kept on no day at all
- **THEN** its row says the figure "0/1"
- **AND** alike on a schedule of 3 times a week, one kept from Saturday 7 March 2026 says "0/1" and one kept
  from Sunday 8 March 2026 says "0/0"
- **AND** that last one, kept on 8 March 2026, says "1/0"

#### Scenario: a week a gap cuts says its figure out of the days its quota holds, days to come included

- **WHEN** a week screen is opened as of Thursday 5 March 2026 at places holding "Gym", whose days take a
  tick, on a schedule of three times a week from 1 January 2026 until Monday 2 March 2026 and on that
  schedule again from Thursday 5 March 2026, kept on 2 March 2026 and on 5 March 2026
- **THEN** its row says the figure "2/2"

#### Scenario: a week two weekly quotas share says its figure out of both their parts, rounded once

- **WHEN** a week screen is opened as of Sunday 8 March 2026 at places holding "Gym", whose days take a
  tick, on a schedule of three times a week from 23 February 2026 until 3 March 2026 and on one of five
  times a week from 4 March 2026, kept on 2 March 2026 and 5 March 2026
- **THEN** its row says the figure "2/4", and paged to the week before, "0/3"

### Requirement: Each day of a week screen that holds a date is a way to that day on the day screen

Every day of the week a week screen shows that holds a date SHALL be a way to that day on a day screen over
the same places: today, a day to come and one before anything on the roster is kept from among them, whatever
a row says of it and whether or not a place can be read. A day that holds no date SHALL be a way to none. A
mark SHALL be a way to the day it stands under, the one at its own place among the seven. A day screen shown
such a day, as *A day screen shows any day picked on its day picker* states, and then returned to SHALL stand
on that day and SHALL draw it from what its places then hold.

#### Scenario: the day under a commitment's mark is the day the day screen then stands on, drawn from what its places then hold

- **WHEN** a day screen opened as of Sunday 13 September 2026, at places holding "Gym" and "Run", each on a
  schedule listing every day, kept from 1 August 2026 and taking a tick, ticks Gym on Thursday 3 September
  2026 and goes back to today; a week screen is opened at those places as of that Sunday and paged to the
  week before; Run is deleted at the roster place by something else; and the day screen is shown the day under
  the one mark of Gym's row that says kept, and returned to
- **THEN** its day picker opens on Thursday 3 September 2026, and its day view holds one row, "Gym", which says
  it was kept
- **AND** shown the day under the mark after that one, and returned to, a tick on its one row is kept on Friday
  4 September 2026: the week screen, returned to, still says "31 Aug – 6 Sep 2026" and says Gym kept on 3 and 4
  September 2026 and missed on 5 September 2026

#### Scenario: each of the seven days of a week is a way to that day, one before anything was kept and one to come among them

- **WHEN** a day screen and a week screen are opened as of Wednesday 9 September 2026 at places holding "Gym", on
  a schedule listing every day, kept from Tuesday 8 September 2026, and the day screen is shown each of the seven
  days the week screen says, in turn, and returned to each time
- **THEN** its day picker opens on 7, 8, 9, 10, 11, 12 and 13 September 2026 in turn, and each time its week strip
  marks that day alone as shown
- **AND** its day view holds no row on 7 September 2026 and Gym's on each of the other six
- **AND** where the roster place holds a run of bytes that is not what a roster is written as, its day picker
  opens on the same seven days, and it holds no row on any
- **AND** of the seven days of a week screen opened as of Saturday 1 January 1583, the first five hold no date, and
  shown the last two the day screen's day picker opens on 1 and 2 January 1583

### Requirement: A week screen pages from the present week back to the week of its earliest commitment or occurrence

A week screen SHALL open on the **present week**, the one its today lies in. It SHALL offer the week before
the one shown exactly while a commitment on its roster, kept or stopped, is kept from a day before the one
shown begins, or an occurrence of a happening, stopped or not, lies on such a day; and the week after exactly
while the one shown is before the present week. Paged to a week it offers, it SHALL show that week, one with
no row and no happening line included. Paged to one it does not offer, it SHALL be left as it was. Paging
SHALL read no place again.

#### Scenario: a week screen opens on the present week and pages back to the week its earliest commitment began in, and no further

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding "Pool", kept from Thursday
  20 August 2026 until Sunday 23 August 2026, and "Gym", kept from Tuesday 1 September 2026, both on a schedule
  listing every day
- **THEN** it says "7–13 Sep 2026" and offers the week before and none after, and paged after it says the same
- **AND** paged before three times it says "31 Aug – 6 Sep 2026", "24–30 Aug 2026", with no group and no row,
  and "17–23 Aug 2026", with a row for Pool
- **AND** it then offers the week after and none before, and paged before once more still says "17–23 Aug
  2026"
- **AND** paged after three times it says "7–13 Sep 2026" again

#### Scenario: a week screen whose commitments all begin after its week, or that has none, offers no other week

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at a roster place holding only "Gym", kept
  from Thursday 1 October 2026
- **THEN** it says "7–13 Sep 2026", holds no group and offers a week on neither side
- **AND** one opened as of that day at places where nothing has been kept answers the same

#### Scenario: a week screen pages back to the week of its earliest occurrence, where no commitment is kept from so early a day

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding "Gym", on a schedule listing
  every day, kept from Tuesday 1 September 2026, and "Augenmigräne", noted on Saturday 12 September 2026, and
  "Kopfweh", noted on Thursday 20 August 2026 and then stopped; and it is paged before three times
- **THEN** it says "31 Aug – 6 Sep 2026", with a row for Gym and no happening line; then "24–30 Aug 2026", with no
  group, no row and no happening line; then "17–23 Aug 2026", with no group, no row and one happening line, "Kopfweh"
- **AND** it then offers the week after and none before
- **AND** one opened as of that Sunday at places holding no commitment, and "Kopfweh" noted on Monday 7 and Monday
  14 September 2026, offers a week on neither side

### Requirement: A week screen gives a line to each happening that came in its week, under "Happenings"

A week screen SHALL hold one **happening line** for each happening, stopped or not, that has at least one
occurrence on a day of the week shown, a day later than today included, and SHALL hold none for any other. A
happening line SHALL say the name its happening now has, in every week. The happening lines SHALL stand
together after every group of rows, the one under no category included, headed "Happenings", in the order the
happenings were made; where a week holds none it SHALL hold no such heading. A happening line SHALL be no
row, and the week's groups, its rows and what they say SHALL be the same with and without it.

#### Scenario: a happening has a line only in a week it came in, under the name it now has

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding no commitment and five
  happenings, made in this order: "Kopfweh", noted on Wednesday 2 and Monday 7 September 2026 and then renamed
  "Migräne"; "Augenmigräne", noted on Sunday 6 September 2026; "Schlecht geschlafen", noted on Monday
  14 September 2026; "Fieber", never noted; and "Krank", noted on Wednesday 9 September 2026 and since deleted
- **THEN** it holds one happening line, "Migräne"
- **AND** paged to the week before, it holds two, "Migräne" and then "Augenmigräne"

#### Scenario: the happening lines stand under one heading in the order the happenings were made, a stopped one among them

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding "Gym" under "Sport" and
  "Sweep" under no category, each kept from 1 August 2026 on a schedule listing every day, and "Kopfweh",
  "Augenmigräne" and "Schlecht geschlafen", made in that order, "Augenmigräne" noted first, on Friday
  11 September 2026, then "Schlecht geschlafen", on Monday 7 September 2026, then "Kopfweh", on Wednesday
  9 September 2026 and then stopped
- **THEN** it holds the happening lines "Kopfweh", "Augenmigräne" and "Schlecht geschlafen", in that order,
  headed "Happenings"
- **AND** its groups are "Sport" holding Gym and one under no category holding Sweep, the same in every part as
  those of a week screen opened as of that day at places holding the two commitments and no happening

#### Scenario: a week nothing happened in holds no happenings, and a week with no row holds its happening lines alone

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding "Gym", on a schedule listing
  every day, kept from Tuesday 1 September 2026, with days away from Monday 7 through Sunday 13 September 2026,
  and "Kopfweh", noted on Tuesday 8 September 2026
- **THEN** it holds no group and no row, and holds one happening line, "Kopfweh"
- **AND** paged to the week before, it holds a row for Gym, no happening line and no heading "Happenings"

### Requirement: A happening line says how many times its happening came on each day, and no total for the week

A happening line SHALL say of each of its week's seven days, in their order, how many occurrences of its
happening lie on it: none on a day it did not come, a day later than today counted as any other, and each
occurrence counted once for every time it is held. It SHALL say each day that holds a date in the words a
happening's month calendar says a day in, and SHALL say nothing in words on a day that holds none. It SHALL
say no outcome on any day.

It SHALL say its happening's name and its seven days and nothing else: no total of them for the week, neither
beside the name nor to be read aloud.

#### Scenario: a happening line says how many times the happening came on each day, one to come included

- **WHEN** a week screen is opened as of Wednesday 9 September 2026 at places holding "Kopfweh", noted once each
  on Sunday 6, Monday 7, Friday 11 and Monday 14 September 2026 and twice on Wednesday 9 September 2026, both
  times with no time and no note, and "Augenmigräne", noted once, on Tuesday 8 September 2026
- **THEN** Kopfweh's line says one on 7, two on 9 and one on 11 September 2026 and none on the other four days
- **AND** Augenmigräne's line says one on 8 September 2026 and none on the other six days

#### Scenario: a happening line says a day in the words the happening's month calendar says it in

- **WHEN** a week screen is opened as of Wednesday 9 September 2026 at places holding "Kopfweh", noted once on
  Monday 7 and twice on Wednesday 9 September 2026
- **THEN** its line says the first four days as "7 September 2026, 1 time", "8 September 2026", "9 September
  2026, today, 2 times" and "10 September 2026"
- **AND** on each of the seven days it says the count and the words the month calendar of Kopfweh's look-back
  says, asked for through a commitments screen opened at those places as of that Wednesday
- **AND** of "Fieber", noted once, on Thursday 1 October 2026, a week screen opened as of Sunday 4 October 2026
  says "30 September 2026" on a day in a month Fieber's look-back says no calendar for
- **AND** of "Husten", noted once, on Saturday 1 January 1583, a week screen opened as of that day says none and no
  words on the first five days, "1 January 1583, today, 1 time" on the sixth and "2 January 1583" on the seventh

#### Scenario: the day under a happening's mark is the day the day screen then stands on, with that happening's row

- **WHEN** a day screen and a week screen are opened as of Sunday 13 September 2026 at places holding "Kopfweh",
  noted on Thursday 3 September 2026 at 18:40 and at 07:15 and on Friday 4 September 2026 at 09:00; the week
  screen is paged to the week before; and the day screen is shown the day at the place, among the seven, where
  Kopfweh's line says two, and returned to
- **THEN** its day picker opens on Thursday 3 September 2026, and its day view holds one happening row, "Kopfweh",
  saying "07:15, 18:40"

### Requirement: A week screen reads its happenings beside its record, and says so where it cannot

A week screen given no happening place SHALL read its happenings in the file of the happening place's name
beside its record place. It SHALL say whether they can be read and, where they cannot, whether a later version
wrote them, in the terms a day screen says so in. Where they cannot be read it SHALL hold no happening line
in any week, SHALL offer a week before the one shown for a commitment alone, and SHALL hold its rows as
ever. Where its record or its roster cannot be read it SHALL hold its happening lines as ever; and a restore
or a save in progress beside its record place SHALL change nothing it says of its happenings.

#### Scenario: a week screen that cannot read its happenings says so, and shows its rows alone

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding "Gym", on a schedule listing
  every day, kept from Tuesday 1 September 2026, with a run of bytes that is not a happening store in the file of
  the happening place's name beside the record place
- **THEN** it says its happenings are not kept, and its record and its roster are; it holds a row for Gym and no
  happening line; it offers the week before; and it says that a copy can be restored
- **AND** where that file holds a happening store written by a later version instead, it says that of its happenings,
  holds a row for Gym and no happening line, and does not say that a copy can be restored
- **AND** a day screen opened at those places says the same of its happenings, each time
- **AND** that file is each time byte for byte what it was
- **AND** once it holds a happening store with "Kopfweh" noted on Wednesday 9 September 2026 and the week screen is
  returned to, it says its happenings are kept and holds a happening line for Kopfweh

#### Scenario: a week screen that cannot read its record or its roster still shows its happening lines and pages back to them

- **WHEN** a week screen is opened as of Sunday 13 September 2026 at places holding "Gym", on a schedule listing
  every day, kept from 1 August 2026, and "Kopfweh", noted on Tuesday 1 and Tuesday 8 September 2026, where the
  record place holds a run of bytes that is not a record
- **THEN** it says its record cannot be read and its happenings are kept, and holds no row and a happening line for
  Kopfweh, which says one on 8 September 2026
- **AND** paged to the week before, it holds no row and a happening line for Kopfweh, and offers no week before that
- **AND** it holds the same lines and offers the same weeks with a record that can be read and a roster place holding
  such bytes, and with a restore in progress that cannot be read standing beside the record place
