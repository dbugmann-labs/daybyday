## ADDED Requirements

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

### Requirement: A happening line says how many times its happening came on each day, and in the week

A happening line SHALL say of each of its week's seven days, in their order, how many occurrences of its
happening lie on it: none on a day it did not come, a day later than today counted as any other, and each
occurrence counted once for every time it is held. It SHALL say each day that holds a date in the words a
happening's month calendar says a day in, and SHALL say nothing in words on a day that holds none. It SHALL
say no outcome on any day.

It SHALL say a **figure**, the seven counts added up, as that number and an "x" with no space between them,
"1x" for one; and SHALL say the same number to be read aloud as a happening's look-back says a count, "1
time" and "3 times".

#### Scenario: a happening line says how many times the happening came on each day, one to come included, and in the week

- **WHEN** a week screen is opened as of Wednesday 9 September 2026 at places holding "Kopfweh", noted once each
  on Sunday 6, Monday 7, Friday 11 and Monday 14 September 2026 and twice on Wednesday 9 September 2026, both
  times with no time and no note, and "Augenmigräne", noted once, on Tuesday 8 September 2026
- **THEN** Kopfweh's line says one on 7, two on 9 and one on 11 September 2026 and none on the other four days,
  and says the figure "4x", read aloud "4 times"
- **AND** Augenmigräne's line says one on 8 September 2026 and none on the other six days, and says the figure
  "1x", read aloud "1 time"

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
  Kopfweh, which says "1x"
- **AND** paged to the week before, it holds no row and a happening line for Kopfweh, and offers no week before that
- **AND** it holds the same lines and offers the same weeks with a record that can be read and a roster place holding
  such bytes, and with a restore in progress that cannot be read standing beside the record place

## RENAMED Requirements

- FROM: `### Requirement: A week screen pages from the present week back to the week its earliest commitment began in`
- TO: `### Requirement: A week screen pages from the present week back to the week of its earliest commitment or occurrence`

## MODIFIED Requirements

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
- **THEN** the week it answers before that one holds a happening line for Kopfweh that says two on 25 August 2026 and
  the figure "2x", and the week it answers after it one that says one on 8 September 2026 and "1x"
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
  3 September 2026 and the figure "2x"
- **AND** paged after and before again just before it was returned to, it still said "Kopfweh" and "1x"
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
