## MODIFIED Requirements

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
