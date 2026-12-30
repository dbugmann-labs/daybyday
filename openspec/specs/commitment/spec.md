# commitment Specification

## Purpose

Describes what a commitment is to DayByDay — the name a person gave something they owe themselves,
the schedule deciding which days it is due on, and the day from which they have been keeping it —
and how it answers whether it is due on a calendar date. The `schedule` capability owns the rules;
this one owns the thing that carries one, which is what a screen lists, what a person reads, and
what a tick is eventually recorded against.

## Requirements

### Requirement: A commitment's name says something

The system SHALL refuse to form a commitment whose name is empty, or made only of whitespace, and
MUST refuse it rather than adjust it: it MUST NOT trim such a name down to nothing and accept the
result, and MUST NOT substitute a placeholder of its own.

Every other name SHALL be accepted, and SHALL be stored exactly as it was given, including any blank
space at the start or the end of it. There SHALL be no upper bound on a name's length, no
restriction on the script it is written in, no character the system reserves, and no name the system
rewrites.

#### Scenario: an empty name is not a commitment

- **WHEN** an empty name, a schedule listing Monday, Wednesday and Saturday, and 1 January 2026 as
  the day it is kept from are offered as a commitment
- **THEN** no commitment is formed

#### Scenario: a name of only whitespace is not a commitment

- **WHEN** a name of three spaces, a schedule listing Monday, Wednesday and Saturday, and 1 January
  2026 as the day it is kept from are offered as a commitment
- **THEN** no commitment is formed
- **AND** a name of a tab followed by a newline forms none either

#### Scenario: a name with a space at each end is stored exactly as given

- **WHEN** a commitment is formed with the name " Gym ", a schedule listing Monday, Wednesday and
  Saturday, and kept from 1 January 2026
- **THEN** the commitment's name reads back as " Gym ", with both spaces
- **AND** it is a different commitment from one named "Gym" alike in every other way

#### Scenario: a name of a single emoji is a commitment

- **WHEN** a commitment is formed with a name that is the single emoji 🏋️, a schedule listing
  Monday, Wednesday and Saturday, and kept from 1 January 2026
- **THEN** the commitment's name reads back as that emoji

#### Scenario: a name of ten thousand characters is a commitment and is read back out of a roster store whole

- **WHEN** a commitment whose name is the letter "a" repeated ten thousand times, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, is taken on through a roster
  store, and a store is opened afterwards at the same place
- **THEN** the commitment is formed and the store reports that it was added
- **AND** the later store's roster reads back one commitment whose name is exactly those ten
  thousand characters

### Requirement: A range is a lowest and a highest, and the lowest is not above the highest

A range SHALL be exactly two numbers: the lowest a number commitment will take and the highest. Both
SHALL be required. A commitment of the number kind declaring no range at all SHALL still be one of
the number kind, for which any number is a number.

Both ends SHALL be inclusive. The system MUST NOT form a range whose lowest is above its highest,
and MUST refuse rather than adjust: it MUST NOT swap the two ends, and MUST NOT keep one and drop
the other. That refusal SHALL be made where the range is formed, reaching every caller, and a screen
refusing the same thing in a person's words SHALL surface it rather than make a second one.

A range whose lowest and its highest are equal SHALL be a range. A range end MAY be negative and MAY
be zero. A value that is not a number SHALL NOT be an end of a range.

#### Scenario: a number commitment declares a range and reads it back

- **WHEN** a commitment named "Mood" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is formed of the number kind with a range of 1 to 10
- **THEN** its kind reads back as the number kind carrying that range
- **AND** the range reads back a lowest of 1 and a highest of 10

#### Scenario: a range whose lowest is above its highest is not a range

- **WHEN** a range of 10 down to 1 is offered — a lowest of 10 and a highest of 1
- **THEN** no range is formed
- **AND** a range of 1 to 10 is formed, with a lowest of 1 and a highest of 10

#### Scenario: a range whose lowest and highest are equal is a range

- **WHEN** a range with a lowest of 7 and a highest of 7 is offered
- **THEN** a range is formed
- **AND** a range with a lowest of -40.5 and a highest of 0 is formed too

#### Scenario: a range end that is not a number is not a range

- **WHEN** a range is offered whose lowest is not a number and whose highest is 5
- **THEN** no range is formed
- **AND** a range whose lowest is 5 and whose highest is not a number forms none either

### Requirement: A target is a number above zero

A target SHALL be a single number, and SHALL be above zero. The system MUST NOT form a target of
zero and MUST NOT form one below zero, and MUST refuse rather than adjust: it MUST NOT substitute a
target of its own, and MUST NOT treat a refused target as no target.

A target MAY have a decimal fraction. The system MUST NOT round it, MUST NOT require a whole number,
and MUST NOT attach a unit to it. A value that is not a number SHALL NOT be a target.

#### Scenario: a total commitment declares a target and reads it back

- **WHEN** a commitment named "Protein" on a schedule listing every day of the week, kept from
  1 January 2026, is formed of the total kind with a target of 120
- **THEN** its kind reads back as the total kind carrying that target
- **AND** the target reads back as 120

#### Scenario: a target with a decimal fraction is a target

- **WHEN** a target of 0.5 is offered
- **THEN** a target is formed, reading back as 0.5
- **AND** a target of 119.95 is formed too

#### Scenario: a target of zero and a target below zero are not targets

- **WHEN** a target of 0 is offered
- **THEN** no target is formed
- **AND** a target of -1 forms none either
- **AND** a target of 0.0001 is formed

#### Scenario: a target that is not a number is not a target

- **WHEN** a target that is not a number is offered
- **THEN** no target is formed

### Requirement: A commitment is not due before the day it is kept from

A commitment SHALL NOT be due on any calendar date earlier than the day it is kept from, whatever
its schedule says about that date, and the system MUST NOT answer that a commitment was due on such
a date.

The rule SHALL apply to every schedule shape alike, and SHALL be a floor rather than a phase: the
day a commitment is kept from MAY be a day its schedule is not due on, and the floor itself MUST NOT
shift the schedule's own start date or the phase the schedule runs on, which only a change naming a
different day kept from, or a shift of an every-N-days due day, moves. Where the schedule is an interval of days, that interval's start date
and this floor SHALL be separate and SHALL both apply.

#### Scenario: a commitment is not due on a date before the day it is kept from

- **WHEN** a commitment on a schedule listing Monday, Wednesday and Saturday, kept from Wednesday
  2 September 2026, is asked about Monday 31 August 2026
- **THEN** the commitment is not due on that date, though its schedule is due on it
- **AND** the same commitment asked about Wednesday 2 September 2026 answers that it is due

#### Scenario: a commitment is due on the day it is kept from when its schedule is due that day

- **WHEN** a commitment on a schedule listing Monday, Wednesday and Saturday, kept from Monday
  31 August 2026, is asked about Monday 31 August 2026
- **THEN** the commitment is due on that date

#### Scenario: a commitment is not due on the day it is kept from when its schedule is not due that day

- **WHEN** a commitment on a schedule listing Monday, Wednesday and Saturday, kept from Tuesday
  1 September 2026, is asked about Tuesday 1 September 2026
- **THEN** the commitment is not due on that date
- **AND** the same commitment asked about Wednesday 2 September 2026 answers that it is due

#### Scenario: a commitment is due on none of the dates in the month before it is kept from

- **WHEN** a commitment on a schedule on the 25th of the month, kept from 1 September 2026, is asked
  about each date from 1 through 31 August 2026
- **THEN** the commitment is due on none of those thirty-one dates
- **AND** the same commitment asked about 25 September 2026 answers that it is due

#### Scenario: an every-N-days occurrence before the day it is kept from is not due

- **WHEN** a commitment on a schedule of every 3 days starting on 25 August 2026, kept from
  1 September 2026, is asked about 28 August 2026
- **THEN** the commitment is not due on that date, though the interval lands on it
- **AND** the same commitment asked about 31 August 2026, the next landing before the floor, answers
  that it is not due
- **AND** the same commitment asked about 3 September 2026 answers that it is due

#### Scenario: a commitment on a weekly-quota schedule is not due on a date before the day it is kept from

- **WHEN** a commitment named "Reading" on a weekly quota of 3 times a week, kept from Wednesday 2
  September 2026, is asked about Monday 31 August and Tuesday 1 September 2026
- **THEN** the commitment is due on neither of those dates, though its schedule is due on both
- **AND** the same commitment asked about Wednesday 2 September 2026 answers that it is due

### Requirement: A fold stands each commitment's eras together, behind the commitment they belong to

The roster a fold answers with SHALL hold the eras of each commitment it made together, the newest
first and each earlier era immediately behind the era it gave way to, wherever the stored roster
held the entries they were made from; no entry of another commitment SHALL stand between two of
them. The commitments SHALL stand in the order the stored roster held the entry each was made from
— the entry it kept or had stopped keeping, or the removed entry that chained to nothing and became
a stopped commitment of its own. The roster a fold answers with SHALL be one this app writes and
reads back as it stands, under *A roster store keeps a roster and every era at a place, across the
app being closed and opened again*.

#### Scenario: a commitment's eras fold together though the stored roster held another commitment's entry between them

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Gym" on a schedule listing Tuesday and Thursday,
  kept from 1 March 2026 and kept; "Run" on a schedule listing Monday, kept from 1 February 2026
  and kept; and "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026, removed and kept until 28 February 2026
- **THEN** its roster reads back two commitments it is keeping, "Gym" first and "Run" second
- **AND** it reads back two eras of "Gym", the one on Tuesday and Thursday first, and one of "Run"
- **AND** the two eras of "Gym" stand one behind the other in the roster, with "Run" behind both
- **AND** it says "Gym" is kept from 1 January 2026

#### Scenario: an era the stored roster held in front of the commitment it belongs to folds behind it

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Swim" on a schedule of every 8 days from
  10 September 2026, kept from 10 September 2026, removed and kept until 15 September 2026; "Swim"
  on a schedule listing Friday, kept from 10 September 2026, removed and kept until 15 September
  2026; and "Swim" on a schedule listing Friday, kept from 16 September 2026 and kept
- **THEN** its roster reads back one commitment it is keeping, "Swim" on Friday, with two eras, the
  one kept from 16 September 2026 first
- **AND** it says the commitment it keeps is kept from 10 September 2026
- **AND** it reads back one commitment it has stopped, "Swim", which is not the one it keeps
- **AND** the one it has stopped stands in front of both eras of the one it keeps

#### Scenario: a folded roster whose stored entries were interleaved is read back whole after the next change is kept

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Gym" on a schedule listing Tuesday and Thursday,
  kept from 1 March 2026 and kept; "Run" on a schedule listing Monday, kept from 1 February 2026
  and kept; and "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026, removed and kept until 28 February 2026, and a commitment named "Swim" is taken on through
  it
- **THEN** a store opened afterwards at that place opens without error
- **AND** that store reads back three commitments it is keeping, "Gym", "Run" and "Swim"
- **AND** it reads back two eras of "Gym" and says "Gym" is kept from 1 January 2026

### Requirement: A commitments screen lists what has been stopped, beside what it keeps

A commitments screen SHALL list, separately from the commitments its roster is keeping, the
commitments that roster has stopped keeping — in the order the roster holds them, each as a name and
the rhythm it runs on in words, exactly as the first list is. A stopped commitment SHALL never be
moved. A commitment a stored roster held removed SHALL be in neither list, having been read as
deleted, and neither SHALL any era of a commitment but its newest; every other SHALL be in exactly one of the two and never in both. A roster that has stopped nothing SHALL list nothing as
stopped. That list SHALL NOT be grouped, and SHALL be one flat list whatever categories its
commitments are under. A commitment taken up again from this list SHALL be drawn in the group of the
category it was under.

#### Scenario: a commitments screen lists what its roster has stopped keeping, in the order they were taken on

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling",
  all on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a
  roster place; "Journaling" and then "Water plants" are stopped there as of Sunday 30 August 2026;
  and a commitments screen is opened at that roster place as of Monday 31 August 2026
- **THEN** what it has stopped is two entries, named "Water plants" and then "Journaling"
- **AND** what it keeps is one entry, named "Gym"

#### Scenario: a stopped entry says the rhythm its commitment runs on, as a kept entry does

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a
  roster written in the form used before a commitment had an identity, whose entries are "Vitamins"
  on a schedule listing Monday and Wednesday and "Vitamins" on a schedule of 3 times a week, both
  kept from 1 January 2026 and both stopped as of Sunday 30 August 2026
- **THEN** what it has stopped is two entries, both named "Vitamins", the first saying "Mon, Wed"
  and the second saying "3x a week"

#### Scenario: a commitments screen whose roster has stopped nothing lists nothing as stopped

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; and a commitments screen is opened at that roster
  place as of Monday 31 August 2026
- **THEN** what it has stopped is nothing
- **AND** what it keeps is one entry, named "Gym"

#### Scenario: a commitment a commitments screen keeps is not among what it has stopped

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all
  seven weekdays and kept from 1 January 2026, are taken on at a roster place; "Gym" is stopped
  there as of Sunday 30 August 2026; and a commitments screen is opened at that roster place as of
  Monday 31 August 2026
- **THEN** no commitment is in both of its lists
- **AND** what it keeps names only "Journaling" and what it has stopped names only "Gym"

#### Scenario: a commitments screen lists a commitment its roster has removed in neither of its lists

- **WHEN** a roster written in the form used before a commitment could be deleted is at a roster
  place, holding a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing all seven weekdays and kept from 1 January 2026, "Gym" held
  removed and kept until Sunday 30 August 2026 and "Journaling" stopped as of that same day; and a
  commitments screen is opened at that roster place as of Monday 31 August 2026
- **THEN** what it keeps is one entry, named "Water plants"
- **AND** what it has stopped is one entry, named "Journaling"
- **AND** "Gym" is in neither of its lists

#### Scenario: what a commitments screen has stopped is in the order its roster holds them

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; a commitments screen is opened at that roster place as of Monday 31 August 2026;
  "Journaling" is moved to the offset 0; and "Journaling" and then "Water plants" are stopped through
  it
- **THEN** what it has stopped is two entries, named "Journaling" and then "Water plants", and not in
  the order the two were taken on
- **AND** what it keeps is one entry, named "Gym"

#### Scenario: what a commitments screen has stopped is one flat list whatever categories its commitments are under

- **WHEN** a commitment named "Creatine", then one named "Gym", then one named "Magnesium", all on a
  schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster place;
  "Creatine" and "Magnesium" are put under the category "Supplements" there and "Gym" under "Sport";
  all three are stopped there as of Sunday 30 August 2026; and a commitments screen is opened at
  that roster place as of Monday 31 August 2026
- **THEN** what it has stopped is three entries, named "Creatine", then "Gym", then "Magnesium"
- **AND** what it keeps is no groups at all

#### Scenario: a stopped commitment taken up again is drawn in the group of the category it was under

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there and stopped there as of Sunday 30 August 2026; a commitments screen
  is opened at that roster place as of Monday 31 August 2026; and "Creatine" is taken up again
  through it
- **THEN** what it keeps is two groups, "Supplements" holding "Creatine" and then a group with no
  category holding "Gym"
- **AND** what it has stopped is nothing
#### Scenario: an earlier era of a commitment is in neither of a commitments screen's lists

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a new era on a schedule listing Tuesday and
  Thursday, kept from Monday 31 August 2026, is put on it there as of Sunday 30 August 2026; and a
  commitments screen is opened at that roster place as of Monday 31 August 2026
- **THEN** what it keeps is one entry, named "Gym", saying "Tue, Thu"
- **AND** what it has stopped is nothing
- **AND** the same screen with that commitment stopped there as of Monday 31 August 2026 has one
  stopped entry, saying "Tue, Thu", and keeps nothing

### Requirement: A commitments screen refuses a name that says nothing, and a rhythm due on no day

A commitments screen SHALL refuse to define a commitment whose name is empty or made only of blank
space, and SHALL refuse to define one on a weekday set with no days in it. Neither SHALL be kept at
the roster place, and neither SHALL change either of the screen's lists. The two SHALL be told apart
from each other. The first refusal is the one a commitment already makes. The second is the screen's
own: a weekday set with no days in it is a legal schedule, due on no date the system supports, and the
`schedule` capability SHALL be unchanged by this requirement. A commitments screen SHALL refuse
nothing else about a name — there is no length limit, no restricted script and no reserved word.

#### Scenario: a commitments screen refuses a commitment named with nothing but blank space

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "   " on a weekday-set rhythm of all seven
  weekdays, kept from that same day, is defined through it
- **THEN** it is refused as a name that says nothing
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a commitments screen refuses a weekday set with no days in it

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Gym" on a weekday-set rhythm listing no weekdays
  at all, kept from that same day, is defined through it
- **THEN** it is refused as a rhythm due on no day, told apart from a name that says nothing
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a weekday set with no days in it is still a schedule the rule engine accepts

- **WHEN** a commitment named "Gym" is formed directly from a schedule listing no weekdays at all,
  kept from 1 January 2026
- **THEN** the commitment is formed
- **AND** it is not due on 1 January 2026 and not due on any of the seven days after it

#### Scenario: a commitments screen refuses nothing else about a name

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and three commitments on a weekday-set rhythm of all seven weekdays, kept
  from that same day, are defined through it — one named "x", one named " Gym ", and one named
  "Gym 🏋️"
- **THEN** none of the three is refused
- **AND** what the screen keeps is three entries, named "x", then " Gym ", then "Gym 🏋️", the
  spaces around " Gym " kept exactly as they were given

#### Scenario: a commitments screen refuses a commitment whose name is empty

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "" on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it
- **THEN** it is refused as a name that says nothing
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a commitments screen accepts a name of ten thousand characters

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment whose name is the letter "a" repeated ten thousand times,
  on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it
- **THEN** it is not refused
- **AND** what the screen keeps is one entry, whose name is exactly those ten thousand characters

### Requirement: A commitments screen refuses a rhythm number the calendar will not take

A commitments screen SHALL refuse to define a commitment on a day of the month that is not one of the
thirty-one, on an interval of fewer than one day, or on a weekly quota outside one to seven a week. It
SHALL refuse the number rather than change it: a number outside what a rhythm allows MUST NOT be moved
to the nearest allowed number, and MUST NOT be dropped in silence. Nothing SHALL be kept at the roster
place and neither of the screen's lists SHALL change. The three refusals SHALL be one refusal, told
apart from every other the screen makes but not from each other. The numbers a rhythm allows SHALL be
accepted at both ends: the first and the thirty-first of the month, an interval of one day, one and
seven times a week. The `schedule` capability is unchanged by this requirement.

#### Scenario: a commitments screen refuses a day of the month that is not one of the thirty-one

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Finances" on a day-of-the-month rhythm of the 0th,
  kept from that same day, is defined through it; and then one named "Finances" on a
  day-of-the-month rhythm of the 32nd, kept from that same day
- **THEN** both are refused as a rhythm number the calendar will not take
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a commitments screen refuses an interval of fewer than one day

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Contact lenses" on an interval rhythm of 0 days,
  kept from that same day, is defined through it; and then one named "Contact lenses" on an
  interval rhythm of -7 days, kept from that same day
- **THEN** both are refused as a rhythm number the calendar will not take
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a commitments screen refuses a weekly quota outside one to seven

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Reading" on a weekly-quota rhythm of 0 times a
  week, kept from that same day, is defined through it; and then one named "Reading" on a
  weekly-quota rhythm of 8 times a week, kept from that same day
- **THEN** both are refused as a rhythm number the calendar will not take
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a rhythm number a commitments screen refuses is told apart from its other refusals

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and three commitments kept from that same day are defined through it — one
  named "Finances" on a day-of-the-month rhythm of the 32nd, one named "   " on a weekday-set rhythm
  of all seven weekdays, and one named "Gym" on a weekday-set rhythm listing no weekdays at all
- **THEN** the first is refused as a rhythm number the calendar will not take
- **AND** the second is refused as a name that says nothing, and the third as a rhythm due on no
  day, each of the three told apart from the other two

#### Scenario: a commitments screen accepts the number at each end of what a rhythm allows

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and five commitments kept from that same day are defined through it —
  "Rent" on a day-of-the-month rhythm of the 1st, "Finances" on a day-of-the-month rhythm of the
  31st, "Shave" on an interval rhythm of 1 day, "Long run" on a weekly-quota rhythm of 1 time a
  week, and "Steps" on a weekly-quota rhythm of 7 times a week
- **THEN** none of the five is refused
- **AND** what the screen keeps is five entries, named "Rent", then "Finances", then "Shave", then
  "Long run", then "Steps"

### Requirement: A commitments screen keeps its roster at the place a day screen keeps its, and reads it again when the app is shown

A commitments screen SHALL keep its roster, when it is not told another place, at exactly the place a
day screen keeps its. A commitments screen SHALL be handed the day it is asked on when it is opened,
and SHALL be handed one again when the app is shown. Being shown SHALL read the roster place again,
SHALL form both lists again from what is then there, and SHALL replace the day the screen holds; a
commitment stopped after midnight SHALL be kept until the day before the one it is actually
stopped on, and a screen the app was left on overnight SHALL NOT offer yesterday as the day to keep a
new commitment from. Nothing else SHALL change the day a commitments screen holds: it reads no clock,
and time passing does not move it.

#### Scenario: a commitments screen keeps its roster at the place a day screen keeps its

- **WHEN** a commitments screen is asked where it keeps its roster when it is told no place
- **THEN** it answers with exactly the place a day screen keeps its roster at

#### Scenario: a commitment defined through a commitments screen is held by a day screen opened afterwards at the same place

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept; a commitment named "Journaling" on a weekday-set rhythm of all seven
  weekdays, kept from that same day, is defined through it; and a day screen of no commitments at
  all is then opened at that roster place as of Monday 31 August 2026, at a record place where
  nothing has been kept
- **THEN** the day screen's day view holds one row, named "Journaling"

#### Scenario: a commitments screen shown again reads its roster again

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept; a commitment named "Gym" on a schedule listing all seven weekdays, kept
  from 1 January 2026, is taken on at that place by something else; and the screen is shown again
  as of Monday 31 August 2026
- **THEN** what it keeps is one entry, named "Gym"
- **AND** what it kept before it was shown again was nothing

#### Scenario: a commitments screen shown again on a later day stops a commitment as of that later day

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; it is shown again as of Tuesday 1 September 2026; and it is asked to
  stop keeping "Gym" and the stop is confirmed
- **THEN** a roster store opened afterwards at that place answers with "Gym" when asked what it had
  not stopped keeping on Monday 31 August 2026, the day before the one the screen was last handed
- **AND** it answers with nothing when asked the same about Tuesday 1 September 2026
- **AND** the day the screen offers to keep a commitment from is Tuesday 1 September 2026

#### Scenario: a commitments screen shown again lists what has been stopped at its place since it was opened

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; a commitments screen is
  opened at that roster place as of Monday 31 August 2026; "Gym" is stopped at that place by
  something else as of Sunday 30 August 2026; and the screen is shown again as of Monday 31 August
  2026
- **THEN** what it has stopped is one entry, named "Gym"
- **AND** what it keeps is one entry, named "Journaling"

### Requirement: A commitments screen moves a group among the groups it draws

A commitments screen SHALL move a group on the list of what it keeps, on being given the category
naming that group and an offset counted over the groups it draws that are under a category as they
stand before the move, and SHALL keep the move at the roster place before the list says so. It SHALL
ask for no confirmation and for nothing else. The offset is the screen's own count and the roster's
alike, and this screen SHALL convert nothing: the groups it draws are the groups the roster answers
with, in that order.

Everything under the category SHALL move with the group — a stopped commitment under it travels like
every other — so the list of what the screen has stopped SHALL be drawn in a different order
afterwards. The group SHALL come to rest at that offset on this list, every time. Where the group it
was put before has a commitment the screen has stopped lying earlier in the roster's order than the
first it keeps under that category, what is kept at the roster place SHALL afterwards answer about a
date before that stop with those two groups in the opposite order.

The group of the commitments under no category is not a group this act takes. A screen asked to move
it, to move a group it draws none of — a category nothing it keeps is under — or to an offset the
groups it draws under a category do not have SHALL do nothing and SHALL say nothing. A group move it
could not keep at the roster place SHALL be refused as a roster that could not be written, SHALL
name the category it was asked to move, and SHALL leave both lists as they were; a refused group
move is the only kind of refused change this screen holds that names something other than a
commitment. A group move that leaves a group where it is drawn SHALL change nothing, SHALL say
nothing and SHALL refuse nothing.

#### Scenario: a group moved through a commitments screen is drawn where it was moved to, and is kept there

- **WHEN** a commitment named "Gym", then one named "Creatine", then one named "Magnesium", all on a
  schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster place;
  "Gym" is put under the category "Sport" there and "Creatine" and "Magnesium" under "Supplements"; a
  commitments screen is opened at that roster place as of Monday 31 August 2026; and the group
  "Supplements" is moved to the offset 0
- **THEN** nothing is refused
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then "Magnesium", and
  then "Sport" holding "Gym"
- **AND** a commitments screen opened afterwards at that place as of that same day keeps those two
  groups in that same order

#### Scenario: an offset a commitments screen is given for a group is counted over the groups it draws that are under a category

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Creatine", then
  one named "Finances", all on a schedule listing all seven weekdays and kept from 1 January 2026,
  are taken on at a roster place; "Gym" is put under the category "Sport" there, "Creatine" under
  "Supplements" and "Finances" under "Money"; a commitments screen is opened at that roster place as
  of Monday 31 August 2026; and the group "Sport" is moved to the offset 3, the number of groups it
  draws that are under a category
- **THEN** nothing is refused
- **AND** what it keeps is four groups: "Supplements" holding "Creatine", then "Money" holding
  "Finances", then "Sport" holding "Gym", then a group with no category holding "Water plants"
- **AND** a screen alike in every way asked to move the group "Sport" to the offset 4, which the four
  groups it draws have but the three under a category do not, refuses nothing and leaves what it
  keeps exactly as it was

#### Scenario: a group moved through a commitments screen carries the commitments it has stopped with it

- **WHEN** a commitment named "Creatine", then one named "Magnesium", then one named "Gym", then one
  named "Journaling", all on a schedule listing all seven weekdays and kept from 1 January 2026, are
  taken on at a roster place; "Creatine" and "Magnesium" are put under the category "Supplements"
  there and "Gym" and "Journaling" under "Sport"; "Creatine" and "Journaling" are stopped there as of
  Sunday 30 August 2026; a commitments screen is opened at that roster place as of Monday
  31 August 2026; and the group "Supplements" is moved to the offset 2
- **THEN** nothing is refused
- **AND** what it keeps is two groups, "Sport" holding "Gym", then "Supplements" holding "Magnesium"
- **AND** what it has stopped is two entries, named "Journaling" and then "Creatine", in the order the
  roster now holds them and not the order they were taken on in
- **AND** a roster store opened afterwards at that place answers about Sunday 30 August 2026 with two
  groups, "Sport" holding "Gym" and then "Journaling", then "Supplements" holding "Creatine" and then
  "Magnesium"

#### Scenario: a commitments screen asked to move the group of the commitments under no category does nothing and says nothing

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there; a commitments screen is opened at that roster place as of Monday
  31 August 2026; the content at that place is read; and the group under no category is moved to the
  offset 0
- **THEN** nothing is refused and the screen holds no refused change
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then a group with no
  category holding "Gym"
- **AND** moving the group named by a category of three spaces to the offset 0 leaves that true again
- **AND** the content at that place is byte-for-byte what was read before either move

#### Scenario: a commitments screen asked to move a group it draws none of does nothing and says nothing

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there and "Gym" under "Sport"; "Gym" is stopped there as of Sunday
  30 August 2026; a commitments screen is opened at that roster place as of Monday 31 August 2026;
  the content at that place is read; and the group "Sport" is moved to the offset 0
- **THEN** nothing is refused and the screen holds no refused change
- **AND** what it keeps is one group, "Supplements", holding "Creatine", and what it has stopped is
  one entry, named "Gym"
- **AND** moving the group "Evening", which nothing either list holds is under, to the offset 0
  leaves that true again
- **AND** the content at that place is byte-for-byte what was read before either move

#### Scenario: a commitments screen given an offset the groups it draws do not have does nothing and says nothing

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there and "Gym" under "Sport"; a commitments screen is opened at that roster
  place as of Monday 31 August 2026; the content at that place is read; and the group "Sport" is
  moved to the offset 3, which two groups under a category do not have
- **THEN** nothing is refused and the screen holds no refused change
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then "Sport" holding
  "Gym"
- **AND** moving the group "Sport" to the offset -1 refuses nothing and leaves what it keeps the same
  again
- **AND** the content at that place is byte-for-byte what was read before either move

#### Scenario: a group move a commitments screen could not keep leaves both its lists as they were

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there and "Gym" under "Sport"; a commitments screen is opened at that roster
  place as of Monday 31 August 2026; what is at that place is then made impossible to write; and the
  group "Sport" is moved to the offset 0
- **THEN** it is refused as a roster that could not be written
- **AND** the screen holds that refusal, against moving the group "Sport", naming the category and no
  commitment
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then "Sport" holding
  "Gym", and what it has stopped is nothing

#### Scenario: a group move that leaves a group where it is drawn changes nothing and refuses nothing

- **WHEN** a commitment named "Creatine", then one named "Gym", then one named "Magnesium", all on a
  schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster place;
  "Creatine" and "Magnesium" are put under the category "Supplements" there and "Gym" under "Sport";
  a commitments screen is opened at that roster place as of Monday 31 August 2026; the content at
  that place is read; and the group "Supplements" is moved to the offset 0
- **THEN** nothing is refused and the screen holds no refused change
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then "Magnesium", and
  then "Sport" holding "Gym"
- **AND** moving the group "Supplements" to the offset 1 leaves that true again
- **AND** the content at that place is byte-for-byte what was read before either move

#### Scenario: a group moved above one whose first commitment is stopped is drawn where the person put it

- **WHEN** a commitment named "Creatine", then one named "Magnesium", then one named "Gym", all on a
  schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster place;
  "Creatine" and "Magnesium" are put under the category "Supplements" there and "Gym" under "Sport";
  "Creatine" is stopped there as of Sunday 30 August 2026, leaving "Supplements" a group whose first
  commitment is one the screen has stopped; a commitments screen is opened at that roster place as of
  Monday 31 August 2026; and the group "Sport" is moved to the offset 0
- **THEN** nothing is refused
- **AND** what it keeps is two groups, "Sport" holding "Gym", then "Supplements" holding "Magnesium" —
  drawn at the offset it was given and not after "Supplements"
- **AND** what it has stopped is one entry, named "Creatine"
- **AND** a roster store opened afterwards at that place answers about Sunday 30 August 2026 with
  those two groups the other way round, "Supplements" holding "Creatine" and then "Magnesium", and
  then "Sport" holding "Gym"

#### Scenario: a commitments screen shown again draws its groups in the order they were moved into

- **WHEN** a commitment named "Gym" and one named "Creatine", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Gym" is put under the
  category "Sport" there and "Creatine" under "Supplements"; a commitments screen is opened at that
  roster place as of Monday 31 August 2026; the group "Supplements" is moved to the offset 0; and the
  screen is shown again as of Tuesday 1 September 2026
- **THEN** what it keeps is two groups, "Supplements" holding "Creatine" and then "Sport" holding
  "Gym"

### Requirement: A commitments screen says what a commitment it is asked to change is made of

A commitments screen SHALL say, for a commitment on either of its lists, the things a change is
asked with: the name it has, the rhythm it runs on, the day it is kept from, the category it is
under, the range or the target its kind carries, and the usual amounts it declares, in the order a
roster answers them. For a commitment on neither list it SHALL say nothing at all. The day it is
kept from SHALL be that commitment's earliest era's, and the rhythm and the range or the target
SHALL be its newest era's; the screen SHALL say nothing at all about when the newest era began. The
rhythm SHALL be the one of the four that names that era's schedule, carrying the number that
schedule carries; an interval rhythm carries no start date, so an interval schedule's own start date
SHALL NOT be part of what is said.

It SHALL say whether anything beyond the name, the category and the usual amounts can be changed at
all: the rhythm, the day it is kept from and the range or the target alike can be changed for a
commitment its roster is keeping, and none of them can for one it has stopped keeping. It SHALL say
the kind that commitment's days take, with the range or the target that kind carries — the number
kind's range, or that it carries none; the total kind's target; nothing beside a tick or a note.
Which of the four kinds it is SHALL be shown and SHALL never be asked about. A control for each of
the things above SHALL be drawn, and the ones that cannot be changed SHALL NOT let a thumb in.

#### Scenario: a commitments screen says what a commitment it keeps is made of, on each of the four rhythms

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, one named
  "Finances" on a schedule on the 25th of the month, one named "Contact lenses" on a schedule of
  every 14 days starting on 1 January 2026, and one named "Reading" on a schedule of 3 times a week,
  all kept from 1 January 2026, are taken on at a roster place; and a commitments screen is opened at
  that roster place as of Monday 31 August 2026
- **THEN** what it says each is made of names a weekday-set rhythm of Monday, Wednesday and Saturday,
  a day-of-the-month rhythm of the 25th, an interval rhythm of 14 days and a weekly-quota rhythm of
  3 times a week, in that order
- **AND** each says the name that commitment has and 1 January 2026 as the day it is kept from

#### Scenario: a commitments screen says the category a commitment it keeps is under

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there; and a commitments screen is opened at that roster place as of Monday
  31 August 2026
- **THEN** what it says "Creatine" is made of says the category "Supplements"
- **AND** what it says "Gym" is made of says no category at all

#### Scenario: a commitments screen says a stopped commitment's rhythm and day kept from cannot be changed

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Gym" is stopped there as of
  Sunday 30 August 2026; and a commitments screen is opened at that roster place as of Monday
  31 August 2026
- **THEN** what it says "Gym" is made of says its rhythm and the day it is kept from cannot be changed
- **AND** what it says "Journaling" is made of says they can

#### Scenario: a commitments screen says a stopped commitment's range and target cannot be changed either

- **WHEN** a commitment named "Mood" of the number kind with a range of 1 to 10, one named "Protein"
  of the total kind with a target of 120, and one named "Weight" of the number kind with a range of
  40 to 150, all on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on
  at a roster place; "Mood" and "Protein" are stopped there as of Sunday 30 August 2026; and a
  commitments screen is opened at that roster place as of Monday 31 August 2026
- **THEN** what it says "Mood" is made of says its range cannot be changed, and what it says
  "Protein" is made of says its target cannot be changed
- **AND** what it says "Weight" is made of says its range can be changed

#### Scenario: a commitments screen says nothing about a commitment on neither of its lists

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Gym" is deleted there; and
  a commitments screen is opened at that roster place as of Monday 31 August 2026
- **THEN** it says nothing about what "Gym" is made of
- **AND** it says nothing about what a commitment named "Run" alike in every other way, which its
  roster has never held, is made of

#### Scenario: a commitments screen says the kind a commitment it keeps takes, with what that kind carries

- **WHEN** a commitment named "Gym" of the tick kind, one named "Mood" of the number kind with a
  range of 1 to 10, one named "Journal" of the note kind, and one named "Protein" of the total kind
  with a target of 120, all on a schedule listing all seven weekdays and all kept from 1 January
  2026, are taken on at a roster place; and a commitments screen is opened at that roster place as of
  Monday 31 August 2026
- **THEN** what it says each is made of names the tick kind, the number kind carrying a range whose
  lowest is 1 and whose highest is 10, the note kind, and the total kind carrying a target of 120, in
  that order

#### Scenario: a commitments screen says a number commitment carrying no range takes the number kind and no range

- **WHEN** a commitment named "Weight" of the number kind carrying no range, and one named "Gym" of
  the tick kind, both on a schedule listing all seven weekdays and kept from 1 January 2026, are
  taken on at a roster place; "Weight" is stopped there as of Sunday 30 August 2026; and a
  commitments screen is opened at that roster place as of Monday 31 August 2026
- **THEN** what it says "Weight" is made of names the number kind carrying no range
- **AND** it says that "Weight"'s rhythm and the day it is kept from cannot be changed

#### Scenario: a commitments screen says what a commitment it has stopped is made of

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there and stopped there as of Sunday 30 August 2026; and a commitments
  screen is opened at that roster place as of Monday 31 August 2026
- **THEN** what it says "Creatine" is made of names "Creatine", a weekday-set rhythm of all seven
  weekdays, 1 January 2026 as the day it is kept from, and the category "Supplements"
- **AND** it says that "Creatine"'s rhythm and the day it is kept from cannot be changed
#### Scenario: a commitments screen says a commitment's earliest era's day kept from and its newest era's rhythm

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and "Gym" is changed through it to a weekday-set rhythm of Tuesday and
  Thursday, under no category
- **THEN** what it says "Gym" is made of says the day kept from 1 January 2026
- **AND** it says a weekday-set rhythm of Tuesday and Thursday
- **AND** it says nothing naming Monday 31 August 2026, the day the newest era began

#### Scenario: a commitments screen says the usual amounts a total commitment declares, smallest first, and none for another kind

- **WHEN** a commitment named "Protein" of the total kind with a target of 120, declaring a usual
  amount of 35 named "Müesli" and one of 20 with no name, and one named "Gym" of the tick kind, both
  on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; and a commitments screen is opened at that roster place as of Monday 31 August 2026
- **THEN** what it says "Protein" is made of names 20 with no name and 35 named "Müesli", in that
  order
- **AND** what it says "Gym" is made of names no usual amounts

### Requirement: A commitments screen offers the categories in use

A commitments screen SHALL offer the categories already in use: the categories the commitments it
keeps are under, each once, in the order it draws its groups, and a screen keeping nothing under any
category SHALL offer none. They SHALL be read off the roster it is drawing rather than held
anywhere, so a category whose last kept commitment has been put under another SHALL be gone from
what is offered at the same moment its heading goes, and a category that no heading shows SHALL
never be offered. A category on a commitment the screen has stopped SHALL NOT be offered. Two
spellings that differ only in case are two categories and SHALL be offered as two: the screen MUST
NOT fold the case of a category and MUST NOT match one loosely against a category already in use,
here or anywhere else it handles one. What it offers SHALL be what the roster holds, exactly as the
roster holds it, and a category a person types that matches none of them SHALL be accepted exactly
as typed and become a group of its own.

#### Scenario: a commitments screen offers the categories the commitments it keeps are under, each once

- **WHEN** a commitment named "Creatine", then one named "Gym", then one named "Magnesium", then one
  named "Finances", all on a schedule listing all seven weekdays and kept from 1 January 2026, are
  taken on at a roster place; "Creatine" and "Magnesium" are put under the category "Supplements"
  there and "Gym" under "Sport"; and a commitments screen is opened at that roster place as of
  Monday 31 August 2026
- **THEN** the categories it offers are "Supplements" and then "Sport", in the order it draws its
  groups
- **AND** "Supplements" is offered once

#### Scenario: a commitments screen keeping nothing under a category offers none

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; and a commitments screen is
  opened at that roster place as of Monday 31 August 2026
- **THEN** the categories it offers are none
- **AND** what it keeps is one group, with no category, holding "Gym" and then "Journaling"

#### Scenario: a commitments screen offers no category that only a commitment it has stopped is under

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there and stopped there as of Sunday 30 August 2026; and a commitments
  screen is opened at that roster place as of Monday 31 August 2026
- **THEN** the categories it offers are none
- **AND** after "Creatine" is taken up again through the screen, the categories it offers are
  "Supplements"

#### Scenario: a category no longer under any commitment kept is no longer offered

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there; a commitments screen is opened at that roster place as of Monday
  31 August 2026; and "Creatine" is changed through it to the category "Morning", on the name, the
  rhythm and the day kept from it already has
- **THEN** the categories it offers are "Morning"
- **AND** "Supplements" is not among them

#### Scenario: a commitments screen does not fold the case of a category it is given

- **WHEN** a commitment named "Creatine" and one named "Magnesium", both on a schedule listing all
  seven weekdays and kept from 1 January 2026, are taken on at a roster place; a commitments screen
  is opened at that roster place as of Monday 31 August 2026; "Creatine" is changed through it to the
  category "Supplements"; and "Magnesium" is changed through it to the category "supplements", each
  on the name, the rhythm and the day kept from it already has
- **THEN** what it keeps is two groups, "Supplements" holding "Creatine" and then "supplements"
  holding "Magnesium"
- **AND** the categories it offers are "Supplements" and then "supplements"

#### Scenario: a commitment defined under a category differing only in case from one in use is a group of its own

- **WHEN** a commitment named "Creatine" on a schedule listing all seven weekdays, kept from 1
  January 2026, is taken on at a roster place and put under the category "Supplements" there; a
  commitments screen is opened at that roster place as of Monday 31 August 2026; and a commitment
  named "Magnesium" on a weekday-set rhythm of all seven weekdays, kept from that same day, under
  the category "supplements", is defined through it
- **THEN** it is not refused
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then "supplements"
  holding "Magnesium"
- **AND** the categories it offers are "Supplements" and then "supplements"

#### Scenario: a commitments screen does not drop a commitment into a group whose category differs only in case

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there; a commitments screen is opened at that roster place as of Monday 31
  August 2026; and "Gym" is moved to the offset 0 in the group "supplements"
- **THEN** nothing is refused and the screen holds no refused change
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then a group with no
  category holding "Gym"

### Requirement: A commitment's kind is exactly one of a tick, a number, a note or a total

A commitment's kind SHALL be exactly one of four: a tick, a number, a note or a total. There SHALL
be no fifth and no way to hold none.

A tick and a note SHALL carry nothing, a number MAY carry a range, and a total MUST carry a target.
A range SHALL belong to the number kind and a target to the total kind, and the system MUST NOT
offer any way of attaching either to a kind it does not belong to: a commitment of a kind with no
room for one SHALL be one that cannot be formed at all, rather than one refused when it is tried.

A commitment SHALL read its kind back, along with whatever that kind carries. A commitment formed
without a kind named SHALL be of the plain kind, a tick, and naming the tick explicitly SHALL name
that same kind. The kind SHALL NOT enter into whether a commitment is due.

#### Scenario: a commitment of each of the four kinds is formed and reads its kind back

- **WHEN** four commitments are formed, all named "Gym", all on a schedule listing Monday,
  Wednesday and Saturday and all kept from 1 January 2026 — one of the tick kind, one of the number
  kind carrying no range, one of the note kind, and one of the total kind with a target of 120
- **THEN** each of the four reads its own kind back
- **AND** the total reads back a target of 120

#### Scenario: a commitment formed without a kind is of the plain kind

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is formed without a kind being named
- **THEN** its kind reads back as the tick kind
- **AND** one formed alike in every way with the tick kind named reads back that same kind

#### Scenario: a commitment's kind does not change whether it is due

- **WHEN** two commitments named "Gym" are formed on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, one of the tick kind and one of the number kind carrying a
  range of 40 to 150
- **THEN** both are due on Monday 31 August 2026
- **AND** neither is due on Tuesday 1 September 2026

### Requirement: A commitments screen takes a commitment it has stopped up again in one tap

A commitments screen SHALL take a commitment it has stopped up again from the day the screen was
handed, without asking for confirmation, a name, a rhythm or a day. It SHALL keep that at the roster
place before either list says so; the commitment SHALL then be in what the screen keeps, in the place
it has, and not in what it has stopped. A commitments screen asked to take up again a commitment its
roster has not stopped SHALL do nothing and SHALL say nothing. One whose name a commitment its roster
keeps already has SHALL be refused as a name already in use, said against that stopped commitment
rather than on the sheet, and one it could not keep at the roster place SHALL be refused as a roster
that could not be written, each leaving both lists as they were.

#### Scenario: a commitment taken up again through a commitments screen moves from what it has stopped to what it keeps

- **WHEN** a commitment named "Journaling" and then one named "Gym", both on a schedule listing all
  seven weekdays and kept from 1 January 2026, are taken on at a roster place; "Gym" is stopped there
  as of Sunday 30 August 2026; a commitments screen is opened at that roster place as of Monday
  31 August 2026; and "Gym" is taken up again through it
- **THEN** what it keeps is two entries, named "Journaling" and then "Gym"
- **AND** what it has stopped is nothing
- **AND** a roster store opened afterwards at that place answers with "Gym" when asked what it had
  not stopped keeping on Tuesday 1 September 2026

#### Scenario: taking a commitment up again through a commitments screen asks for no confirmation

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; "Gym" is stopped there as of Sunday 30 August 2026;
  a commitments screen is opened at that roster place as of Monday 31 August 2026; and "Gym" is
  taken up again through it
- **THEN** nothing is awaiting confirmation at any point
- **AND** what it keeps is one entry, named "Gym", with nothing else asked of the screen

#### Scenario: a commitments screen asked to take up again a commitment it has not stopped does nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and "Gym" is taken up again through it
- **THEN** nothing is refused
- **AND** what it keeps is one entry, named "Gym", and what it has stopped is nothing
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a take-up-again a commitments screen could not keep leaves both its lists as they were

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Gym" is stopped there as
  of Sunday 30 August 2026; a commitments screen is opened at that roster place as of Monday 31
  August 2026; what is at that place is then made impossible to write; and "Gym" is taken up again
  through the screen
- **THEN** it is refused as a roster that could not be written
- **AND** what it keeps is one entry, named "Journaling", and what it has stopped is one entry,
  named "Gym"

#### Scenario: taking a commitment up again is refused where a commitment the screen keeps already has its name

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a
  roster written in the form used before a commitment had an identity, whose entries are "Gym" on a
  schedule listing Monday and Wednesday, kept from 1 January 2026 and kept, and "Gym" on a schedule
  listing Tuesday and Thursday, kept from 1 January 2026 and stopped as of Sunday 30 August 2026;
  and the stopped commitment is taken up again through it
- **THEN** it is refused as a name already in use, naming "Gym", said against the stopped commitment
- **AND** what it keeps is one entry, named "Gym", saying "Mon, Wed", and what it has stopped is
  one, named "Gym", saying "Tue, Thu"
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a commitment taken up again through a commitments screen days after its stop begins a new era on the day the screen was handed

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; "Gym" is stopped there as of Sunday 23 August 2026;
  a commitments screen is opened at that roster place as of Monday 31 August 2026; and "Gym" is
  taken up again through it
- **THEN** a roster store opened afterwards at that place reads back two eras of "Gym", the newer
  kept from Monday 31 August 2026 and the older kept until Sunday 23 August 2026
- **AND** the era it answers with on Sunday 30 August 2026 is not due that day

#### Scenario: a commitment stopped and taken up again on one day through a commitments screen is one era, as though it had never been stopped

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  and at a record place where nothing has been kept as of Monday 31 August 2026; and it is asked to
  stop keeping "Gym", the stop is confirmed, and "Gym" is then taken up again through it
- **THEN** what it keeps is one entry, named "Gym", and what it has stopped is nothing
- **AND** a roster store opened afterwards at that place reads back one era of "Gym", kept from
  1 January 2026, and answers with it on Monday 31 August 2026
- **AND** a commitment alike whose record place holds a tick for it on Monday 31 August 2026,
  stopped through a screen opened as of that day and taken up again through one opened as of
  Tuesday 1 September 2026, reads back one era too

#### Scenario: an interval commitment taken up again through a commitments screen begins its count on the day the screen was handed

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Tuesday 4 August
  2026, kept from that day, is taken on at a roster place; "Nails" is stopped there as of Sunday
  23 August 2026; a commitments screen is opened at that roster place as of Monday 31 August 2026;
  and "Nails" is taken up again through it
- **THEN** a roster store opened afterwards at that place answers on Monday 31 August 2026 with an
  era of "Nails" due that day and on Friday 4 September 2026
- **AND** that era is not due on Tuesday 1 September 2026, a day its count from 4 August 2026 fell on

#### Scenario: a commitment defined and stopped on one day and taken up again on a later day is kept from that later day

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place and a record
  place where nothing has been kept; a commitment named "Gym" on a weekday-set rhythm of all seven
  weekdays, kept from that same day, is defined through it and stopped through it; and a commitments
  screen opened at those places as of Monday 7 September 2026 takes "Gym" up again
- **THEN** what the second screen keeps is one entry, named "Gym"
- **AND** a roster store opened afterwards at that place reads back one era of "Gym", kept from
  Monday 7 September 2026

### Requirement: A commitments screen moves a commitment among the ones it is keeping

A commitments screen SHALL move a commitment on the list of what it keeps, on being given that
commitment, the group it was dropped in and an offset counted over the entries drawn in that group
as they stand before the move, from 0, before the first of them, to the number drawn in that group,
and SHALL keep the move at the roster place before the list says so. It SHALL ask for no
confirmation and for nothing else. The commitment SHALL be put under the category of the group it
was dropped in, and a row dropped among the entries under no category has its category taken off. It
SHALL come to stand immediately before the entry drawn at that offset in that group, or after the
last entry drawn in it where the offset is the number drawn in it. The end of a group is a place a
drop can reach, and reaching it SHALL file the commitment in that group and not in the one drawn
after it. A group whose first commitment has been moved away SHALL afterwards be drawn where its
next commitment sits.

On the offset an entry is drawn at within its own group and the one just after it, the screen SHALL
change neither the order nor the category, SHALL refuse nothing and SHALL say nothing; those two
carve out nothing anywhere else, and a commitment dropped in any group but the one it is already in
SHALL be filed there at every offset that group has. A screen asked to move a commitment neither
list holds, one it has stopped, one into a group it draws none of — a category no commitment it
keeps is under, no category at all included — or one to an offset that group does not have SHALL do
nothing and SHALL say nothing. A move it could not keep at the roster place SHALL be refused as a
roster that could not be written, SHALL name the commitment it was asked to move, and SHALL leave
both lists as they were and the commitment under the category it was already under.

#### Scenario: a commitment moved through a commitments screen is where it was dropped, and is kept there

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; a commitments screen is opened at that roster place as of Monday 31 August 2026; and
  "Journaling" is moved to the offset 0
- **THEN** nothing is refused
- **AND** what it keeps is three entries, named "Journaling", "Water plants" and then "Gym"
- **AND** a commitments screen opened afterwards at that place as of that same day keeps those three
  in that same order

#### Scenario: an offset a commitments screen is given is counted over what it keeps before the move

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; a commitments screen is opened at that roster place as of Monday 31 August 2026; and "Water
  plants" is moved to the offset 2
- **THEN** what it keeps is three entries, named "Gym", "Water plants" and then "Journaling"
- **AND** a screen alike in every way that moves "Water plants" to the offset 3 instead keeps "Gym",
  "Journaling" and then "Water plants"

#### Scenario: a commitments screen asked to move a commitment it has stopped does nothing and says nothing

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Gym" is stopped there as of
  Sunday 30 August 2026; a commitments screen is opened at that roster place as of Monday
  31 August 2026; and it is asked to move "Gym" to the offset 0
- **THEN** nothing is refused and the screen holds no refused change
- **AND** what it keeps is one entry, named "Journaling", and what it has stopped is one entry, named
  "Gym"

#### Scenario: a commitments screen asked to move a commitment on neither of its lists does nothing and says nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and it is asked to move a commitment named "Journaling" on that same
  schedule and kept-from day, formed directly and never taken on, to the offset 0
- **THEN** nothing is refused and the screen holds no refused change
- **AND** what it keeps is one entry, named "Gym"

#### Scenario: a commitments screen given an offset the list it keeps does not have does nothing and says nothing

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; a commitments screen is
  opened at that roster place as of Monday 31 August 2026; and "Gym" is moved to the offset 3, which
  a list of two does not have
- **THEN** nothing is refused and the screen holds no refused change
- **AND** what it keeps is two entries, named "Gym" and then "Journaling"
- **AND** moving "Gym" to the offset -1 refuses nothing and leaves what it keeps the same again

#### Scenario: a move a commitments screen could not keep leaves both its lists as they were

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; a commitments screen is
  opened at that roster place as of Monday 31 August 2026; what is at that place is then made
  impossible to write; and "Journaling" is moved to the offset 0
- **THEN** it is refused as a roster that could not be written
- **AND** what it keeps is two entries, named "Gym" and then "Journaling", and what it has stopped is
  nothing

#### Scenario: a move that drops a commitment where it already is changes nothing and refuses nothing

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; a commitments screen is
  opened at that roster place as of Monday 31 August 2026; the content at that place is read; and
  "Journaling" is moved to the offset 2
- **THEN** nothing is refused and the screen holds no refused change
- **AND** what it keeps is two entries, named "Gym" and then "Journaling"
- **AND** the content at that place is byte-for-byte what was read before the move

#### Scenario: a commitments screen shown again lists what it keeps in the order it was moved into

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; a commitments screen is opened at that roster place as of Monday 31 August 2026;
  "Journaling" is moved to the offset 0; and the screen is shown again as of Tuesday
  1 September 2026
- **THEN** what it keeps is three entries, named "Journaling", "Water plants" and then "Gym"

#### Scenario: a commitment moved and then stopped through a commitments screen keeps the place it was moved to

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; a commitments screen is opened at that roster place as of Monday 31 August 2026;
  "Journaling" is moved to the offset 0; and the screen is then asked to stop keeping "Journaling"
  and the stop is confirmed
- **THEN** what it keeps is two entries, named "Water plants" and then "Gym"
- **AND** what it has stopped is one entry, named "Journaling"
- **AND** a roster store opened afterwards at that place answers with "Journaling", then "Water
  plants", then "Gym" when asked what it had not stopped keeping on Sunday 30 August 2026

#### Scenario: a commitment dropped among the entries under no category has its category taken off

- **WHEN** a commitment named "Creatine", then one named "Gym", then one named "Journaling", all on
  a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; "Creatine" is put under the category "Supplements" there; a commitments screen is opened at
  that roster place as of Monday 31 August 2026; and "Creatine" is moved to the offset 2 in the
  group under no category, which is the number of entries drawn in it
- **THEN** nothing is refused
- **AND** what it keeps is one group, with no category, holding "Gym", then "Journaling", then
  "Creatine"

#### Scenario: an offset a commitments screen is given is counted over the group a drop landed in and not over the roster's own order

- **WHEN** a commitment named "Gym", then one named "Creatine", then one named "Magnesium", all on
  a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; "Creatine" and "Magnesium" are put under the category "Supplements" there; a commitments
  screen is opened at that roster place as of Monday 31 August 2026; and "Gym" is moved to the
  offset 1 in the group "Supplements"
- **THEN** what it keeps is one group, "Supplements", holding "Creatine", then "Gym", then
  "Magnesium" — the offset naming the entry drawn at it in that group, "Magnesium", and not the
  commitment the roster holds at it, which is "Creatine"
- **AND** a roster store opened afterwards at that place reads back "Creatine", then "Gym", then
  "Magnesium", all three under "Supplements"
- **AND** a screen alike in every way asked to move "Gym" to the offset 3 in the group
  "Supplements", which a group of two entries does not have though the list it draws does, refuses
  nothing and leaves what it keeps exactly as it was

#### Scenario: a drop where a commitment is already drawn changes neither its place nor its category

- **WHEN** a commitment named "Creatine", then one named "Gym", all on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there; a commitments screen is opened at that roster place as of Monday
  31 August 2026; the content at that place is read; and "Creatine" is moved to the offset 1 in the
  group "Supplements"
- **THEN** nothing is refused and the screen holds no refused change
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then a group with no
  category holding "Gym"
- **AND** moving "Creatine" to the offset 0 in that same group leaves both of those true again
- **AND** the content at that place is byte-for-byte what was read before either move

#### Scenario: a commitment dropped after the last entry of a group is drawn at the end of that group

- **WHEN** a commitment named "Creatine", then one named "Magnesium", then one named "Gym", then one
  named "Journaling", all on a schedule listing all seven weekdays and kept from 1 January 2026, are
  taken on at a roster place; "Creatine" and "Magnesium" are put under the category "Supplements"
  there and "Gym" and "Journaling" under "Sport"; a commitments screen is opened at that roster
  place as of Monday 31 August 2026; and "Journaling" is moved to the offset 2 in the group
  "Supplements", which is the number of entries drawn in it
- **THEN** nothing is refused
- **AND** what it keeps is two groups, "Supplements" holding "Creatine", then "Magnesium", then
  "Journaling", and "Sport" holding "Gym"
- **AND** "Journaling" is under "Supplements" and not under "Sport", whose first entry is drawn
  immediately after it

#### Scenario: a commitments screen asked to move a commitment into a group it draws none of does nothing and says nothing

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; both are put under the
  category "Supplements" there; a commitments screen is opened at that roster place as of Monday
  31 August 2026; the content at that place is read; and "Gym" is moved to the offset 0 in the group
  under no category, which nothing it keeps is under
- **THEN** nothing is refused and the screen holds no refused change
- **AND** what it keeps is one group, "Supplements", holding "Creatine" and then "Gym"
- **AND** moving "Gym" to the offset 0 in the group "Sport", which nothing it keeps is under either,
  leaves that true again
- **AND** the content at that place is byte-for-byte what was read before either move

#### Scenario: moving a group's only entry into another group leaves one heading fewer

- **WHEN** a commitment named "Creatine", then one named "Gym", then one named "Journaling", all on
  a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; "Creatine" is put under the category "Supplements" there and "Gym" under "Sport"; a
  commitments screen is opened at that roster place as of Monday 31 August 2026; and "Gym" is moved
  to the offset 0 in the group "Supplements"
- **THEN** what it keeps is two groups, "Supplements" holding "Gym" and then "Creatine", and then a
  group with no category holding "Journaling"
- **AND** no group is drawn under "Sport"

#### Scenario: a group whose first commitment is moved into another group is drawn where its next commitment sits

- **WHEN** a commitment named "Creatine", then one named "Gym", then one named "Magnesium", all on a
  schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster place;
  "Creatine" and "Magnesium" are put under the category "Supplements" there and "Gym" under "Sport";
  a commitments screen is opened at that roster place as of Monday 31 August 2026; and "Creatine" is
  moved to the offset 1 in the group "Sport"
- **THEN** nothing is refused
- **AND** what it keeps is two groups, "Sport" holding "Gym" and then "Creatine", and then
  "Supplements" holding "Magnesium"

#### Scenario: a move a commitments screen could not keep leaves the commitment under the category it was already under

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there; a commitments screen is opened at that roster place as of Monday 31
  August 2026; what is at that place is then made impossible to write; and "Gym" is moved to the
  offset 0 in the group "Supplements"
- **THEN** it is refused as a roster that could not be written
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then a group with no
  category holding "Gym"

### Requirement: A commitments screen refuses to define a commitment whose range is not a range, or whose target is not a target

A commitments screen SHALL refuse to define a commitment of the number kind whose range is not a
range, and one of the total kind whose target is not a target; nothing SHALL be kept at the roster
place, neither of its lists SHALL change, and each SHALL be held as a refused change against
defining a commitment. A range is not a range when its lowest is above its highest, when either end
is not a number, or when one end holds something and the other is blank, which is its own refusal
and not a range left blank. A target is not a target when it is not a number, when it is not above
zero, or when it is blank. Both ends of a range left blank SHALL NOT be this refusal and SHALL NOT
be a refusal at all: it is a commitment of the number kind carrying no range. A range or a target
left in a field the kind chosen has no room for is not refused, as *A commitments screen defines a
commitment from a name, a rhythm and the day it is kept from* says.

The three ways a range fails SHALL be one refusal, told apart from every other this screen makes but
not from each other, and the three ways a target fails SHALL be one refusal likewise; the two SHALL
be told apart from each other. This screen SHALL refuse exactly what the value refuses and SHALL
invent nothing, and the `commitment` capability's own rules for a range and a target are unchanged
by this requirement. A lowest equal to its highest is a range of exactly one value, a range end may
be negative and may be zero, and a target may carry a decimal fraction and SHALL NOT be rounded to a
whole number. A number typed with more significant digits than this system keeps exactly is not a
number and SHALL be refused as such rather than kept shortened.

#### Scenario: a commitments screen refuses a range end that is not a number

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Mood" on a weekday-set rhythm of all seven weekdays,
  kept from that same day, under no category, of the number kind with a lowest of "one" and a highest
  of "10", is defined through it
- **THEN** it is refused as a range that is not a range
- **AND** a commitment alike in every way with a lowest of "1" and a highest of "1e2" is refused the
  same way
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a commitments screen refuses a range with one end typed and the other blank

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Weight" on a weekday-set rhythm of all seven
  weekdays, kept from that same day, under no category, of the number kind with a lowest of "40" and
  a highest of "", is defined through it
- **THEN** it is refused as a range that is not a range
- **AND** a commitment alike in every way with a lowest of "  " and a highest of "150" is refused the
  same way
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a commitments screen refuses a target that is not a number

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Protein" on a weekday-set rhythm of all seven
  weekdays, kept from that same day, under no category, of the total kind with a target of "120g", is
  defined through it
- **THEN** it is refused as a target that is not a target
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a commitments screen refuses a target that is not above zero

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Protein" on a weekday-set rhythm of all seven
  weekdays, kept from that same day, under no category, of the total kind with a target of "0", is
  defined through it
- **THEN** it is refused as a target that is not a target
- **AND** a commitment alike in every way with a target of "-1" is refused the same way
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a commitments screen refuses a total with nothing in its target field

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Protein" on a weekday-set rhythm of all seven
  weekdays, kept from that same day, under no category, of the total kind with a target of "", is
  defined through it
- **THEN** it is refused as a target that is not a target
- **AND** a commitment alike in every way with a target of "   " is refused the same way
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a range end and a target of more than thirty-eight significant digits are not numbers

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Mood" on a weekday-set rhythm of all seven weekdays,
  kept from that same day, under no category, of the number kind with a lowest of "1" and a highest
  of a 1 followed by thirty-nine 9s, is defined through it; and then one named "Protein" alike in
  rhythm, day and category, of the total kind with a target of that same number
- **THEN** the first is refused as a range that is not a range and the second as a target that is not
  a target
- **AND** a commitment named "Mood" alike in every way whose highest is a 1 followed by
  thirty-seven 9s is not refused
- **AND** what the screen keeps is that one entry, named "Mood"

#### Scenario: a commitments screen accepts a range of one value, and one whose ends are negative and zero

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and two commitments on a weekday-set rhythm of all seven weekdays, kept from
  that same day, under no category, are defined through it — "Doses" of the number kind with a lowest
  of "7" and a highest of "7", and "Weight change" of the number kind with a lowest of "-40.5" and a
  highest of "0"
- **THEN** neither is refused
- **AND** a roster store opened afterwards at that place holds "Doses" with a range whose lowest and
  highest are both 7, and "Weight change" with a range whose lowest is -40.5 and whose highest is 0

#### Scenario: a commitments screen accepts a target with a decimal fraction, below one

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and two commitments on a weekday-set rhythm of all seven weekdays, kept from
  that same day, under no category, are defined through it — "Dose" of the total kind with a target
  of "0.5" and "Vitamin D" of the total kind with a target of "0.0001"
- **THEN** neither is refused
- **AND** a roster store opened afterwards at that place holds "Dose" with a target of 0.5 and
  "Vitamin D" with a target of 0.0001

#### Scenario: a range a commitments screen refuses is told apart from a target and from its other refusals

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and four commitments on a weekday-set rhythm of all seven weekdays, kept
  from that same day, under no category, are defined through it — "Mood" of the number kind with a
  lowest of "10" and a highest of "1"; "Protein" of the total kind with a target of "0"; "   " of the
  tick kind; and "Finances" of the tick kind on a day-of-the-month rhythm of the 32nd instead
- **THEN** the first is refused as a range that is not a range, the second as a target that is not a
  target, the third as a name that says nothing and the fourth as a rhythm number the calendar will
  not take, each of the four told apart from the other three
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a commitments screen holds a refused range against defining a commitment

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Mood" on a weekday-set rhythm of all seven weekdays,
  kept from that same day, under no category, of the number kind with a lowest of "10" and a highest
  of "1", is defined through it
- **THEN** the screen holds that refusal, against defining a commitment
- **AND** a screen alike in every way asked afterwards to define "Protein" of the total kind with a
  target of "0" holds that refusal instead, against defining a commitment

### Requirement: A change that carries records leaves a save in progress until its roster place is written

A commitments screen SHALL, before a change writes anything at the record place, keep a
save in progress beside the record place naming the commitment its records are carried from and the
one they are carried to, and SHALL take it away once the roster place is written. A change
that carries no record SHALL keep no save in progress. Where it cannot be kept, the change SHALL be
refused as a place that could not be written, writing nothing at either place.

Where the roster place refuses a change whose records were already carried, the screen
SHALL undo the torn save exactly as reading its places does and SHALL then refuse it as a place that
could not be written. Where that undo fails, the screen SHALL from then on hold a torn save it cannot
undo.

#### Scenario: a change that carries records leaves no save in progress once it is kept

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a tick for it on Monday 3 August 2026 is kept at a record
  place; a commitments screen is opened at that roster place and that record place as of Monday
  31 August 2026; and "Gym" is changed through it to the name "Gym 🏋️", under no category
- **THEN** nothing is refused
- **AND** no save in progress is kept beside that record place

#### Scenario: a change that carries no record is kept where nothing beside the record place can be written

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and one named "Run" on a schedule listing all seven weekdays, kept from that same
  day, are taken on at a roster place; a tick for "Gym" on Monday 3 August 2026 is kept at a record
  place in a directory of its own; a commitments screen is opened at those places as of Monday
  31 August 2026; the record place's directory is then made impossible to write, while the roster
  place's directory stays writable; "Gym" is changed through it to a weekday-set rhythm of Tuesday
  and Thursday; and "Run" is changed through it to the name "Running"
- **THEN** neither change is refused
- **AND** what it keeps is an entry named "Gym" saying "Tue, Thu" and an entry named "Running"

#### Scenario: a change refused at the roster place after carrying its records leaves no save in progress and a roster still kept

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a tick for it on Monday 3 August 2026 is kept at a record
  place; a commitments screen is opened at those places as of Monday 31 August 2026; what is at that
  roster place is then made impossible to write; and "Gym" is changed through it to the name
  "Gym 🏋️", under no category
- **THEN** it is refused as a place that could not be written
- **AND** no save in progress is kept beside that record place
- **AND** the screen says it is keeping a roster, and what it keeps is one entry, named "Gym"

### Requirement: A torn save that cannot be undone keeps nothing from the record place

Where a save in progress stands and cannot be undone — it cannot be read or taken away, either place
cannot be read, the record place cannot be written, or its records cannot be carried back — a screen
reading its places SHALL write nothing at either place and SHALL leave the save in progress as it is.
A day screen SHALL then be without its record, saying only that its record could not be read, and
SHALL still draw its rows. A commitments screen SHALL answer as one that cannot read its roster,
listing nothing and changing nothing. Each SHALL try again whenever it reads its places again, and
SHALL keep from both once the torn save is undone.

#### Scenario: a day screen opened on a torn save it cannot undo draws its rows and keeps no tick

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a tick on Monday 31 August 2026 for a commitment named
  "Gym 🏋️" alike in every other way is kept at a record place in the same directory; a save in
  progress naming records carried from "Gym" to "Gym 🏋️" is kept beside that record place; the
  content at the record place and at the save in progress is read; that directory is made impossible
  to write; a day screen of no commitments is opened at those places as of Monday 31 August 2026; and
  its one row is ticked
- **THEN** its day view holds one row, named "Gym", saying the commitment is not kept
- **AND** it says it is not keeping a record, and does not say the record was written by a later
  version of DayByDay
- **AND** the content at the record place and at the save in progress is byte-for-byte what was read

#### Scenario: a commitments screen opened on a save in progress it cannot read lists nothing and defines nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a run of bytes that is not a save in progress is kept where
  one is kept beside a record place where nothing has been kept; the content at that roster place is
  read; a commitments screen is opened at those places as of Monday 31 August 2026; and a commitment
  named "Run" on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined
  through it
- **THEN** defining "Run" is refused as a roster that could not be written
- **AND** it says it is not keeping a roster, what it keeps is nothing, and it does not say that
  records belong to no commitment
- **AND** the content at that roster place and at the save in progress is byte-for-byte what it was
  before the screen was opened

#### Scenario: a torn save a day screen could not undo is undone once it is shown again and its places can be written

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a tick on Monday 31 August 2026 for a commitment named
  "Gym 🏋️" alike in every other way is kept at a record place in the same directory; a save in
  progress naming records carried from "Gym" to "Gym 🏋️" is kept beside that record place; that
  directory is made impossible to write; a day screen of no commitments is opened at those places as
  of Monday 31 August 2026; that directory is made writable again; and the screen is shown again as of
  Monday 31 August 2026
- **THEN** it says it is keeping a record
- **AND** its day view holds one row, named "Gym", saying the commitment is kept
- **AND** no save in progress is kept beside that record place

### Requirement: A commitments screen says whether any record belongs to no commitment

A commitments screen SHALL say, each time it reads its places, whether the record place holds any
record of a commitment its roster holds in no state once carrying back is done, and SHALL go on
saying so for as long as one remains. It SHALL NOT say so where it cannot read either place or holds
a torn save it cannot undo. A day screen SHALL say nothing about such records.

#### Scenario: a commitments screen stops saying records belong to no commitment once their commitment is taken on

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a tick on Tuesday 4 August 2026 for a commitment
  named "Gym 🏋️" on a schedule listing Tuesday and Thursday, kept from that same day, is kept at a
  record place; a commitments screen is opened at those places as of Monday 31 August 2026; "Gym 🏋️"
  is taken on at that roster place by something else; and the screen is shown again as of Monday
  31 August 2026
- **THEN** the screen does not say that records belong to no commitment
- **AND** it said so before it was shown again

#### Scenario: a commitments screen that cannot read its record does not say records belong to no commitment

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a run of bytes that is not what a record is written as is kept
  at a record place; and a commitments screen is opened at those places as of Monday 31 August 2026
- **THEN** the screen does not say that records belong to no commitment
- **AND** the content at that record place is byte-for-byte what it was before the screen was opened

### Requirement: A commitments screen offers all seven weekdays for a form's weekday chips

A commitments screen SHALL offer all seven weekdays as the weekday set a form starts its chips from
where they have nothing behind them — a commitment being defined, and a commitment put onto a
weekday-set rhythm it does not already run on. It SHALL offer the same seven whatever its roster
holds, as the kind and the day it offers for a new commitment already do, and SHALL NOT offer a
weekday set a commitment already runs on in their place: what a commitment is made of is what its
own chips start from.

#### Scenario: a commitments screen offers all seven weekdays for a form's weekday chips

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept
- **THEN** the weekdays it offers for a form's chips are all seven
- **AND** a screen opened at a place keeping a commitment on a schedule listing Monday alone offers
  all seven too, and says that commitment is made of Monday alone

### Requirement: A commitments screen says whether a refusal about a rhythm, a day kept from, a range or a target is about one of them or the whole change

A day already recorded on that a change would leave not due, and a change a stopped commitment does
not take, SHALL be about the field of whichever one of the four things a change is asked with beyond
its name and its category — the rhythm, the day kept from, the range and the target — differs from
what the commitment is made of: the rhythm field, the day-kept-from field, the range field or the
target field. Where more than one of the four differs, each SHALL be about the whole change and no
field. What the commitment is made of, and not what any earlier ask carried, SHALL decide which of
the four differ.

#### Scenario: a day recorded on that a change would leave not due is about the day-kept-from field

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 June 2026,
  is taken on at a roster place; ticks for it on Monday 3 August 2026 and Wednesday 5 August 2026
  are kept at a record place; a commitments screen is opened at that roster place and that record
  place as of Monday 31 August 2026; and "Gym" is changed through it to the day kept from Tuesday
  4 August 2026, on the name and the rhythm it already has, under no category
- **THEN** it is refused as a day already recorded on that the change would leave not due, about the
  day-kept-from field of its sheet

#### Scenario: a change a stopped commitment does not take is about the rhythm field where only the rhythm differs

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place and stopped there as of Sunday 30 August 2026; a
  commitments screen is opened at that roster place and at a record place where nothing has been
  kept as of Monday 31 August 2026; and "Gym" is changed through it to a weekday-set rhythm of
  Tuesday and Thursday, on the name and the day kept from it already has, under no category
- **THEN** it is refused as a change a stopped commitment does not take, about the rhythm field of
  its sheet

#### Scenario: a change a stopped commitment does not take is about the day-kept-from field where only that day differs

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place and stopped there as of Sunday 30 August 2026; a
  commitments screen is opened at that roster place and at a record place where nothing has been
  kept as of Monday 31 August 2026; and "Gym" is changed through it to the day kept from Monday
  5 January 2026, on the name and the rhythm it already has, under no category
- **THEN** it is refused as a change a stopped commitment does not take, about the day-kept-from
  field of its sheet

#### Scenario: a refusal is about the whole change where both the rhythm and the day kept from differ

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place and stopped there as of Sunday 30 August 2026; a
  commitments screen is opened at that roster place and at a record place where nothing has been
  kept as of Monday 31 August 2026; and "Gym" is changed through it to a weekday-set rhythm of
  Tuesday and Thursday, kept from Monday 5 January 2026, on the name it already has, under no
  category
- **THEN** it is refused as a change a stopped commitment does not take, about the whole change and
  about no field of its sheet

#### Scenario: a change a stopped commitment does not take is about the range field where only the range differs

- **WHEN** a commitment named "Mood" of the number kind with a range of 1 to 10 and one named
  "Protein" of the total kind with a target of 120, both on a schedule listing all seven weekdays and
  kept from 1 January 2026, are taken on at a roster place and stopped there as of Sunday
  30 August 2026; a commitments screen is opened at that roster place and at a record place where
  nothing has been kept as of Monday 31 August 2026; and "Mood" is changed through it to a range of
  1 to 5, on the name, rhythm and day kept from it already has, under no category
- **THEN** it is refused as a change a stopped commitment does not take, about the range field of its
  sheet
- **AND** a change of "Protein" to a target of 100, alike in every other way, is about the target
  field of its sheet

#### Scenario: a refusal is about the whole change where a range and another of the four differ

- **WHEN** a commitment named "Mood" of the number kind with a range of 1 to 10, on a schedule
  listing all seven weekdays, kept from 1 January 2026, is taken on at a roster place and stopped
  there as of Sunday 30 August 2026; a commitments screen is opened at that roster place and at a
  record place where nothing has been kept as of Monday 31 August 2026; and "Mood" is changed through
  it to a range of 1 to 5 on a weekday-set rhythm of Tuesday and Thursday, on the name and the day
  kept from it already has, under no category
- **THEN** it is refused as a change a stopped commitment does not take, about the whole change and
  about no field of its sheet
- **AND** a change of "Mood" to a range of 1 to 5 kept from Monday 5 January 2026, on the name and
  rhythm it already has, is about the whole change and no field too

### Requirement: A roster holds a commitment's eras as the entries that carry its identity

A roster SHALL hold each era of a commitment as an entry of its own, and every entry carrying one
identity SHALL be an era of one commitment. The eras of a commitment SHALL stand together in the
roster's order, the newest first and each earlier era immediately behind the one it gave way to.
Every era of one commitment SHALL carry that commitment's name and the sort of its kind, and a
roster MUST NOT hold two eras of one commitment differing in either.

Each era but the newest SHALL carry the day it was kept until, and that day SHALL be the day before
the next era's day kept from or, where the commitment was stopped and taken up again, an earlier
day, the days between being a gap no era holds. Kept and stopped SHALL be states of the commitment rather than of an
era: the newest era SHALL carry the state, and an earlier era SHALL be read back neither
among the commitments the roster keeps nor among those it has stopped. A roster SHALL read back, for
a commitment it holds, its eras newest first, the day it is kept from — its earliest era's — and the
rhythm it runs on, which is its newest era's.

#### Scenario: a roster holding two eras of one commitment reads back one commitment it is keeping

- **WHEN** a roster given a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, puts a new era on it on a schedule listing Tuesday and
  Thursday, kept from 1 September 2026, as of 31 August 2026, under no category
- **THEN** the roster reads back one commitment it is keeping, on Tuesday and Thursday
- **AND** it reads back nothing it has stopped
- **AND** it reads back two eras of that commitment, the one on Tuesday and Thursday first

#### Scenario: a roster says a commitment's day kept from as its earliest era's and its rhythm as its newest era's

- **WHEN** a roster given a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, puts a new era on it on a schedule listing Tuesday and
  Thursday, kept from 1 September 2026, as of 31 August 2026, under no category
- **THEN** the roster says that commitment is kept from 1 January 2026
- **AND** it says the rhythm it runs on is "Tue, Thu"
- **AND** a third era on a schedule of 3 times a week, kept from 1 October 2026, leaves the day kept
  from 1 January 2026 and makes the rhythm "3x a week"

#### Scenario: a roster answers a date with the era of a commitment that holds that day

- **WHEN** a roster given a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, puts a new era on it on a schedule listing Tuesday and
  Thursday, kept from 1 September 2026, as of 31 August 2026, under no category
- **THEN** asked about 31 August 2026 it answers with both eras, the one on Tuesday and Thursday
  first
- **AND** asked about 1 September 2026 it answers with the one on Tuesday and Thursday alone

#### Scenario: an earlier era of a stopped commitment is in neither what a roster keeps nor what it has stopped

- **WHEN** a roster given a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, puts a new era on it on a schedule listing Tuesday and
  Thursday, kept from 1 September 2026, as of 31 August 2026, under no category, and then stops
  keeping it as of 30 September 2026
- **THEN** the roster reads back nothing it is keeping and one commitment it has stopped, on Tuesday
  and Thursday
- **AND** it reads back two eras of that commitment

#### Scenario: a roster holding eras of two commitments keeps each commitment's eras together

- **WHEN** a roster given a commitment named "Gym" and then one named "Run", both on a schedule
  listing Monday, Wednesday and Saturday and both kept from 1 January 2026, puts a new era on "Gym"
  on a schedule listing Tuesday and Thursday, kept from 1 September 2026, as of 31 August 2026,
  under no category
- **THEN** the roster reads back two commitments it is keeping, "Gym" first and "Run" second
- **AND** it reads back two eras of "Gym" and one of "Run"

### Requirement: A roster renames a commitment through every era of it

A roster SHALL rename a commitment it holds, on being given that commitment and a name, and SHALL
write that name on every era of it. Each era's schedule, day kept from, kind and day kept until, the
commitment's identity, its state, its category and its place in the roster's order SHALL be left
exactly as they were, and the roster SHALL report that it renamed. It SHALL rename a commitment in
either of the two states it holds one in.

The roster SHALL refuse to rename a commitment it does not hold at all, and SHALL refuse a name a
commitment it keeps or has stopped keeping already has, as *A roster refuses a commitment whose name
one it keeps or has stopped already has* says; it SHALL report each and SHALL be left exactly as it
was. Renaming a commitment to the name it already has SHALL change nothing, SHALL NOT be refused,
and SHALL NOT be read as that commitment's own name being in use. Renaming SHALL change nothing
recorded against the commitment and SHALL leave every other roster untouched.

#### Scenario: renaming a commitment writes the new name on every era of it

- **WHEN** a roster given a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, puts a new era on it on a schedule listing Tuesday and
  Thursday, kept from 1 September 2026, as of 31 August 2026, under no category, and is then asked
  to rename it "Lifting"
- **THEN** the roster reports that it renamed the commitment
- **AND** both its eras read back the name "Lifting"
- **AND** each era's schedule and day kept from are what they were

#### Scenario: a renamed commitment keeps its place, its category and its state

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym" under the category
  "Sport", then one named "Journaling", all on a schedule listing Monday, Wednesday and Saturday and
  all kept from 1 January 2026, stops keeping "Gym" as of 31 January 2026 and is then asked to
  rename it "Lifting"
- **THEN** the roster reports that it renamed the commitment
- **AND** it reads back two commitments it keeps, "Water plants" then "Journaling", and one it has
  stopped, named "Lifting"
- **AND** taking "Lifting" up again reads it back in the group "Sport", between "Water plants" and
  "Journaling"

#### Scenario: renaming a commitment a roster does not hold is refused and leaves the roster as it was

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is asked to rename a commitment it does not hold "Lifting"
- **THEN** the roster reports that it did not rename the commitment
- **AND** the roster is the same roster as one that was never asked

#### Scenario: renaming a commitment to a name another commitment already has is refused

- **WHEN** a roster given a commitment named "Gym" and one named "Run", both on a schedule listing
  Monday, Wednesday and Saturday and both kept from 1 January 2026, is asked to rename "Gym" "Run"
- **THEN** the roster reports that it did not rename the commitment
- **AND** the roster is the same roster as one that was never asked
- **AND** a roster that had stopped keeping "Run" refuses that rename too, and one that had deleted
  "Run" makes it

#### Scenario: renaming a commitment to the name it already has changes nothing and is not refused

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is asked to rename it "Gym"
- **THEN** the roster reports that it renamed the commitment
- **AND** the roster is the same roster as one that was never asked
- **AND** a roster asked to rename it "GYM" reports that it renamed it and reads the name back as
  "GYM"

#### Scenario: renaming a commitment on a copy of a roster leaves the roster it was copied from unchanged

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is copied, and the copy renames that commitment "Lifting"
- **THEN** the copy reads back one commitment named "Lifting"
- **AND** the roster it was copied from still reads back one named "Gym" and is not the same roster
  as the copy

### Requirement: A roster store folds a roster kept before a commitment had an identity

A roster store reading a roster kept in a form written before a commitment had an identity SHALL
fold it once, as it reads it, and SHALL read every later form as it stands. Each entry the stored
roster keeps or has stopped keeping SHALL become a commitment of its own, with an identity of its
own, in the place and the state and under the category it was held in.

Each entry the stored roster holds removed SHALL be judged in the order the roster holds them. One
whose name and kind sort are a commitment's, and whose day kept until is the day before the day
kept from of the era immediately in front of it in that chain, SHALL become an earlier era of that
commitment, carrying its identity and its name; where more than one answers, the nearest in the
roster's order SHALL be taken. One that chains to nothing but whose name and kind sort are those of
a commitment the stored roster keeps or has stopped SHALL become a stopped commitment of its own,
with an identity of its own, keeping the day it was kept until. Every other removed entry SHALL be
dropped, and no entry SHALL be held removed once the fold is done.

The fold SHALL say nothing to the person, SHALL invent no name and SHALL rename nothing: two
commitments it leaves holding one name SHALL both stand. It MUST NOT change what is at the place;
the next change kept there SHALL be written whole in the form this app writes.

#### Scenario: a chain of removed entries folds into the eras of the commitment in front of it

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Gym" on a schedule listing Tuesday and Thursday,
  kept from 1 March 2026 and kept; "Gym" on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 February 2026, removed and kept until 28 February 2026; and "Gym" on a schedule of 3 times
  a week, kept from 1 January 2026, removed and kept until 31 January 2026
- **THEN** it opens without error
- **AND** its roster reads back one commitment it is keeping, named "Gym", saying "Tue, Thu"
- **AND** it reads back three eras of that commitment, newest first, and nothing it has stopped
- **AND** it says that commitment is kept from 1 January 2026

#### Scenario: a removed entry nothing kept or stopped resembles is dropped by the fold

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026 and kept, and "Yoga" on that same schedule, kept from
  1 January 2026, removed and kept until 31 January 2026
- **THEN** its roster reads back one commitment it is keeping, named "Gym", and one era of it
- **AND** it reads back nothing it has stopped and holds nothing removed
- **AND** asked about 31 January 2026 it answers with "Gym" alone

#### Scenario: a removed entry that resembles a live commitment but chains to nothing becomes a stopped commitment

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Gym" on a schedule listing Tuesday and Thursday,
  kept from 1 March 2026 and kept, and "Gym" on a schedule listing Monday, Wednesday and Saturday,
  kept from 1 January 2026, removed and kept until 20 February 2026
- **THEN** its roster reads back one commitment it is keeping, named "Gym", saying "Tue, Thu", and
  one it has stopped, named "Gym", saying "Mon, Wed, Sat"
- **AND** the two are different commitments, each with one era
- **AND** it says the commitment it keeps is kept from 1 March 2026

#### Scenario: the fold takes the nearest of two removed entries that both chain

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Gym" on a schedule listing Tuesday and Thursday,
  kept from 4 March 2026 and kept; "Gym" on a schedule listing Monday, kept from 1 February 2026,
  removed and kept until 3 March 2026; and "Gym" on a schedule listing Wednesday, kept from
  1 January 2026, removed and kept until 3 March 2026
- **THEN** its roster reads back one commitment it is keeping with two eras, the newer on Tuesday
  and Thursday and the older on Monday
- **AND** it says that commitment is kept from 1 February 2026
- **AND** it reads back one commitment it has stopped, saying "Wed"

#### Scenario: a removed entry of another kind sort does not fold as an era

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Mood" of the number kind with a range of 1 to 5,
  kept from 1 March 2026 and kept, and "Mood" of the note kind, kept from 1 January 2026, removed
  and kept until 28 February 2026, both on a schedule listing all seven weekdays
- **THEN** its roster reads back one commitment it is keeping, of the number kind, with one era
- **AND** it reads back nothing it has stopped and holds nothing removed

#### Scenario: an era whose range differs folds behind the commitment in front of it

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Mood" of the number kind with a range of 1 to 5, on
  a schedule listing all seven weekdays, kept from 1 March 2026 and kept, and "Mood" of the number
  kind with a range of 1 to 10, alike in schedule, kept from 1 January 2026, removed and kept until
  28 February 2026
- **THEN** its roster reads back one commitment it is keeping with two eras, the newer ranging 1 to
  5 and the older 1 to 10
- **AND** it says that commitment is kept from 1 January 2026

#### Scenario: the fold leaves two commitments holding one name where the stored roster held two

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Gym" on a schedule listing Monday, kept from
  1 January 2026 and kept, and "Gym " — the same word with a trailing space — on a schedule listing
  Tuesday, kept from 1 January 2026 and kept
- **THEN** its roster reads back two commitments it is keeping, named "Gym" and then "Gym "
- **AND** each reads its name back exactly as it was stored

#### Scenario: folding a roster changes nothing at its place, and the next change is written in the form this app writes

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, and nothing is asked of the store
- **THEN** the content at that place is byte-for-byte what it was before
- **AND** after a commitment named "Run" is taken on through it, a store opened afterwards at that
  place reads back the folded roster with "Run" last, and holds nothing removed

### Requirement: Reading the places carries the records of a folded roster onto the commitments the fold made

Once a roster kept before a commitment had an identity has been folded, a day screen and a
commitments screen SHALL give every record at the record place the identity of the era the
commitment it was kept against names, and SHALL keep that at the record place. A record whose
commitment names an entry the fold dropped SHALL be dropped with it. A record whose commitment names
no entry at all SHALL be left as a record of a commitment the roster holds in no state, under
*Reading the places carries an orphaned record back to its one possible source*.

The record place SHALL be written only where something moved, and nothing SHALL be said about it. A
screen that cannot read either place SHALL do none of this and SHALL leave both places as they are.

#### Scenario: a record kept against an era that folded is read back under the commitment it folded into

- **WHEN** a roster written in the form used before a commitment had an identity is at a roster
  place, whose entries are "Gym" on a schedule listing all seven weekdays, kept from 1 March 2026
  and kept, and "Gym" on that same schedule, kept from 1 January 2026, removed and kept until
  28 February 2026; a tick for the older entry on 15 February 2026 and one for the newer on
  3 March 2026 are at a record place in the form used before a record carried an identity; and a
  commitments screen is opened at those places as of Monday 31 August 2026
- **THEN** the screen does not say that records belong to no commitment
- **AND** a look-back at "Gym" counts both days kept
- **AND** a store opened afterwards at that record place answers that the commitment the screen
  keeps was kept on 15 February 2026 and on 3 March 2026

#### Scenario: a record kept against an entry the fold dropped is dropped with it

- **WHEN** a roster written in the form used before a commitment had an identity is at a roster
  place, whose entries are "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026
  and kept, and "Yoga" on that same schedule, kept from 1 January 2026, removed and kept until
  31 January 2026; a tick for "Yoga" on 15 January 2026 and one for "Gym" on 3 March 2026 are at a
  record place in the form used before a record carried an identity; and a commitments screen is
  opened at those places as of Monday 31 August 2026
- **THEN** the screen does not say that records belong to no commitment
- **AND** a store opened afterwards at that record place holds one record, and answers that the
  commitment the screen keeps was kept on 3 March 2026

#### Scenario: a record whose commitment the folded roster never held is left as an orphan

- **WHEN** a roster written in the form used before a commitment had an identity is at a roster
  place, whose one entry is "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026 and kept; a tick on Tuesday 4 August 2026 for a commitment named "Gym 🏋️" on a
  schedule listing Tuesday and Thursday, kept from that same day, is at a record place in the form
  used before a record carried an identity; and a commitments screen is opened at those places as
  of Monday 31 August 2026
- **THEN** the screen says that records belong to no commitment
- **AND** a store opened afterwards at that record place still holds that record

#### Scenario: a day screen opened on a folded roster carries the records too

- **WHEN** a roster written in the form used before a commitment had an identity is at a roster
  place, whose entries are "Gym" on a schedule listing all seven weekdays, kept from 1 March 2026
  and kept, and "Gym" on that same schedule, kept from 1 January 2026, removed and kept until
  28 February 2026; a tick for the older entry on 15 February 2026 is at a record place in the form
  used before a record carried an identity; and a day screen of no commitments is opened at those
  places as of Monday 31 August 2026
- **THEN** a store opened afterwards at that record place answers that the commitment the roster
  keeps was kept on 15 February 2026
- **AND** the day screen shown as of 15 February 2026 draws that row ticked

#### Scenario: a screen that cannot read its record place leaves a folded roster's records alone

- **WHEN** a roster written in the form used before a commitment had an identity is at a roster
  place, whose one entry is "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026
  and kept; a run of bytes that is not a record is at a record place; and a commitments screen is
  opened at those places as of Monday 31 August 2026
- **THEN** the content at both places is byte-for-byte what it was before the screen was opened
- **AND** the screen does not say that records belong to no commitment

### Requirement: A roster changes an era of a commitment it holds for another of that commitment

A roster SHALL change an era it holds for another era of that same commitment, on being given the
two and the category to put the commitment under, which may be none. It SHALL put the second in the
place the first held, SHALL leave the day that era was kept until and the state of its commitment
exactly as they were, SHALL put the commitment under the category it was offered under, and SHALL
report that it changed; nothing else it holds SHALL move. It SHALL change an era of a commitment in
any of the three states it holds one in.

The roster SHALL refuse to change an era it does not hold at all, and one whose result does not
carry that era's identity, that commitment's name or the sort of its kind; it SHALL report each and
SHALL be left exactly as it was. Asked to change an era for itself it SHALL be left exactly as it
was but for the category offered, and SHALL report that it changed. Changing SHALL change nothing
recorded against the commitment; a roster holds no records and SHALL carry none over. It SHALL leave
every other roster untouched.

#### Scenario: changing an era puts the result in the place the one it replaced held

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 August 2026, then one named "Journaling", is
  asked to change "Gym"'s one era for an era of that same commitment kept from 1 June 2026, alike in
  every other way, under no category
- **THEN** the roster reports that it changed the era
- **AND** it reads back three commitments in the order "Water plants", "Gym", "Journaling"
- **AND** it says "Gym" is kept from 1 June 2026

#### Scenario: changing the earliest era of a commitment with two leaves the newer one alone

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 August 2026, with a newer era on a schedule listing Tuesday and Thursday,
  kept from 1 September 2026, put on as of 31 August 2026, is asked to change the earlier era for an
  era of that commitment kept from 1 June 2026, alike in every other way, under no category
- **THEN** the roster reports that it changed the era
- **AND** it says the commitment is kept from 1 June 2026 and runs on "Tue, Thu"
- **AND** it reads back two eras of it

#### Scenario: changing an era for one of another commitment is refused

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is asked to change its era for a commitment named "Gym"
  formed on its own, alike in every other way, under no category
- **THEN** the roster reports that it did not change the era
- **AND** the roster is the same roster as one that was never asked
- **AND** a change for an era carrying that identity but the name "Lifting" is refused too, and so
  is one of the note kind

#### Scenario: changing an era a roster does not hold is refused and leaves the roster as it was

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is asked to change an era it does not hold for another, under
  no category
- **THEN** the roster reports that it did not change the era
- **AND** the roster is the same roster as one that was never asked

#### Scenario: changing an era of a stopped commitment leaves it stopped, on the day it was kept until

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 August 2026, stops keeping it as of 31 August 2026, and is then asked to
  change its era for an era of that commitment kept from 1 June 2026, alike in every other way,
  under no category
- **THEN** the roster reports that it changed the era
- **AND** it reads back nothing it is keeping and one commitment it has stopped, kept from
  1 June 2026
- **AND** it answers with that commitment on 31 August 2026 and with nothing on 1 September 2026

#### Scenario: changing an era for itself under a different category puts its commitment under that category

- **WHEN** a roster given a commitment named "Gym" under the category "Sport" and then one named
  "Journaling" under no category, both on a schedule listing Monday, Wednesday and Saturday and both
  kept from 1 January 2026, is asked to change "Gym"'s era for that same era, under the category
  "Morning"
- **THEN** the roster reports that it changed the era
- **AND** it reads back two groups, "Morning" holding "Gym" and then a group with no category
  holding "Journaling"

#### Scenario: changing an era on a copy of a roster leaves the roster it was copied from unchanged

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 August 2026, is copied, and the copy changes its era for an era of that
  commitment kept from 1 June 2026, alike in every other way, under no category
- **THEN** the copy says its one commitment is kept from 1 June 2026
- **AND** the roster it was copied from still says 1 August 2026 and is not the same roster as the
  copy

### Requirement: A roster holds the commitments a person keeps and every era of each, in the order they were taken on

A roster SHALL hold commitments in an order it holds, and SHALL read back in that order every
commitment it has not stopped keeping. A roster given no commitment SHALL hold none, as an answer
rather than a refusal, and there SHALL be no upper bound on how many it holds.

The order SHALL be the person's. The order the commitments were taken on SHALL be its initial value
and the place a newly taken-on commitment lands, and moving SHALL be the only thing that ever
changes it. A move SHALL take one of exactly two things and there SHALL be no third: a commitment,
or a group, which takes every commitment under one category with it as a block. Changing one era
for another SHALL put the second exactly where the first was, and putting a new era on a commitment
SHALL take it on in the place that commitment held; neither is a move. A roster MUST NOT sort its commitments
by name, by the day each is kept from, or by any other property of them. The order SHALL run over
every era of everything the roster holds, kept and stopped alike, and a commitment stopped SHALL keep
its place in it and return to that place when it is taken up again. A commitment deleted SHALL leave
it, and every other SHALL keep the order it had.

A roster SHALL hold, for each era it holds, at most two further things — the category its
commitment is under and the day that era was kept until — and, of the whole roster, whether deleting
emptied it, and nothing else. It MUST NOT give a commitment a position it can be asked for, a record of the day it
was added, or any other state, and MUST NOT alter a commitment it holds but by shifting a due day of it, as *A roster shifts a
weekday-set or day-of-month due day onto a free day of its week or between its due days either side* and *A roster shifts an
every-N-days due day onto a day between the due days either side of it, and runs its count on from
there* say: one read back SHALL otherwise be the one that was put in. An identity is a part of a commitment and not a thing the roster gives it, and
the eras of one commitment are linked by carrying it. Changing one era for another SHALL NOT be
altering one. Being stopped, put under a category, changed
or given a new era SHALL give a commitment no part beyond the six *A commitment is an identity, a
name, a schedule, the day it is kept from, the kind its days take and its shifts* names, SHALL leave
its shifts as they were, and SHALL leave it answering whether it is due exactly as before. The ban on a position is a ban on a read: nothing SHALL ask a roster where a
commitment is, and moving one hands a place in rather than reading one out. A category SHALL be read
back as part of the groups the roster reads its commitments back in, and nothing SHALL ask it about
one commitment on its own.

Kept and stopped SHALL be the two states, and a commitment the roster holds SHALL be in exactly one
of them, carried by its newest era: one it is keeping has no kept-until day on that era, and one it
has stopped keeping has one. A category SHALL NOT be a third state and SHALL cut across both.
Deleting SHALL be the one thing that takes a commitment out of a roster, and a roster that deleting
has emptied SHALL NOT be the same roster as one given none.

A roster SHALL NOT consult the present moment, the device's clock, its time zone or its locale,
SHALL NOT be asked what day it is, and SHALL work only with dates it was handed, judging one only
against a day it was told a commitment was kept until and, where it shifts a due day, against the
commitment's eras, the days each holds and the shifts it carries, and against that day's
Monday-to-Sunday week on a weekday set or a day of the month, and the due days either side of it. Shifting a due day aside, it MUST NOT judge a commitment's own day it is kept from or
its schedule, and MUST NOT decide whether a commitment is due.

A roster SHALL be a value: two holding the same eras of the same commitments in the same order,
each commitment in the same state and under the same category and each era with the same kept-until
day, SHALL be the same roster; two holding them in a different order SHALL be different rosters. Adding a commitment, stopping one,
deleting one, moving one or putting one under a category SHALL leave every other roster untouched.

#### Scenario: a roster that has been given no commitment holds none

- **WHEN** a roster is formed and nothing is added to it
- **THEN** the roster holds no commitments

#### Scenario: a roster reads its commitments back in the order they were added

- **WHEN** a roster is given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all three on a schedule listing Monday, Wednesday and Saturday and all three kept
  from 1 January 2026
- **THEN** the roster holds those three commitments in that order — "Water plants", then "Gym", then
  "Journaling" — and not in alphabetical order

#### Scenario: a roster does not order its commitments by the day they are kept from

- **WHEN** a roster is given a commitment named "Gym" kept from 1 March 2026, then one named "Run"
  kept from 1 January 2026, both on a schedule listing Monday, Wednesday and Saturday
- **THEN** the roster holds "Gym" first and "Run" second, in the order they were added and not in
  the order of the days they are kept from

#### Scenario: two rosters holding the same commitments in the same order are the same roster

- **WHEN** two rosters are each given a commitment named "Gym", then one named "Run", both on a
  schedule listing Monday, Wednesday and Saturday and both kept from 1 January 2026
- **THEN** the two are the same roster

#### Scenario: two rosters holding the same commitments in a different order are different rosters

- **WHEN** one roster is given a commitment named "Gym" and then one named "Run", and a second
  roster is given the same two the other way round, all on a schedule listing Monday, Wednesday and
  Saturday and all kept from 1 January 2026
- **THEN** the two are different rosters

#### Scenario: adding to a copy of a roster leaves the roster it was copied from unchanged

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is copied, and a commitment named "Run" alike in every other
  way is added to the copy
- **THEN** the copy holds two commitments, "Gym" and then "Run"
- **AND** the roster it was copied from still holds one commitment, "Gym", and is not the same
  roster as the copy

#### Scenario: a roster holds a commitment kept from the last supported date like any other

- **WHEN** a roster is given a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 31 December 9999, and then one named "Run" alike in every other way but kept
  from 1 January 2026
- **THEN** the roster holds both, in that order, and reads each back with the day it is kept from
  unchanged

#### Scenario: two rosters differing only in the category one commitment is under are different rosters

- **WHEN** two rosters are each given a commitment named "Gym", then one named "Run", both on a
  schedule listing Monday, Wednesday and Saturday and both kept from 1 January 2026, and the first
  is asked to put "Gym" under the category "Sport"
- **THEN** the two are different rosters
- **AND** a third roster given the same two and asked to put "Gym" under "Sport" is the same roster
  as the first

#### Scenario: a new era put on a commitment lands in that commitment's place rather than after every commitment already there

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, then one named "Journaling", all kept from 1 January 2026,
  puts a new era on "Gym" on a schedule listing Tuesday and Thursday, kept from 1 September 2026, as
  of 31 August 2026, under no category
- **THEN** the roster reads back three commitments it is keeping, in the order "Water plants", then
  "Gym" on Tuesday and Thursday, then "Journaling"
- **AND** a commitment named "Reading" added to that roster afterwards is read back last of the four

#### Scenario: a roster store given a thousand commitments holds every one of them, in the order they were given

- **WHEN** a thousand commitments named "Commitment 1" through "Commitment 1000", all on a schedule
  listing Monday, Wednesday and Saturday and all kept from 1 January 2026, are taken on through a
  roster store in that order, and a store is opened afterwards at the same place
- **THEN** the store reports of each of the thousand that it was added
- **AND** the later store's roster reads back all thousand, "Commitment 1" first, "Commitment 2"
  second and "Commitment 1000" last, in the order they were given

### Requirement: A change leaves an interval era's start date where it was unless it names a different day kept from

Where a commitments screen changes a commitment whose schedule is an interval of days, and the
change names the day kept from that the commitment already has, the changed commitment's schedule
SHALL keep the start date the commitment's schedule already has, whether or not that start date is
the day kept from. The same SHALL hold for every era a save leaves in place before it puts a new era on. A save naming exactly the name, the rhythm, the day kept from and the category a
commitment already has SHALL change nothing, whatever its interval's start date.

A change naming a different day kept from SHALL form the earliest era's schedule starting on that
day, whatever start date that era's schedule had before.

#### Scenario: an interval commitment whose start differs from the day it is kept from is renamed and every day recorded on stays due

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August
  2026, kept from Tuesday 4 August 2026, is taken on at a roster place; a tick for it on Monday
  10 August 2026 is kept at a record place; a commitments screen is opened at that roster place and
  that record place as of Monday 31 August 2026; and "Nails" is changed through it to the name
  "Nails 💅", on the rhythm and the day kept from it already has, under no category
- **THEN** nothing is refused
- **AND** the commitment a roster store opened afterwards at that place holds is due on Thursday
  6 August 2026 and on Monday 10 August 2026, and not due on Saturday 8 August 2026
- **AND** a look-back at "Nails 💅" counts Monday 10 August 2026 kept, and the content at that
  record place is byte-for-byte what it was before the change

#### Scenario: an interval commitment whose start differs from the day it is kept from is put under a category without touching the record place

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August
  2026, kept from Tuesday 4 August 2026, is taken on at a roster place; a tick for it on Monday
  10 August 2026 is kept at a record place; a commitments screen is opened at that roster place and
  that record place as of Monday 31 August 2026; and "Nails" is changed through it to the category
  "Care", on the name, the rhythm and the day kept from it already has
- **THEN** nothing is refused
- **AND** what it keeps is one group, "Care", holding one entry named "Nails"
- **AND** the content at that record place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: an interval commitment whose start differs from the day it is kept from saved unchanged changes nothing

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August
  2026, kept from Tuesday 4 August 2026, is taken on at a roster place; a tick for it on Monday
  10 August 2026 is kept at a record place; a commitments screen is opened at that roster place and
  that record place as of Monday 31 August 2026; and "Nails" is changed through it to exactly the
  name, the rhythm of every 4 days, the day kept from and the category it already has
- **THEN** nothing is refused
- **AND** the content at both places is byte-for-byte what it was immediately after the screen was
  opened

#### Scenario: an interval commitment whose start differs from the day it is kept from is renamed on a new rhythm and the era it gives way to keeps its start

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August
  2026, kept from Tuesday 4 August 2026, is taken on at a roster place; a tick for it on Monday
  10 August 2026 is kept at a record place; a commitments screen is opened at that roster place and
  that record place as of Monday 31 August 2026; and "Nails" is changed through it to the name
  "Nails 💅" on a weekday-set rhythm of Sunday, under no category
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place answers about Sunday 30 August 2026 with
  "Nails 💅" on Sunday, kept from 31 August 2026, and then "Nails 💅" on every 4 days starting on
  Thursday 6 August 2026, kept from Tuesday 4 August 2026
- **AND** a look-back at "Nails 💅" counts Monday 10 August 2026 kept

#### Scenario: moving the day an interval commitment is kept from moves its start to that day even where the two had differed

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August
  2026, kept from Tuesday 4 August 2026, is taken on at a roster place; a commitments screen is
  opened at that roster place as of Monday 31 August 2026; and "Nails" is changed through it to the
  day kept from Monday 3 August 2026, on the name and the rhythm it already has, under no category
- **THEN** nothing is refused
- **AND** the commitment a roster store opened afterwards at that place holds is due on Monday
  3 August 2026 and on Friday 7 August 2026
- **AND** it is not due on Thursday 6 August 2026

### Requirement: A roster deletes a commitment with every era of it

A roster SHALL delete a commitment it holds, kept or stopped, on being given that commitment, and
SHALL report that it deleted it. Deleting SHALL take every era of that commitment out of the roster,
with its place in the order and the category it was under, and SHALL leave every other commitment
exactly as it was, in the order it was in. The roster SHALL answer with it on no date afterwards. It
SHALL refuse to delete a commitment it does not hold, one already deleted included, SHALL report
that, and SHALL be left exactly as it was. Deleting SHALL be asked no date and SHALL leave every
other roster untouched.

A roster that deleting leaves holding no commitment SHALL be **emptied**: it holds nothing, and SHALL
NOT be the same roster as one given no commitment. An emptied roster given a commitment SHALL be the
same roster as one given nothing and then that commitment.

#### Scenario: deleting a commitment a roster keeps says so and takes it out of every date

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from 1 January
  2026, is asked to delete "Gym"
- **THEN** the roster reports that it deleted the commitment
- **AND** it reads back two commitments it is keeping, "Water plants" and then "Journaling"
- **AND** asked about 1 January 2026 and about 31 January 2026 it answers with "Water plants" and then
  "Journaling"

#### Scenario: deleting a commitment a roster has stopped takes it out of the days it was kept on

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, stops keeping it as of 31 January 2026, and is then asked to
  delete it
- **THEN** the roster reports that it deleted the commitment
- **AND** it reads back nothing it keeps and nothing it has stopped
- **AND** asked about 31 January 2026 it answers with nothing

#### Scenario: deleting a commitment takes every era of it with it

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, puts a new era on it on a schedule listing Tuesday and
  Thursday, kept from 1 March 2026, as of 28 February 2026, and is then asked to delete it
- **THEN** the roster reports that it deleted the commitment
- **AND** it reads back no era of that commitment
- **AND** asked about 15 February 2026 and about 15 March 2026 it answers with nothing

#### Scenario: deleting one commitment leaves every other where it was, under its category

- **WHEN** a roster given a commitment named "Creatine", then one named "Gym", then one named
  "Journaling", all on a schedule listing all seven weekdays and all kept from 1 January 2026, puts
  "Creatine" and "Journaling" under the category "Evening", moves "Journaling" to the offset 0, and
  is then asked to delete "Gym"
- **THEN** it reads back one group, "Evening", holding "Journaling" and then "Creatine"
- **AND** it is the same roster as one given "Creatine" and then "Journaling", both under "Evening",
  with "Journaling" moved to the offset 0

#### Scenario: deleting a commitment a roster does not hold says it was not deleted and leaves the roster as it was

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is asked to delete a commitment named "Run" alike in every
  other way and never given to it
- **THEN** the roster reports that it did not delete the commitment
- **AND** the roster is the same roster as one that was never asked

#### Scenario: deleting a commitment already deleted says it was not deleted

- **WHEN** a roster holding a commitment named "Gym" and one named "Run", both on a schedule listing
  Monday, Wednesday and Saturday and kept from 1 January 2026, deletes "Gym" and is asked to delete
  it again
- **THEN** the roster reports that it did not delete the commitment the second time
- **AND** the roster is the same roster as one asked only the first time

#### Scenario: a roster that has deleted every commitment it held is emptied and not a roster given nothing

- **WHEN** a roster given a commitment named "Gym" and one named "Journaling", both on a schedule
  listing Monday, Wednesday and Saturday and kept from 1 January 2026, deletes both
- **THEN** it reads back nothing it keeps, nothing it has stopped and no groups
- **AND** it answers with nothing on 31 January 2026
- **AND** it is not the same roster as one that has been given no commitment

#### Scenario: an emptied roster given a commitment is the same roster as one given only that commitment

- **WHEN** a roster given a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, deletes it and is then given a commitment named "Run" on that
  same schedule, kept from that same day
- **THEN** it is the same roster as one given nothing but that "Run"
- **AND** deleting "Run" again leaves it the same roster as the emptied one before "Run" was given

#### Scenario: deleting a commitment on a copy of a roster leaves the roster it was copied from unchanged

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is copied, and the copy deletes that commitment
- **THEN** the copy reads back no commitments it is keeping
- **AND** the roster it was copied from still reads back that one commitment and is not the same
  roster as the copy

### Requirement: A commitments screen deletes a commitment only when its name is typed back

A commitments screen asked to delete a commitment on either list SHALL hold it awaiting deletion,
changing nothing unless the deletion is confirmed; asking about a second SHALL replace the first and
leave nothing typed back, and asking to delete SHALL leave no stop awaiting. It SHALL answer that
what is typed back matches exactly when it and the commitment's name are the same once surrounding
blank space is trimmed from each; case and blank space inside the name SHALL both matter. Nothing
SHALL await deletion or be typed back once the screen is opened, a deletion confirmed or cancelled,
or the app shown again.

A confirmed deletion whose name matches SHALL delete the commitment at the roster place before
either list says so, leaving it in neither list; any other SHALL do nothing, refusing and saying
nothing. Asking about a commitment on neither list SHALL change nothing.

#### Scenario: asking a commitments screen to delete a commitment changes nothing until it is confirmed

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and it is asked to delete "Gym"
- **THEN** it says "Gym" is awaiting deletion, and nothing has been typed back
- **AND** what it keeps is one entry, named "Gym", and what it has stopped is nothing
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a commitments screen says a name typed back matches only when it is the commitment's name

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; it is asked to delete "Gym"; and "G", then "Gy", then "Gym", then
  "Gymm" are typed back in turn
- **THEN** the name typed back does not match after "G", does not match after "Gy", matches after
  "Gym", and does not match after "Gymm"

#### Scenario: a name typed back with blank space at either end matches, and one differing in case does not

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and it is asked to delete "Gym"
- **THEN** "  Gym  " typed back matches
- **AND** "gym" typed back does not match, and "GYM" typed back does not match

#### Scenario: a name typed back differing in blank space inside the name does not match

- **WHEN** a commitment named "Water plants" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and it is asked to delete "Water plants"
- **THEN** "Water  plants", with two spaces between the words, typed back does not match
- **AND** "Waterplants" typed back does not match
- **AND** "Water plants" typed back matches

#### Scenario: a commitment whose name ends in a space is deleted by typing the name without it

- **WHEN** a commitment named "Gym " — the word followed by a space — on a schedule listing all seven
  weekdays, kept from 1 January 2026, is taken on at a roster place; a commitments screen is opened
  at that roster place as of Monday 31 August 2026; it is asked to delete that commitment; "Gym" is
  typed back; and the deletion is confirmed
- **THEN** the name typed back matched
- **AND** what it keeps is nothing and what it has stopped is nothing

#### Scenario: a deletion confirmed on a name that does not match changes nothing and refuses nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; it is asked to delete "Gym"; "gym" is typed back; and the deletion is
  confirmed
- **THEN** nothing is refused
- **AND** "Gym" is still awaiting deletion and "gym" is still what has been typed back
- **AND** what it keeps is one entry, named "Gym"
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a deletion confirmed with nothing awaiting deletion changes nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and a deletion is confirmed with nothing awaiting deletion
- **THEN** nothing is refused and nothing is awaiting deletion
- **AND** what it keeps is one entry, named "Gym"
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a commitment deleted through a commitments screen is answered on no date by its roster place

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; it is asked to delete "Gym"; "Gym" is typed back; and the deletion is
  confirmed
- **THEN** a roster store opened afterwards at that place answers with nothing when asked what it had
  not stopped keeping on 1 January 2026, on Sunday 30 August 2026 and on Monday 31 August 2026

#### Scenario: a stopped commitment deleted through a commitments screen is on neither list and on no date

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place and stopped there as of Sunday 23 August 2026; a
  commitments screen is opened at that roster place as of Monday 31 August 2026; it is asked to
  delete "Gym"; "Gym" is typed back; and the deletion is confirmed
- **THEN** what it keeps is nothing and what it has stopped is nothing
- **AND** a roster store opened afterwards at that place answers with nothing when asked what it had
  not stopped keeping on Sunday 23 August 2026

#### Scenario: a commitment deleted through a commitments screen is in neither of its lists

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; a commitments screen is opened at that roster place as of Monday 31 August 2026; it is
  asked to delete "Gym"; "Gym" is typed back; and the deletion is confirmed
- **THEN** what it keeps is two entries, named "Water plants" and then "Journaling"
- **AND** what it has stopped is nothing
- **AND** nothing is awaiting deletion and nothing has been typed back

#### Scenario: a deletion a commitments screen has been asked for and then cancelled changes nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; it is asked to delete "Gym"; "Gym" is typed back; and the deletion is
  cancelled
- **THEN** nothing is awaiting deletion and nothing has been typed back
- **AND** what it keeps is one entry, named "Gym", and what it has stopped is nothing
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a commitments screen asked to delete a second commitment awaits deletion of that one only

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; a commitments screen is
  opened at that roster place as of Monday 31 August 2026; it is asked to delete "Gym"; "Gym" is
  typed back; and it is then asked to delete "Journaling"
- **THEN** "Journaling" is awaiting deletion and nothing has been typed back
- **AND** confirming the deletion changes nothing, because nothing has been typed back to match
- **AND** what it keeps is two entries, named "Gym" and then "Journaling"

#### Scenario: a commitments screen asked to delete a commitment on neither of its lists does nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and it is asked to delete a commitment named "Journaling" on that
  same schedule and kept-from day, formed directly and never taken on
- **THEN** nothing is awaiting deletion and nothing is refused
- **AND** what it keeps is one entry, named "Gym", and what it has stopped is nothing

#### Scenario: asking a commitments screen to delete a commitment leaves no stop awaiting confirmation

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; it is asked to stop keeping "Gym"; and it is then asked to delete
  "Gym"
- **THEN** nothing is awaiting confirmation of a stop
- **AND** "Gym" is awaiting deletion
- **AND** what it keeps is one entry, named "Gym", and what it has stopped is nothing

#### Scenario: a commitments screen shown again leaves nothing awaiting deletion and nothing typed back

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; it is asked to delete "Gym" and "Gym" is typed back; and the app is
  shown again as of Tuesday 1 September 2026
- **THEN** nothing is awaiting deletion and nothing has been typed back
- **AND** what it keeps is one entry, named "Gym"

#### Scenario: a commitments screen opened has nothing awaiting deletion and nothing typed back

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place, and a commitments screen is opened at that roster place as of
  Monday 31 August 2026
- **THEN** nothing is awaiting deletion and nothing has been typed back
- **AND** the name typed back does not match

#### Scenario: the last commitment deleted through a commitments screen leaves its roster place emptied

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 31 August 2026; it is asked to delete "Gym"; "Gym" is typed back; and the deletion is
  confirmed
- **THEN** what it keeps is nothing and what it has stopped is nothing
- **AND** a roster store opened afterwards at that place holds a roster that is not the same roster
  as one given no commitment

### Requirement: A deletion erases every record of its commitment, or keeps nothing at either place

A commitments screen confirming a deletion SHALL erase at the record place every record against any
era of that commitment — every tick, number, note, addition and decline — and SHALL keep that before the
roster place is written. Every record of every other commitment SHALL be left exactly as it was, and
where the commitment holds no record the record place SHALL NOT be written. A deletion SHALL be
whole or nothing: where the record place cannot be read or written, it SHALL be refused as a roster
that could not be written, keeping nothing at either place; where the roster place then refuses it,
the screen SHALL put back at the record place exactly what it held and SHALL refuse it the same way,
leaving both lists as they were. A commitment defined afterwards SHALL never be given a deleted
commitment's records, however alike the two are.

#### Scenario: a deletion erases every tick, number, note and addition of the commitment, from every era

- **WHEN** a commitment named "Gym" of the tick kind, "Weight" of the number kind with a range of 40
  to 150, "Diary" of the note kind and "Water" of the total kind with a target of 2, each on a
  schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster place;
  "Gym" is given a new era on a schedule listing Tuesday and Thursday, kept from 1 March 2026; a tick
  for "Gym" on 15 February 2026 and on 3 March 2026, a number, a note and an addition for each of the
  other three on 3 March 2026 are kept at a record place; a commitments screen is opened at those
  places as of Monday 31 August 2026; and each of the four is deleted through it, its name typed back
- **THEN** none of the four deletions is refused
- **AND** a store opened afterwards at that record place holds no record at all

#### Scenario: a deletion leaves every record of every other commitment as it was

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; ticks for each on Monday
  3 August 2026 and Tuesday 4 August 2026 are kept at a record place; a commitments screen is opened
  at those places as of Monday 31 August 2026; and "Gym" is deleted through it, "Gym" typed back
- **THEN** a store opened afterwards at that record place answers that "Run" was kept on both days
- **AND** it holds no record of "Gym" on either day

#### Scenario: a commitment deleted with no record leaves the record place as it was

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; a tick for "Run" on Monday
  3 August 2026 is kept at a record place; the content at that record place is read; a commitments
  screen is opened at those places as of Monday 31 August 2026; and "Gym" is deleted through it
- **THEN** nothing is refused
- **AND** the content at that record place is byte-for-byte what was read

#### Scenario: a deletion the record place cannot take is refused and keeps nothing at either place

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place in a directory of its own; a tick for it on Monday 3 August
  2026 is kept at a record place in another; a commitments screen is opened at those places as of
  Monday 31 August 2026; the content at both places is read; the record place's directory is then
  made impossible to write; and "Gym" is deleted through it, "Gym" typed back
- **THEN** it is refused as a roster that could not be written
- **AND** what it keeps is one entry, named "Gym"
- **AND** the content at both places is byte-for-byte what was read

#### Scenario: a deletion the roster place refuses puts the record place back as it was

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place in a directory of its own; a tick for it on Monday 3 August
  2026 is kept at a record place in another; a commitments screen is opened at those places as of
  Monday 31 August 2026; the content at both places is read; the roster place's directory is then
  made impossible to write; and "Gym" is deleted through it, "Gym" typed back
- **THEN** it is refused as a roster that could not be written
- **AND** what it keeps is one entry, named "Gym"
- **AND** a store opened afterwards at that record place answers that "Gym" was kept on Monday
  3 August 2026

#### Scenario: a deletion a commitments screen could not keep leaves both its lists as they were

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place, and "Run" is stopped there
  as of Sunday 23 August 2026; a commitments screen is opened at that roster place as of Monday
  31 August 2026; what is at that place is then made impossible to write; and the screen is asked to
  delete "Run", "Run" is typed back and the deletion is confirmed
- **THEN** it is refused as a roster that could not be written
- **AND** what it keeps is one entry, named "Gym", and what it has stopped is one entry, named "Run"

#### Scenario: a deletion on a commitments screen that cannot read its record is refused

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a run of bytes that is not a record is kept at a record
  place; a commitments screen is opened at those places as of Monday 31 August 2026; and "Gym" is
  deleted through it, "Gym" typed back
- **THEN** it is refused as a roster that could not be written
- **AND** what it keeps is one entry, named "Gym"
- **AND** the content at both places is byte-for-byte what it was before the screen was opened

#### Scenario: a commitment defined after a deletion holds none of the deleted commitment's records

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a tick for it on Monday 3 August 2026 is kept at a record
  place; a commitments screen is opened at those places as of Monday 31 August 2026; "Gym" is
  deleted through it; a commitment named "Lifting" on that same rhythm, kept from 1 January 2026, is
  defined through it; and the app is shown again as of Monday 31 August 2026
- **THEN** a look-back at "Lifting" counts no day of August 2026 kept
- **AND** the screen does not say that records belong to no commitment

#### Scenario: a deletion erases every decline of its commitment

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; a decline of "Gym" with the reason
  "Away" on Monday 3 August 2026, one with no reason on Tuesday 4 August 2026, and a decline of "Run"
  with the reason "Ill" on Monday 3 August 2026 are kept at a record place; a commitments screen is
  opened at those places as of Monday 31 August 2026; and "Gym" is deleted through it, "Gym" typed
  back
- **THEN** the deletion is not refused
- **AND** a store opened afterwards at that record place holds a history the decline of "Run" alone
  was added to, and the content at that place holds "Away" nowhere

### Requirement: A roster store reads a commitment a stored roster held removed as deleted

A roster store reading a roster in the form written after a commitment had an identity and before
one could be deleted SHALL read each commitment whose newest era it holds removed as deleted: every
era of it, with its place and category, SHALL be left out of the roster it opens, and every other
commitment SHALL be read as it stands, in its order. An earlier form SHALL be folded as *A roster
store folds a roster kept before a commitment had an identity* says, reading nothing in it as
deleted. Where either leaves a roster that held a commitment holding none, the store SHALL open
emptied. It SHALL answer the identities it read as deleted, saying nothing to the person. It MUST
NOT change what is at the place; the next change kept there SHALL be written whole in the form this
app writes, holding no commitment removed.

#### Scenario: a commitment a stored roster held removed is read as deleted, with every era of it

- **WHEN** a roster store is opened at a place holding a roster in the form used before a commitment
  could be deleted, whose entries are "Gym" on a schedule listing Tuesday and Thursday, kept from
  1 March 2026, held removed and kept until 30 August 2026; an earlier era of "Gym" on a schedule
  listing Monday, kept from 1 January 2026 and kept until 28 February 2026; and "Run" on a schedule
  listing all seven weekdays, kept from 1 January 2026 and kept
- **THEN** it opens without error
- **AND** its roster reads back one commitment it keeps, "Run", and nothing it has stopped
- **AND** asked about 15 January 2026 and about 15 March 2026 it answers with "Run" alone
- **AND** it answers that it read the identity "Gym" carried as deleted

#### Scenario: a stopped commitment beside a removed one is read as it stands

- **WHEN** a roster store is opened at a place holding a roster in the form used before a commitment
  could be deleted, whose entries are "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, held stopped as of 31 January 2026 and under the category "Sport", and "Run" on
  that same schedule and day, held removed and kept until 31 January 2026
- **THEN** its roster reads back one commitment it has stopped, named "Gym", under "Sport"
- **AND** asked about 31 January 2026 it answers with "Gym" alone

#### Scenario: a stored roster whose every commitment was removed is read as emptied

- **WHEN** a roster store is opened at a place holding a roster in the form used before a commitment
  could be deleted, whose one commitment, named "Gym" on a schedule listing all seven weekdays and
  kept from 1 January 2026, is held removed and kept until 31 January 2026
- **THEN** its roster reads back nothing it keeps and nothing it has stopped
- **AND** it is not the same roster as one given no commitment

#### Scenario: a fold that drops every entry reads an emptied roster

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose one entry, "Yoga" on a schedule listing all seven weekdays and
  kept from 1 January 2026, is removed and kept until 31 January 2026
- **THEN** its roster reads back nothing it keeps and nothing it has stopped
- **AND** it is not the same roster as one given no commitment

#### Scenario: reading a removed commitment as deleted changes nothing at the place, and the next change is written without it

- **WHEN** a roster store is opened at a place holding a roster in the form used before a commitment
  could be deleted, whose entries are "Gym" held removed and kept until 31 January 2026 and "Run"
  kept, both on a schedule listing all seven weekdays and kept from 1 January 2026; the content at
  that place is read; and a commitment named "Swim" alike in every other way is then taken on
  through it
- **THEN** before "Swim" is taken on, the content at that place is byte-for-byte what was read
- **AND** a store opened afterwards at that place reads back "Run" and then "Swim", in the form this
  app writes, and holds no commitment removed

### Requirement: Reading the places erases the records of a commitment a stored roster held removed

Once no save in progress stands and both places can be read, a day screen and a commitments screen
SHALL erase at the record place every record against a commitment its roster store read as deleted,
before any orphaned record is carried back, SHALL keep that at the record place, and SHALL say
nothing of it. The record place SHALL be written only where something was erased. Such a record
SHALL NEVER be carried back to another commitment. Where the record place cannot be written, a day
screen SHALL be without its record, saying only that its record could not be read, and a commitments
screen SHALL answer as one that cannot read its roster; each SHALL write nothing at either place and
SHALL try again whenever it reads its places.

#### Scenario: the records of a commitment a stored roster held removed are erased when a commitments screen is opened

- **WHEN** a roster in the form used before a commitment could be deleted is at a roster place,
  whose entries are "Gym" held removed and kept until 30 August 2026 and "Run" kept, both on a
  schedule listing all seven weekdays and kept from 1 January 2026; ticks for each on Monday 3 August
  2026 are kept at a record place; and a commitments screen is opened at those places as of Monday
  31 August 2026
- **THEN** a store opened afterwards at that record place holds one record, that "Run" was kept on
  Monday 3 August 2026
- **AND** the screen does not say that records belong to no commitment

#### Scenario: the records of a commitment a stored roster held removed are erased when a day screen is opened

- **WHEN** a roster in the form used before a commitment could be deleted is at a roster place,
  whose one entry is "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, held
  removed and kept until 30 August 2026; a tick for it on Monday 3 August 2026 is kept at a record
  place; and a day screen of no commitments is opened at those places as of Monday 31 August 2026
  and moved to Monday 3 August 2026
- **THEN** its day view holds no rows
- **AND** a store opened afterwards at that record place holds no record at all

#### Scenario: a record of a removed commitment is not carried back to a commitment alike to it

- **WHEN** a roster in the form used before a commitment could be deleted is at a roster place,
  whose entries are "Gym" held removed and kept until 30 August 2026 and "Lifting" kept, both on a
  schedule listing all seven weekdays and kept from 1 January 2026; a tick for "Gym" on Monday
  3 August 2026 is kept at a record place; and a commitments screen is opened at those places as of
  Monday 31 August 2026
- **THEN** a store opened afterwards at that record place holds no record at all
- **AND** a look-back at "Lifting" counts no day of August 2026 kept

#### Scenario: a record place that cannot be written keeps a removed commitment's records from every commitment

- **WHEN** a roster in the form used before a commitment could be deleted is at a roster place,
  whose entries are "Gym" held removed and kept until 30 August 2026 and "Lifting" kept, both on a
  schedule listing all seven weekdays and kept from 1 January 2026; a tick for "Gym" on Monday
  3 August 2026 is kept at a record place in a directory of its own; the content at that record place
  is read; that directory is made impossible to write; and a day screen of no commitments is opened
  at those places as of Monday 31 August 2026
- **THEN** it says it is not keeping a record
- **AND** its day view holds one row, named "Lifting"
- **AND** the content at that record place is byte-for-byte what was read

### Requirement: A roster answers which commitments it had not stopped keeping on a calendar date, and never one it deleted

For any calendar date the system supports, a roster SHALL answer with the commitments it had not
stopped keeping on that date: every one it is keeping, and every one it has stopped whose kept-until
day is that date or later. A commitment it has deleted SHALL be in the answer on no date at all, the
days it was kept on included. The answer SHALL be in the order the roster holds them, with a stopped
commitment in the place it has rather than at either end. Moving a commitment SHALL change the order every date answers in and nothing else about
any date: a move SHALL be dated by nothing and SHALL move no kept-until day.

The roster SHALL answer with a stopped commitment on the day it was kept until, and SHALL NOT answer
with it on any later date. A commitment taken up again as though it had never been stopped SHALL
hold no kept-until day. The roster SHALL answer with it on every date, the dates between the day it
was kept until and the day it was taken up again included; those dates SHALL answer differently
afterwards, and every tick already recorded SHALL stand. A commitment taken up again from a later
day SHALL keep that kept-until day on the era it stopped, and SHALL be answered about the dates
between as *A roster takes a commitment it has stopped up again from a day, as a new era* says.

The roster SHALL apply nothing else: it MUST NOT apply a commitment's own day it is kept from, MUST
NOT apply its schedule, and MUST NOT consider whether anything has been ticked. A date before
anything was taken on SHALL be answered no differently from any other. The answer SHALL be one every
date can be asked for, never a refusal, and a roster holding nothing SHALL answer with nothing on
every date. The roster SHALL NOT ask what day it is, and the same roster asked about the same date
SHALL answer the same way whenever it is asked.

#### Scenario: a roster answers with every commitment it keeps, in the order they were taken on

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", all on a schedule
  listing Monday, Wednesday and Saturday and all kept from 1 January 2026, is asked which
  commitments it had not stopped keeping on 31 January 2026
- **THEN** it answers with both, "Water plants" first and "Gym" second

#### Scenario: a stopped commitment is in the answer on the day it was kept until and out of it on the next day

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, stops keeping it as of 31 January 2026
- **THEN** it answers with that commitment on 31 January 2026
- **AND** it answers with nothing on 1 February 2026
- **AND** it answers with nothing on 1 March 2026

#### Scenario: a stopped commitment keeps its place in the answer for a date it was still kept on

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from 1 January
  2026, stops keeping "Gym" as of 31 January 2026
- **THEN** asked about 31 January 2026 it answers with all three in the order "Water plants", "Gym",
  "Journaling", with "Gym" in the middle and not at either end
- **AND** asked about 1 February 2026 it answers with "Water plants" and then "Journaling"

#### Scenario: taking a commitment up again puts it back in the answer for the dates between

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, stops keeping it as of 31 January 2026, and is then given that
  same commitment again
- **THEN** it answers with that commitment on 31 January 2026, on 1 February 2026 and on 1 March 2026

#### Scenario: stopping a commitment leaves every earlier date answering as it did

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is asked about 1 January 2026, 2 January 2026 and 1 January
  1583, and is then asked to stop keeping it as of 31 January 2026 and asked about those three dates
  again
- **THEN** all three answers are the same after the commitment was stopped as before it, each naming
  that one commitment
- **AND** it answers with nothing on 1 February 2026

#### Scenario: a commitment kept from a later date is in the answer for a date before it

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 March 2026, is asked which commitments it had not stopped keeping on
  1 January 2026
- **THEN** it answers with that commitment, because the day it is kept from is the commitment's own
  answer and not the roster's

#### Scenario: a roster that holds nothing answers with nothing on every date

- **WHEN** a roster that has been given no commitment is asked about 1 January 1583, about 1 January
  2026 and about 31 December 9999
- **THEN** it answers with nothing on each of the three, and refuses none of them

#### Scenario: a roster answers about a date in the order it was moved into

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from
  1 January 2026, stops keeping "Gym" as of 31 January 2026 and then moves "Journaling" to the
  offset 0
- **THEN** asked about 31 January 2026 it answers with "Journaling", then "Water plants", then "Gym"
  — the offset naming "Water plants", the first of the two commitments it was keeping, as the one the
  moved commitment comes to stand before, and "Gym" still after "Water plants", passed rather than
  pushed
- **AND** asked about 1 February 2026 it answers with "Journaling" and then "Water plants"

### Requirement: A roster store reads every form of roster this app has written before the one it writes now

A roster store SHALL read a roster kept in any form this app has written before the one it writes
now, rather than refusing it, and SHALL read each as the roster it was. Every commitment in the form
written before a commitment carried a kind SHALL be read as being of the plain kind; every
commitment in the form written before a commitment could be removed SHALL be read as one the roster
has not removed; every commitment in the form written before a commitment could be put under a
category SHALL be read as one the roster holds under no category; every roster in a form written
before a commitment had an identity SHALL be folded, as *A roster store folds a roster kept before a
commitment had an identity* says; every commitment a roster in the form written after a commitment
had an identity and before one could be deleted holds removed SHALL be read as deleted, as *A roster
store reads a commitment a stored roster held removed as deleted* says; every commitment in a
form written before a commitment could declare usual amounts SHALL be read as declaring none; and
every commitment in a form written before a commitment carried shifts SHALL be read as holding none.

Reading a roster kept in an earlier form MUST NOT change what is at the place. A store SHALL write
on a change being kept and at no other moment. Opening the app and doing nothing SHALL leave the
content byte-for-byte what it was, in the form it was already in. The next change kept there SHALL
be written in the form this app writes, whole, and SHALL still hold everything the earlier form held
— the order the commitments were taken on, every day one was kept until, and every part of every
commitment.

Each form SHALL be read as the shape that form has, and a roster store SHALL declare its form before
anything else in it is read. What a stored roster says about removal, about a category, about an
identity, about usual amounts, about shifts and about being emptied SHALL each agree with the form it declares, in
both directions. Removal SHALL be said of every commitment exactly in the forms written after a
commitment could be removed and before one could be deleted; a category, an identity, the usual
amounts a commitment declares and the shifts it carries SHALL be said of every commitment in every form written since each was
introduced; and whether the roster was emptied SHALL be said once, of the whole roster, exactly in
the forms written since a commitment could be deleted. A store saying one of them where its form
does not, or leaving one unsaid where its form does, SHALL be refused as content that is not a
roster store. A commitment under no category SHALL be said to be under none, one declaring no usual
amounts to declare none, and one holding no shift to hold none, rather than left unsaid.

The forms a roster store reads SHALL be exactly the ones this app has written: the form it writes
now and every form before it. It SHALL NOT weaken the refusal of a form later than the one it
writes, and SHALL refuse a form number it has never written — one below the earliest — as content
that is not a roster store.

#### Scenario: a roster kept before a commitment carried a kind is read with every commitment of the plain kind

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment carried a kind, whose two commitments are named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, and "Finances" on a schedule on the 25th of the
  month, kept from that same day
- **THEN** it opens without error
- **AND** its roster is the same roster as one given those two commitments, both of the tick kind,
  in that order

#### Scenario: reading a roster kept in an earlier form changes nothing at its place

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment carried a kind, and nothing is asked of the store
- **THEN** the content at that place is byte-for-byte what it was before

#### Scenario: a commitment of another kind taken on over a roster kept in an earlier form is read back with its kind

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment carried a kind, whose one commitment is named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026; a commitment named "Weight" of the number kind
  with a range of 40 to 150, alike in schedule and kept-from day, is taken on through it; and a
  store is opened afterwards at the same place
- **THEN** the later store's roster reads back both commitments in that order, "Gym" of the tick
  kind and "Weight" of the number kind carrying that range

#### Scenario: a roster store written in a form this app has never written is refused

- **WHEN** a roster store is opened at a place holding a roster store whose form is one below the
  earliest form this app has ever written, holding no commitments
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster kept before a commitment could be removed is read with every commitment not removed

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment could be removed, whose two commitments are named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026 and stopped as of 31 January 2026, and
  "Journaling" on that same schedule, kept from that same day and never stopped
- **THEN** it opens without error
- **AND** its roster is the same roster as one given those two commitments in that order and asked to
  stop keeping "Gym" as of 31 January 2026
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store declaring a form written before removal and saying something about removal is refused

- **WHEN** a roster store is opened at a place holding a roster that declares the form used before a
  commitment could be removed and yet says, of its one commitment, that it has not been removed
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster kept before a commitment could be put under a category is read with every commitment under none

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment could be put under a category, whose two commitments are named "Creatine" on a schedule
  listing all seven weekdays, kept from 1 January 2026, and "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from that same day
- **THEN** it opens without error
- **AND** its roster reads back one group, under no category, holding "Creatine" and then "Gym"
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store declaring a form written before categories and saying something about one is refused

- **WHEN** a roster store is opened at a place holding a roster that declares the form used before a
  commitment could be put under a category and yet says, of its one commitment, that it is under
  none
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store declaring the form this app writes and saying nothing about a category is refused

- **WHEN** a roster store is opened at a place holding a roster that declares the form this app
  writes and yet says nothing at all about a category for its one commitment
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a commitment put under a category over a roster kept before categories existed is read back under it

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment could be put under a category, whose two commitments are named "Creatine" and "Gym",
  both on a schedule listing all seven weekdays and both kept from 1 January 2026; "Creatine" is put
  under the category "Supplements" through it; and a store is opened afterwards at the same place
- **THEN** the later store's roster reads back two groups, one under "Supplements" holding
  "Creatine" and one under no category holding "Gym"
- **AND** the later store's roster reads back both commitments of the tick kind

#### Scenario: a change kept over a roster in an earlier form keeps every day a commitment was kept until

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment could be removed, whose two commitments are named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026 and stopped as of 31 January 2026, and
  "Journaling" on that same schedule, kept from that same day; a commitment named "Run" alike in
  every other way to "Journaling" is taken on through it; and a store is opened afterwards at the
  same place
- **THEN** the later store's roster answers about 31 January 2026 with "Gym", then "Journaling",
  then "Run"
- **AND** asked about 1 February 2026 it answers with "Journaling" and then "Run"

#### Scenario: a roster store declaring a later form whose body this app cannot read is refused as a later form

- **WHEN** a roster store is opened at a place holding content that declares a form one later than
  the form this app writes and whose commitments are not a list at all
- **THEN** opening is refused with an error
- **AND** the error says the content is from a later form rather than that it is not a roster store
- **AND** the content at that place is byte-for-byte what it was before
#### Scenario: a roster store declaring a form written before identities and saying something about one is refused

- **WHEN** a roster store is opened at a place holding a roster that declares the form used before a
  commitment had an identity and yet says an identity for its one commitment
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store declaring the form this app writes and saying nothing about an identity is refused

- **WHEN** a roster store is opened at a place holding a roster that declares the form this app
  writes and yet says nothing at all about an identity for its one commitment
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store declaring the form this app writes and saying something about removal is refused

- **WHEN** a roster store is opened at a place holding a roster that declares the form this app
  writes and yet says, of its one commitment, that it has not been removed
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store declaring the form this app writes and saying nothing about being emptied is refused

- **WHEN** a roster store is opened at a place holding a roster that declares the form this app
  writes, holds one commitment named "Gym" and says nothing at all about whether it was emptied
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store declaring a form written before deletion and saying whether it was emptied is refused

- **WHEN** a roster store is opened at a place holding a roster that declares the form used before a
  commitment could be deleted, holds one commitment named "Gym", and says it was not emptied
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a commitment deleted over a roster kept before removal existed is not read back

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment could be removed, whose commitments are named "Gym" and "Journaling", both on a
  schedule listing Monday, Wednesday and Saturday and kept from 1 January 2026; "Gym" is deleted
  through it; and a store is opened afterwards at the same place
- **THEN** the later store's roster reads back one commitment it is keeping, named "Journaling"
- **AND** asked about 1 January 2026 it answers with "Journaling" alone

#### Scenario: a roster kept before a commitment could declare usual amounts is read with every commitment declaring none

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment could declare usual amounts, whose one commitment is named "Protein", of the total kind
  with a target of 120, on a schedule listing all seven weekdays, kept from 1 January 2026
- **THEN** it opens without error
- **AND** its roster reads back no usual amounts for "Protein"
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store declaring a form written before usual amounts and saying something about them is refused

- **WHEN** a roster store is opened at a place holding a roster that declares the form used before a
  commitment could declare usual amounts and yet says, of its one commitment, that it declares none
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store declaring the form this app writes and saying nothing about usual amounts is refused

- **WHEN** a roster store is opened at a place holding a roster that declares the form this app
  writes and yet says nothing at all about usual amounts for its one commitment
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: usual amounts declared over a roster kept before they existed are read back

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a
  roster written in the form used before a commitment could declare usual amounts, whose one
  commitment is named "Protein", of the total kind with a target of 120, on a schedule listing all
  seven weekdays, kept from 1 January 2026; and "Protein" is changed through it to a usual amount
  typed as "35" named "Müesli", on everything else it already has
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place reads back the usual amount 35 named
  "Müesli" for "Protein"

#### Scenario: a roster kept in the form before shifts is read as holding none, and its place is left as it was

- **WHEN** a roster store is opened at a place holding a roster store in the form written before a
  commitment carried shifts, whose one commitment, named "Gym", is on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026
- **THEN** opening is not refused
- **AND** the commitment it keeps is due on Monday 31 August 2026 and not on Tuesday 1 September 2026
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store whose shape and declared form disagree about shifts is refused

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment carried shifts, whose one commitment, named "Gym", on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, nonetheless says it holds no shift
- **THEN** opening is refused with an error
- **AND** a roster store at a place holding a roster in the form this app writes, saying nothing
  about shifts of that commitment, is refused the same way
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at each place is byte-for-byte what it was before

### Requirement: A commitments screen that cannot read its roster lists nothing, changes nothing and deletes nothing

A commitments screen whose roster place cannot be read SHALL list nothing in either list and SHALL say
that it is not keeping a roster. It MUST NOT take anything on and MUST NOT write over what is at the
place. It SHALL offer no category either. Defining a commitment through such a screen SHALL be refused
as a roster that could not be written. Asking it to stop keeping a commitment, to take one up again,
to delete one, to move one, or to change one SHALL do nothing and say nothing, by the rule that
already governs a commitment neither list holds. Every way the place can refuse to be read SHALL be
answered alike save one, which SHALL be named: a roster written by a later version of DayByDay. The
condition SHALL last only until the app is shown again, since being shown reads the place afresh.

#### Scenario: a commitments screen that cannot read its roster lists nothing and says it is not keeping one

- **WHEN** a run of bytes that is not a roster store is written at a roster place, and a commitments
  screen is opened at that place as of Monday 31 August 2026
- **THEN** what it keeps is nothing and what it has stopped is nothing
- **AND** it says it is not keeping a roster

#### Scenario: a roster written in a later form than this app knows makes a commitments screen that says the roster is from a later version

- **WHEN** a roster store document declaring a version later than this app writes is written at a
  roster place, and a commitments screen is opened at that place as of Monday 31 August 2026
- **THEN** it says the roster was written by a later version of DayByDay, told apart from a roster
  that could not be read
- **AND** what it keeps is nothing and what it has stopped is nothing

#### Scenario: a commitments screen that cannot read its roster refuses a new commitment and leaves what is at the place as it was

- **WHEN** a run of bytes that is not a roster store is written at a roster place; a commitments
  screen is opened at that place as of Monday 31 August 2026; a commitment named "Gym" on a
  weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it; and it
  is then asked to stop keeping a commitment named "Journaling" formed directly, and the stop is
  confirmed
- **THEN** defining "Gym" is refused as a roster that could not be written
- **AND** the stop refuses nothing and leaves nothing awaiting confirmation
- **AND** the content at that place is byte-for-byte what was written there

#### Scenario: a commitments screen that could not read its roster starts keeping one when it is shown again and the roster can be read

- **WHEN** a run of bytes that is not a roster store is written at a roster place; a commitments
  screen is opened at that place as of Monday 31 August 2026; what is at that place is replaced with
  a roster store holding a commitment named "Gym" on a schedule listing all seven weekdays, kept
  from 1 January 2026; and the screen is shown again as of Monday 31 August 2026
- **THEN** it says it is keeping a roster
- **AND** what it keeps is one entry, named "Gym"

#### Scenario: a commitments screen that cannot read its roster does nothing when it is asked to delete a commitment

- **WHEN** a run of bytes that is not a roster store is written at a roster place; a commitments
  screen is opened at that place as of Monday 31 August 2026; and it is asked to delete a commitment
  named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, formed directly
- **THEN** nothing is awaiting deletion and nothing is refused
- **AND** the content at that place is byte-for-byte what was written there

#### Scenario: a commitments screen that cannot read its roster does nothing when it is asked to move a commitment

- **WHEN** a run of bytes that is not a roster store is written at a roster place; a commitments
  screen is opened at that place as of Monday 31 August 2026; and it is asked to move a commitment
  named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, formed directly, to
  the offset 0
- **THEN** nothing is refused and it says it is not keeping a roster
- **AND** the content at that place is byte-for-byte what was written there

#### Scenario: a commitments screen that cannot read its roster does nothing when it is asked to put a commitment under a category

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a
  run of bytes that is not what a roster is written as, and a commitment named "Gym" on a schedule
  listing all seven weekdays, kept from 1 January 2026, formed directly, is changed through it to the
  category "Sport", on the name, the rhythm and the day kept from it already has
- **THEN** nothing is refused and the screen holds no refused change
- **AND** it says it is not keeping a roster, and what it keeps is no groups at all
- **AND** the categories it offers are none
- **AND** the content at that roster place is byte-for-byte what it was before the screen was opened

#### Scenario: a commitments screen that cannot read its roster does nothing when it is asked to take a commitment up again

- **WHEN** a run of bytes that is not a roster store is written at a roster place; a commitments
  screen is opened at that place as of Monday 31 August 2026; and it is asked to take up again a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, formed
  directly
- **THEN** nothing is refused and the screen holds no refused change
- **AND** it says it is not keeping a roster
- **AND** the content at that place is byte-for-byte what was written there

#### Scenario: a commitments screen whose roster holds what could not be a roster says it is not keeping one

- **WHEN** a roster store in the form this app writes, holding the same commitment twice — named
  "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026 — is written at a roster
  place, and a commitments screen is opened at that place as of Monday 31 August 2026
- **THEN** what it keeps is nothing and what it has stopped is nothing
- **AND** it says it is not keeping a roster, told apart from a roster written by a later version of
  DayByDay

### Requirement: What a commitments screen holds about a refused change lasts until the app is shown again or a change is kept, a deletion included

A commitments screen SHALL go on holding a refused change until one of exactly two things happens, and
SHALL then hold nothing. Nothing else SHALL end it, and time passing in particular SHALL NOT. The app
being shown again SHALL end it, whether or not the roster can then be read. A change reaching a place
SHALL end it, whichever kind it was and whichever change was refused before it — a commitment defined
and taken on, a stop kept, a take-up-again kept, a deletion kept, a move kept, a group move kept, a
change of a commitment kept, a copy restored — and a change that writes nothing but a category SHALL
be one of the last of those rather than a kind of its own. A change of a commitment reaches the record
place as well as the roster place, and a restore reaches all three, and each SHALL end what is held
once it has been kept: one act, one outcome, however many places it touched.

A call that reaches the place with no change to make SHALL NOT end it: a move dropping a commitment
where it already is, a group move leaving a group where it is drawn, a change naming what a commitment
already is — the category it is already under among the fields it names — and a change asked
about a commitment on neither of the screen's lists. Nor SHALL putting a stop or a deletion up for
confirmation, typing a name back, or cancelling either end it: none reaches the roster place. Nor
SHALL a copy made end it: the file a copy is written at is not a place this screen keeps a change
at. Nor SHALL asking to restore from a file that reads as a copy, or cancelling that restore, end it:
neither reaches a place.

#### Scenario: what a commitments screen holds about a refused change ends when the app is shown again

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept; a commitment named "   " on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it and refused; and the app is then shown again as of
  that same day
- **THEN** the screen holds no refused change
- **AND** it says it is keeping a roster

#### Scenario: what a commitments screen holds about a refused change ends when the app is shown again where the roster then cannot be read

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; what is at that place is then made impossible to write; the screen is
  asked to stop keeping "Gym" and the stop is confirmed and refused; and the app is then shown again
  as of that same day
- **THEN** the screen holds no refused change
- **AND** it says it is not keeping a roster

#### Scenario: what a commitments screen holds about a refused change ends when a commitment is defined and kept

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept; a commitment named "   " on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it and refused; and a commitment named "Journaling" on
  that same rhythm and kept-from day is then defined through it
- **THEN** "Journaling" is not refused
- **AND** the screen holds no refused change

#### Scenario: what a commitments screen holds about a refused change ends when a stop is kept

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all seven
  weekdays, kept from that same day, is defined through it and refused; and the screen is then asked
  to stop keeping "Gym" and the stop is confirmed
- **THEN** the stop is not refused
- **AND** the screen holds no refused change

#### Scenario: what a commitments screen holds about a refused change ends when a commitment is taken up again and kept

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place and stopped there as of Sunday 30 August 2026; a
  commitments screen is opened at that roster place as of Monday 31 August 2026; a commitment named
  "   " on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined through
  it and refused; and "Gym" is then taken up again through the screen
- **THEN** taking "Gym" up again is not refused
- **AND** the screen holds no refused change

#### Scenario: what a commitments screen holds about a refused change stands when a call changes nothing at all

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all seven
  weekdays, kept from that same day, is defined through it and refused; "Gym", which has not been
  stopped, is then taken up again through the screen; and a stop is then confirmed with nothing
  awaiting confirmation
- **THEN** the screen still holds a name that says nothing, against defining a commitment

#### Scenario: what a commitments screen holds about a refused change stands when a stop is asked for and cancelled

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all seven
  weekdays, kept from that same day, is defined through it and refused; and the screen is then asked
  to stop keeping "Gym" and the stop is cancelled
- **THEN** the screen still holds a name that says nothing, against defining a commitment
- **AND** nothing is awaiting confirmation

#### Scenario: what a commitments screen holds about a refused change ends when a deletion is kept

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all seven
  weekdays, kept from that same day, is defined through it and refused; and the screen is then asked
  to delete "Gym", "Gym" is typed back, and the deletion is confirmed
- **THEN** the deletion is not refused
- **AND** the screen holds no refused change
- **AND** "Gym" is in neither of its lists

#### Scenario: what a commitments screen holds about a refused change stands when a deletion is asked for and cancelled

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all seven
  weekdays, kept from that same day, is defined through it and refused; and the screen is then asked
  to delete "Gym", "Gym" is typed back, and the deletion is cancelled
- **THEN** the screen still holds a name that says nothing, against defining a commitment
- **AND** nothing is awaiting deletion and nothing has been typed back

#### Scenario: what a commitments screen holds about a refused change ends when a move is kept

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, and one named "Journaling" alike in every other way are taken on at a roster place;
  a commitments screen is opened at that roster place as of Monday 31 August 2026; a commitment named
  "   " on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it
  and refused; and "Journaling" is then moved to the offset 0
- **THEN** the move is not refused
- **AND** the screen holds no refused change
- **AND** what it keeps is two entries, named "Journaling" and then "Gym"

#### Scenario: what a commitments screen holds about a refused change stands when a move drops a commitment where it already is

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, and one named "Journaling" alike in every other way are taken on at a roster place;
  a commitments screen is opened at that roster place as of Monday 31 August 2026; a commitment named
  "   " on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it
  and refused; and "Journaling" is then moved to the offset 2
- **THEN** the move is not refused
- **AND** the screen still holds a name that says nothing, against defining a commitment
- **AND** what it keeps is two entries, named "Gym" and then "Journaling"

#### Scenario: what a commitments screen holds about a refused change ends when a category change is kept

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all seven
  weekdays, kept from that same day, is defined through it and refused; and "Gym" is changed through
  it to the category "Sport", on the name, the rhythm and the day kept from it already has
- **THEN** the screen holds no refused change
- **AND** what it keeps is one group, "Sport", holding "Gym"

#### Scenario: what a commitments screen holds about a refused change stands when a category change puts a commitment under the category it is already under

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place and put under the category "Sport" there; a
  commitments screen is opened at that roster place as of Monday 31 August 2026; a commitment named
  "   " on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined through
  it and refused; and "Gym" is changed through it to the category "Sport" it is already under, on the
  name, the rhythm and the day kept from it already has
- **THEN** the second change refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment

#### Scenario: what a commitments screen holds about a refused change ends when a group move is kept

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there and "Gym" under "Sport"; a commitments screen is opened at that
  roster place as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all
  seven weekdays, kept from that same day, is defined through it and refused; and the group "Sport"
  is then moved to the offset 0
- **THEN** the group move refuses nothing
- **AND** the screen holds no refused change

#### Scenario: what a commitments screen holds about a refused change stands when a group move leaves a group where it is

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there and "Gym" under "Sport"; a commitments screen is opened at that
  roster place as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all
  seven weekdays, kept from that same day, is defined through it and refused; and the group
  "Supplements" is then moved to the offset 0
- **THEN** the group move refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment

#### Scenario: what a commitments screen holds about a refused change ends when a change to a commitment is kept

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it and refused; and "Gym" is then changed through it to
  the name "Gym 🏋️", under no category
- **THEN** the change is not refused
- **AND** the screen holds no refused change

#### Scenario: what a commitments screen holds about a refused change stands when a change names what is already there

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it and refused; and "Gym" is then changed through it to
  exactly the name, rhythm, day kept from and category it already has
- **THEN** the screen still holds a name that says nothing, against defining a commitment

#### Scenario: what a commitments screen holds about a refused change ends when a change of rhythm is kept

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  and at a record place where nothing has been kept as of Monday 31 August 2026; a commitment named
  "   " on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined through
  it and refused; and "Gym" is then changed through it to a weekday-set rhythm of Tuesday and
  Thursday, under no category
- **THEN** the change is not refused
- **AND** the screen holds no refused change

#### Scenario: what a commitments screen holds about a refused change ends when a name and a rhythm changed in one save are kept

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  and at a record place where nothing has been kept as of Monday 31 August 2026; a commitment named
  "   " on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined through
  it and refused; and "Gym" is then changed through it to the name "Gym 🏋️" on a weekday-set rhythm
  of Tuesday and Thursday, under no category
- **THEN** the change is not refused
- **AND** the screen holds no refused change

#### Scenario: what a commitments screen holds about a refused change ends when a change kept at both places is kept

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a tick for it on Monday 3 August 2026 is kept at a record
  place; a commitments screen is opened at that roster place and that record place as of Monday 31
  August 2026; a commitment named "   " on a weekday-set rhythm of all seven weekdays, kept from
  that same day, is defined through it and refused; and "Gym" is then changed through it to the name
  "Gym 🏋️", under no category
- **THEN** the change is not refused and the screen holds no refused change
- **AND** a store opened afterwards at that record place answers that "Gym 🏋️" was kept on Monday 3
  August 2026

#### Scenario: a copy made does not end what a commitments screen holds about a refused change

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster
  place, a record place and a one-off place where nothing has been kept as of Monday 31 August 2026;
  a commitment named "   " on a weekday-set rhythm of all seven weekdays, kept from that same day,
  is defined through it and refused; and a copy is asked for as of that day at 14:32, written into a
  directory of its own
- **THEN** the copy is not refused
- **AND** the screen still holds a name that says nothing, against defining a commitment

#### Scenario: what a commitments screen holds about a refused change ends when a copy is restored

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept; a copy is made through it as of that day at
  14:32; a commitment named "   " on a weekday-set rhythm of all seven weekdays, kept from that same
  day, is defined through it and refused; and it is asked to restore from that copy and the restore
  is confirmed
- **THEN** the restore is not refused
- **AND** the screen holds no refused change

#### Scenario: what a commitments screen holds about a refused change stands when a restore is asked for and cancelled

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept; a copy is made through it as of that day at
  14:32; a commitment named "   " on a weekday-set rhythm of all seven weekdays, kept from that same
  day, is defined through it and refused; and it is asked to restore from that copy and the restore
  is cancelled
- **THEN** the screen still holds a name that says nothing, against defining a commitment

### Requirement: A roster moves a commitment among the ones it keeps, passing the ones it has stopped

A roster SHALL move a commitment it is keeping, on being given that commitment, an **offset** — a
place counted over the commitments it is keeping as they stand before the move, from 0, before the
first of them, to the number it is keeping — and the category to put it under, which may be none and
takes off the one it was under. It SHALL report that it moved the commitment.

Unless the offset is the one the commitment is at or the one just after it, the commitment SHALL be
taken out of the sequence and put back immediately before the commitment that stood at that offset,
or after the last of them where the offset is the number it is keeping, and a stopped
commitment lying between where it was and where it goes SHALL be passed rather than pushed. On those
two offsets nothing in the sequence SHALL move and such a commitment lying between the moved one and
the one that follows SHALL NOT be passed, but the commitment SHALL still be put under the category
it was moved under and the move SHALL be reported. Every other commitment SHALL afterwards be in the
order it was in, kept and stopped alike. A commitment the roster has stopped keeping SHALL
hold its place, so taking it up again SHALL return it exactly there.

The roster SHALL refuse to move a commitment it is not keeping — one it does not hold, one it has
stopped keeping, one it has deleted — and an offset below 0 or above the number it is keeping, SHALL
report each, and SHALL be left exactly as it was, its categories included. A move SHALL NOT ask what
day it is, SHALL NOT be recorded, and SHALL change no day a commitment was kept until or is kept
from, nothing about the commitment and nothing recorded against it. It SHALL leave every other
roster untouched.

#### Scenario: moving a commitment to the end puts it after every commitment the roster is keeping

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from
  1 January 2026, is asked to move "Water plants" to the offset 3, counted over the three commitments
  it is keeping
- **THEN** the roster reports that it moved the commitment
- **AND** it reads back three commitments in the order "Gym", "Journaling", "Water plants"

#### Scenario: moving a commitment to the front puts it before every commitment the roster is keeping

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from
  1 January 2026, is asked to move "Journaling" to the offset 0
- **THEN** the roster reports that it moved the commitment
- **AND** it reads back three commitments in the order "Journaling", "Water plants", "Gym"

#### Scenario: an offset is counted over the commitments the roster is keeping as they stand before the move

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from
  1 January 2026, is asked to move "Water plants" to the offset 2
- **THEN** it reads back three commitments in the order "Gym", "Water plants", "Journaling", the
  offset naming "Journaling" — the commitment that stood at it before the move — as the one the moved
  commitment comes to stand before
- **AND** a roster alike in every way asked to move "Water plants" to the offset 3 instead reads back
  "Gym", "Journaling", "Water plants"

#### Scenario: a stopped commitment between the two places is passed rather than pushed

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", then one named "Reading", all on a schedule listing Monday, Wednesday and Saturday
  and all kept from 1 January 2026, stops keeping "Gym" as of 31 January 2026, and is then asked to
  move "Water plants" to the offset 2, counted over the three commitments it is then keeping
- **THEN** the roster reports that it moved the commitment
- **AND** it reads back three commitments it is keeping, in the order "Journaling", "Water plants",
  "Reading"
- **AND** asked about 31 January 2026 it answers with "Gym", then "Journaling", then "Water plants",
  then "Reading" — "Gym" first, where it has been since it was taken on

#### Scenario: an offset of nothing at all puts a commitment before the first one kept and not before a stopped one

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from
  1 January 2026, stops keeping "Water plants" as of 31 January 2026, and is then asked to move
  "Journaling" to the offset 0
- **THEN** the roster reports that it moved the commitment
- **AND** it reads back two commitments it is keeping, "Journaling" and then "Gym"
- **AND** asked about 31 January 2026 it answers with "Water plants", then "Journaling", then "Gym",
  the stopped commitment still first

#### Scenario: two offsets leave a commitment where it already is, and both are accepted

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from
  1 January 2026, is asked to move "Gym" to the offset 1, and a roster alike in every way is asked to
  move "Gym" to the offset 2
- **THEN** each reports that it moved the commitment
- **AND** each reads back "Water plants", "Gym", "Journaling"
- **AND** each is the same roster as one that was never asked

#### Scenario: the offset just after a commitment's own passes nothing, with a stopped commitment lying between

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", then one named "Reading", all on a schedule listing Monday, Wednesday and Saturday
  and all kept from 1 January 2026, stops keeping "Journaling" as of 31 January 2026, and is then
  asked to move "Gym" to the offset 2 — the offset just after "Gym"'s own among the three it is then
  keeping, which names "Reading" and not "Gym", with the stopped "Journaling" lying between the two
- **THEN** the roster reports that it moved the commitment
- **AND** the roster is the same roster as one that was never asked, "Journaling" still standing
  between "Gym" and "Reading" rather than passed

#### Scenario: moving a commitment the roster is not keeping says it was not moved and leaves the roster as it was

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from
  1 January 2026, stops keeping "Gym" as of 31 January 2026 and deletes "Journaling", and is then
  asked to move "Gym" to the offset 0
- **THEN** the roster reports that it did not move the commitment
- **AND** the roster is the same roster as one that was never asked
- **AND** asking it to move "Journaling" to the offset 0, and asking it to move a commitment named
  "Run" alike in every other way to "Water plants" and never given to it, each report that it did not
  move the commitment and leave the roster the same

#### Scenario: an offset below zero and one above the number of commitments kept are both refused

- **WHEN** a roster given a commitment named "Water plants" and then one named "Gym", both on a
  schedule listing Monday, Wednesday and Saturday and both kept from 1 January 2026, is asked to move
  "Gym" to the offset -1
- **THEN** the roster reports that it did not move the commitment
- **AND** the roster is the same roster as one that was never asked
- **AND** asking it to move "Gym" to the offset 3, one above the two commitments it is keeping,
  reports that it did not move the commitment and leaves the roster the same

#### Scenario: moving a commitment moves no day and changes no commitment

- **WHEN** a roster given a commitment named "Water plants" kept from 1 January 2026, then one named
  "Gym" kept from 1 March 2026, then one named "Journaling" kept from 1 June 2026, all on a schedule
  listing Monday, Wednesday and Saturday, stops keeping "Water plants" as of 31 January 2026, and is
  then asked to move "Journaling" to the offset 0
- **THEN** the roster answers with "Water plants" on 31 January 2026 and without it on
  1 February 2026, the day it was kept until unmoved
- **AND** each of the three reads back the day it is kept from unchanged
- **AND** "Gym" is due on Monday 2 March 2026 and not due on Tuesday 3 March 2026, exactly as it was
  before

#### Scenario: moving a commitment on a copy of a roster leaves the roster it was copied from unchanged

- **WHEN** a roster holding a commitment named "Water plants" and then one named "Gym", both on a
  schedule listing Monday, Wednesday and Saturday and both kept from 1 January 2026, is copied, and
  the copy moves "Gym" to the offset 0
- **THEN** the copy reads back "Gym" and then "Water plants"
- **AND** the roster it was copied from still reads back "Water plants" and then "Gym", and is not
  the same roster as the copy

#### Scenario: a roster keeping one commitment accepts both the offsets it has

- **WHEN** a roster holding one commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is asked to move it to the offset 0, and a roster alike in
  every way is asked to move it to the offset 1
- **THEN** each reports that it moved the commitment
- **AND** each is the same roster as one that was never asked
- **AND** a roster alike in every way asked to move it to the offset 2 reports that it did not move
  the commitment

#### Scenario: a move puts a commitment under the category it was moved under

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from
  1 January 2026, is asked to move "Journaling" to the offset 0 under the category "Sport"
- **THEN** the roster reports that it moved the commitment
- **AND** it reads back two groups, one under "Sport" holding "Journaling" and one under no category
  holding "Water plants" and then "Gym"

#### Scenario: a move under no category takes a commitment's category off

- **WHEN** a roster given a commitment named "Gym" and then one named "Journaling", both on a
  schedule listing Monday, Wednesday and Saturday and both kept from 1 January 2026, puts "Gym"
  under the category "Sport", and is then asked to move "Gym" to the offset 2 under no category
- **THEN** the roster reports that it moved the commitment
- **AND** it reads back one group, under no category, holding "Journaling" and then "Gym"

#### Scenario: a move to the place a commitment already has still puts it under the category it was moved under

- **WHEN** a roster given a commitment named "Gym" and then one named "Journaling", both on a
  schedule listing Monday, Wednesday and Saturday and both kept from 1 January 2026, is asked to
  move "Gym" to the offset 0 under the category "Sport"
- **THEN** the roster reports that it moved the commitment
- **AND** it reads back two groups, one under "Sport" holding "Gym" and one under no category
  holding "Journaling"
- **AND** it is not the same roster as one that was never asked

#### Scenario: a refused move puts a commitment under no category at all

- **WHEN** a roster given a commitment named "Gym" and then one named "Journaling", both on a
  schedule listing Monday, Wednesday and Saturday and both kept from 1 January 2026, stops keeping
  "Gym" as of 31 January 2026, and is then asked to move "Gym" to the offset 0 under the category
  "Sport"
- **THEN** the roster reports that it did not move the commitment
- **AND** the roster is the same roster as one that was never asked
- **AND** asking it to move "Journaling" to the offset -1 under "Sport" likewise reports that it did
  not move the commitment and leaves the roster the same

### Requirement: A roster puts a commitment it keeps under a category, and a stopped one stays under its own

A roster SHALL put a commitment it is keeping under a **category**, on being given the two, and
SHALL report that it put the commitment under it. A category of nothing but blank space, and one
with nothing in it, both mean the commitment is under no category, and neither SHALL be refused.
Every other category SHALL be kept exactly as it was given — no length limit, no restricted script,
no reserved word, no trimming and no folding of case — so a category with blank space at its ends is
that category and not the one without. Two commitments SHALL be under one category when the words
are the same word, and under two when they are not.

The categories that exist SHALL be exactly the words the roster's commitments are under. A roster
MUST NOT keep a second collection of category words, MUST NOT hold a count of what is under each,
and MUST NOT refuse a category because no commitment is under it yet. Putting a commitment under a
category SHALL change nothing about the commitment itself, so every record already made against it
stands and it goes on answering whether it is due on a date as before. A commitment the roster has
stopped keeping SHALL go on being under the category it was under, and SHALL be read back
under it wherever such a commitment is read back.

The roster SHALL refuse to change the category on a commitment it is not keeping — one it does not
hold, one it has stopped keeping, one it has deleted — SHALL report that, and SHALL be left exactly
as it was. Putting a commitment under the category it is already under SHALL be accepted and
reported, and SHALL leave the roster the same roster it was. It SHALL NOT ask what day it is, SHALL
NOT record when one happened, and SHALL NOT change any day a commitment was kept until or the order
it holds its commitments in. It SHALL leave every other roster untouched, and two rosters alike but
for the category one commitment is under SHALL be different rosters.

#### Scenario: a commitment a roster is keeping is put under the category it was given

- **WHEN** a roster given a commitment named "Creatine" and then one named "Gym", both on a schedule
  listing all seven weekdays and both kept from 1 January 2026, is asked to put "Creatine" under the
  category "Supplements"
- **THEN** the roster reports that it put the commitment under the category
- **AND** it reads back two groups, "Supplements" holding "Creatine" and then a group with no
  category holding "Gym"

#### Scenario: a category of nothing but blank space puts a commitment under none, and is not refused

- **WHEN** a roster given a commitment named "Creatine" on a schedule listing all seven weekdays,
  kept from 1 January 2026, puts it under the category "Supplements", and is then asked to put it
  under a category of three spaces
- **THEN** the roster reports that it put the commitment under the category
- **AND** it reads back one group, with no category, holding "Creatine"
- **AND** a roster alike in every way asked instead for a category with nothing in it at all reads
  back that same one group

#### Scenario: a category is held exactly as it was given, blank space at its ends and all

- **WHEN** a roster given a commitment named "Creatine" and then one named "Magnesium", both on a
  schedule listing all seven weekdays and both kept from 1 January 2026, puts "Creatine" under the
  category " Supplements " and "Magnesium" under the category "Supplements"
- **THEN** it reads back two groups, the first " Supplements " with both spaces holding "Creatine"
  and the second "Supplements" holding "Magnesium"
- **AND** a roster alike in every way that puts "Magnesium" under " Supplements " too reads back one
  group holding both

#### Scenario: putting a commitment under the category it is already under is accepted and changes nothing

- **WHEN** a roster given a commitment named "Creatine" on a schedule listing all seven weekdays,
  kept from 1 January 2026, puts it under the category "Supplements", and is then asked to put it
  under "Supplements" again
- **THEN** the roster reports that it put the commitment under the category
- **AND** it is the same roster as one asked only once

#### Scenario: putting a commitment the roster is not keeping under a category is refused

- **WHEN** a roster given a commitment named "Creatine", then one named "Gym", then one named
  "Journaling", all on a schedule listing all seven weekdays and all kept from 1 January 2026, stops
  keeping "Gym" as of 31 January 2026 and deletes "Journaling", and is then asked to put "Gym" under
  the category "Sport"
- **THEN** the roster reports that it did not put the commitment under the category
- **AND** the roster is the same roster as one that was never asked
- **AND** asking it to put "Journaling" under "Sport", and asking it to put a commitment named "Run"
  alike in every other way and never given to it under "Sport", each report that it did not put the
  commitment under the category and leave the roster the same

#### Scenario: a commitment the roster has stopped keeping is still under the category it was under

- **WHEN** a roster given a commitment named "Creatine" and then one named "Gym", both on a schedule
  listing all seven weekdays and both kept from 1 January 2026, puts "Creatine" under the category
  "Supplements", stops keeping "Creatine" as of 31 January 2026, and is then given a commitment
  alike in every way to "Creatine" under "Supplements"
- **THEN** it reads back two groups, "Supplements" holding "Creatine" and then a group with no
  category holding "Gym"
- **AND** it is the same roster as one given the two, asked to put "Creatine" under "Supplements",
  and never asked to stop keeping anything

#### Scenario: putting a commitment under a category changes no day, no commitment and no order

- **WHEN** a roster given a commitment named "Creatine" kept from 1 January 2026, then one named
  "Gym" kept from 1 March 2026, then one named "Journaling" kept from 1 June 2026, all on a schedule
  listing Monday, Wednesday and Saturday, stops keeping "Creatine" as of 31 January 2026, and then
  puts "Journaling" under the category "Evening"
- **THEN** the roster answers with "Creatine" on 31 January 2026 and without it on 1 February 2026,
  the day it was kept until unmoved
- **AND** each of the three reads back the day it is kept from unchanged
- **AND** "Gym" is due on Monday 2 March 2026 and not due on Tuesday 3 March 2026, exactly as it was
  before
- **AND** the roster reads back the commitments it is keeping as "Gym" and then "Journaling", in the
  order it held them before

#### Scenario: putting a commitment under a category on a copy of a roster leaves the roster it was copied from unchanged

- **WHEN** a roster holding a commitment named "Creatine" and then one named "Gym", both on a
  schedule listing all seven weekdays and both kept from 1 January 2026, is copied, and the copy
  puts "Creatine" under the category "Supplements"
- **THEN** the copy reads back two groups, "Supplements" holding "Creatine" and then a group with no
  category holding "Gym"
- **AND** the roster it was copied from reads back one group, with no category, holding "Creatine"
  and then "Gym", and is not the same roster as the copy

#### Scenario: a category of a thousand characters is held and read back out of a roster store whole

- **WHEN** a commitment named "Creatine" on a schedule listing all seven weekdays, kept from 1
  January 2026, is taken on through a roster store and put under a category that is the letter "S"
  repeated a thousand times, and a store is opened afterwards at the same place
- **THEN** the store reports that it put the commitment under the category
- **AND** the later store's roster reads back one group, under exactly that category of a thousand
  characters, holding "Creatine"

#### Scenario: a category written in a script other than Latin is held and read back out of a roster store exactly

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and both kept from 1 January 2026, are taken on through a roster store; "Creatine" is put
  under the category "サプリ" through it and "Gym" under the category "Спорт"; and a store is opened
  afterwards at the same place
- **THEN** the later store's roster reads back two groups, "サプリ" holding "Creatine" and then "Спорт"
  holding "Gym"

### Requirement: A roster reads the commitments it is keeping in groups, one per category, and answers a date in them

A roster SHALL read back the commitments it is keeping in **groups**: a group is a category, or no
category at all, together with the commitments under it, in the order the roster holds them. It
SHALL answer the same way about a calendar date, taking the commitments it had not stopped keeping
on it — the ones it is keeping, and every commitment it stopped whose kept-until day is that date
or later — each under the category it is under, and none it has deleted. A roster holding nothing,
and one that had stopped keeping every commitment it holds before the date asked about,
SHALL each read back no groups at all rather than one empty group.

The groups SHALL be in the order in which each category is first met, walking the commitments in the
roster's own order, and the commitments within a group SHALL be in that same order. The group of the
commitments under no category SHALL come last, wherever the first of them sits, and SHALL be absent
where every commitment is under a category. A group for a category no commitment is under SHALL NOT
exist. The roster MUST NOT sort the groups by their category, MUST NOT sort within a group, and MUST
NOT put the group with no category anywhere but last. The order the roster holds its commitments in
SHALL be unchanged by anything about a category, and the flat reads SHALL go on answering in that
order and SHALL NOT be grouped or rearranged. Reading in groups and reading flat SHALL answer with
the same commitments, each exactly once, and SHALL disagree only in the order they come in. Nothing
SHALL be stored for a group.

#### Scenario: a roster none of whose commitments is under a category reads back one group

- **WHEN** a roster is given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing all seven weekdays and all kept from 1 January 2026
- **THEN** it reads back one group, with no category, holding "Water plants", then "Gym", then
  "Journaling"

#### Scenario: a roster that has been given no commitment reads back no groups at all

- **WHEN** a roster is formed and nothing is added to it
- **THEN** it reads back no groups at all
- **AND** a roster given one commitment and asked to stop keeping it likewise reads back no groups
  at all

#### Scenario: a group sits where its first commitment sits in the order the roster holds them

- **WHEN** a roster is given a commitment named "Creatine", then one named "Gym", then one named
  "Magnesium", then one named "Finances", all on a schedule listing all seven weekdays and all kept
  from 1 January 2026, and puts "Creatine" and "Magnesium" under the category "Supplements" and
  "Gym" under "Sport"
- **THEN** it reads back three groups: "Supplements" holding "Creatine" and then "Magnesium", then
  "Sport" holding "Gym", then a group with no category holding "Finances"
- **AND** the groups are not in alphabetical order

#### Scenario: the commitments under no category come last however early the first of them sits

- **WHEN** a roster is given a commitment named "Finances", then one named "Creatine", then one
  named "Gym", all on a schedule listing all seven weekdays and all kept from 1 January 2026, and
  puts "Creatine" under the category "Supplements" and "Gym" under "Sport"
- **THEN** it reads back three groups: "Supplements" holding "Creatine", then "Sport" holding "Gym",
  then a group with no category holding "Finances"
- **AND** a roster alike in every way that also puts "Finances" under "Supplements" reads back two
  groups, "Supplements" holding "Finances" and then "Creatine", and then "Sport" holding "Gym"

#### Scenario: a category whose last commitment is put under another is no longer a group

- **WHEN** a roster is given a commitment named "Creatine" and then one named "Gym", both on a
  schedule listing all seven weekdays and both kept from 1 January 2026, puts "Gym" under the
  category "Sport", and then puts "Gym" under the category "Supplements"
- **THEN** it reads back two groups, "Supplements" holding "Gym" and then a group with no category
  holding "Creatine"
- **AND** no group is under "Sport"

#### Scenario: reading in groups and reading flat answer with the same commitments in different orders

- **WHEN** a roster is given a commitment named "Creatine", then one named "Gym", then one named
  "Magnesium", all on a schedule listing all seven weekdays and all kept from 1 January 2026, and
  puts "Creatine" and "Magnesium" under the category "Supplements"
- **THEN** it reads back its commitments flat as "Creatine", then "Gym", then "Magnesium", in the
  order it holds them
- **AND** it reads back two groups, "Supplements" holding "Creatine" and then "Magnesium", and then
  a group with no category holding "Gym"

#### Scenario: a roster answers about a date in groups, with what it had not stopped keeping on it

- **WHEN** a roster is given a commitment named "Creatine", then one named "Gym", then one named
  "Journaling", all on a schedule listing all seven weekdays and all kept from 1 January 2026; puts
  "Creatine" under the category "Supplements" and "Gym" under "Sport"; and stops keeping "Gym" as of
  31 January 2026
- **THEN** asked about 31 January 2026 it reads back three groups: "Supplements" holding "Creatine",
  then "Sport" holding "Gym", then a group with no category holding "Journaling"
- **AND** asked about 1 February 2026 it reads back two groups, "Supplements" holding "Creatine" and
  then a group with no category holding "Journaling"

#### Scenario: a roster that had stopped keeping everything it holds before a date reads back no groups on that date

- **WHEN** a roster is given a commitment named "Gym" kept from 1 January 2026 and one named "Run"
  kept from 1 March 2026, both on a schedule listing all seven weekdays; stops keeping "Gym" as of
  31 January 2026; and stops keeping "Run" as of that same day
- **THEN** asked about 1 February 2026 it reads back no groups at all

#### Scenario: a roster answers in groups about a date before the day a commitment it holds is kept from

- **WHEN** a roster given only a commitment named "Journaling" on a schedule listing all seven
  weekdays, kept from 1 March 2026, is asked about 1 January 2026
- **THEN** it reads back one group, with no category, holding "Journaling"

### Requirement: A roster moves a group among the groups it is keeping, with every commitment under it

A roster SHALL move a group, on being given the category naming it and an offset counted over the
groups it is keeping that are under a category as they stand before the move, from 0 to the number
of them. It SHALL relocate every commitment under that category and SHALL report that it moved the
group. Everything under the category SHALL travel — kept and stopped alike — keeping its
order against the others that travel.

Unless the offset asks for the place the group already has, every commitment under that category
SHALL be taken out of the sequence and put back immediately before the first commitment the roster
is keeping under the category of the group that stood at that offset, or, where the offset is the
number of those groups, after the last commitment under the category of the last of them, whatever
state that one is in. Where a stopped commitment under the target group lies earlier in
the order than that group's first kept commitment, the roster SHALL afterwards answer about a date
on which that commitment was still kept in the opposite group order. Every commitment that does not
travel SHALL afterwards be in the order it was in against every other that does not travel, and a
group whose commitments were scattered comes back contiguous, so a commitment under another category
that lay between two of them is afterwards on one side of the group.

On the offset the group is at among those groups and the one just after it, nothing in the sequence
SHALL move, so a scattered group is not gathered there. The offset SHALL count neither the group of
the commitments under no category nor a category only a commitment it has stopped keeping is under.

The roster SHALL refuse to move a group for a category no commitment it is keeping is under — never
under one, under only a stopped commitment, and no category at all — and an offset
below 0 or above the number of those groups; it SHALL report each and SHALL be left exactly as it
was, its categories included. A group move SHALL put nothing under anything: every commitment
travels under the category that named the group. It SHALL NOT ask what day it is, SHALL NOT be
recorded, and SHALL change no day a commitment was kept until or is kept from, no state the roster
holds one in, nothing about the commitments and nothing recorded against them. It SHALL leave every
other roster untouched.

#### Scenario: moving a group to the front draws it before every other group under a category

- **WHEN** a roster given a commitment named "Gym", then one named "Creatine", then one named
  "Magnesium", all on a schedule listing all seven weekdays and all kept from 1 January 2026, puts
  "Gym" under the category "Sport" and "Creatine" and "Magnesium" under "Supplements", and is then
  asked to move the group "Supplements" to the offset 0
- **THEN** the roster reports that it moved the group
- **AND** it reads back two groups, "Supplements" holding "Creatine" and then "Magnesium", and then
  "Sport" holding "Gym"
- **AND** it reads its commitments back flat as "Creatine", then "Magnesium", then "Gym"

#### Scenario: moving a group to the end draws it after every other group under a category and before the commitments under none

- **WHEN** a roster given a commitment named "Creatine", then one named "Gym", then one named
  "Finances", all on a schedule listing all seven weekdays and all kept from 1 January 2026, puts
  "Creatine" under the category "Supplements" and "Gym" under "Sport", leaving "Finances" under none,
  and is then asked to move the group "Supplements" to the offset 2, the number of groups it is
  keeping under a category
- **THEN** the roster reports that it moved the group
- **AND** it reads back three groups: "Sport" holding "Gym", then "Supplements" holding "Creatine",
  then a group with no category holding "Finances"
- **AND** it reads its commitments back flat as "Gym", then "Creatine", then "Finances"

#### Scenario: an offset for a group is counted over the groups the roster is keeping that are under a category

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Creatine", then one named "Finances", all on a schedule listing all seven weekdays and all kept
  from 1 January 2026, puts "Gym" under the category "Sport", "Creatine" under "Supplements" and
  "Finances" under "Money", leaving "Water plants" under none, and is then asked to move the group
  "Money" to the offset 1
- **THEN** it reads back four groups: "Sport" holding "Gym", then "Money" holding "Finances", then
  "Supplements" holding "Creatine", then a group with no category holding "Water plants" — the offset
  naming "Supplements", the group that stood at it before the move, as the group the moved group comes
  to stand before
- **AND** a roster alike in every way asked to move the group "Sport" to the offset 3 instead, which
  is the number of groups it is keeping under a category and counts no group for the commitments
  under none, reads back "Supplements" holding "Creatine", then "Money" holding "Finances", then
  "Sport" holding "Gym", then a group with no category holding "Water plants"
- **AND** that group with no category is drawn last in both, though "Water plants" is the first
  commitment the roster holds

#### Scenario: a group's stopped commitments travel with it

- **WHEN** a roster given a commitment named "Creatine", then one named "Magnesium", then one named
  "Gym", then one named "Journaling", all on a schedule listing all seven weekdays and all kept from
  1 January 2026, puts "Creatine" and "Magnesium" under the category "Supplements" and "Gym" and
  "Journaling" under "Sport", stops keeping "Creatine" as of 31 January 2026, and is then asked to
  move the group "Supplements" to the offset 2
- **THEN** the roster reports that it moved the group
- **AND** it reads back two groups, "Sport" holding "Gym" and then "Journaling", then "Supplements"
  holding "Magnesium"
- **AND** asked about 31 January 2026 it reads back two groups, "Sport" holding "Gym" and then
  "Journaling", then "Supplements" holding "Creatine" and then "Magnesium" — the stopped "Creatine"
  under its own group and after "Sport", where the group was moved to

#### Scenario: a group's commitments are gathered into one block, keeping their order against each other

- **WHEN** a roster given a commitment named "Creatine", then one named "Gym", then one named
  "Magnesium", all on a schedule listing all seven weekdays and all kept from 1 January 2026, puts
  "Creatine" and "Magnesium" under the category "Supplements" and "Gym" under "Sport", and is then
  asked to move the group "Supplements" to the offset 2
- **THEN** the roster reports that it moved the group
- **AND** it reads its commitments back flat as "Gym", then "Creatine", then "Magnesium" — "Creatine"
  and "Magnesium" together and in the order they were in, and "Gym", which lay between them, on one
  side of both
- **AND** it reads back two groups, "Sport" holding "Gym", then "Supplements" holding "Creatine" and
  then "Magnesium"

#### Scenario: two offsets leave a group where it is, and both are accepted

- **WHEN** a roster given a commitment named "Creatine", then one named "Gym", then one named
  "Magnesium", all on a schedule listing all seven weekdays and all kept from 1 January 2026, puts
  "Creatine" and "Magnesium" under the category "Supplements" and "Gym" under "Sport", is asked to
  move the group "Supplements" to the offset 0, and a roster alike in every way is asked to move it
  to the offset 1
- **THEN** each reports that it moved the group
- **AND** each is the same roster as one that was never asked, reading its commitments back flat as
  "Creatine", then "Gym", then "Magnesium" — the group not gathered
- **AND** each reads back two groups, "Supplements" holding "Creatine" and then "Magnesium", and then
  "Sport" holding "Gym"

#### Scenario: moving the group of the commitments under no category is refused

- **WHEN** a roster given a commitment named "Creatine" and then one named "Gym", both on a schedule
  listing all seven weekdays and both kept from 1 January 2026, puts "Creatine" under the category
  "Supplements", and is then asked to move the group under no category to the offset 0
- **THEN** the roster reports that it did not move the group
- **AND** the roster is the same roster as one that was never asked
- **AND** asking it to move the group named by a category of three spaces to the offset 0 likewise
  reports that it did not move the group and leaves the roster the same

#### Scenario: moving a group no commitment the roster is keeping is under is refused

- **WHEN** a roster given a commitment named "Creatine", then one named "Gym", then one named
  "Journaling", all on a schedule listing all seven weekdays and all kept from 1 January 2026, puts
  "Creatine" under the category "Supplements", "Gym" under "Sport" and "Journaling" under "Money",
  stops keeping "Gym" as of 31 January 2026 and deletes "Journaling", and is then asked to move the
  group "Sport" to the offset 0
- **THEN** the roster reports that it did not move the group
- **AND** the roster is the same roster as one that was never asked
- **AND** asking it to move the group "Money" to the offset 0, and asking it to move a group "Evening"
  that nothing it holds has ever been under, each report that it did not move the group and leave the
  roster the same

#### Scenario: an offset below zero and one above the number of groups under a category are both refused for a group

- **WHEN** a roster given a commitment named "Creatine", then one named "Gym", then one named
  "Finances", all on a schedule listing all seven weekdays and all kept from 1 January 2026, puts
  "Creatine" under the category "Supplements" and "Gym" under "Sport", leaving "Finances" under none,
  and is then asked to move the group "Sport" to the offset -1
- **THEN** the roster reports that it did not move the group
- **AND** the roster is the same roster as one that was never asked
- **AND** asking it to move the group "Sport" to the offset 3, one above the two groups it is keeping
  under a category though it reads back three groups in all, reports that it did not move the group
  and leaves the roster the same

#### Scenario: moving a group moves no day and changes no commitment

- **WHEN** a roster given a commitment named "Creatine" kept from 1 January 2026, then one named
  "Gym" kept from 1 March 2026, then one named "Journaling" kept from 1 June 2026, all on a schedule
  listing Monday, Wednesday and Saturday, puts "Creatine" under the category "Supplements" and "Gym"
  under "Sport" and leaves "Journaling" under none, stops keeping "Journaling" as of 31 January 2026,
  and is then asked to move the group "Sport" to the offset 0
- **THEN** the roster answers with "Journaling" on 31 January 2026 and without it on 1 February 2026,
  the day it was kept until unmoved
- **AND** each of the three reads back the day it is kept from unchanged
- **AND** "Gym" is due on Monday 2 March 2026 and not due on Tuesday 3 March 2026, exactly as it was
  before
- **AND** it reads back two groups, "Sport" holding "Gym" and then "Supplements" holding "Creatine",
  each commitment under the category it was already under

#### Scenario: moving a group on a copy of a roster leaves the roster it was copied from unchanged

- **WHEN** a roster holding a commitment named "Creatine" under the category "Supplements" and then
  one named "Gym" under "Sport", both on a schedule listing all seven weekdays and both kept from
  1 January 2026, is copied, and the copy moves the group "Sport" to the offset 0
- **THEN** the copy reads back two groups, "Sport" holding "Gym" and then "Supplements" holding
  "Creatine"
- **AND** the roster it was copied from still reads back "Supplements" holding "Creatine" and then
  "Sport" holding "Gym", and is not the same roster as the copy

#### Scenario: a group is put before the first commitment the roster is keeping under the group at the offset

- **WHEN** a roster given a commitment named "Creatine", then one named "Finances", then one named
  "Magnesium", then one named "Gym", all on a schedule listing all seven weekdays and all kept from
  1 January 2026, puts "Creatine" and "Magnesium" under the category "Supplements", "Finances" under
  "Money" and "Gym" under "Sport", stops keeping "Creatine" as of 31 January 2026 — leaving
  "Supplements" a group whose first commitment is one it has stopped — and is then asked to move the
  group "Sport" to the offset 1
- **THEN** the roster reports that it moved the group
- **AND** it reads back three groups: "Money" holding "Finances", then "Sport" holding "Gym", then
  "Supplements" holding "Magnesium" — "Sport" at the offset it was given, after "Money" and before
  "Supplements", the group that stood at that offset
- **AND** it reads its commitments back flat as "Creatine", then "Finances", then "Gym", then
  "Magnesium" — "Gym" put before "Magnesium", the first commitment the roster is keeping under
  "Supplements", and after "Creatine", which it is not

#### Scenario: a group placed against a kept commitment is read in a different order on a date before a stop

- **WHEN** a roster given a commitment named "Creatine", then one named "Magnesium", then one named
  "Vitamin D", then one named "Gym", all on a schedule listing all seven weekdays and all kept from
  1 January 2026, puts "Creatine", "Magnesium" and "Vitamin D" under the category "Supplements" and
  "Gym" under "Sport", stops keeping "Creatine" as of 31 January 2026, and is then asked to move the
  group "Sport" to the offset 0
- **THEN** the roster reports that it moved the group
- **AND** it reads back two groups, "Sport" holding "Gym", then "Supplements" holding "Magnesium" and
  then "Vitamin D"
- **AND** asked about 31 January 2026, a day on which it had not stopped keeping "Creatine", it reads
  back those two groups the other way round: "Supplements" holding "Creatine", then "Magnesium", then
  "Vitamin D", and then "Sport" holding "Gym" — because on that day the first commitment under
  "Supplements" is the one the move was not measured against
- **AND** it reads its commitments back flat as "Creatine", then "Gym", then "Magnesium", then
  "Vitamin D"

#### Scenario: a roster keeping one group under a category accepts both the offsets it has

- **WHEN** a roster holding a commitment named "Creatine" under the category "Supplements" and then
  one named "Gym" under no category, both on a schedule listing all seven weekdays and both kept from
  1 January 2026, is asked to move the group "Supplements" to the offset 0, and a roster alike in
  every way is asked to move it to the offset 1
- **THEN** each reports that it moved the group
- **AND** each is the same roster as one that was never asked
- **AND** a roster alike in every way asked to move it to the offset 2 reports that it did not move
  the group

#### Scenario: a group moved to the end is put after the last commitment under the last group, one the roster has stopped keeping included

- **WHEN** a roster given a commitment named "Creatine", then one named "Gym", then one named
  "Journaling", all on a schedule listing all seven weekdays and all kept from 1 January 2026, puts
  "Creatine" under the category "Supplements" and "Gym" and "Journaling" under "Sport", stops
  keeping "Journaling" as of 31 January 2026, and is then asked to move the group "Supplements" to
  the offset 2
- **THEN** the roster reports that it moved the group
- **AND** asked about 31 January 2026 it answers with "Gym", then "Journaling", then "Creatine" —
  "Creatine" after the stopped "Journaling" and not between it and "Gym"

#### Scenario: an offset for a group counts no category only a commitment the roster has stopped keeping is under

- **WHEN** a roster given a commitment named "Creatine", then one named "Gym", then one named
  "Finances", all on a schedule listing all seven weekdays and all kept from 1 January 2026, puts
  "Creatine" under the category "Supplements", "Gym" under "Sport" and "Finances" under "Money",
  stops keeping "Gym" as of 31 January 2026, and is then asked to move the group "Supplements" to
  the offset 2
- **THEN** the roster reports that it moved the group
- **AND** it reads back two groups, "Money" holding "Finances" and then "Supplements" holding
  "Creatine"
- **AND** asking it to move the group "Money" to the offset 3 reports that it did not move the group

### Requirement: A roster answers the earliest day anything it still holds has been kept from

A roster SHALL answer, of the commitments it holds, the earliest calendar date any of them is kept
from, and that there is none where it holds no commitment at all. Every commitment it holds SHALL
count, one it has stopped keeping included, and stopping SHALL NOT raise the answer nor taking a
commitment up again lower it. A commitment it has deleted SHALL NOT count, and deleting the one kept
from the earliest day SHALL raise the answer to the next earliest, or to none. The answer SHALL be a day a commitment is kept from
and never a day it is due, and the roster MUST NOT consult a commitment's schedule, its name, kind,
category or place in the order to find it. It SHALL be asked of the roster and handed nothing, and
this capability MUST NOT consult the present moment, the device's time zone or the locale. A
commitment taken on with an earlier day SHALL lower it, and one taken on with a later day SHALL
leave it exactly as it was. A commitment SHALL read back the name it was given, the kind its days
take and the rhythm it runs on in words, and nothing else, never the day it is kept from.

#### Scenario: a roster holding no commitments answers no earliest day anything it holds is kept from

- **WHEN** a roster that has taken nothing on is asked the earliest day anything it holds is kept
  from
- **THEN** it answers that there is none

#### Scenario: a roster answers the earliest day among the commitments it holds

- **WHEN** a roster takes on a commitment named "Gym" kept from 1 March 2026, then one named "Run"
  kept from 1 January 2026, then one named "Journaling" kept from 1 February 2026, all three on a
  schedule listing all seven weekdays
- **THEN** it answers 1 January 2026
- **AND** a roster that took the same three on in the opposite order answers 1 January 2026 too

#### Scenario: a roster counts a commitment it has stopped keeping in the earliest day anything it holds is kept from

- **WHEN** a roster takes on a commitment named "Gym" kept from 1 January 2026 and one named "Run"
  kept from 1 March 2026, both on a schedule listing all seven weekdays, and "Gym" is then stopped
  as of 31 January 2026
- **THEN** it answers 1 January 2026
- **AND** the commitments it keeps are "Run" alone

#### Scenario: a roster no longer counts a commitment it has deleted in the earliest day anything it holds is kept from

- **WHEN** a roster takes on a commitment named "Gym" kept from 1 January 2026 and one named "Run"
  kept from 1 March 2026, both on a schedule listing all seven weekdays, and "Gym" is then deleted
- **THEN** it answers 1 March 2026
- **AND** the commitments it keeps are "Run" alone
- **AND** once "Run" is deleted as well it answers that there is none

#### Scenario: the earliest day anything a roster holds is kept from falls when a commitment kept from an earlier day is taken on

- **WHEN** a roster takes on a commitment named "Gym" kept from 1 March 2026 on a schedule listing
  all seven weekdays, and is then asked; and it afterwards takes on one named "Run" kept from
  1 January 2026 on that same schedule, and is asked again
- **THEN** the first answer is 1 March 2026 and the second is 1 January 2026
- **AND** taking on a third named "Journaling" kept from 1 June 2026 leaves the answer at
  1 January 2026

#### Scenario: a roster answers the day a commitment is kept from and not a day it is due

- **WHEN** a roster takes on a commitment named "Gym" on a schedule listing Monday alone, kept from
  Sunday 1 February 2026
- **THEN** it answers Sunday 1 February 2026
- **AND** that commitment is not due on Sunday 1 February 2026, the first day it is due being
  Monday 2 February 2026

#### Scenario: a roster answers the first supported date where a commitment it holds is kept from it

- **WHEN** a roster takes on a commitment named "Gym" kept from 31 December 9999 and one named
  "Run" kept from 1 January 1583, both on a schedule listing all seven weekdays
- **THEN** it answers 1 January 1583

#### Scenario: taking a commitment up again leaves the earliest day anything a roster holds is kept from as it was

- **WHEN** a roster takes on a commitment named "Gym" kept from 1 January 2026 and one named "Run"
  kept from 1 March 2026, both on a schedule listing all seven weekdays, and is asked; "Gym" is then
  stopped as of 31 January 2026 and it is asked again; and "Gym" is then taken up again and it is
  asked a third time
- **THEN** all three answers are 1 January 2026

#### Scenario: a commitment reads back the rhythm it runs on in words beside its name and its kind

- **WHEN** a commitment named "Gym" on a schedule listing Monday alone, kept from Sunday 1 February
  2026, of the note kind, is formed
- **THEN** it reads back the name "Gym", the note kind and the rhythm "Mon"

#### Scenario: a roster answers the earliest day whatever kind the commitment kept from it takes

- **WHEN** a roster takes on a commitment named "Gym" of the tick kind kept from 1 March 2026 and
  then one named "Journal" of the note kind kept from 1 January 2026, both on a schedule listing all
  seven weekdays
- **THEN** it answers 1 January 2026

#### Scenario: a roster answers the earliest day whatever category the commitment kept from it is under

- **WHEN** a roster takes on a commitment named "Gym" kept from 1 March 2026 under no category and
  then one named "Creatine" kept from 1 January 2026 under the category "Supplements", both on a
  schedule listing all seven weekdays
- **THEN** it answers 1 January 2026

### Requirement: A roster stops keeping a commitment it keeps, on the day it was kept until

A roster SHALL stop keeping a commitment it holds, on being given that commitment and the calendar
date it was kept until, which is the last day it was kept. Stopping SHALL take the commitment out of the commitments the roster reads back, SHALL record that
day against its newest era and then hold its eras mended, and SHALL report that the roster stopped
keeping it, leaving every other commitment exactly as it was, in the order it was in. A newest era that day
leaves holding no day SHALL be dropped where an older era stands, and the era behind it SHALL be the
one stopped, as *A roster store reads each commitment's eras mended* says; every other earlier era
SHALL be left exactly as it is.

The roster SHALL refuse to stop keeping a commitment in exactly two cases, and SHALL report each: one
it does not hold at all, a deleted one included; and one it has already stopped keeping, whose
kept-until day SHALL stand as first given. In both the roster SHALL be left exactly as it was, for as
long as the roster has stopped keeping that commitment. Taking a commitment up again SHALL be the only thing that ends a stop, as *A roster refuses a
commitment whose name one it keeps or has stopped already has* and *A roster takes a commitment it
has stopped up again from a day, as a new era* say, and a commitment taken up again SHALL be one the
roster can stop keeping again, on whatever day it was kept until the second time.

The roster SHALL refuse on no date: any calendar date the system supports SHALL be accepted as a day
a commitment was kept until, including the first, the last, and one earlier than the day that
commitment is kept from. The roster SHALL NOT ask what day it is, MUST NOT refuse a day for being in
the future, and MUST NOT accept one for being in the past.

Stopping SHALL change nothing recorded against the commitment: every era it leaves SHALL answer
whether it is due exactly as before, and every tick already recorded SHALL stand. Stopping SHALL leave every other roster untouched, and two rosters differing only in the day
one commitment was kept until SHALL be different rosters.

#### Scenario: stopping one commitment leaves the others where they were

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from 1 January
  2026, is asked to stop keeping "Gym" as of 31 January 2026
- **THEN** the roster reads back two commitments in the order "Water plants", then "Journaling"

#### Scenario: stopping a commitment a roster does not hold says it was not stopped and leaves the roster as it was

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is asked to stop keeping a commitment named "Run" alike in
  every other way, as of 31 January 2026
- **THEN** the roster reports that it did not stop keeping the commitment
- **AND** the roster is the same roster as one that was never asked

#### Scenario: stopping a commitment already stopped says it was not stopped and keeps the day first given

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, has stopped keeping it as of 31 January 2026, and is asked to
  stop keeping it again as of 28 February 2026
- **THEN** the roster reports that it did not stop keeping the commitment
- **AND** the roster is the same roster as one asked only the first time

#### Scenario: a commitment taken up again can be stopped again, on a new day

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, stops keeping it as of 31 January 2026, is given that same
  commitment again, and is then asked to stop keeping it as of 28 February 2026
- **THEN** the roster reports that it stopped keeping the commitment
- **AND** it answers with that commitment on 28 February 2026 and with nothing on 1 March 2026

#### Scenario: a commitment kept until a day before the day it is kept from is accepted

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 March 2026, is asked to stop keeping it as of 1 January 2026
- **THEN** the roster reports that it stopped keeping the commitment
- **AND** the roster reads back no commitments

#### Scenario: two rosters differing only in the day one commitment was kept until are different rosters

- **WHEN** two rosters each holding a commitment named "Gym" on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026, stop keeping it — one as of 31 January 2026 and one as of
  28 February 2026
- **THEN** the two are different rosters
- **AND** a third roster stopping that commitment as of 31 January 2026 is the same roster as the
  first

#### Scenario: stopping a commitment on a copy of a roster leaves the roster it was copied from unchanged

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is copied, and the copy stops keeping that commitment as of
  31 January 2026
- **THEN** the copy reads back no commitments
- **AND** the roster it was copied from still reads back that one commitment and is not the same
  roster as the copy

#### Scenario: a commitment kept until the first supported date is accepted

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 1583, is asked to stop keeping it as of 1 January 1583
- **THEN** the roster reports that it stopped keeping the commitment
- **AND** it answers with that commitment on 1 January 1583 and with nothing on 2 January 1583

#### Scenario: stopping a commitment with two eras records the day against its newest

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, with a newer era on a schedule listing Tuesday and Thursday,
  kept from 1 March 2026, put on as of 28 February 2026, is asked to stop keeping it as of
  31 March 2026
- **THEN** the roster reports that it stopped keeping the commitment
- **AND** it reads back nothing it is keeping and one commitment it has stopped, with two eras
- **AND** it answers with the newer era on 31 March 2026 and with nothing on 1 April 2026

#### Scenario: stopping a commitment as of a day before its newest era began stops the era behind it

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, with a newer era on a schedule listing Tuesday and Thursday,
  kept from 1 March 2026, put on as of 28 February 2026, is asked to stop keeping it as of
  28 February 2026
- **THEN** the roster reports that it stopped keeping the commitment
- **AND** it reads back one commitment it has stopped, saying "Mon, Wed, Sat", and one era of it
- **AND** it answers with that era on 28 February 2026 and with nothing on 1 March 2026

### Requirement: A commitments screen lists the commitments its roster keeps in the order the roster answers with, and deletes the entry it was asked about

A commitments screen SHALL hold a roster, read at the place it keeps its roster, and SHALL list the
commitments that roster is keeping, in groups, in the order the roster answers with; one the roster
has stopped keeping or deleted MUST NOT be in that list. The groups, their order and their contents
SHALL be the roster's answer, read off it and drawn: a group sits where its first commitment sits,
entries under no category come last in a group with no category, and within a group entries are in the
roster's own order. Across its groups the list SHALL be the commitments the roster is keeping and
nothing else, each exactly once: a commitment given a category is drawn in that category's group while
staying where the roster holds it, and taking the category off draws it back among those under none.

An entry SHALL be a commitment's name and the rhythm it runs on in words and nothing else, in the
words the `schedule` capability says for that commitment's schedule, and SHALL NOT say the kind its
days take, the day it is kept from, or its category. Where a fold has left two commitments alike in
name, both SHALL be listed and neither SHALL be renamed or dropped: two unlike in rhythm SHALL be two
entries told apart by the rhythm each says, and two alike in rhythm SHALL be two entries that say the
same thing. Where two are alike in name, the commitment deleted SHALL be the one the deletion was
asked about and never the one the typing picks out. A commitments screen SHALL ask its roster no date
and MUST NOT take any commitment on, and a roster holding nothing SHALL be listed as nothing at all,
in no groups at all.

#### Scenario: a commitments screen lists the commitments its roster keeps, in the order they were taken on

- **WHEN** a commitment named "Water plants" on a schedule listing all seven weekdays, then one
  named "Gym" on a schedule listing Monday, Wednesday and Saturday, then one named "Journaling" on
  a schedule listing all seven weekdays, all kept from 1 January 2026, are taken on at a roster
  place; and a commitments screen is opened at that roster place as of Monday 31 August 2026
- **THEN** what it keeps is three entries, named "Water plants", then "Gym", then "Journaling"
- **AND** it says it is keeping a roster

#### Scenario: a commitments screen does not list a commitment its roster has stopped keeping

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and one
  named "Journaling" on a schedule listing all seven weekdays, both kept from 1 January 2026, are
  taken on at a roster place; "Gym" is stopped there as of Sunday 30 August 2026; and a commitments
  screen is opened at that roster place as of Monday 31 August 2026
- **THEN** what it keeps is one entry, named "Journaling"
- **AND** "Gym" is not in what it keeps, although Monday 31 August 2026 is the day after the day it
  was kept until and the screen was asked no date at all

#### Scenario: an entry says the rhythm its commitment runs on, whichever of the four shapes it is

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, one named
  "Finances" on a schedule on the 25th of the month, one named "Contact lenses" on a schedule of
  every 14 days starting on 1 January 2026, and one named "Reading" on a schedule of 3 times a
  week, all kept from 1 January 2026, are taken on at a roster place; and a commitments screen is
  opened at that roster place as of Monday 31 August 2026
- **THEN** what it keeps is four entries saying "Mon, Wed, Sat", "The 25th", "Every 14 days" and
  "3x a week" beside their names, in that order

#### Scenario: two commitments alike in name and not in rhythm are told apart by the rhythm their entries say

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a
  roster written in the form used before a commitment had an identity, whose entries are "Vitamins"
  on a schedule listing Monday and Wednesday and "Vitamins" on a schedule listing Tuesday and
  Thursday, both kept from 1 January 2026 and both kept
- **THEN** what it keeps is two entries, both named "Vitamins", the first saying "Mon, Wed" and the
  second saying "Tue, Thu"
- **AND** stopping the first of them leaves what it keeps as one entry named "Vitamins", saying
  "Tue, Thu"

#### Scenario: two commitments alike in name and in rhythm are two entries that say the same thing

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a
  roster written in the form used before a commitment had an identity, whose entries are "Vitamins"
  on a schedule listing Monday and Wednesday, kept from 1 January 2026, and "Vitamins" on that same
  schedule, kept from 1 June 2026, both kept
- **THEN** what it keeps is two entries, both named "Vitamins" and both saying "Mon, Wed"
- **AND** the two are different commitments, each listed once

#### Scenario: a commitments screen opened on a roster that holds nothing lists nothing and takes nothing on

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept
- **THEN** what it keeps is nothing and what it has stopped is nothing
- **AND** it says it is keeping a roster
- **AND** nothing is kept at that roster place
- **AND** what it keeps is no groups at all

#### Scenario: deleting one of two entries alike in name deletes the one it was asked about

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a
  roster written in the form used before a commitment had an identity, whose entries are "Vitamins"
  on a schedule listing Monday and Wednesday and "Vitamins" on a schedule listing Tuesday and
  Thursday, both kept from 1 January 2026 and both kept; it is asked to delete the second of them;
  "Vitamins" is typed back; and the deletion is confirmed
- **THEN** what it keeps is one entry, named "Vitamins", saying "Mon, Wed"
- **AND** what it has stopped is nothing

#### Scenario: a commitments screen draws what it keeps in groups, one per category

- **WHEN** a commitment named "Creatine", then one named "Gym", then one named "Magnesium", then
  one named "Finances", all on a schedule listing all seven weekdays and kept from 1 January 2026,
  are taken on at a roster place; "Creatine" and "Magnesium" are put under the category
  "Supplements" there and "Gym" under "Sport"; and a commitments screen is opened at that roster
  place as of Monday 31 August 2026
- **THEN** what it keeps is three groups: "Supplements" holding "Creatine" and then "Magnesium",
  then "Sport" holding "Gym", then a group with no category holding "Finances"
- **AND** what it keeps, read across its groups, is four entries, named "Creatine", "Magnesium",
  "Gym" and then "Finances"

#### Scenario: a group sits where its first commitment sits in the order the person set

- **WHEN** a commitment named "Creatine", then one named "Gym", then one named "Magnesium", all on
  a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; "Gym" is put under the category "Sport" there and "Magnesium" under "Supplements"; and a
  commitments screen is opened at that roster place as of Monday 31 August 2026
- **THEN** what it keeps is three groups: "Sport" holding "Gym", then "Supplements" holding
  "Magnesium", then a group with no category holding "Creatine"
- **AND** the groups are not in alphabetical order

#### Scenario: a commitments screen whose commitments are none of them under a category draws one group

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; and a commitments screen is opened at that roster place as of Monday 31 August 2026
- **THEN** what it keeps is one group, with no category, holding "Water plants", then "Gym", then
  "Journaling"

#### Scenario: a commitment given a category is drawn in that group and returns when the category is taken off

- **WHEN** a commitment named "Creatine", then one named "Gym", then one named "Magnesium", all on a
  schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster place; a
  commitments screen is opened at that roster place as of Monday 31 August 2026; "Magnesium" is
  changed through it to the category "Supplements", on the name, the rhythm and the day kept from it
  already has; and "Magnesium" is then changed through it to no category, on those same three
- **THEN** immediately after the first change what it keeps is two groups, "Supplements" holding
  "Magnesium" and then a group with no category holding "Creatine" and then "Gym"
- **AND** afterwards what it keeps is one group, with no category, holding "Creatine", then "Gym",
  then "Magnesium", in the order the roster has held them throughout

#### Scenario: a commitments screen does not list a commitment its roster has stopped keeping as of a day after the one the screen was handed

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Gym" is stopped there as
  of Tuesday 1 September 2026; and a commitments screen is opened at that roster place as of Monday
  31 August 2026
- **THEN** what it keeps is one entry, named "Journaling"
- **AND** what it has stopped is one entry, named "Gym"

### Requirement: A commitments screen holds the change it refused and why, one at a time

Where a change asked of a commitments screen is refused, the screen SHALL hold which change was
asked for and why it was refused, as well as answering the refusal to the caller. The change held
SHALL be one of the ten a person can ask for — defining a commitment, stopping keeping one, taking
a stopped one up again, deleting one, moving one, moving a whole group, changing one, making a
copy, taking out the files, restoring a copy — and for the five asked about a commitment already on one of
its lists it SHALL name that commitment: the one it was asked about, not the one the change would
have produced. A refused group move SHALL name the category instead, a refused copy SHALL name the
store that could not be read, or no store at all where the copy could not be written, and a refused
restore SHALL name neither a commitment nor a store. The ten are counted here
and numbered nowhere else: a requirement that introduces one SHALL name it, and SHALL NOT identify
it by its position among them.

Why it was refused SHALL be the same refusal answered to the caller and no more, and a commitments
screen SHALL hold no words a person reads. It SHALL hold at most one refused change at a time, the
change asked for last. A call asking for no change at all SHALL NOT be a refusal, and each SHALL
leave the screen holding no refused change and leave whatever it holds exactly as it was: a stop
asked about a commitment it does not keep; a stop confirmed with nothing awaiting confirmation; a
take-up-again of one it has not stopped; a deletion asked about a commitment on neither list; a
deletion confirmed with nothing awaiting deletion; a deletion confirmed while the name typed back
does not match; a move of one it does not keep; a move into a group it draws none of, or to an offset
that group does not have; a group move of a group it draws none of, those under no category among
them, or to an offset its category groups do not have; a change asked about a commitment on neither
list; a change that names what a commitment already is; and a restore confirmed with none awaiting
confirmation. A name typed back that does not match is
not a refusal.

#### Scenario: a commitments screen holds a refused definition against defining a commitment

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "   " on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it
- **THEN** it is refused as a name that says nothing
- **AND** the screen holds that refusal, against defining a commitment

#### Scenario: a commitments screen holds a refused take-up-again against the commitment it was asked to take up again

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place and stopped there as of Sunday 30 August 2026; a
  commitments screen is opened at that roster place as of Monday 31 August 2026; what is at that
  place is then made impossible to write; and "Gym" is taken up again through the screen
- **THEN** it is refused as a roster that could not be written
- **AND** the screen holds that refusal, against taking "Gym" up again

#### Scenario: a commitments screen refused twice holds only the change it was asked for last

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; what is at that place is then made impossible to write; a commitment
  named "   " on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined
  through the screen; and the screen is then asked to stop keeping "Gym" and the stop is confirmed
- **THEN** the screen holds one refused change, which is a roster that could not be written against
  stopping keeping "Gym"
- **AND** it holds nothing against defining a commitment

#### Scenario: a commitments screen holds nothing against a call that changes nothing at all

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; the screen is asked to stop keeping a commitment named "Journaling"
  on that same schedule and kept-from day, formed directly and never taken on; a stop is then
  confirmed with nothing awaiting confirmation; and "Gym", which has not been stopped, is taken up
  again through the screen
- **THEN** nothing is refused by any of the three
- **AND** the screen holds no refused change

#### Scenario: a commitments screen holds a refused deletion against the commitment it was asked to delete

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; it is asked to delete "Gym" and "Gym" is typed back; what is at that
  place is then made impossible to write; and the deletion is confirmed
- **THEN** it is refused as a roster that could not be written
- **AND** the screen holds that refusal, against deleting "Gym"
- **AND** what it keeps is one entry, named "Gym"

#### Scenario: a commitments screen holds nothing against a deletion confirmed on a name that does not match

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all seven
  weekdays, kept from that same day, is defined through it and refused; it is asked to delete "Gym";
  "Gymm" is typed back; and the deletion is confirmed
- **THEN** the deletion refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment
- **AND** what it keeps is one entry, named "Gym", and "Gym" is still awaiting deletion

#### Scenario: a commitments screen holds a refused move against the commitment it was asked to move

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, and one named "Journaling" alike in every other way are taken on at a roster place;
  a commitments screen is opened at that roster place as of Monday 31 August 2026; what is at that
  place is then made impossible to write; and "Journaling" is moved to the offset 0
- **THEN** it is refused as a roster that could not be written
- **AND** the screen holds that refusal, against moving "Journaling"
- **AND** what it keeps is two entries, named "Gym" and then "Journaling"

#### Scenario: a commitments screen holds nothing against a move that asks for no change at all

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; it is asked to move a commitment named "Journaling" on that same
  schedule and kept-from day, formed directly and never taken on, to the offset 0; and "Gym" is then
  moved to the offset 2, which a list of one commitment does not have
- **THEN** neither is refused
- **AND** the screen holds no refused change
- **AND** what it keeps is one entry, named "Gym"

#### Scenario: a commitments screen holds a refused category change against the commitment it was asked about

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; what is at that place is then made impossible to write; and "Gym" is
  changed through the screen to the category "Sport", on the name, the rhythm and the day kept from
  it already has
- **THEN** it is refused as a roster that could not be written
- **AND** the screen holds that refusal, against changing "Gym"
- **AND** what it keeps is one group, with no category, holding "Gym"

#### Scenario: a commitments screen holds nothing against a category change that asks for no change at all

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place and put under the category "Sport" there; a
  commitments screen is opened at that roster place as of Monday 31 August 2026; a commitment named
  "   " on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it
  and refused; and "Gym" is changed through the screen to the category "Sport" it is already under,
  on the name, the rhythm and the day kept from it already has
- **THEN** the category change refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment
- **AND** what it keeps is one group, "Sport", holding "Gym"

#### Scenario: a commitments screen holds a refused group move against the category it was asked to move

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there and "Gym" under "Sport"; a commitments screen is opened at that
  roster place as of Monday 31 August 2026; what is at that place is then made impossible to write;
  and the group "Sport" is moved to the offset 0
- **THEN** it is refused as a roster that could not be written
- **AND** the screen holds that refusal, against moving the group "Sport"
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then "Sport" holding
  "Gym"

#### Scenario: a commitments screen holds nothing against a group move that asks for no change at all

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there; a commitments screen is opened at that roster place as of Monday
  31 August 2026; the group "Sport", which nothing it keeps is under, is moved to the offset 0; the
  group under no category is moved to the offset 0; and the group "Supplements" is then moved to the
  offset 2, which one group under a category does not have
- **THEN** none of the three is refused
- **AND** the screen holds no refused change
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then a group with no
  category holding "Gym"

#### Scenario: a commitments screen holds a refused change against the commitment it was asked to change

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; a commitments screen is opened at that
  roster place as of Monday 31 August 2026; and "Gym" is changed through it to the name "Run", under
  no category
- **THEN** it is refused as a name already in use
- **AND** the screen holds that refusal, against changing "Gym"

#### Scenario: a commitments screen holds nothing against a change that asks for no change at all

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Gym" is deleted there; a
  commitments screen is opened at that roster place as of Monday 31 August 2026; and "Gym" is changed
  through it to the name "Gym 🏋️", under no category
- **THEN** the screen holds no refused change
- **AND** a change of "Journaling" to exactly the name, rhythm, day kept from and category it already
  has leaves the screen holding no refused change either

#### Scenario: what a commitments screen holds about a refused change stands when a stop is asked about a commitment it does not keep

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, under the category "Sport", and one named "Journaling" alike in every other way but under no
  category, are taken on at a roster place, and "Journaling" is stopped there as of Sunday 30 August
  2026; a commitments screen is opened at that roster place and at a record place where nothing has
  been kept as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all
  seven weekdays, kept from that same day, is defined through it and refused; and the screen is then
  asked to stop keeping "Journaling"
- **THEN** that call refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment
- **AND** what it keeps is one group, "Sport", holding "Gym", and what it has stopped is one entry,
  named "Journaling"

#### Scenario: what a commitments screen holds about a refused change stands when a deletion is asked about a commitment on neither of its lists

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, under the category "Sport", and one named "Journaling" alike in every other way but under no
  category, are taken on at a roster place, and "Journaling" is stopped there as of Sunday 30 August
  2026; a commitments screen is opened at that roster place and at a record place where nothing has
  been kept as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all
  seven weekdays, kept from that same day, is defined through it and refused; and the screen is then
  asked to delete a commitment named "Run" alike in every other way to "Gym" and never taken on
- **THEN** that call refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment
- **AND** what it keeps is one group, "Sport", holding "Gym", and what it has stopped is one entry,
  named "Journaling"

#### Scenario: what a commitments screen holds about a refused change stands when a deletion is confirmed with nothing awaiting deletion

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, under the category "Sport", and one named "Journaling" alike in every other way but under no
  category, are taken on at a roster place, and "Journaling" is stopped there as of Sunday 30 August
  2026; a commitments screen is opened at that roster place and at a record place where nothing has
  been kept as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all
  seven weekdays, kept from that same day, is defined through it and refused; and the screen is then
  asked to confirm a deletion with nothing awaiting deletion
- **THEN** that call refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment
- **AND** what it keeps is one group, "Sport", holding "Gym", and what it has stopped is one entry,
  named "Journaling"

#### Scenario: what a commitments screen holds about a refused change stands when a move is asked about a commitment it does not keep

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, under the category "Sport", and one named "Journaling" alike in every other way but under no
  category, are taken on at a roster place, and "Journaling" is stopped there as of Sunday 30 August
  2026; a commitments screen is opened at that roster place and at a record place where nothing has
  been kept as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all
  seven weekdays, kept from that same day, is defined through it and refused; and the screen is then
  asked to move "Journaling" to the offset 0
- **THEN** that call refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment
- **AND** what it keeps is one group, "Sport", holding "Gym", and what it has stopped is one entry,
  named "Journaling"

#### Scenario: what a commitments screen holds about a refused change stands when a commitment is dropped in a group it draws none of

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, under the category "Sport", and one named "Journaling" alike in every other way but under no
  category, are taken on at a roster place, and "Journaling" is stopped there as of Sunday 30 August
  2026; a commitments screen is opened at that roster place and at a record place where nothing has
  been kept as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all
  seven weekdays, kept from that same day, is defined through it and refused; and the screen is then
  asked to move "Gym" to the offset 0 in the group "Evening"
- **THEN** that call refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment
- **AND** what it keeps is one group, "Sport", holding "Gym", and what it has stopped is one entry,
  named "Journaling"

#### Scenario: what a commitments screen holds about a refused change stands when a commitment is dropped at an offset its group does not have

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, under the category "Sport", and one named "Journaling" alike in every other way but under no
  category, are taken on at a roster place, and "Journaling" is stopped there as of Sunday 30 August
  2026; a commitments screen is opened at that roster place and at a record place where nothing has
  been kept as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all
  seven weekdays, kept from that same day, is defined through it and refused; and the screen is then
  asked to move "Gym" to the offset 2 in the group "Sport"
- **THEN** that call refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment
- **AND** what it keeps is one group, "Sport", holding "Gym", and what it has stopped is one entry,
  named "Journaling"

#### Scenario: what a commitments screen holds about a refused change stands when a group it draws none of is moved

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, under the category "Sport", and one named "Journaling" alike in every other way but under no
  category, are taken on at a roster place, and "Journaling" is stopped there as of Sunday 30 August
  2026; a commitments screen is opened at that roster place and at a record place where nothing has
  been kept as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all
  seven weekdays, kept from that same day, is defined through it and refused; and the screen is then
  asked to move the group under no category to the offset 0, and then the group "Evening" to the
  offset 0
- **THEN** that call refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment
- **AND** what it keeps is one group, "Sport", holding "Gym", and what it has stopped is one entry,
  named "Journaling"

#### Scenario: what a commitments screen holds about a refused change stands when a group is moved to an offset its groups do not have

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, under the category "Sport", and one named "Journaling" alike in every other way but under no
  category, are taken on at a roster place, and "Journaling" is stopped there as of Sunday 30 August
  2026; a commitments screen is opened at that roster place and at a record place where nothing has
  been kept as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all
  seven weekdays, kept from that same day, is defined through it and refused; and the screen is then
  asked to move the group "Sport" to the offset 2
- **THEN** that call refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment
- **AND** what it keeps is one group, "Sport", holding "Gym", and what it has stopped is one entry,
  named "Journaling"

#### Scenario: what a commitments screen holds about a refused change stands when a change is asked about a commitment on neither of its lists

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, under the category "Sport", and one named "Journaling" alike in every other way but under no
  category, are taken on at a roster place, and "Journaling" is stopped there as of Sunday 30 August
  2026; a commitments screen is opened at that roster place and at a record place where nothing has
  been kept as of Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all
  seven weekdays, kept from that same day, is defined through it and refused; and the screen is then
  asked to change a commitment named "Run" alike in every other way to "Gym" and never taken on to
  the name "Running", under no category
- **THEN** that call refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment
- **AND** what it keeps is one group, "Sport", holding "Gym", and what it has stopped is one entry,
  named "Journaling"

#### Scenario: a commitments screen holds a refused copy against making a copy, naming the store that could not be read

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster
  place, a record place and a one-off place where nothing has been kept as of Monday 31 August 2026;
  what is at that record place is then made a run of bytes that is not a record; and a copy is asked
  for as of that day at 14:32
- **THEN** it is refused as a store that could not be read
- **AND** the screen holds that refusal, against making a copy, naming the record
- **AND** a copy asked for at a readable record place but written into a directory that cannot be
  written to is held against making a copy naming no store, as a place that could not be written

#### Scenario: a commitments screen holds a refused restore against restoring a copy, naming no store

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster
  place, a record place and a one-off place where nothing has been kept as of Monday 31 August 2026;
  and it is asked to restore from a file holding a run of bytes that is not a copy
- **THEN** the screen holds that refusal, as not a copy, against restoring a copy and naming no store
- **AND** a restore of a copy confirmed where the one-off place cannot be written is held against
  restoring a copy, naming no store, as a place that could not be written

#### Scenario: what a commitments screen holds about a refused change stands when a restore is confirmed with none awaiting confirmation

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept; a commitment named "   " on a weekday-set
  rhythm of all seven weekdays, kept from that same day, is defined through it and refused; and a
  restore is then confirmed through it with none awaiting confirmation
- **THEN** that call refuses nothing
- **AND** the screen still holds a name that says nothing, against defining a commitment, and holds
  no copy restored
- **AND** nothing is written at any of the three places

### Requirement: A commitments screen asks for confirmation before it stops keeping a commitment, and awaits one change at a time

A commitments screen SHALL be asked to stop keeping a commitment and SHALL change nothing until that
stop is confirmed. Until then it SHALL hold which commitment is awaiting confirmation, and being asked
about a second SHALL replace the first. A commitments screen SHALL have at most one change awaiting
confirmation of any kind, and being asked to stop SHALL leave nothing awaiting deletion; moving a
commitment awaits no confirmation and takes neither slot, and a move SHALL leave whatever is awaiting
confirmation exactly as it is. A cancelled stop SHALL leave both lists and the roster place exactly as
they were and leave nothing awaiting confirmation, and confirming SHALL do the same where nothing is
awaiting confirmation.

A confirmed stop SHALL stop keeping the commitment as of the day before the one the screen was handed,
that day being the last it was kept, or as of the day handed itself where the record the screen reads
holds a tick, a number, a note, an addition or a decline of that commitment on it, but for a stop *A
commitments screen refuses a change deciding due days, and a stop, while a shift has a day after the
day it was handed* refuses; and it SHALL keep that at the roster place before either list says
so; the commitment SHALL then be in what the screen has stopped and not in what it keeps, in the place
it has. Where the day the screen was handed has no day before it, the commitment SHALL be kept until
that day itself, and a commitment defined and stopped on the same day, that day holding no record of
it, SHALL become one kept on no day at all. A screen that cannot read its record SHALL stop as of the day before, and a record taken
back after a stop SHALL leave the day kept until where it was. A stop SHALL end a due day a shift put
on the day handed exactly as it ends one the schedule put there, and SHALL leave every shift as it
was. A commitments screen SHALL offer no
date to pick. Asked to stop
keeping a commitment its roster is not keeping it SHALL do nothing and SHALL say nothing; a stop it
could not keep at the roster place SHALL be refused as a roster that could not be written, leaving
both lists as they were.

#### Scenario: asking a commitments screen to stop keeping a commitment changes nothing until it is confirmed

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and it is asked to stop keeping "Gym"
- **THEN** it says "Gym" is awaiting confirmation
- **AND** what it keeps is one entry, named "Gym", and what it has stopped is nothing
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a stop a commitments screen has been asked for and then cancelled changes nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; it is asked to stop keeping "Gym"; and the stop is cancelled
- **THEN** nothing is awaiting confirmation
- **AND** what it keeps is one entry, named "Gym", and what it has stopped is nothing
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a commitments screen asked to stop a second commitment awaits confirmation of that one only

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; a commitments screen is
  opened at that roster place as of Monday 31 August 2026; it is asked to stop keeping "Gym"; it is
  then asked to stop keeping "Journaling"; and the stop is confirmed
- **THEN** what it has stopped is one entry, named "Journaling"
- **AND** what it keeps is one entry, named "Gym"

#### Scenario: a commitment stopped through a commitments screen is kept until the day before the one the screen was handed

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and it is asked to stop keeping "Gym" and the stop is confirmed
- **THEN** a roster store opened afterwards at that place answers with "Gym" when asked what it had
  not stopped keeping on Sunday 30 August 2026
- **AND** it answers with nothing when asked the same about Monday 31 August 2026, the day the screen
  was handed
- **AND** it answers with nothing when asked the same about Tuesday 1 September 2026

#### Scenario: a commitment stopped through a commitments screen moves from what it keeps to what it has stopped

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling",
  all on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a
  roster place; a commitments screen is opened at that roster place as of Monday 31 August 2026;
  and it is asked to stop keeping "Gym" and the stop is confirmed
- **THEN** what it keeps is two entries, named "Water plants" and then "Journaling"
- **AND** what it has stopped is one entry, named "Gym"
- **AND** nothing is awaiting confirmation

#### Scenario: a commitments screen asked to stop keeping a commitment it does not keep does nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; "Gym" is stopped there as of Sunday 30 August 2026;
  a commitments screen is opened at that roster place as of Monday 31 August 2026; and it is asked
  to stop keeping "Gym" and the stop is confirmed
- **THEN** nothing is refused and nothing is awaiting confirmation
- **AND** what it has stopped is one entry, named "Gym", kept until Sunday 30 August 2026 as it was
  before

#### Scenario: a stop a commitments screen could not keep leaves both its lists as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster
  place as of Monday 31 August 2026; what is at that place is then made impossible to write; and
  the screen is asked to stop keeping "Gym" and the stop is confirmed
- **THEN** it is refused as a roster that could not be written
- **AND** what it keeps is one entry, named "Gym", and what it has stopped is nothing

#### Scenario: a commitment defined and stopped on one day through a commitments screen is kept on no day at all

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where nothing
  has been kept; a commitment named "Gym" on a weekday-set rhythm of all seven weekdays, kept from
  that same day, is defined through it; and it is asked to stop keeping "Gym" and the stop is
  confirmed
- **THEN** what it keeps is nothing and what it has stopped is one entry, named "Gym"
- **AND** a roster store opened afterwards at that place answers with nothing when asked what it had
  not stopped keeping on Monday 31 August 2026, and with "Gym" on Sunday 30 August 2026, the day it
  was kept until
- **AND** that "Gym" is not due on Sunday 30 August 2026, the day before the day it is kept from, so
  there is no date on which it is both answered with and due

#### Scenario: a commitments screen handed the first supported date stops a commitment as of that day

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  1583, is taken on at a roster place; a commitments screen is opened at that roster place as of
  1 January 1583; and it is asked to stop keeping "Gym" and the stop is confirmed
- **THEN** nothing is refused and what it has stopped is one entry, named "Gym"
- **AND** a roster store opened afterwards at that place answers with "Gym" when asked what it had
  not stopped keeping on 1 January 1583, and with nothing on 2 January 1583

#### Scenario: asking a commitments screen to stop keeping a commitment leaves nothing awaiting deletion

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; it is asked to delete "Gym"; and it is then asked to stop keeping
  "Gym"
- **THEN** nothing is awaiting deletion
- **AND** it says "Gym" is awaiting confirmation
- **AND** what it keeps is one entry, named "Gym", and what it has stopped is nothing

#### Scenario: moving a commitment leaves a stop awaiting confirmation exactly as it was

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, and one named "Journaling" alike in every other way are taken on at a roster place;
  a commitments screen is opened at that roster place as of Monday 31 August 2026; it is asked to
  stop keeping "Gym"; and "Journaling" is then moved to the offset 0
- **THEN** "Gym" is still awaiting confirmation
- **AND** what it keeps is two entries, named "Journaling" and then "Gym"
- **AND** confirming the stop then leaves what it keeps as one entry, named "Journaling"

#### Scenario: a stop confirmed with nothing awaiting confirmation changes nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 31 August 2026; and a stop is confirmed with nothing awaiting confirmation
- **THEN** nothing is refused and nothing is awaiting confirmation
- **AND** what it keeps is one entry, named "Gym", and what it has stopped is nothing
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: moving a commitment leaves a deletion awaiting confirmation and what has been typed back exactly as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, and one named "Journaling" alike in every other way are taken on at a roster place; a
  commitments screen is opened at that roster place as of Monday 31 August 2026; it is asked to
  delete "Gym"; "Gy" is typed back; and "Journaling" is then moved to the offset 0
- **THEN** "Gym" is still awaiting deletion and "Gy" is still what has been typed back
- **AND** what it keeps is two entries, named "Journaling" and then "Gym"

#### Scenario: a commitment stopped through a commitments screen on a day holding a record of it is kept until that day

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for "Gym" on Monday 31 August 2026 is kept
  at a record place; a commitments screen is opened at those places as of that day; and it is asked
  to stop keeping "Gym" and the stop is confirmed
- **THEN** a roster store opened afterwards at that roster place answers with "Gym" when asked what
  it had not stopped keeping on Monday 31 August 2026, and with nothing on Tuesday 1 September 2026
- **AND** a commitment alike of the note kind holding a note on that day, one of the number kind
  holding a number, and one of the total kind with a target of 120 holding an addition of 30, are
  each kept until Monday 31 August 2026 too
- **AND** "Gym" stopped alike through a screen whose record place holds a run of bytes that is not a
  record is kept until Sunday 30 August 2026

#### Scenario: a record taken back on the day its commitment was stopped leaves the row and the day kept until as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for "Gym" on Monday 31 August 2026 is kept
  at a record place; a commitments screen opened at those places as of that day is asked to stop
  keeping "Gym" and the stop is confirmed; and a day screen of no commitments at all, opened at those
  places as of that day, takes back the tick its row offers
- **THEN** before the take-back the day screen's day view holds one row, named "Gym", saying it is
  kept
- **AND** afterwards it holds one row, named "Gym", saying it is not kept
- **AND** a roster store opened afterwards at that roster place answers with "Gym" on Monday
  31 August 2026 and with nothing on Tuesday 1 September 2026

#### Scenario: a commitment stopped through a commitments screen on the day its newest era began is stopped at the era before it

- **WHEN** a commitment named "Gym" on a schedule listing Tuesday and Thursday, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place and at a
  record place where nothing has been kept as of Monday 31 August 2026; "Gym" is changed through it
  to a weekday-set rhythm of Monday, on the name and the day kept from it already has, under no
  category; and it is asked to stop keeping "Gym" and the stop is confirmed
- **THEN** what it has stopped is one entry, named "Gym", saying "Tue, Thu"
- **AND** a roster store opened afterwards at that place reads back one era of "Gym", kept from
  1 January 2026, and answers with it on Sunday 30 August 2026 and with nothing on Monday 31 August
  2026

#### Scenario: a commitment stopped through a commitments screen on the day its newest era began keeps that era where the day holds a record of it

- **WHEN** a commitment named "Gym" on a schedule listing Tuesday and Thursday, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place and at a
  record place where nothing has been kept as of Monday 31 August 2026; "Gym" is changed through it
  to a weekday-set rhythm of Monday, on the name and the day kept from it already has, under no
  category; a tick for "Gym" on Monday 31 August 2026 is then kept at that record place and the
  screen is shown again as of that day; and it is asked to stop keeping "Gym" and the stop is
  confirmed
- **THEN** what it has stopped is one entry, named "Gym", saying "Mon"
- **AND** a roster store opened afterwards at that place reads back two eras of "Gym"
- **AND** it answers about Monday 31 August 2026 with the era on Monday alone, and about Tuesday
  1 September 2026 with nothing

#### Scenario: a stop confirmed on the day a shift put a due day on ends that due day unless the day holds a record of it

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place and its due day on Monday 31 August 2026 is shifted
  there to Tuesday 1 September 2026; a commitments screen is opened at that roster place and at a
  record place where nothing has been kept as of Tuesday 1 September 2026; and it is asked to stop
  keeping "Gym" and the stop is confirmed
- **THEN** nothing is refused, and what it has stopped is one entry, named "Gym"
- **AND** a day screen opened afterwards at those places as of Tuesday 1 September 2026 holds no row,
  and the day view it says of the day before holds one row, named "Gym", saying "to Tue 1 Sep" and
  offering nothing
- **AND** where a tick for "Gym" on Tuesday 1 September 2026 is kept at the record place before the
  stop, a roster store opened afterwards answers with "Gym" when asked what it had not stopped
  keeping on Tuesday 1 September 2026, and that day screen holds one row, named "Gym", saying
  "from Mon 31 Aug" and saying its commitment is kept

#### Scenario: a commitment stopped through a commitments screen on a day it was declined is kept until that day

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a decline of "Gym" with the reason "Away" on Monday
  31 August 2026 is kept at a record place; a commitments screen is opened at those places as of that
  day; and it is asked to stop keeping "Gym" and the stop is confirmed
- **THEN** a roster store opened afterwards at that roster place answers with "Gym" when asked what
  it had not stopped keeping on Monday 31 August 2026, and with nothing on Tuesday 1 September 2026
- **AND** a day screen opened afterwards at those places as of Monday 31 August 2026 holds one row,
  named "Gym", declined with the reason "Away"

### Requirement: Reading the places carries an orphaned record back to its one possible source, kept or stopped

Once no save in progress stands, any fold is done and both places can be read, a day screen and a
commitments screen SHALL find every commitment the record place holds records of whose identity the
roster place holds in no era of any commitment. An era the roster holds, of a commitment in any
state, SHALL be a possible source of one where it is of the same kind carrying the same range or
target, runs on the same rhythm with an interval's start date set aside, and is due on every day
those records are on; carrying back SHALL give those records that era's identity. Where exactly one commitment is a
possible source, it holds no record on any of those days, and no other such commitment has it as its
one possible source, every one of those records SHALL be carried back to it and kept at the record
place, and nothing SHALL be said. Otherwise none of them SHALL move.

#### Scenario: an orphaned record with one possible source is carried back to it when a commitments screen is opened

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays and one named "Run" on a
  schedule listing Tuesday and Thursday, both kept from 1 January 2026, are taken on at a roster
  place; a tick on Monday 3 August 2026 for a commitment named "Gym 🏋️" alike to "Gym" in every other
  way is kept at a record place; and a commitments screen is opened at those places as of Monday
  31 August 2026
- **THEN** a store opened afterwards at that record place answers that "Gym" was kept on Monday
  3 August 2026 and that "Gym 🏋️" was not
- **AND** the screen does not say that records belong to no commitment

#### Scenario: an orphaned record is carried back to a stopped commitment beside the records it already holds when a day screen is opened

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place and stopped there as of Sunday 30 August 2026; a tick for it on
  Monday 3 August 2026, and one on Tuesday 4 August 2026 for a commitment named "Gym 🏋️" alike in
  every other way, are kept at a record place; and a day screen of no commitments is opened at those
  places as of Monday 31 August 2026
- **THEN** a store opened afterwards at that record place answers that "Gym" was kept on Monday
  3 August 2026 and on Tuesday 4 August 2026
- **AND** it answers that "Gym 🏋️" was kept on neither day

#### Scenario: an orphaned record with two possible sources stays where it is and is said

- **WHEN** a commitment named "Creatine" and one named "Magnesium", both on a schedule listing all
  seven weekdays and kept from 1 January 2026, are taken on at a roster place; a tick on Monday
  3 August 2026 for a commitment named "Creatin" alike to both in every other way is kept at a record
  place; the content at that record place is read; and a commitments screen is opened at those places
  as of Monday 31 August 2026
- **THEN** the screen says that records belong to no commitment
- **AND** the content at that record place is byte-for-byte what was read

#### Scenario: an orphaned record with no possible source stays where it is and is said

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a tick on Tuesday 4 August 2026 for a commitment
  named "Gym 🏋️" on a schedule listing Tuesday and Thursday, kept from that same day, is kept at a
  record place; the content at that record place is read; and a commitments screen is opened at those
  places as of Monday 31 August 2026
- **THEN** the screen says that records belong to no commitment
- **AND** the content at that record place is byte-for-byte what was read

#### Scenario: an orphaned record that would land on a day its source already holds moves none of its records

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a tick for it on Monday 3 August 2026, and ticks on Monday
  3 August 2026 and Tuesday 4 August 2026 for a commitment named "Gym 🏋️" alike in every other way,
  are kept at a record place; the content at that record place is read; and a commitments screen is
  opened at those places as of Monday 31 August 2026
- **THEN** the screen says that records belong to no commitment
- **AND** the content at that record place is byte-for-byte what was read

#### Scenario: two orphaned commitments with the same one possible source both stay where they are

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a tick on Monday 3 August 2026 for a commitment named
  "Gym 🏋️" and one on Tuesday 4 August 2026 for a commitment named "Gym 2", both alike to "Gym" in
  every other way, are kept at a record place; the content at that record place is read; and a
  commitments screen is opened at those places as of Monday 31 August 2026
- **THEN** the screen says that records belong to no commitment
- **AND** the content at that record place is byte-for-byte what was read
#### Scenario: a record of an era a roster holds is not an orphan

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a tick for it on Monday 3 August 2026 is kept at a record
  place; a commitments screen is opened at those places as of Monday 31 August 2026; "Gym" is
  changed through it to a weekday-set rhythm of Tuesday and Thursday and then to the name "Lifting";
  and the screen is shown again as of Monday 31 August 2026
- **THEN** the screen does not say that records belong to no commitment
- **AND** a look-back at "Lifting" counts Monday 3 August 2026 kept

### Requirement: A roster refuses a commitment whose name one it keeps or has stopped already has, and takes a stopped one up again

A roster SHALL refuse a commitment whose name a commitment it keeps or has stopped keeping already
has, SHALL leave itself exactly as it was, and SHALL report that the commitment was not added. Two
names SHALL be one name where they differ only in the case of their letters, only in blank space at
the start or the end of them, or only in both; every other difference, blank space inside a name
included, SHALL make two names. A name SHALL be stored exactly as it was given, and a roster MUST
NOT rewrite one it accepts. A commitment the roster has deleted SHALL hold no name against a
commitment offered, and neither SHALL an earlier era beyond the name its own commitment carries.

A commitment the roster holds in no state SHALL be placed after every commitment already there,
under the category it was offered under, and SHALL be reported as added; one the roster has deleted
is one it holds in no state, whatever identity it carries. A commitment the roster holds — one of
its eras carrying the identity offered — SHALL be taken up again where the roster has stopped keeping
it, and refused where the roster is keeping it. Offered again as itself, a stopped commitment SHALL
be taken up again as though it had never been stopped: taking up again this way SHALL drop the day
that commitment was kept until, leaving no gap, SHALL read it back among the commitments the roster
keeps in the place it has, and SHALL be refused where a commitment the roster keeps already has its
name. A take-up-again that leaves a gap SHALL be made only from a day, as *A roster takes a
commitment it has stopped up again from a day, as a new era* says.

A commitment MAY be offered with a category or without a category being said at all, and the two
SHALL be different asks; there SHALL be no third. One offered with a category SHALL be put under the
category said, and being offered under no category SHALL take the category off. One offered without
a category being said at all SHALL leave the category the roster holds for it exactly as it is —
none for a commitment it does not hold at all, whatever it was for one it is taking up again.

Reporting SHALL be part of the refusal and MUST NOT be dropped. A roster SHALL refuse nothing else
it is offered to add: it MUST NOT judge a schedule, a day a commitment is kept from, a kind or a
category, MUST NOT refuse on how many commitments it holds, and MUST NOT refuse on a date.

#### Scenario: adding a commitment a roster does not hold places it after the ones already there and says it was added

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is given one named "Run" alike in every other way
- **THEN** the roster reports that the commitment was added
- **AND** the roster holds two commitments, "Gym" first and "Run" second

#### Scenario: adding a commitment whose name a roster already keeps says it was not added and leaves the roster as it was

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is given a second commitment named "Gym", formed on its own,
  alike in schedule and day kept from
- **THEN** the roster reports that the commitment was not added
- **AND** the roster still holds exactly one commitment, named "Gym"
- **AND** it is the same roster as one given that commitment once

#### Scenario: a commitment whose name a roster already keeps is refused whatever else differs

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, of the tick kind, is given a second commitment named "Gym",
  formed on its own, on a schedule listing Tuesday and Thursday, kept from 2 January 2026, of the
  note kind
- **THEN** the roster reports that the commitment was not added
- **AND** the roster still holds exactly one commitment

#### Scenario: a commitment whose name a roster has stopped keeping already has is refused

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, stops keeping it as of 31 January 2026 and is then given a
  second commitment named "Gym", formed on its own, alike in schedule and day kept from
- **THEN** the roster reports that the commitment was not added
- **AND** the roster reads back nothing it keeps and one commitment it has stopped, named "Gym"

#### Scenario: two names differing only in the case of a letter are one name and the second is refused

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is given commitments named "gym", "GYM" and " Gym ", each
  formed on its own and alike in every other way
- **THEN** the roster reports of each that it was not added
- **AND** the roster still holds exactly one commitment, whose name reads back as "Gym"

#### Scenario: two names differing by blank space inside them are two names and both are held

- **WHEN** a roster holding a commitment named "Water plants" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, is given one named "Waterplants" and then one
  named "Water  plants", each formed on its own and alike in every other way
- **THEN** the roster reports of each that it was added
- **AND** the roster holds three commitments, each reading back the name it was given

#### Scenario: a commitment offered again as itself where the roster has stopped keeping it takes it up again

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, has stopped keeping it as of 31 January 2026, and is then
  given that same commitment
- **THEN** the roster reports that it now keeps the commitment
- **AND** the roster reads back that one commitment and no second copy of it
- **AND** it is the same roster as one given that commitment once and never asked to stop keeping it

#### Scenario: a commitment offered again as itself is taken up again in the place it was taken on in

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from 1 January
  2026, stops keeping "Gym" as of 31 January 2026 and is then given that same commitment
- **THEN** the roster reports that it now keeps the commitment
- **AND** the roster reads back three commitments in the order "Water plants", "Gym", "Journaling",
  with "Gym" in the place it was taken on in and not at the end

#### Scenario: taking a stopped commitment up again is refused where a commitment the roster keeps already has its name

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026 and kept, and "Gym" on a schedule listing Tuesday and
  Thursday, kept from 1 January 2026 and stopped as of 31 January 2026; and the roster it reads
  back is offered that stopped commitment again as itself
- **THEN** the roster reports that it did not take the commitment up again
- **AND** the roster reads back one commitment it keeps, named "Gym", on a schedule listing Monday,
  Wednesday and Saturday, and one it has stopped, named "Gym", on a schedule listing Tuesday and
  Thursday

#### Scenario: a commitment a roster is already keeping is refused whatever category it is offered under

- **WHEN** a roster given a commitment named "Creatine" on a schedule listing all seven weekdays,
  kept from 1 January 2026, under the category "Supplements", is offered that same commitment under
  the category "Morning"
- **THEN** the roster reports that the commitment was not added
- **AND** it reads back one group, under "Supplements", holding "Creatine"
- **AND** it is the same roster as one given that commitment once under "Supplements" and asked
  nothing else

#### Scenario: a commitment a roster does not hold is added under the category it was offered under

- **WHEN** a roster is given a commitment named "Creatine" on a schedule listing all seven weekdays,
  kept from 1 January 2026, under the category "Supplements", then one named "Gym" alike in
  every other way under no category, and then one named "Journaling" alike in every other way with
  no category said at all
- **THEN** the roster reports that each was added
- **AND** it reads back two groups, one under "Supplements" holding "Creatine" and one under no
  category holding "Gym" and then "Journaling"

#### Scenario: a commitment offered again with no category said keeps the category it was under

- **WHEN** a roster given a commitment named "Creatine" on a schedule listing all seven weekdays,
  kept from 1 January 2026, under the category "Supplements", stops keeping it as of
  31 January 2026, and is then given that same commitment with no category said at all
- **THEN** the roster reports that it now keeps the commitment
- **AND** it reads back one group, under "Supplements", holding "Creatine"

#### Scenario: a commitment taken up again is put under the category it was offered under

- **WHEN** a roster given a commitment named "Creatine" on a schedule listing all seven weekdays,
  kept from 1 January 2026, under the category "Supplements", stops keeping it as of
  31 January 2026, and is then given that same commitment under the category "Morning"
- **THEN** the roster reports that it now keeps the commitment
- **AND** it reads back one group, under "Morning", holding "Creatine"
- **AND** a roster alike in every way offered it again under no category instead reads back one
  group, under no category, holding "Creatine"

#### Scenario: a roster takes on a commitment on a schedule due on no day

- **WHEN** a roster is given a commitment named "Gym" on a schedule listing no weekday at all, kept
  from 1 January 2026
- **THEN** the roster reports that the commitment was added
- **AND** the roster holds that one commitment

#### Scenario: a roster takes on a commitment offered under a category of nothing but blank space, under none

- **WHEN** a roster is given a commitment named "Creatine" on a schedule listing all seven weekdays,
  kept from 1 January 2026, under a category of three spaces
- **THEN** the roster reports that the commitment was added
- **AND** it reads back one group, with no category, holding "Creatine"

#### Scenario: a name a roster has deleted a commitment under is free

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, deletes it and is then given a second commitment named "Gym",
  formed on its own, alike in schedule and day kept from
- **THEN** the roster reports that the commitment was added
- **AND** the roster reads back one commitment it keeps, named "Gym", with one era
- **AND** asked about 31 January 2026 it answers with that one commitment alone

#### Scenario: a commitment offered again as itself after the roster deleted it is taken on last

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym", then one named
  "Journaling", all on a schedule listing Monday, Wednesday and Saturday and all kept from 1 January
  2026, deletes "Gym", and is then given that same commitment
- **THEN** the roster reports that the commitment was added
- **AND** the roster reads back three commitments in the order "Water plants", "Journaling", "Gym"

### Requirement: A commitments screen tells a name already in use apart from a roster it could not write, and holds no deleted commitment's name

A commitments screen SHALL refuse a commitment whose name a commitment its roster keeps or has
stopped keeping already has, and a change it could not keep at a place, and SHALL tell the two
apart. Neither SHALL change either of the screen's lists or what is at the roster place. The
refusal SHALL name the commitment it collided with, in that commitment's name exactly as the roster
holds it, and SHALL be about the name field of the screen's sheet. Names SHALL be judged as *A
roster refuses a commitment whose name one it keeps or has stopped already has* judges them. A
change the screen could not keep SHALL be told the same way whether it was the record place or the
roster place that would not take it.

A commitment the roster has stopped keeping SHALL hold its name against a commitment defined
through this screen: defining that name again SHALL be refused rather than take the stopped
commitment up again, and taking it up again SHALL be the one-tap act on its stopped row. A
commitment the roster has deleted SHALL hold its name against nothing.

#### Scenario: a commitments screen refuses a name a commitment its roster is already keeping has

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and a commitment named "Gym" on a weekday-set rhythm of Tuesday and
  Thursday, kept from that same day, is defined through it
- **THEN** it is refused as a name already in use, naming "Gym"
- **AND** what the screen keeps is one entry, named "Gym"
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a commitments screen refuses a name that differs only in case or in blank space at its ends

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 31 August 2026; and commitments named "gym", "GYM" and " Gym " on that same rhythm and day
  are each defined through it
- **THEN** each is refused as a name already in use, naming "Gym"
- **AND** what the screen keeps is one entry, named "Gym"

#### Scenario: a commitments screen refuses a name a commitment its roster has stopped keeping has

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Gym" is stopped there as
  of Sunday 30 August 2026; a commitments screen is opened at that roster place as of Monday
  31 August 2026; and a commitment named "Gym" on that same rhythm, kept from that same day, is
  defined through it
- **THEN** it is refused as a name already in use, naming "Gym"
- **AND** what it keeps is one entry, named "Journaling", and what it has stopped is one, named "Gym"

#### Scenario: a commitments screen takes on a name only a commitment its roster has deleted had

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; "Gym" is deleted there; a commitments screen is opened at that roster place as of Monday 31 August 2026; and a commitment
  named "Gym" on that same rhythm, kept from that same day, is defined through it
- **THEN** nothing is refused
- **AND** what it keeps is one entry, named "Gym"
- **AND** a look-back at it says the day kept from Monday 31 August 2026

#### Scenario: a commitments screen that could not keep a new commitment says the roster could not be written

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place under a
  directory that cannot be created, and a commitment named "Gym" on a weekday-set rhythm of all
  seven weekdays, kept from that same day, is defined through it
- **THEN** it is refused as a roster that could not be written, told apart from a name already in use
- **AND** what the screen keeps is nothing

#### Scenario: a commitment a commitments screen refuses for its name is not taken on a second time

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and a commitment named "Gym" on that same rhythm and day is defined
  through it twice
- **THEN** both are refused as a name already in use
- **AND** a roster store opened afterwards at that place holds one commitment

### Requirement: A commitments screen refuses a change it cannot make, tells each refusal apart, and changes nothing it has deleted

A commitments screen SHALL refuse a change in the words it already uses: a name that says nothing,
a weekday set with no days in it, a rhythm number the calendar will not take, a name a commitment
its roster keeps or has stopped keeping already has, and a place that could not be written. A change
naming the name the commitment it is changing already has SHALL NOT be refused for it, and a name
only a deleted commitment had SHALL NOT be refused either. A place that could not be written SHALL
be the roster place, which is the only place a change writes. A change naming a
range that is not a range, or a target that is not a target, SHALL be refused as that, on the grounds
*A commitments screen refuses to define a commitment whose range is not a range, or whose target is
not a target* gives.

Two refusals are this change's own, and each SHALL be told apart from the other seven and from each
other. A change asking for a different rhythm, a different day kept from, a different range or a
different target on a commitment its roster has stopped keeping SHALL be refused as **a change a
stopped commitment does not take**. A change SHALL be refused as **a day already recorded on that the change would leave not due**
where any day the commitment has a record on is a day it would not be due on after the change;
moving the day an interval commitment is kept from earlier by a whole number of intervals leaves
every day already recorded on due and SHALL NOT be refused.

A commitments screen asked to change a commitment on neither of its lists, one its roster has
deleted included, SHALL do nothing and SHALL say nothing. Nothing SHALL be kept at either place by a
refused change, and neither of the screen's lists SHALL move.

#### Scenario: moving the day a commitment is kept from past a day it has a record on is refused

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 June 2026,
  is taken on at a roster place; a tick for it on Monday 3 August 2026 is kept at a record place; a
  commitments screen is opened at that roster place and that record place as of Monday
  31 August 2026; and "Gym" is changed through it to the day kept from 1 September 2026, under no
  category
- **THEN** it is refused as a day already recorded on that the change would leave not due, told
  apart from a place that could not be written
- **AND** what the screen keeps is one entry named "Gym", and the content at both places is
  byte-for-byte what it was immediately after the screen was opened

#### Scenario: moving the day an interval commitment is kept from off a day it has a record on is refused

- **WHEN** a commitment named "Contact lenses" on an interval rhythm of 14 days, kept from Wednesday
  1 July 2026, is taken on at a roster place; a tick for it on Wednesday 15 July 2026 is kept at a
  record place; a commitments screen is opened at that roster place and that record place as of Monday
  31 August 2026; and "Contact lenses" is changed through it to the day kept from Monday 29 June 2026,
  on the name and the rhythm it already has, under no category
- **THEN** it is refused as a day already recorded on that the change would leave not due, told apart
  from a place that could not be written
- **AND** what the screen keeps is one entry named "Contact lenses", and the content at both places is
  byte-for-byte what it was immediately after the screen was opened

#### Scenario: an interval commitment's day kept from moved earlier by a whole number of intervals leaves every recorded day due

- **WHEN** a commitment named "Contact lenses" on an interval rhythm of 14 days, kept from Wednesday
  1 July 2026, is taken on at a roster place; a tick for it on Wednesday 15 July 2026 is kept at a
  record place; a commitments screen is opened at that roster place and that record place as of Monday
  31 August 2026; and "Contact lenses" is changed through it to the day kept from Wednesday 17 June
  2026, on the name and the rhythm it already has, under no category
- **THEN** nothing is refused
- **AND** the commitment a roster store opened afterwards at that place holds is due on Wednesday
  17 June 2026 and on Wednesday 15 July 2026
- **AND** a look-back at "Contact lenses" counts Wednesday 15 July 2026 kept
- **AND** the content at that record place is byte-for-byte what it was before the change

#### Scenario: a change to a name another commitment already has is refused, kept or stopped alike

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; a commitments screen is
  opened at that roster place as of Monday 31 August 2026; and "Gym" is changed through it to the
  name "Run", under no category
- **THEN** it is refused as a name already in use, naming "Run"
- **AND** what it keeps is two entries, named "Gym" and then "Run"
- **AND** the same change is refused the same way on a screen whose roster had stopped keeping "Run"
  as of Sunday 30 August 2026, and is not refused on one whose roster had deleted it

#### Scenario: changing the rhythm or the day kept from of a stopped commitment is refused

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; "Gym" is stopped there as of Sunday 30 August 2026;
  a commitments screen is opened at that roster place as of Monday 31 August 2026; and "Gym" is
  changed through it to a weekday-set rhythm of Tuesday and Thursday, under no category
- **THEN** it is refused as a change a stopped commitment does not take, told apart from a name
  already in use and from a place that could not be written
- **AND** a change to the day kept from 1 June 2026 on that same stopped commitment is refused the
  same way
- **AND** what it has stopped is one entry, named "Gym"

#### Scenario: a commitments screen asked to change a commitment on neither of its lists does nothing and says nothing

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Gym" is deleted there; a
  commitments screen is opened at that roster place as of Monday 31 August 2026; and "Gym" is changed
  through it to the name "Gym 🏋️", under no category
- **THEN** nothing is refused
- **AND** what it keeps is one entry named "Journaling" and what it has stopped is nothing
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a change a commitments screen could not keep leaves both places as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; what is at that place is then made impossible to write; and "Gym" is
  changed through it to the name "Gym 🏋️", under no category
- **THEN** it is refused as a place that could not be written, told apart from a name already in use
- **AND** what it keeps is one entry, named "Gym"

#### Scenario: a change refuses a name that says nothing, a rhythm due on no day and a rhythm number the calendar will not take

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and "Gym" is changed through it three times — once to the name "   ",
  once to a weekday-set rhythm listing no weekdays, and once to a day-of-the-month rhythm of the 32nd
- **THEN** the three are refused as a name that says nothing, a rhythm due on no day and a rhythm
  number the calendar will not take, each told apart from the others
- **AND** what it keeps is one entry, named "Gym", after all three

#### Scenario: a name and a rhythm changed in one save and refused at the roster place leave the record place as it was

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Monday 3 August 2026 is kept at a
  record place; a commitments screen is opened at that roster place and that record place as of
  Monday 31 August 2026; the content at that record place is read; what is at that roster place is
  then made impossible to write; and "Gym" is changed through it to the name "Gym 🏋️" on a
  weekday-set rhythm of Tuesday and Thursday, under no category
- **THEN** it is refused as a place that could not be written
- **AND** the content at that record place is byte-for-byte what was read before the change

#### Scenario: a name and a rhythm changed in one save onto a name another commitment has are refused

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing Monday,
  Wednesday and Saturday and kept from 1 January 2026, are taken on at a roster place; a commitments
  screen is opened at that roster place and at a record place where nothing has been kept as of
  Monday 31 August 2026; and "Gym" is changed through it to the name "Run" on a weekday-set rhythm
  of Tuesday and Thursday, under no category
- **THEN** it is refused as a name already in use, naming "Run"
- **AND** what it keeps is two entries, named "Gym" and then "Run", both saying "Mon, Wed, Sat"

#### Scenario: a name, a later day kept from and a rhythm changed in one save past a day recorded on is refused

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 June 2026,
  is taken on at a roster place; a tick for it on Monday 3 August 2026 is kept at a record place; a
  commitments screen is opened at that roster place and that record place as of Monday 31 August
  2026; and "Gym" is changed through it to the name "Gym 🏋️", on a weekday-set rhythm of Tuesday
  and Thursday, kept from 1 September 2026, under no category
- **THEN** it is refused as a day already recorded on that the change would leave not due
- **AND** what the screen keeps is one entry named "Gym", and the content at both places is
  byte-for-byte what it was immediately after the screen was opened

#### Scenario: a change of rhythm a commitments screen could not keep leaves both its lists as they were

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  and at a record place where nothing has been kept as of Monday 31 August 2026; what is at that
  roster place is then made impossible to write; and "Gym" is changed through it to a weekday-set
  rhythm of Tuesday and Thursday, under no category
- **THEN** it is refused as a place that could not be written
- **AND** what it keeps is one entry, named "Gym", saying "Mon, Wed, Sat", and what it has stopped
  is nothing
- **AND** the screen holds that refusal, against changing "Gym"

#### Scenario: a change refuses a range that is not a range and a target that is not a target

- **WHEN** a commitment named "Mood" of the number kind with a range of 1 to 10 and one named
  "Protein" of the total kind with a target of 120, both on a schedule listing all seven weekdays and
  kept from 1 January 2026, are taken on at a roster place; a commitments screen is opened at that
  roster place and at a record place where nothing has been kept as of Monday 31 August 2026; "Mood"
  is changed through it to a lowest of "10" and a highest of "1"; and "Protein" is changed through it
  to a target of "0", each on the name, rhythm and day kept from it already has, under no category
- **THEN** the first is refused as a range that is not a range and the second as a target that is not
  a target, each told apart from the other and from a name already in use
- **AND** what it keeps is two entries, named "Mood" and then "Protein", and the content at that
  roster place is byte-for-byte what it was immediately after the screen was opened
- **AND** a change of "Mood" to a lowest of "40" and a highest left blank is refused as a range that
  is not a range too

#### Scenario: changing the range or the target of a stopped commitment is refused

- **WHEN** a commitment named "Mood" of the number kind with a range of 1 to 10 and one named
  "Protein" of the total kind with a target of 120, both on a schedule listing all seven weekdays and
  kept from 1 January 2026, are taken on at a roster place; both are stopped there as of Sunday
  30 August 2026; a commitments screen is opened at that roster place and at a record place where
  nothing has been kept as of Monday 31 August 2026; and "Mood" is changed through it to a range of
  1 to 5, on the name, rhythm and day kept from it already has, under no category
- **THEN** it is refused as a change a stopped commitment does not take, told apart from a range that
  is not a range and from a place that could not be written
- **AND** a change of "Protein" to a target of 100, alike in every other way, is refused the same way
- **AND** what it has stopped is two entries, named "Mood" and then "Protein"
#### Scenario: a change naming the name the commitment already has is not refused for it

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 31 August 2026; and "Gym" is changed through it to a weekday-set rhythm of Tuesday and
  Thursday, on the name and the day kept from it already has, under no category
- **THEN** nothing is refused
- **AND** what it keeps is one entry, named "Gym", saying "Tue, Thu"
- **AND** a change to the name "GYM" beside that rhythm is not refused either

#### Scenario: a change to a name only a deleted commitment had is not refused

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Run" is deleted there; a
  commitments screen is opened at that roster place as of Monday 31 August
  2026; and "Gym" is changed through it to the name "Run", under no category
- **THEN** nothing is refused
- **AND** what it keeps is one entry, named "Run"

### Requirement: A roster store keeps a roster and every era at a place across the app being closed and opened again, and deletes a commitment there

A roster store SHALL be opened at a place and SHALL hold a roster. Opening one where nothing has
been kept SHALL give a roster holding nothing rather than an error, and that SHALL be the only time
a roster store opens holding nothing; a roster emptied by deleting SHALL open emptied.

A commitment taken on through a roster store SHALL be kept at that place before the store reports it
taken on. A store opened at the same place afterwards SHALL hold it, whether or not the first store
was ever closed. Stopping a commitment SHALL be kept the same way, and so SHALL deleting one, moving
one, moving a whole group, putting one under a category, changing one era for another, renaming one,
putting a new era on one, and taking one up again. There SHALL be no separate step at which a roster store is
saved. A roster store that cannot keep a change MUST refuse it and MUST NOT hold it, and the roster
a store reports SHALL never be ahead of what is kept at its place.

A roster store SHALL report exactly what the roster reports and MUST NOT turn a roster's own refusal
into an error, whichever refusal it is, as the roster requirements state them. A change that leaves
the roster exactly as it was SHALL keep nothing at the place either, and SHALL still report what the
roster reported.

A roster store SHALL persist exactly what a roster is, and nothing it invented: each era with the
parts its commitment is made of, its identity among them, the category that commitment is under and
the day that era was kept until, and whether the roster was emptied. An identity SHALL be kept exactly
as it was given, MUST NOT be derived from any other part and MUST NOT be reissued on a write, so
that a store opened afterwards holds the same commitments and not commitments alike to them. A number commitment's range SHALL be kept where it has
one and be absent where it has none, both ends as given; a target SHALL be kept as given, decimal
fraction and all, and MUST NOT be rounded, widened or narrowed; a category SHALL be kept exactly as
it was given, blank space at either end and all, and MUST NOT be trimmed, case-folded, deduplicated
against another category or turned into a reference to a list kept elsewhere. The store SHALL keep
the commitments in the order the roster holds them and read them back in that order, MUST NOT impose
an order of its own, MUST NOT sort by name, by a day, by a category or by anything else, and MUST
NOT write its commitments grouped by category to the file. A roster read back SHALL be the same roster that was kept, for every schedule shape, every kind,
any name, any category, any date the system supports, each of the two states, an emptied roster, and
any number of eras on one commitment. The store MUST NOT key anything to the moment it was
entered, MUST NOT record the day a commitment was taken on, and MUST NOT pass a calendar date
through an instant, a time zone or a locale.

Roster stores at different places SHALL be independent of each other, and a roster store SHALL be
independent of any store keeping anything else. A change of commitment SHALL reach a record place as
well, and a roster store SHALL NOT be what reaches it.

#### Scenario: a roster store opened where nothing has been kept holds a roster holding nothing

- **WHEN** a roster store is opened at a place where no roster store has ever been kept
- **THEN** it opens without error
- **AND** its roster is the same roster as one that has been given no commitment

#### Scenario: a commitment taken on through a roster store is held by a second store opened at the same place while the first is still open

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on through a roster store, and a second roster store is then opened at the
  same place with the first still open and nothing else done to it
- **THEN** the first store reports that the commitment was added
- **AND** the second store's roster is the same roster as one given that commitment once

#### Scenario: a roster store opened again holds its commitments in the order they were taken on

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  three on a schedule listing Monday, Wednesday and Saturday and all three kept from 1 January 2026,
  are taken on through a roster store, and a store is opened afterwards at the same place
- **THEN** the later store's roster reads back those three commitments in that order — "Water
  plants", then "Gym", then "Journaling" — and not in alphabetical order
- **AND** its roster is the same roster as one given the three in that order

#### Scenario: a commitment stopped through a roster store is read back stopped, on the day it was kept until

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing Monday, Wednesday and Saturday and all kept from 1 January 2026, are taken on
  through a roster store; the store is asked to stop keeping "Gym" as of 31 January 2026; and a store
  is opened afterwards at the same place
- **THEN** the store reports that it stopped keeping the commitment
- **AND** the later store's roster, asked about 31 January 2026, answers with all three in the order
  "Water plants", "Gym", "Journaling"
- **AND** asked about 1 February 2026 it answers with "Water plants" and then "Journaling"

#### Scenario: a commitment taken up again through a roster store is read back kept, in the place it was taken on in

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing Monday, Wednesday and Saturday and all kept from 1 January 2026, are taken on
  through a roster store; the store is asked to stop keeping "Gym" as of 31 January 2026; the store is
  then given that same commitment; and a store is opened afterwards at the same place
- **THEN** the later store's roster reads back three commitments in the order "Water plants", "Gym",
  "Journaling", with "Gym" in the place it was taken on in and not at the end
- **AND** its roster is the same roster as one given the three in that order and never asked to stop
  keeping any of them

#### Scenario: a commitment a roster store is already keeping is refused and nothing at its place changes

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on through a roster store; a second commitment formed with that same name,
  that same schedule and that same day is then offered to it; and a store is opened afterwards at the
  same place
- **THEN** the store reports that the second commitment was not added, and does not report an error
- **AND** its roster still holds exactly one commitment, named "Gym"
- **AND** the later store's roster is the same roster as one given that commitment once

#### Scenario: a stop a roster store refuses is reported and nothing at its place changes

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on through a roster store and the store is asked to stop keeping it as of
  31 January 2026; the store is then asked to stop keeping it again as of 28 February 2026, and asked
  to stop keeping a commitment named "Run" alike in every other way as of 31 January 2026; and a store
  is opened afterwards at the same place
- **THEN** the store reports of each of those two askings that it did not stop keeping the
  commitment, and reports no error
- **AND** the later store's roster answers with "Gym" on 31 January 2026 and with nothing on
  1 February 2026, the day first given standing
- **AND** its roster is the same roster as one given "Gym" and asked once to stop keeping it as of
  31 January 2026

#### Scenario: commitments on every schedule shape are read back as the same commitments

- **WHEN** one commitment on each schedule shape the system has is taken on through a roster store —
  a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026; a commitment named "Finances" on a schedule on the 25th of the month, kept from that same day;
  a commitment named "Plants" on a schedule of every 3 days starting on 25 August 2026, kept from
  1 September 2026; and a commitment named "Reading" on a weekly quota of 3 times a week, kept from
  1 January 2026 — in that order, and a store is opened afterwards at the same place
- **THEN** the later store's roster is the same roster as one given those same four commitments in
  that same order
- **AND** it reads back all four, in that order

#### Scenario: a commitment name is read back out of a roster store exactly, whatever it contains

- **WHEN** a commitment whose name is "Zürich — „langer“ Lauf 🏃" followed by a line break and the
  word "Sonntags", on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, is
  taken on through a roster store, and a store is opened afterwards at the same place
- **THEN** the later store's roster reads back one commitment whose name is exactly that
- **AND** its roster is the same roster as one given that commitment once

#### Scenario: a roster kept from the first supported date and stopped on the last is read back unchanged

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 1583, and then one named "Run" alike in every other way but kept from 31 December 9999,
  are taken on through a roster store; the store is asked to stop keeping "Gym" as of 31 December
  9999; and a store is opened afterwards at the same place
- **THEN** the later store's roster is the same roster as one given those two commitments in that
  order and asked to stop keeping the first as of 31 December 9999
- **AND** asked about 31 December 9999 it answers with both, "Gym" first and "Run" second
- **AND** the store reports that it stopped keeping "Gym"

#### Scenario: roster stores at different places hold different rosters

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on through a roster store at one place, and a roster store is opened at a
  different place where nothing has been kept
- **THEN** the second store's roster is the same roster as one that has been given no commitment
- **AND** a roster store opened afterwards at the first place reads back that one commitment

#### Scenario: a change that cannot be kept is refused and not held

- **WHEN** a roster store is opened at a place where nothing can be written — a path beneath an
  existing ordinary file — and a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is offered to it
- **THEN** taking the commitment on is refused with an error
- **AND** the store's roster is still the same roster as one that has been given no commitment
- **AND** a roster store opened afterwards at the same place holds a roster holding nothing

#### Scenario: a commitment of each kind is read back as the same commitment

- **WHEN** one commitment of each kind the system has is taken on through a roster store — a
  commitment named "Gym" of the tick kind; one named "Weight" of the number kind with no range; one
  named "Mood" of the number kind with a range of 1 to 10; one named "Journal" of the note kind; and
  one named "Protein" of the total kind with a target of 120 — all five on a schedule listing
  Monday, Wednesday and Saturday, all kept from 1 January 2026, in that order, and a store is opened
  afterwards at the same place
- **THEN** the later store's roster is the same roster as one given those same five commitments in
  that same order
- **AND** it reads back all five, in that order, each of the kind it was given

#### Scenario: a range and a target are read back exactly, decimal fractions and all

- **WHEN** a commitment named "Weight" of the number kind with a range of -40.5 to 150.25, and one
  named "Protein" of the total kind with a target of 119.95, both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store, and
  a store is opened afterwards at the same place
- **THEN** the later store's roster reads back a range whose lowest is -40.5 and whose highest is
  150.25, and a target of 119.95
- **AND** its roster is the same roster as one given those two commitments in that order

#### Scenario: a commitment moved through a roster store is read back in the place it was moved to

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing Monday, Wednesday and Saturday and all kept from 1 January 2026, are taken on
  through a roster store; the store is asked to move "Journaling" to the offset 0; and a store is
  opened afterwards at the same place
- **THEN** the store reports that it moved the commitment
- **AND** the later store's roster reads back three commitments in the order "Journaling", "Water
  plants", "Gym"
- **AND** its roster is the same roster as one given the three in that order and never moved

#### Scenario: a move a roster store refuses is reported and nothing at its place changes

- **WHEN** a commitment named "Water plants" and one named "Gym", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store; the
  store is asked to move a commitment named "Run" alike in every other way, and never taken on, to
  the offset 0; and a store is opened afterwards at the same place
- **THEN** the store reports that it did not move the commitment, and does not report an error
- **AND** the later store's roster reads back "Water plants" and then "Gym"

#### Scenario: a move that leaves a roster as it was keeps nothing at its place

- **WHEN** a commitment named "Water plants" and one named "Gym", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store; the
  content at that place is read; and the store is then asked to move "Gym" to the offset 2
- **THEN** the store reports that it moved the commitment
- **AND** the content at that place is byte-for-byte what was read before the move
- **AND** the store's roster reads back "Water plants" and then "Gym"

#### Scenario: a move that cannot be kept is refused and the roster a store reports does not move

- **WHEN** a commitment named "Water plants" and one named "Gym", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store; what
  is at that place is then made impossible to write; and the store is asked to move "Gym" to the
  offset 0
- **THEN** the move is refused
- **AND** the store's roster still reads back "Water plants" and then "Gym"

#### Scenario: a commitment put under a category through a roster store is read back under it

- **WHEN** a commitment named "Creatine", then one named "Gym", then one named "Journaling", all on
  a schedule listing Monday, Wednesday and Saturday and all kept from 1 January 2026, are taken on
  through a roster store; the store is asked to put "Creatine" under the category "Supplements"; and
  a store is opened afterwards at the same place
- **THEN** the store reports that it put the commitment under the category
- **AND** the later store's roster reads back two groups, one under "Supplements" holding "Creatine"
  and one under no category holding "Gym" and then "Journaling"
- **AND** its roster is the same roster as one given the three in that order and asked to put
  "Creatine" under "Supplements"

#### Scenario: a category is read back out of a roster store exactly, blank space and all

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store;
  "Creatine" is put under the category " Supplements " and "Gym" under the category "Supplements";
  and a store is opened afterwards at the same place
- **THEN** the later store's roster reads back two groups, the first under " Supplements " with both
  spaces and the second under "Supplements"
- **AND** neither group holds both commitments

#### Scenario: a category change a roster store refuses is reported and nothing at its place changes

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on through a roster store and the store is asked to stop keeping it as of
  31 January 2026; the store is then asked to put it under the category "Sport"; and a store is
  opened afterwards at the same place
- **THEN** the store reports that it did not put the commitment under the category, and reports no
  error
- **AND** its roster is the same roster as one given "Gym" and asked once to stop keeping it as of
  31 January 2026

#### Scenario: a category change that leaves a roster as it was keeps nothing at its place

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store;
  "Gym" is put under the category "Sport"; the content at that place is read; and the store is then
  asked to put "Gym" under "Sport" again
- **THEN** the store reports that it put the commitment under the category
- **AND** the content at that place is byte-for-byte what was read before that second asking

#### Scenario: a category change that cannot be kept is refused and the roster a store reports does not move

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on through a roster store; what is at that place is then made impossible
  to write; and the store is asked to put "Gym" under the category "Sport"
- **THEN** putting the commitment under the category is refused with an error
- **AND** the store's roster is still the same roster as one given that commitment once and asked
  nothing else

#### Scenario: a commitment moved under a category through a roster store is read back moved and under it

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing Monday, Wednesday and Saturday and all kept from 1 January 2026, are taken
  on through a roster store; the store is asked to move "Journaling" to the offset 0 under the
  category "Sport"; and a store is opened afterwards at the same place
- **THEN** the store reports that it moved the commitment
- **AND** the later store's roster reads back two groups, one under "Sport" holding "Journaling" and
  one under no category holding "Water plants" and then "Gym"

#### Scenario: a group moved through a roster store is read back in the order it was moved into

- **WHEN** a commitment named "Gym", then one named "Creatine", then one named "Magnesium", all on a
  schedule listing Monday, Wednesday and Saturday and all kept from 1 January 2026, are taken on
  through a roster store; "Gym" is put under the category "Sport" through it and "Creatine" and
  "Magnesium" under "Supplements"; the store is asked to move the group "Supplements" to the offset
  0, counted over the two groups it is keeping that are under a category; and a store is opened
  afterwards at the same place
- **THEN** the store reports that it moved the group
- **AND** the later store's roster reads back two groups, "Supplements" holding "Creatine" and then
  "Magnesium", and then "Sport" holding "Gym"
- **AND** the later store's roster reads its commitments back flat as "Creatine", then "Magnesium",
  then "Gym"

#### Scenario: a group move a roster store refuses keeps nothing at its place

- **WHEN** a commitment named "Gym" and one named "Creatine", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store;
  "Creatine" is put under the category "Supplements" through it; the content at that place is read;
  and the store is asked to move the group "Sport", which nothing it keeps is under, to the offset 0
- **THEN** the store reports that it did not move the group, without an error
- **AND** the content at that place is byte-for-byte what was read before
- **AND** asking it to move the group "Supplements" to the offset 2, one above the one group it is
  keeping under a category, likewise reports that it did not move the group and leaves that content
  byte-for-byte what it was

#### Scenario: a group move that leaves a group where it is keeps nothing at a roster store's place

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store;
  "Creatine" is put under the category "Supplements" through it; the content at that place is read;
  and the store is asked to move the group "Supplements" to the offset 0
- **THEN** the store reports that it moved the group
- **AND** the content at that place is byte-for-byte what was read before
- **AND** asking it to move the group "Supplements" to the offset 1 instead leaves that true again

#### Scenario: an era changed through a roster store is read back changed by a store opened afterwards

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing Monday, Wednesday and Saturday and all kept from 1 January 2026, are taken on
  through a roster store; the store is asked to change "Gym"'s one era for an era of that same
  commitment on a schedule listing Tuesday and Thursday, under the category "Sport"; and a store is
  opened afterwards at the same place
- **THEN** the first store reports that it changed the era
- **AND** the later store's roster reads back three commitments in the order "Water plants", then
  "Gym", then "Journaling", with "Gym" on a schedule listing Tuesday and Thursday, under "Sport"

#### Scenario: a change and a new era a roster refuses keep nothing at a roster store's place

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing Monday, Wednesday
  and Saturday and both kept from 1 January 2026, are taken on through a roster store; and the store
  is asked to change "Gym"'s era for "Run"'s era under no category, and then to put a new era on a
  commitment named "Journaling" alike in every other way, which it does not hold, as of
  31 August 2026
- **THEN** the store reports of each that the roster did not make the change, without an error
- **AND** the content at that place is byte-for-byte what it was before either ask

#### Scenario: a change of a commitment for itself keeps nothing at a roster store's place

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, under the category "Sport", is taken on through a roster store, and the store is
  asked to change that commitment for that same commitment, under the category "Sport"
- **THEN** the store reports that it changed the commitment
- **AND** the content at that place is byte-for-byte what it was before the ask

#### Scenario: a stop that cannot be kept is refused and the roster a store reports does not move

- **WHEN** a commitment named "Gym" under the category "Sport", one named "Journaling" under the
  category "Evening" and one named "Run" under no category, all on a schedule listing Monday,
  Wednesday and Saturday and all kept from 1 January 2026, are taken on through a roster store, and
  "Run" is stopped through it as of 31 January 2026; what is at that place is then made impossible
  to write; and the store is asked to stop keeping "Gym" as of 31 January 2026
- **THEN** it is refused with an error
- **AND** the store's roster is still the same roster it was before the ask

#### Scenario: a group move that cannot be kept is refused and the roster a store reports does not move

- **WHEN** a commitment named "Gym" under the category "Sport", one named "Journaling" under the
  category "Evening" and one named "Run" under no category, all on a schedule listing Monday,
  Wednesday and Saturday and all kept from 1 January 2026, are taken on through a roster store, and
  "Run" is stopped through it as of 31 January 2026; what is at that place is then made impossible
  to write; and the store is asked to move the group "Sport" to the offset 2
- **THEN** it is refused with an error
- **AND** the store's roster is still the same roster it was before the ask

#### Scenario: a change of an era that cannot be kept is refused and the roster a store reports does not move

- **WHEN** a commitment named "Gym" under the category "Sport", one named "Journaling" under the
  category "Evening" and one named "Run" under no category, all on a schedule listing Monday,
  Wednesday and Saturday and all kept from 1 January 2026, are taken on through a roster store, and
  "Run" is stopped through it as of 31 January 2026; what is at that place is then made impossible
  to write; and the store is asked to change "Gym"'s era for an era of that same commitment on a
  schedule listing Tuesday and Thursday, under no category
- **THEN** it is refused with an error
- **AND** the store's roster is still the same roster it was before the ask

#### Scenario: a new era that cannot be kept is refused and the roster a store reports does not move

- **WHEN** a commitment named "Gym" under the category "Sport", one named "Journaling" under the
  category "Evening" and one named "Run" under no category, all on a schedule listing Monday,
  Wednesday and Saturday and all kept from 1 January 2026, are taken on through a roster store, and
  "Run" is stopped through it as of 31 January 2026; what is at that place is then made impossible
  to write; and the store is asked to put a new era on "Gym", on a schedule listing Tuesday and
  Thursday, kept from 1 September 2026, as of 31 August 2026, under no category
- **THEN** it is refused with an error
- **AND** the store's roster is still the same roster it was before the ask

#### Scenario: a take-up-again that cannot be kept is refused and the roster a store reports does not move

- **WHEN** a commitment named "Gym" under the category "Sport", one named "Journaling" under the
  category "Evening" and one named "Run" under no category, all on a schedule listing Monday,
  Wednesday and Saturday and all kept from 1 January 2026, are taken on through a roster store, and
  "Run" is stopped through it as of 31 January 2026; what is at that place is then made impossible
  to write; and the store is asked to take "Run" up again
- **THEN** it is refused with an error
- **AND** the store's roster is still the same roster it was before the ask

#### Scenario: a move a roster store refuses for a stopped commitment is reported and nothing at its place changes

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store;
  "Run" is stopped through it as of 31 January 2026; the content at that place is read; and the
  store is asked to move "Run" to the offset 0
- **THEN** the store reports that it did not move the commitment, and reports no error
- **AND** the content at that place is byte-for-byte what was read before the ask

#### Scenario: a move a roster store refuses for an offset it does not have is reported and nothing at its place changes

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store; the
  content at that place is read; and the store is asked to move "Gym" to the offset 3, and then to
  the offset -1
- **THEN** the store reports that it did not move the commitment either time, and reports no error
- **AND** the content at that place is byte-for-byte what was read before the ask

#### Scenario: a category change a roster store refuses for a commitment it does not hold is reported and nothing at its place changes

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store; the
  content at that place is read; and the store is asked to put a commitment named "Journaling" alike
  in every other way, which it does not hold, under the category "Sport"
- **THEN** the store reports that it did not put the commitment under the category, and reports no
  error
- **AND** the content at that place is byte-for-byte what was read before the ask

#### Scenario: a change a roster store refuses for a commitment it does not hold is reported and nothing at its place changes

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store; the
  content at that place is read; and the store is asked to change a commitment named "Journaling"
  alike in every other way, which it does not hold, for one named "Journal", under no category
- **THEN** the store reports that it did not change the commitment, and reports no error
- **AND** the content at that place is byte-for-byte what was read before the ask

#### Scenario: a new era a roster store refuses to put on a stopped commitment is reported and nothing at its place changes

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store;
  "Run" is stopped through it as of 31 January 2026; the content at that place is read; and a new era
  of "Run" on a schedule listing Tuesday and Thursday, kept from 1 September 2026, is put on it as of
  31 August 2026, under no category
- **THEN** the store reports that it did not put the era on, and reports no error
- **AND** the content at that place is byte-for-byte what was read before the ask

#### Scenario: an era a roster store refuses to put on because it is not that commitment's is reported and nothing at its place changes

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store; the
  content at that place is read; and the store is asked to put "Run"'s era on "Gym", as of
  31 August 2026, under no category
- **THEN** the store reports that it did not put the era on, and reports no error
- **AND** the content at that place is byte-for-byte what was read before the ask

#### Scenario: categories differing only in case are read back out of a roster store as two categories

- **WHEN** a commitment named "Creatine" and one named "Magnesium", both on a schedule listing
  Monday, Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster
  store; "Creatine" is put under the category "Supplements" through it and "Magnesium" under the
  category "supplements"; and a store is opened afterwards at the same place
- **THEN** the later store's roster reads back two groups, "Supplements" holding "Creatine" and then
  "supplements" holding "Magnesium"

#### Scenario: a roster store and a record store kept beside it change nothing at each other's place

- **WHEN** a tick for a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday,
  kept from 1 January 2026, on Monday 5 January 2026 is kept at a record place; the content at that
  record place is read; and "Gym" is taken on through a roster store at a roster place in the same
  directory and stopped through it as of 31 January 2026
- **THEN** the content at that record place is byte-for-byte what was read
- **AND** a tick for "Gym" on Wednesday 7 January 2026 kept at that record place afterwards leaves
  the content at that roster place byte-for-byte what it was after the stop
#### Scenario: a commitment with two eras kept through a roster store is read back as one commitment with two eras

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on through a roster store; a new era on a schedule listing Tuesday and
  Thursday, kept from 1 September 2026, is put on it as of 31 August 2026, under no category; and a
  store is opened afterwards at the same place
- **THEN** the later store's roster reads back one commitment it is keeping, saying "Tue, Thu", and
  two eras of it
- **AND** it says that commitment is kept from 1 January 2026
- **AND** it is the same roster as the first store's

#### Scenario: a roster store read back holds the same commitments rather than commitments alike to them

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are taken on through a roster store; a
  store is opened afterwards at the same place; and "Gym" is renamed "Lifting" through the later
  store
- **THEN** the later store reports that it renamed the commitment
- **AND** a third store opened at that place afterwards reads back "Lifting" and then "Run"
- **AND** the commitment the third store reads back first is the same commitment the first store was
  given first

#### Scenario: a commitment deleted through a roster store is not read back, on any date

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing Monday, Wednesday and Saturday and all kept from 1 January 2026, are taken on
  through a roster store; the store is asked to delete "Gym"; and a store is opened afterwards at the
  same place
- **THEN** the store reports that it deleted the commitment
- **AND** the later store's roster is the same roster as one given "Water plants" and then
  "Journaling" alone
- **AND** the later store's roster, asked about 31 January 2026, answers with "Water plants" and then
  "Journaling"

#### Scenario: a deletion a roster store refuses is reported and nothing at its place changes

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on through a roster store and deleted through it; the content at that
  place is read; and the store is asked to delete it again, and to delete a commitment named "Run"
  alike in every other way and never taken on
- **THEN** the store reports of each of those two askings that it did not delete the commitment, and
  reports no error
- **AND** the content at that place is byte-for-byte what was read

#### Scenario: a deletion that cannot be kept is refused and the roster a store reports does not move

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on through a roster store; what is at that place is then made impossible to
  write; and the store is asked to delete "Gym"
- **THEN** deleting the commitment is refused with an error
- **AND** the store's roster is still the same roster as one given that commitment once and asked
  nothing else

#### Scenario: a roster store whose last commitment was deleted opens emptied, not holding nothing

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on through a roster store and deleted through it, and a store is opened
  afterwards at the same place
- **THEN** the later store's roster reads back nothing it keeps and nothing it has stopped
- **AND** it is not the same roster as the one a store opened where nothing has been kept holds
- **AND** after a commitment named "Run" is taken on through the later store, a store opened at that
  place holds the same roster as one given nothing and then "Run"

### Requirement: A commitments screen defines a new commitment from a name, a rhythm and the day it is kept from, and never finds a deleted one

A commitments screen SHALL define a commitment from six things and no others: a name, a rhythm, the
day it is kept from, a category, which may be none, the kind its days take, and the usual amounts a
total declares. A change SHALL take five of them, every one but the kind, and a commitment the
screen already holds SHALL be offered no kind at all. What is formed SHALL carry an identity of its
own, SHALL be taken on at the roster place before either list says so, and SHALL then be last in
what the screen keeps, in the group of the category given. It SHALL never find a commitment the
roster holds stopped, whatever it is named, nor one it has deleted: taking a stopped commitment up
again is the one-tap act on its row, and a deleted one is gone. Two commitments alike in every part,
their kind included, SHALL be two commitments here as in a roster, and the second SHALL be refused
for the name the first already has. A rhythm SHALL be one of four, all four offered — a weekday set,
a day of the month, an interval of whole days, a weekly quota — and an interval rhythm carries no
start date. Three of the four take a number, which a rhythm SHALL carry as the person gave it,
judged by nothing on the way. A kind SHALL likewise be one of four, all four offered — a tick, a
number, a note, a total — and the tick SHALL be the kind offered for a new commitment. A category of
nothing but blank space is no category and SHALL NOT be refused; every other SHALL be kept exactly
as given, blank space at its ends and all. The day a commitment is kept from SHALL also be an
interval rhythm's start date on this screen, though the two remain distinct in the model and may
disagree where something else forms the commitment. This screen SHALL offer the day it was handed
for a new commitment, SHALL accept any calendar date the system supports, the future included, and
MUST NOT judge that date against it or bound it beyond the calendar.

A number kind's two range ends and a total kind's target SHALL each be taken as text exactly as
typed, and SHALL NOT be judged, formed or blocked before they arrive. Each SHALL be read as a number
entry reads a committed number, and there SHALL be one such reading rather than two: no locale
consulted, blank space at either end disregarded, and what is left may carry a leading minus, SHALL
hold at least one digit, SHALL hold no character that is not a digit but for at most one separator,
a full stop or a comma, and SHALL hold no more than thirty-eight significant digits. What that
reading does not hold as a number SHALL NOT be rounded, truncated or adjusted to fit. Whether a
field is blank SHALL be asked before it is read as a number, blank being decided by the one test
this package asks for the question. A range end holding a zero-width space alone SHALL be refused as
not a number rather than as empty. Both range ends blank SHALL be a commitment of the number kind
carrying no range, while one end filled and the other blank is not no range. A range or a target
left in a field the chosen kind has no room for SHALL be ignored, and SHALL NOT be refused: the tick
and note kinds carry neither whatever those fields hold, the number kind takes its range and ignores
a target, and the total kind takes its target and ignores a range.

#### Scenario: a commitment defined through a commitments screen is kept at the roster place before either list says so

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Gym" on a weekday-set rhythm of Monday, Wednesday
  and Saturday, kept from that same day, is defined through it
- **THEN** a roster store opened afterwards at that place holds one commitment, named "Gym"
- **AND** what the screen keeps is one entry, named "Gym"
- **AND** nothing is refused

#### Scenario: a commitment defined through a commitments screen is last in what it keeps

- **WHEN** a commitment named "Water plants" and one named "Gym", both on a schedule listing all
  seven weekdays and kept from 1 January 2026, are taken on at a roster place; a commitments screen
  is opened at that roster place as of Monday 31 August 2026; and a commitment named "Journaling"
  on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it
- **THEN** what it keeps is three entries, named "Water plants", then "Gym", then "Journaling"

#### Scenario: a commitment defined on each of the four rhythms is read back on the schedule that rhythm names

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and four commitments kept from that same day are defined through it — "Gym"
  on a weekday-set rhythm of Monday, Wednesday and Saturday; "Finances" on a day-of-the-month rhythm
  of the 25th; "Contact lenses" on an interval rhythm of 14 days; and "Reading" on a weekly-quota
  rhythm of 3 times a week
- **THEN** a roster store opened afterwards at that place holds four commitments equal, one for one
  and in that order, to commitments formed directly from those names, the schedules those rhythms
  name and Monday 31 August 2026

#### Scenario: a commitment defined on an interval rhythm counts from the day it is kept from

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Contact lenses" on an interval rhythm of 14 days,
  kept from Wednesday 1 July 2026, is defined through it
- **THEN** the commitment a roster store opened afterwards at that place holds is due on Wednesday
  1 July 2026 and on Wednesday 15 July 2026
- **AND** it is not due on Thursday 2 July 2026 and not due on Tuesday 30 June 2026

#### Scenario: a commitments screen offers the day it was handed as the day to keep a commitment from

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept
- **THEN** the day it offers to keep a commitment from is Monday 31 August 2026

#### Scenario: a commitments screen offers the tick kind for a new commitment

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept
- **THEN** the kind it offers for a new commitment is the tick kind
- **AND** a screen opened at a place keeping a commitment of the total kind offers the tick kind too

#### Scenario: a commitments screen accepts a day to keep from that has not arrived and one long past

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept; a commitment named "Gym" on a weekday-set rhythm of all seven weekdays,
  kept from 31 December 9999, is defined through it; and a commitment named "Journaling" on that
  same rhythm, kept from 1 January 1583, is defined through it
- **THEN** neither is refused
- **AND** what the screen keeps is two entries, named "Gym" and then "Journaling"

#### Scenario: a commitment defined under a category is drawn in that category's group and kept under it

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and a commitment named "Creatine" on a weekday-set rhythm of all
  seven weekdays, kept from that same day, under the category "Supplements", is defined through it
- **THEN** nothing is refused
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then a group with no
  category holding "Gym"
- **AND** a roster store opened afterwards at that place reads back "Creatine" under "Supplements"

#### Scenario: a commitment defined under a category of nothing but blank space is under none and is not refused

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Gym" on a weekday-set rhythm of all seven weekdays,
  kept from that same day, under a category of three spaces, is defined through it
- **THEN** nothing is refused
- **AND** what it keeps is one group, with no category, holding "Gym"
- **AND** a commitment named "Journaling" alike in every other way defined under a category with
  nothing in it at all is likewise not refused and is in that same group

#### Scenario: a category is kept exactly as it was typed on the form

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and two commitments on a weekday-set rhythm of all seven weekdays, kept
  from that same day, are defined through it — one named "Creatine" under the category
  " Supplements " and one named "Magnesium" under the category "Supplements"
- **THEN** neither is refused
- **AND** what it keeps is two groups, the first " Supplements " with both spaces holding
  "Creatine", the second "Supplements" holding "Magnesium"

#### Scenario: a commitment of each of the four kinds is defined through a commitments screen and kept with that kind

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and four commitments on a weekday-set rhythm of all seven weekdays, kept
  from that same day, under no category, are defined through it — "Gym" of the tick kind; "Mood" of
  the number kind with a lowest of "1" and a highest of "10"; "Journal" of the note kind; and
  "Protein" of the total kind with a target of "120"
- **THEN** none of the four is refused
- **AND** a roster store opened afterwards at that place holds four commitments equal, one for one
  and in that order, to commitments formed directly from those names, that schedule and that day, of
  the tick kind, the number kind with a range of 1 to 10, the note kind, and the total kind with a
  target of 120

#### Scenario: a commitment of the number kind defined with both range fields blank carries no range

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Weight" on a weekday-set rhythm of all seven
  weekdays, kept from that same day, under no category, of the number kind with a lowest of "" and a
  highest of "", is defined through it
- **THEN** it is not refused
- **AND** a roster store opened afterwards at that place holds one commitment, of the number kind
  carrying no range
- **AND** a screen alike in every way defining "Weight" with a lowest of "   " and a highest of "  "
  keeps a commitment of the number kind carrying no range too

#### Scenario: a range end and a target are read as a number entry reads a number

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and two commitments on a weekday-set rhythm of all seven weekdays, kept from
  that same day, under no category, are defined through it — "Temperature" of the number kind with a
  lowest of " -40,5 " and a highest of "150.00", and "Dose" of the total kind with a target of "0,5"
- **THEN** neither is refused
- **AND** a roster store opened afterwards at that place holds "Temperature" of the number kind with
  a range whose lowest is -40.5 and whose highest is 150, and "Dose" of the total kind with a target
  of 0.5

#### Scenario: a range typed on a kind with no room for one is ignored rather than refused

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and two commitments on a weekday-set rhythm of all seven weekdays, kept from
  that same day, under no category, are defined through it — "Journal" of the note kind with a lowest
  of "10" and a highest of "1" left in the range fields, and "Protein" of the total kind with a target
  of "120" and a lowest of "not a number" left in the range fields
- **THEN** neither is refused
- **AND** a roster store opened afterwards at that place holds "Journal" of the note kind and
  "Protein" of the total kind with a target of 120
- **AND** a screen alike in every way defining "Gym" of the tick kind with the same range fields
  filled in keeps a commitment of the tick kind

#### Scenario: a target typed on a kind with no room for one is ignored rather than refused

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Mood" on a weekday-set rhythm of all seven weekdays,
  kept from that same day, under no category, of the number kind with a lowest of "1", a highest of
  "10" and a target of "0" left in the target field, is defined through it
- **THEN** it is not refused
- **AND** a roster store opened afterwards at that place holds one commitment, of the number kind
  with a range whose lowest is 1 and whose highest is 10

#### Scenario: a commitment alike in every way but the kind it takes is refused for the name it shares

- **WHEN** a commitment named "Weight" on a schedule listing all seven weekdays, kept from
  1 January 2026, of the tick kind, is taken on at a roster place; a commitments screen is opened at
  that roster place as of Monday 31 August 2026; and a commitment named "Weight" on a weekday-set
  rhythm of all seven weekdays, kept from 1 January 2026, under no category, of the number kind
  carrying no range, is defined through it
- **THEN** it is refused as a name already in use, naming "Weight"
- **AND** what the screen keeps is one entry, named "Weight", of the tick kind
- **AND** a screen alike in every way whose roster had stopped the tick "Weight" instead refuses it
  the same way, and still keeps nothing and has stopped one named "Weight"

#### Scenario: a target typed on the tick or the note kind is ignored rather than refused

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and two commitments on a weekday-set rhythm of all seven weekdays, kept
  from that same day, under no category, are defined through it — "Gym" of the tick kind and
  "Journal" of the note kind, each with a target of "0" left in the target field
- **THEN** neither is refused
- **AND** a roster store opened afterwards at that place holds "Gym" of the tick kind and "Journal"
  of the note kind

#### Scenario: a range whose two ends each hold a zero-width space alone is refused as not a number rather than taken as blank

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Mood" on a weekday-set rhythm of all seven
  weekdays, kept from that same day, under no category, of the number kind with a lowest of one
  zero-width space and a highest of one zero-width space, is defined through it
- **THEN** it is refused as a range that is not a range
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a range end holding no digit is refused as not a number

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Mood" on a weekday-set rhythm of all seven
  weekdays, kept from that same day, under no category, of the number kind with a lowest of "-" and
  a highest of "10", is defined through it
- **THEN** it is refused as a range that is not a range
- **AND** a commitment alike in every way with a lowest of "0" and a highest of "." is refused the
  same way
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a range end holding more than one separator is refused as not a number

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Mood" on a weekday-set rhythm of all seven
  weekdays, kept from that same day, under no category, of the number kind with a lowest of "1.2.3"
  and a highest of "10", is defined through it
- **THEN** it is refused as a range that is not a range
- **AND** a commitment alike in every way with a lowest of "1" and a highest of "1,5.0" is refused
  the same way
- **AND** what the screen keeps is nothing, and nothing is kept at that roster place

#### Scenario: a commitment defined through a commitments screen carries an identity of its own

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Gym" on a weekday-set rhythm of Monday, Wednesday
  and Saturday, kept from that same day, is defined through it; "Gym" is then renamed "Lifting"
  through it; and a commitment named "Gym" on that same rhythm and day is defined through it
- **THEN** neither is refused
- **AND** what it keeps is two entries, named "Lifting" and then "Gym"
- **AND** a look-back at "Lifting" and one at "Gym" are look-backs at different commitments

#### Scenario: a commitment defined under the name a deleted commitment had is taken on last, under the category the form carried

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is deleted there;
  a commitments screen is opened at that roster place as of Monday
  31 August 2026; and a commitment named "Creatine" on that same rhythm, kept from that same day,
  under the category "Supplements", is defined through it
- **THEN** nothing is refused
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then one with no
  category holding "Gym"
- **AND** a look-back at "Creatine" says the day kept from "31 August 2026"

### Requirement: A roster store reads each commitment's eras mended

A roster store SHALL read each commitment's eras mended, whatever form they were kept in, and a copy
to be restored alike. Newest first, each era but the newest SHALL hold only days before the day the
kept era in front of it is kept from, dropped where it then holds none. Two neighbouring eras alike
in schedule and kind, range or target included, SHALL be one where no day lies between them, kept
from the older's day with the newer's day kept until, state and category, two otherwise. The newest
era SHALL NOT be dropped for holding no day, but a stopped one holding none SHALL be while an older
era stands behind it, taking its state, category and earlier day kept until.

Mending SHALL say nothing to the person and MUST NOT change what is at the place; the next change
kept there SHALL be written mended.

#### Scenario: a stored roster holding eras that hold no day is read back without them

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose entries are four eras of one commitment named "Gym" — on a schedule listing Tuesday and
  Thursday, kept from 31 August 2026 and kept; on one listing Monday, Wednesday and Saturday, kept
  from 31 August 2026 and kept until 30 August 2026; on one listing Tuesday and Thursday, kept from
  31 August 2026 and kept until 30 August 2026; and on one listing Monday, Wednesday and Saturday,
  kept from 1 January 2026 and kept until 30 August 2026
- **THEN** it opens without error
- **AND** it reads back two eras of "Gym", the one on Tuesday and Thursday, kept from 31 August 2026,
  first and the one on Monday, Wednesday and Saturday, kept from 1 January 2026, second
- **AND** the content at that place is byte-for-byte what it was before
- **AND** a commitments screen opened at a place holding that same roster as of Monday 31 August
  2026 keeps one entry, named "Gym", saying "Tue, Thu"
- **AND** after a commitment named "Run" is taken on through the store, a store opened afterwards at
  that place reads back those two eras of "Gym" and then "Run"

#### Scenario: alike eras standing side by side are read back as one

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose entries are three eras of one commitment named "Gym" — on a schedule listing Monday,
  Wednesday and Saturday, kept from 31 August 2026 and kept; on one listing Tuesday and Thursday,
  kept from 31 August 2026 and kept until 30 August 2026; and on one listing Monday, Wednesday and
  Saturday, kept from 1 January 2026 and kept until 30 August 2026
- **THEN** it reads back one commitment it is keeping and one era of it, on Monday, Wednesday and
  Saturday, kept from 1 January 2026
- **AND** a roster store holding two eras of "Gym" on that schedule and nothing between them, the
  newer kept from 1 September 2026 and kept and the older kept from 1 January 2026 and kept until
  31 August 2026, reads back one era of it, kept from 1 January 2026

#### Scenario: eras holding the same days are read back with the newer keeping them

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose entries are three eras of one commitment named "Nails" — on every 4 days starting on
  18 August 2026, kept from that day and kept; on every 5 days starting on 20 August 2026, kept from
  that day and kept until 17 August 2026; and on every 4 days starting on 6 August 2026, kept from
  4 August 2026 and kept until 19 August 2026
- **THEN** it reads back two eras of "Nails", the one starting on 18 August 2026 first
- **AND** asked about 17 August 2026 it answers with both eras, and about 18 August 2026 with the
  newer alone
- **AND** a roster store holding two eras of "Gym" alike in every part, both kept from 1 January
  2026, the newer kept and the older kept until 31 January 2026, reads back one era of "Gym", kept
  from 1 January 2026, which it is keeping

#### Scenario: the newest era of a commitment stopped on the day it began is read back as it is

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose entries are two eras of one commitment named "Gym" — on a schedule listing Tuesday and
  Thursday, kept from 31 August 2026 and stopped as of 31 August 2026; and on one listing Monday,
  Wednesday and Saturday, kept from 1 January 2026 and kept until 30 August 2026
- **THEN** it reads back nothing it is keeping and one commitment it has stopped, "Gym", saying
  "Tue, Thu"
- **AND** it reads back two eras of "Gym"

#### Scenario: a roster kept before a commitment had an identity holding an era that holds no day is read back without it

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Gym" on a schedule listing Monday, kept from
  1 March 2026 and kept, and "Gym" on that same schedule, kept from 1 March 2026, removed and kept
  until 28 February 2026
- **THEN** it opens without error
- **AND** it reads back one commitment it is keeping, named "Gym", with one era, kept from 1 March
  2026
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a copy holding eras that hold no day is restored with them mended

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, and is asked to restore from a copy of the
  form written now, made on that day at 14:32, holding a roster whose one commitment "Gym" has four
  eras — on Tuesday and Thursday kept from 31 August 2026; on
  Monday, Wednesday and Saturday and on Tuesday and Thursday, each kept from 31 August 2026 and kept
  until 30 August 2026; and on Monday, Wednesday and Saturday kept from 1 January 2026 and kept until
  30 August 2026 — and the restore is confirmed
- **THEN** asking is not refused, and the restore awaiting confirmation says the copy keeps one
  commitment
- **AND** a roster store opened afterwards at that roster place reads back two eras of "Gym", the one
  on Tuesday and Thursday first

#### Scenario: a stopped newest era holding no day is read back without it, the era behind it stopped

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose entries are two eras of one commitment named "Gym" — on a schedule listing Tuesday and
  Thursday, kept from 31 August 2026 and stopped as of 30 August 2026; and on one listing Monday,
  Wednesday and Saturday, kept from 1 January 2026 and kept until 30 August 2026
- **THEN** it reads back nothing it is keeping and one commitment it has stopped, "Gym", saying
  "Mon, Wed, Sat"
- **AND** it reads back one era of "Gym", and answers with it on 30 August 2026 and with nothing on
  31 August 2026
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: alike eras with days between them are read back as two

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose entries are two eras of one commitment named "Gym", both on a schedule listing Monday,
  Wednesday and Saturday — kept from 1 March 2026 and kept; and kept from 1 January 2026 and kept
  until 31 January 2026
- **THEN** it reads back two eras of "Gym", the one kept from 1 March 2026 first
- **AND** asked about 15 February 2026 it answers with that one alone, and about 31 January 2026
  with both

#### Scenario: neighbouring every-N-days eras of one interval counting from different days are read back as two

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose entries are two eras of one commitment named "Nails" — on every 4 days starting on
  31 August 2026, kept from that day and kept; and on every 4 days starting on 6 August 2026, kept
  from 4 August 2026 and kept until 30 August 2026
- **THEN** it reads back two eras of "Nails", the one starting on 31 August 2026 first
- **AND** asked about 30 August 2026 it answers with both eras, and about 31 August 2026 with the
  newer alone
- **AND** the newer era is due on 31 August 2026 and on 4 September 2026 and not on 3 September
  2026, and the older is due on 30 August 2026

### Requirement: A roster puts a new era on a commitment it is keeping, from a day, and keeps no era holding no day

A roster SHALL put a new era on a commitment it is keeping, on being given that commitment, the era
to put on it, a calendar date — the day the era it gives way to was kept until — and the category to
put the commitment under, which may be none. The new era SHALL take the place the commitment held
and SHALL become its newest era; the era it gives way to SHALL carry that date as the day it was
kept until and SHALL sit immediately behind it, and the roster SHALL then hold that commitment's
eras mended, as *A roster store reads each commitment's eras mended* says. The roster SHALL report that it put the era on, and
the commitment SHALL still be one commitment, kept, with the day kept from its earliest era has.

The roster SHALL refuse to put an era on a commitment it is not keeping — one it does not hold, one
it has stopped keeping and one it has deleted alike — and SHALL refuse an era that does not carry
that commitment's identity, its name or the sort of its kind; it SHALL report each and SHALL be left
exactly as it was. It SHALL refuse on no date: any calendar date the system supports SHALL be
accepted, the first and the last included. It SHALL NOT ask what day it is, SHALL NOT judge
either era's schedule and SHALL NOT decide whether either is due. Putting an era on SHALL change
nothing recorded against the commitment, SHALL leave every other roster untouched, and two rosters
differing only in an era put on SHALL be different rosters.

#### Scenario: a new era takes the place the commitment held and becomes its newest

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, then one named "Journaling", all kept from 1 January 2026,
  is asked to put a new era on "Gym" on a schedule listing Tuesday and Thursday, kept from
  1 September 2026, as of 31 August 2026, under no category
- **THEN** the roster reports that it put the era on
- **AND** it reads back three commitments it is keeping, in the order "Water plants", then "Gym" on
  Tuesday and Thursday, then "Journaling"
- **AND** it says "Gym" is kept from 1 January 2026

#### Scenario: the era a new one gives way to carries the day it was kept until and sits behind it

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is asked to put a new era on it on a schedule listing Tuesday
  and Thursday, kept from 1 September 2026, as of 31 August 2026, under no category
- **THEN** the roster reads back two eras of that commitment, the one on Tuesday and Thursday first
- **AND** asked about 31 August 2026 it answers with both, the one on Tuesday and Thursday first
- **AND** asked about 1 September 2026 it answers with the one on Tuesday and Thursday alone

#### Scenario: a commitment a new era is put on is put under the category it was offered under

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, under the category "Sport", is asked to put a new era on it on
  a schedule listing Tuesday and Thursday, kept from 1 September 2026, as of 31 August 2026, under
  the category "Morning"
- **THEN** the roster reads back one group it is keeping, "Morning", holding the commitment on
  Tuesday and Thursday
- **AND** both its eras are under "Morning"

#### Scenario: putting an era on a commitment a roster is not keeping is refused

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, stops keeping it as of 31 January 2026, and is then asked to
  put a new era on it on a schedule listing Tuesday and Thursday, kept from 1 September 2026, as of
  31 August 2026, under no category
- **THEN** the roster reports that it did not put the era on
- **AND** the roster is the same roster as one that stopped keeping "Gym" and was never asked
- **AND** a roster that had deleted "Gym" refuses it too, and so does one that never held it

#### Scenario: putting an era that is not of that commitment on it is refused

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is asked to put on it an era formed on its own, named "Gym" on
  a schedule listing Tuesday and Thursday, kept from 1 September 2026, as of 31 August 2026, under
  no category
- **THEN** the roster reports that it did not put the era on
- **AND** the roster is the same roster as one that was never asked
- **AND** an era carrying that commitment's identity but the name "Lifting" is refused too, and so
  is one of the note kind

#### Scenario: an era put on as of a day before the day the era it gives way to is kept from drops that era

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 March 2026, is asked to put a new era on it on a schedule listing Tuesday
  and Thursday, kept from 1 March 2026, as of 28 February 2026, under no category
- **THEN** the roster reports that it put the era on
- **AND** it reads back one era of that commitment, on Tuesday and Thursday, and says it is kept
  from 1 March 2026
- **AND** asked about 28 February 2026 it answers with the one on Tuesday and Thursday alone

#### Scenario: an era put on as of the first supported date and one as of the last are both accepted

- **WHEN** a roster holding a commitment named "Gym" and then one named "Run", both on a schedule
  listing Monday, Wednesday and Saturday and both kept from 1 March 2026, is asked to put a new era
  on "Gym" on a schedule listing Tuesday and Thursday as of 1 January 1583, and one on "Run" on that
  same schedule as of 31 December 9999, both new eras kept from 1 March 2026 and under no category
- **THEN** the roster reports of each that it put the era on
- **AND** it reads back one era of each, on Tuesday and Thursday, kept from 1 March 2026
- **AND** asked about 1 January 1583 it answers with those two eras alone, "Gym" first

#### Scenario: an era put on as of a day before a later era began replaces every era begun after that day

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, has a new era put on it on a schedule listing Tuesday and
  Thursday, kept from 1 September 2026, as of 31 August 2026, and then a new era on a schedule of
  3 times a week, kept from 20 August 2026, as of 19 August 2026, both under no category
- **THEN** the roster reports of each that it put the era on
- **AND** it reads back two eras of that commitment, the one on 3 times a week first, says it is
  kept from 1 January 2026 and says "3x a week"
- **AND** asked about 19 August 2026 it answers with both eras, and asked about 20 August 2026 with
  the one on 3 times a week alone

#### Scenario: an era put on alike the one it would give way to leaves that one the newest, as it was

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, has a new era put on it on a schedule listing Tuesday and
  Thursday, kept from 31 August 2026, as of 30 August 2026, and then a new era on a schedule
  listing Monday, Wednesday and Saturday, kept from 31 August 2026, as of 30 August 2026, both under
  no category
- **THEN** the roster reports of each that it put the era on
- **AND** it reads back one commitment it is keeping and one era of it, on Monday, Wednesday and
  Saturday, kept from 1 January 2026
- **AND** a roster holding only that "Gym", asked to put on it an era on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 September 2026, as of 31 August 2026, reads back one era of
  it, kept from 1 January 2026

#### Scenario: a third era put on a commitment leaves it one commitment with three eras

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, has a new era put on it on a schedule listing Tuesday and
  Thursday, kept from 1 February 2026, as of 31 January 2026, and then a third on a schedule of
  3 times a week, kept from 1 March 2026, as of 28 February 2026, both under no category
- **THEN** the roster reads back one commitment it is keeping, saying "3x a week"
- **AND** it reads back three eras of it, newest first
- **AND** it says the commitment is kept from 1 January 2026

#### Scenario: putting an era on a copy of a roster leaves the roster it was copied from unchanged

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is copied, and the copy puts a new era on it on a schedule
  listing Tuesday and Thursday, kept from 1 September 2026, as of 31 August 2026, under no category
- **THEN** the copy reads back one commitment it is keeping, on Tuesday and Thursday, and two eras
  of it
- **AND** the roster it was copied from still reads back one era, on Monday, Wednesday and Saturday,
  and is not the same roster as the copy

### Requirement: A roster store refuses what could not be a roster rather than emptying it, and mends what it can read

Opening a roster store at a place holding something this app cannot read as a roster store SHALL be
refused with an error. The store MUST NOT answer with a roster holding nothing in its place, MUST
NOT overwrite, move or delete what is there, and MUST NOT keep the part of it that could be read.

This app cannot read, as a roster store: content that is not a roster store; a roster store written
in a form later than the one this app knows; and a roster store holding something that could not be
a roster — a commitment that could not be formed, a date that names no day, one commitment held
twice, one commitment's eras with another commitment's entry standing between them, a commitment
held as removed with no day it was kept until, or a roster that says it was emptied and yet holds a
commitment. In a roster kept before a commitment had an identity, two entries alike in every part
that would each become a commitment of its own SHALL be one commitment held twice. Entries carrying
one identity SHALL be that commitment's eras, SHALL be read as one commitment and SHALL be read
mended, under *A roster store reads each commitment's eras mended*. A commitment of the number
kind carrying only one end of a range SHALL be one that could not be formed, and SHALL be refused
with the rest; the missing end SHALL NOT be invented.

#### Scenario: content that is not a roster store is refused and left as it was

- **WHEN** a roster store is opened at a place holding content that is not a roster store — a run of
  bytes that is not what the store writes
- **THEN** opening is refused with an error
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store written in a later form than this app knows is refused

- **WHEN** a roster store is opened at a place holding a roster store written in a form one later
  than the form this app writes, holding no commitments
- **THEN** opening is refused with an error
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store holding what could not be a roster is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose one commitment has a name of three spaces — a name no commitment can be formed with
- **THEN** opening is refused with an error
- **AND** a roster store at a place holding one commitment kept from 30 February 2026, a date that
  names no day, is refused the same way
- **AND** the content at each of the two places is byte-for-byte what it was before

#### Scenario: a roster store holding a commitment with half a range is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose one commitment is of the number kind carrying a lowest of 40 and no highest at all
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** a roster store at a place holding one commitment of the number kind carrying a highest of
  150 and no lowest at all is refused the same way
- **AND** the content at each of the two places is byte-for-byte what it was before

#### Scenario: a roster store holding a commitment removed with no day it was kept until is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form used before a
  commitment could be deleted, whose one commitment is held as removed and carries no day it was
  kept until
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store holding a commitment again after holding it stopped or removed is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form used before a
  commitment had an identity, whose two entries are the same commitment — named "Gym" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026 — the first held stopped as of
  31 January 2026 and the second held kept
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** a roster store at a place holding the same two in that form, the first held removed as of
  31 January 2026, is refused the same way
- **AND** the content at each of the two places is byte-for-byte what it was before

#### Scenario: a roster store holding a day kept until that names no day is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose one commitment, named "Gym" on a schedule listing Monday, Wednesday and Saturday and kept
  from 1 January 2026, is held stopped as of 30 February 2026
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store holding a commitment whose range has its lowest above its highest is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose one commitment, named "Gym" and kept from 1 January 2026, on a schedule listing Monday,
  Wednesday and Saturday, is of the number kind with a lowest of 10 and a highest of 1
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store holding a commitment whose target is not above zero is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose one commitment, named "Gym" and kept from 1 January 2026, on a schedule listing Monday,
  Wednesday and Saturday, is of the total kind with a target of 0
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store holding a commitment on a day of the month outside the thirty-one is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose one commitment, named "Gym" and kept from 1 January 2026, is on a schedule on the 32nd of
  the month
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store holding an every-N-days schedule whose start date names no day is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose one commitment, named "Gym" and kept from 1 January 2026, is on a schedule of every 3 days
  starting on 30 February 2026
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store holding one commitment's eras split apart by another commitment's entry is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose three entries are two eras of one commitment named "Gym" — the newer on a schedule listing
  Tuesday and Thursday, kept from 1 March 2026, and the earlier on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026 and kept until 28 February 2026 — with the one
  entry of a commitment named "Run" standing between them
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a roster store saying it was emptied while holding a commitment is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  which says it was emptied and holds one commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

### Requirement: A roster takes a commitment it has stopped up again from a day, as a new era

A roster SHALL take a commitment it has stopped up again from a day, the day of the resume,
reporting that it keeps it. It SHALL put a new era in front of the stopped one, on its schedule, kind, range and target, kept from the day of the resume or the stopped era's day kept from
where that is later, an interval's count beginning there; the stopped era SHALL keep its day kept
until, and the eras SHALL then be held mended. Where the new era would begin no later than the day
after that day kept until, it SHALL instead drop that day, putting no era on. The commitment
SHALL keep its place and category.

The roster SHALL refuse, report and change nothing for a commitment it does not hold, keeps or has
deleted, or whose name one it keeps has, refusing on no date.

#### Scenario: a commitment taken up again days after it was stopped begins a new era on the day of the resume

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, stops keeping it as of 31 January 2026 and is then asked to
  take it up again from 1 March 2026
- **THEN** the roster reports that it now keeps the commitment
- **AND** it reads back one commitment it keeps, with two eras, both on Monday, Wednesday and
  Saturday, the newer kept from 1 March 2026 and the older kept until 31 January 2026
- **AND** asked about 15 February 2026 it answers with the newer era alone, and about 31 January
  2026 with both
- **AND** a commitment named "Mood" of the number kind with a range of 1 to 10, stopped and taken up
  again alike, reads back a newer era ranging 1 to 10
- **AND** a commitment named "Protein" of the total kind with a target of 120, stopped and taken up
  again alike, reads back a newer era with a target of 120

#### Scenario: a commitment taken up again from the day after it was stopped is one era, as though it had never been stopped

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, stops keeping it as of 31 January 2026 and is then asked to
  take it up again from 1 February 2026
- **THEN** the roster reports that it now keeps the commitment
- **AND** it is the same roster as one given that commitment once and never asked to stop keeping it
- **AND** so is a roster alike asked to take it up again from 31 January 2026, and one asked to take
  it up again from 15 January 2026

#### Scenario: an interval commitment taken up again begins its count on the day of the resume

- **WHEN** a roster holding a commitment named "Nails" on a schedule of every 4 days starting on
  1 January 2026, kept from that day, stops keeping it as of 31 January 2026 and is then asked to
  take it up again from 16 February 2026
- **THEN** the commitment it reads back as kept is due on 16 February 2026 and on 20 February 2026
- **AND** it is not due on 18 February 2026, a day its count from 1 January 2026 fell on

#### Scenario: a commitment whose only era holds no day, taken up again, is kept from the day of the resume

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 March 2026, stops keeping it as of 28 February 2026 and is then asked to
  take it up again from 16 March 2026
- **THEN** the roster reports that it now keeps the commitment
- **AND** it reads back one era of it, kept from 16 March 2026
- **AND** a roster alike whose "Gym" is kept from 1 April 2026, stopped as of 28 February 2026 and
  taken up again from 16 March 2026, reads back one era of it, kept from 1 April 2026

#### Scenario: a commitment taken up again from a day keeps its place and its category

- **WHEN** a roster given a commitment named "Water plants", then one named "Gym" under the category
  "Sport", then one named "Journaling", all on a schedule listing Monday, Wednesday and Saturday and
  all kept from 1 January 2026, stops keeping "Gym" as of 31 January 2026 and is then asked to take
  it up again from 1 March 2026
- **THEN** it reads back three commitments it keeps, in the order "Water plants", "Gym",
  "Journaling"
- **AND** it reads back "Gym" in the group "Sport"

#### Scenario: taking up again from a day a commitment a roster keeps, does not hold or has deleted is refused

- **WHEN** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, is asked to take it up again from 1 March 2026
- **THEN** the roster reports that it did not take the commitment up again
- **AND** the roster is the same roster as one that was never asked
- **AND** a roster that had deleted "Gym" refuses it too, and so does one that never held it

#### Scenario: taking up again from a day is refused where a commitment the roster keeps already has its name

- **WHEN** a roster store is opened at a place holding a roster written in the form used before a
  commitment had an identity, whose entries are "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026 and kept, and "Gym" on a schedule listing Tuesday and
  Thursday, kept from 1 January 2026 and stopped as of 31 January 2026; and the roster it reads
  back is asked to take that stopped commitment up again from 1 March 2026
- **THEN** the roster reports that it did not take the commitment up again
- **AND** the roster reads back one commitment it keeps, named "Gym", on a schedule listing Monday,
  Wednesday and Saturday, and one it has stopped, named "Gym", on a schedule listing Tuesday and
  Thursday

### Requirement: A commitments screen changes a commitment by renaming it, moving the day it is kept from, putting a new era on it, or declaring its usual amounts

A commitments screen SHALL change a commitment on either of its lists from six things and no others
— a name, a rhythm, the day it is kept from, the category, which may be none, the range or the
target its kind has room for, and the usual amounts a total declares — and SHALL work out from them
which acts the change needs, doing each it needs and no other, at the roster place alone. A
different name SHALL rename the commitment through every era of it. A different day kept from SHALL
change the commitment's earliest era for one kept from that day. A different rhythm, range or target
SHALL put a new era on the commitment, kept from the day the screen was handed — or from the day the
commitment is kept from, where that is later, whether or not days away hide that day, as *A change
through a commitments screen keeps a commitment's days away and puts its era on from the day handed,
inside them or not* says — with the era it
gives way to kept until the day before; the name and the day kept from the change names SHALL
already have been written by the two acts above, so one save SHALL rename first, move the day second
and put the era on third. A different category SHALL be written by whichever act runs, and by a put
where none does. Different usual amounts SHALL be declared on every era the save leaves, and SHALL
put no era on.

No change SHALL move a record, and nothing SHALL be written at the record place by any of them: a
record is a record of the commitment, which a rename, a moved day and a new era all leave standing.
Every past day SHALL go on answering about the commitment it answered about, under whatever name it
now carries and against whichever era holds that day.

On an interval rhythm the day kept from is also the rhythm's start date, so a change naming a
different day SHALL form the earliest era's schedule from that day and the days it was due on before
are not the days it is due on after; on the other three, dueness does not depend on that day, so
moving it earlier only widens the window and every day already recorded on SHALL stay due. A day
kept from moved forward past the day an era gives way SHALL drop every era it would leave holding no
day, and the earliest surviving era SHALL be kept from that day.

Which of the four kinds its days take is not one of the six and SHALL NOT change: every era SHALL be
of the kind the commitment is of. The range a number kind carries and the target a total kind
carries SHALL be what the change names, a range named where the commitment carried none and none
named where it carried one alike, and only the era put on SHALL carry the new one. A range or a
target named for a kind that has no room for it SHALL be ignored. A commitment its roster has
stopped keeping SHALL be changed in name, category and usual amounts only, and SHALL stay stopped on
the day it was kept until. Where the six things name what is already there — the usual amounts it
already declares, in whatever order — and the category it is already under, the screen SHALL change
nothing, SHALL write nothing at either place and SHALL refuse nothing.

#### Scenario: a commitment renamed through a commitments screen is drawn under its new name, in the place it held

- **WHEN** a commitment named "Water plants", then one named "Gym", then one named "Journaling", all
  on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a roster
  place; a commitments screen is opened at that roster place as of Monday 31 August 2026; and "Gym"
  is changed through it to the name "Gym 🏋️", on the rhythm and the day kept from it already has,
  under no category
- **THEN** nothing is refused
- **AND** what it keeps is three entries, named "Water plants", then "Gym 🏋️", then "Journaling"
- **AND** a roster store opened afterwards at that place holds those three commitments in that order

#### Scenario: a renamed commitment keeps every record already made, and the record place is not written

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Monday 3 August 2026 is kept at a
  record place; a commitments screen is opened at that roster place and that record place as of
  Monday 31 August 2026; the content at that record place is read; and "Gym" is changed through it
  to the name "Gym 🏋️", on the rhythm and the day kept from it already has, under no category
- **THEN** nothing is refused
- **AND** a look-back at "Gym 🏋️" counts Monday 3 August 2026 kept
- **AND** the content at that record place is byte-for-byte what was read before the change

#### Scenario: a rename through a commitments screen reaches every era of the commitment

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; "Gym" is changed through it to a weekday-set rhythm of Tuesday and
  Thursday, under no category; and it is then changed to the name "Lifting", on the rhythm and the
  day kept from it now has
- **THEN** neither is refused
- **AND** a roster store opened afterwards at that place answers about Sunday 30 August 2026 with
  "Lifting" on Monday, Wednesday and Saturday, and about Monday 31 August 2026 with "Lifting" on
  Tuesday and Thursday
- **AND** a look-back at "Lifting" says the name "Lifting" and the day kept from "1 January 2026"

#### Scenario: a commitment whose rhythm is changed through a commitments screen is given a new era from today

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and "Gym" is changed through it to a weekday-set rhythm of Tuesday and
  Thursday, on the name and the day kept from it already has, under no category
- **THEN** nothing is refused
- **AND** what it keeps is one entry, named "Gym", saying "Tue, Thu"
- **AND** a roster store opened afterwards at that place answers about Sunday 30 August 2026 with the
  era on Monday, Wednesday and Saturday and about Monday 31 August 2026 with the era on Tuesday and
  Thursday
- **AND** what it has stopped is nothing, and what the screen says "Gym" is made of says the day kept
  from 1 January 2026

#### Scenario: a rhythm changed through a commitments screen leaves every record already made standing

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Monday 3 August 2026 is kept at a
  record place; a commitments screen is opened at that roster place and that record place as of
  Monday 31 August 2026; and "Gym" is changed through it to a weekday-set rhythm of Tuesday and
  Thursday, under no category
- **THEN** nothing is refused
- **AND** a look-back at "Gym" counts Monday 3 August 2026 kept
- **AND** the content at that record place is byte-for-byte what it was before the change

#### Scenario: a name and a rhythm changed in one save put the new name on every era

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 31 August 2026; and "Gym" is changed through it to the name "Gym 🏋️" on a weekday-set
  rhythm of Tuesday and Thursday, under no category
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place answers about Sunday 30 August 2026 with
  "Gym 🏋️" on Monday, Wednesday and Saturday, and about Monday 31 August 2026 with "Gym 🏋️" on
  Tuesday and Thursday
- **AND** what the screen keeps is one entry, named "Gym 🏋️", saying "Tue, Thu"

#### Scenario: the day a commitment is kept from is moved earlier through a commitments screen and the days it opens become due

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 August
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 31 August 2026; and "Gym" is changed through it to the day kept from 1 June 2026, on the
  name and the rhythm it already has, under no category
- **THEN** nothing is refused
- **AND** the commitment a roster store opened afterwards at that place holds is due on Monday
  1 June 2026 and on Monday 3 August 2026

#### Scenario: the day an interval commitment is kept from is moved earlier and every day it is due on moves with it

- **WHEN** a commitment named "Contact lenses" on an interval rhythm of 14 days, kept from Wednesday
  1 July 2026, is taken on at a roster place; a commitments screen is opened at that roster place as
  of Monday 31 August 2026; and "Contact lenses" is changed through it to the day kept from Monday
  29 June 2026, on the name and the rhythm it already has, under no category
- **THEN** nothing is refused
- **AND** the commitment a roster store opened afterwards at that place holds is due on Monday 29 June
  2026 and on Monday 13 July 2026
- **AND** it is not due on Wednesday 1 July 2026

#### Scenario: the day a commitment is kept from is moved onto a later era and the eras it leaves no day for are dropped

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 June 2026,
  is taken on at a roster place; a commitments screen is opened at that roster place as of Monday
  31 August 2026; "Gym" is changed through it to a weekday-set rhythm of Tuesday and Thursday, under
  no category; and "Gym" is then changed to the day kept from Monday 31 August 2026, on the name and
  the rhythm it now has
- **THEN** neither is refused
- **AND** a roster store opened afterwards at that place reads back one era of "Gym", on Tuesday and
  Thursday, kept from Monday 31 August 2026
- **AND** it says nothing about Sunday 30 August 2026, which "Gym" is not due on

#### Scenario: a change that names what is already there changes nothing and refuses nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, under the category "Sport", is taken on at a roster place; a tick for it on Monday
  3 August 2026 is kept at a record place; a commitments screen is opened at that roster place and
  that record place as of Monday 31 August 2026; and "Gym" is changed through it to exactly the name,
  rhythm, day kept from and category it already has
- **THEN** nothing is refused
- **AND** what it keeps is one group, "Sport", holding one entry named "Gym"
- **AND** the content at both places is byte-for-byte what it was immediately after the screen was
  opened
- **AND** a screen alike in every way keeping "Mood" of the number kind with a range of 1 to 10,
  asked to change it to exactly the range it already carries beside everything else it already has,
  refuses nothing and leaves the content at both places byte-for-byte as it was

#### Scenario: a stopped commitment renamed through a commitments screen stays stopped, on the day it was kept until

- **WHEN** a commitment named "Gym" and one named "Journaling", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Gym" is stopped there as of
  Sunday 30 August 2026; a commitments screen is opened at that roster place as of Monday
  31 August 2026; and "Gym" is changed through it to the name "Gym 🏋️", on the rhythm and the day
  kept from it already has, under no category
- **THEN** nothing is refused
- **AND** what it has stopped is one entry, named "Gym 🏋️"
- **AND** what it keeps is one entry, named "Journaling"
- **AND** a roster store opened afterwards at that place answers with "Gym 🏋️" and then "Journaling"
  when asked what it had not stopped keeping on Sunday 30 August 2026, and with "Journaling" alone on
  Monday 31 August 2026

#### Scenario: a commitment of the number kind changed through a commitments screen keeps the kind its days take

- **WHEN** a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing all seven weekdays, kept from 1 January 2026, is taken on at a roster place; a commitments
  screen is opened at that roster place as of Monday 31 August 2026; and "Weight" is changed through
  it to the name "Bodyweight", on the rhythm, the day kept from and the range it already has, under
  no category
- **THEN** nothing is refused
- **AND** the commitment a roster store opened afterwards at that place holds is of the number kind
  with a range of 40 to 150
- **AND** what it keeps is one entry, named "Bodyweight"

#### Scenario: a rhythm changed on the first date the calendar supports puts the new era on as of that day itself

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 1583, is taken on at a roster place; a commitments screen is opened at that roster place
  as of 1 January 1583; and "Gym" is changed through it to a weekday-set rhythm of Tuesday and
  Thursday, under no category
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place reads back one era of "Gym", on Tuesday and
  Thursday, kept from 1 January 1583, and answers about 1 January 1583 with that era alone

#### Scenario: a category set through a commitments screen's change is kept at the roster place

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; a commitments screen is
  opened at that roster place as of Monday 31 August 2026; and "Creatine" is changed through it to
  the category "Supplements", on the name, the rhythm and the day kept from it already has
- **THEN** nothing is refused
- **AND** what it keeps is two groups, "Supplements" holding "Creatine" and then a group with no
  category holding "Gym"
- **AND** a commitments screen opened afterwards at that place as of that same day keeps those same
  two groups

#### Scenario: a category taken off through a commitments screen's change draws its commitment among the ones under none

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is put under the
  category "Supplements" there; a commitments screen is opened at that roster place as of Monday
  31 August 2026; and "Creatine" is changed through it to a category of three spaces, on the name,
  the rhythm and the day kept from it already has
- **THEN** nothing is refused
- **AND** what it keeps is one group, with no category, holding "Creatine" and then "Gym"

#### Scenario: a commitment of the total kind whose rhythm is changed through a commitments screen keeps its kind and its target

- **WHEN** a commitment named "Protein" of the total kind with a target of 120, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, is taken on at a roster place; a
  commitments screen is opened at that roster place and at a record place where nothing has been
  kept as of Monday 31 August 2026; and "Protein" is changed through it to a weekday-set rhythm of
  Tuesday and Thursday, on the name, the day kept from and the target it already has, under no
  category
- **THEN** nothing is refused
- **AND** the commitment a roster store opened afterwards at that place is keeping is of the total
  kind with a target of 120

#### Scenario: a stopped commitment put under a category through a commitments screen's change stays stopped under it

- **WHEN** a commitment named "Creatine" and one named "Gym", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; "Creatine" is stopped there
  as of Sunday 30 August 2026; a commitments screen is opened at that roster place and at a record
  place where nothing has been kept as of Monday 31 August 2026; and "Creatine" is changed through
  it to the category "Supplements", on the name, the rhythm and the day kept from it already has
- **THEN** nothing is refused
- **AND** what it has stopped is one entry, named "Creatine", and what it says "Creatine" is made of
  says the category "Supplements"
- **AND** after "Creatine" is taken up again through the screen, what it keeps is two groups,
  "Supplements" holding "Creatine" and then a group with no category holding "Gym"

#### Scenario: a name, an earlier day kept from and a rhythm changed in one save reach every era

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 August 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  and at a record place where nothing has been kept as of Monday 31 August 2026; and "Gym" is
  changed through it to the name "Gym 🏋️", on a weekday-set rhythm of Tuesday and Thursday, kept
  from 1 June 2026, under no category
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place answers about Sunday 30 August 2026 with
  "Gym 🏋️" on Monday, Wednesday and Saturday, kept from 1 June 2026, and about Monday 31 August
  2026 with "Gym 🏋️" on Tuesday and Thursday, kept from 31 August 2026
- **AND** what the screen keeps is one entry, named "Gym 🏋️", saying "Tue, Thu", and what it says
  that commitment is made of says the day kept from 1 June 2026

#### Scenario: a change writes nothing at the record place, whatever it changes

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a tick for it on Monday 3 August 2026 is kept at a record
  place; a commitments screen is opened at that roster place and that record place as of Monday
  31 August 2026; the content at that record place is read; and "Gym" is changed through it three
  times — to the name "Gym 🏋️", then to the day kept from 1 June 2026, then to a weekday-set rhythm
  of Tuesday and Thursday
- **THEN** nothing is refused
- **AND** the content at that record place is byte-for-byte what was read before the first change

#### Scenario: a change of rhythm through a commitments screen puts the commitment under the category it was given

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, under the category "Sport", is taken on at a roster place; a commitments screen is
  opened at that roster place and at a record place where nothing has been kept as of Monday 31
  August 2026; and "Gym" is changed through it to a weekday-set rhythm of Tuesday and Thursday,
  under the category "Morning"
- **THEN** nothing is refused
- **AND** what it keeps is one group, "Morning", holding one entry named "Gym", saying "Tue, Thu"

#### Scenario: a commitment whose range is changed through a commitments screen is given a new era from today

- **WHEN** a commitment named "Mood" of the number kind with a range of 1 to 10, on a schedule
  listing all seven weekdays, kept from 1 January 2026, is taken on at a roster place; a commitments
  screen is opened at that roster place and at a record place where nothing has been kept as of
  Monday 31 August 2026; and "Mood" is changed through it to a range of 1 to 5, on the name, the
  rhythm and the day kept from it already has, under no category
- **THEN** nothing is refused
- **AND** what it keeps is one entry, named "Mood"
- **AND** a roster store opened afterwards at that place answers about Sunday 30 August 2026 with the
  era ranging 1 to 10 and about Monday 31 August 2026 with the era ranging 1 to 5
- **AND** what it has stopped is nothing

#### Scenario: a target changed through a commitments screen puts a new era on and leaves every record standing

- **WHEN** a commitment named "Protein" of the total kind with a target of 120, on a schedule listing
  all seven weekdays, kept from 1 January 2026, is taken on at a roster place; additions summing to
  120 for it on Monday 3 August 2026 are kept at a record place; a commitments screen is opened at
  that roster place and that record place as of Monday 31 August 2026; the content at that record
  place is read; and "Protein" is changed through it to a target of 100, on the name, the rhythm and
  the day kept from it already has, under no category
- **THEN** nothing is refused
- **AND** the commitment a roster store opened afterwards at that place is keeping is of the total
  kind with a target of 100
- **AND** a store opened afterwards at that record place answers 120 added for that commitment on
  Monday 3 August 2026
- **AND** the content at that record place is byte-for-byte what was read before the change

#### Scenario: a range added to a number commitment carrying none, and one taken off, each put a new era on

- **WHEN** a commitment named "Weight" of the number kind carrying no range and one named "Mood" of
  the number kind with a range of 1 to 10, both on a schedule listing all seven weekdays and kept
  from 1 January 2026, are taken on at a roster place; a commitments screen is opened at that roster
  place and at a record place where nothing has been kept as of Monday 31 August 2026; "Weight" is
  changed through it to a range of 40 to 150 and "Mood" to no range at all, each on the name, rhythm
  and day kept from it already has, under no category
- **THEN** neither is refused
- **AND** a roster store opened afterwards at that place answers about Monday 31 August 2026 with
  "Weight" ranging 40 to 150 and "Mood" carrying no range
- **AND** it answers about Sunday 30 August 2026 with "Weight" carrying no range and "Mood" ranging
  1 to 10, among them
- **AND** each is one commitment with two eras, kept from 1 January 2026

#### Scenario: a commitment kept from a day after today, changed before that day, keeps the day it is kept from

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  Friday 4 September 2026, is taken on at a roster place; a commitments screen is opened at that
  roster place and at a record place where nothing has been kept as of Tuesday 1 September 2026;
  and "Gym" is changed through it to a weekday-set rhythm of Tuesday and Thursday, on the name and
  the day kept from it already has, under no category
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place reads back one era of "Gym", on Tuesday and
  Thursday, kept from Friday 4 September 2026
- **AND** what the screen says "Gym" is made of says the day kept from 4 September 2026
- **AND** a commitment named "Nails" on an interval rhythm of 4 days, kept from that same Friday,
  changed alike to an interval rhythm of 5 days, reads back one era, on every 5 days starting on
  Friday 4 September 2026

#### Scenario: a total commitment's usual amounts changed through a commitments screen put no era on it and leave the record place as it was

- **WHEN** a commitment named "Protein" of the total kind with a target of 120, on a schedule listing
  all seven weekdays, kept from 1 January 2026, declaring a usual amount of 20 with no name, is taken
  on at a roster place; an addition of 30 for it on Monday 3 August 2026 is kept at a record place; a
  commitments screen is opened at that roster place and that record place as of Monday 31 August
  2026; and "Protein" is changed through it to usual amounts typed as "35" named "Müesli" and "20"
  with a blank name, on the name, the rhythm, the day kept from and the target it already has, under
  no category
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place reads back one era of "Protein", and the
  usual amounts 20 with no name and 35 named "Müesli" for it
- **AND** the content at the record place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a target and the usual amounts changed in one save put one era on, and every era declares the new usual amounts

- **WHEN** a commitment named "Protein" of the total kind with a target of 120, on a schedule listing
  all seven weekdays, kept from 1 January 2026, declaring a usual amount of 20 with no name, is taken
  on at a roster place; a commitments screen is opened at that roster place and at a record place
  where nothing has been kept as of Monday 31 August 2026; and "Protein" is changed through it to a
  target of 150 and a usual amount typed as "35" named "Müesli", on the name, the rhythm and the day
  kept from it already has, under no category
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place reads back two eras of "Protein", the newer
  with a target of 150
- **AND** it reads back the one usual amount 35 named "Müesli" for "Protein"

#### Scenario: a stopped total commitment's usual amounts changed through a commitments screen are declared, and it stays stopped

- **WHEN** a commitment named "Protein" of the total kind with a target of 120 and one named "Gym",
  both on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on at a
  roster place; "Protein" is stopped there as of Sunday 30 August 2026; a commitments screen is
  opened at that roster place and at a record place where nothing has been kept as of Monday
  31 August 2026; and "Protein" is changed through it to a usual amount typed as "20" with a blank
  name, on everything else it already has
- **THEN** nothing is refused
- **AND** what it has stopped is one entry, named "Protein", and what it says "Protein" is made of
  names 20 with no name
- **AND** what it keeps is one entry, named "Gym"

#### Scenario: a change naming the usual amounts a total commitment already declares, in another order, changes nothing

- **WHEN** a commitment named "Protein" of the total kind with a target of 120, on a schedule listing
  all seven weekdays, kept from 1 January 2026, declaring a usual amount of 20 with no name and one
  of 35 named "Müesli", is taken on at a roster place; a commitments screen is opened at that roster
  place and at a record place where nothing has been kept as of Monday 31 August 2026; and "Protein"
  is changed through it to usual amounts typed as "35" named "Müesli" and "20" with a blank name, on
  everything else it already has
- **THEN** nothing is refused
- **AND** the content at both places is byte-for-byte what it was immediately after the screen was
  opened

### Requirement: A usual amount is an amount above zero, with a name or none

A usual amount SHALL be an amount and a name or none. The amount SHALL be a single number above
zero; it MAY have a decimal fraction, and the system MUST NOT round it, MUST NOT require a whole
number and MUST NOT attach a unit to it. An amount of zero or below SHALL form no usual amount. A
name that is empty or holds only blank space SHALL be no name, blank space meaning what it means for
a commitment's name. Every other name SHALL be kept exactly as given, blank space at its ends
included, with no limit on its length.

#### Scenario: a usual amount is formed from an amount above zero and reads back its amount and its name

- **WHEN** a usual amount of 35 named "Müesli" is formed
- **THEN** it reads back the amount 35 and the name "Müesli"
- **AND** one of 0.5 formed with no name reads back the amount 0.5 and no name

#### Scenario: an amount of zero or below forms no usual amount

- **WHEN** a usual amount of 0 named "Shake" is offered
- **THEN** no usual amount is formed
- **AND** one of -1 forms none either
- **AND** one of 0.0001 is formed

#### Scenario: a usual amount named only blank space has no name, and any other name is kept as given

- **WHEN** a usual amount of 20 named with a text of two spaces and a tab is formed
- **THEN** it reads back no name
- **AND** one of 20 named " Shake " reads back the name " Shake ", both spaces included

### Requirement: A roster declares a commitment's usual amounts on every era of it, and puts no era on

A roster SHALL declare usual amounts on a commitment it holds, kept or stopped, on being given that
commitment and a list of them, SHALL write that list on every era of it in place of the one it held,
and SHALL report that it declared. Every era of one commitment SHALL declare the same usual amounts.
Declaring SHALL put no era on, and SHALL leave each era's name, schedule, day kept from, kind and day
kept until, the commitment's state, its category and its place in the roster's order exactly as they
were. A commitment SHALL declare none until it is given some, and an empty list SHALL take every one
off. Putting an era on, renaming, stopping and taking up again SHALL leave a commitment's usual
amounts as they were.

#### Scenario: a roster declares usual amounts on a total commitment and reads them back

- **WHEN** a roster given a commitment named "Protein" of the total kind with a target of 120, on a
  schedule listing all seven weekdays, kept from 1 January 2026, is asked to declare on it a usual
  amount of 20 with no name and one of 35 named "Müesli"
- **THEN** the roster reports that it declared them
- **AND** it reads back those two usual amounts for "Protein"
- **AND** a commitment alike in every way but named "Creatine", given to the roster afterwards, reads
  back none
- **AND** declaring an empty list on "Protein" afterwards leaves it reading back none

#### Scenario: declaring usual amounts puts no era on and leaves everything else about the commitment as it was

- **WHEN** a roster given a commitment named "Water plants" and then one named "Protein" of the total
  kind with a target of 120 under the category "Food", both on a schedule listing all seven weekdays
  and both kept from 1 January 2026, is asked to declare a usual amount of 35 named "Müesli" on
  "Protein"
- **THEN** it reads back one era of "Protein", named "Protein", on every day, kept from 1 January
  2026, of the total kind with a target of 120
- **AND** it reads back "Protein" among the commitments it keeps, in the group "Food"
- **AND** it reads back "Water plants" declaring no usual amounts

#### Scenario: a commitment's usual amounts stay through a new era, a rename, a stop and a take-up again

- **WHEN** a roster given a commitment named "Protein" of the total kind with a target of 120, on a
  schedule listing all seven weekdays, kept from 1 January 2026, declares on it a usual amount of 35
  named "Müesli"; puts a new era on it of the total kind with a target of 150, kept from
  1 September 2026, as of 31 August 2026, under no category; renames it "Protein intake"; stops
  keeping it as of 30 September 2026; and takes it up again from 5 October 2026
- **THEN** it reads back the usual amount of 35 named "Müesli" for it
- **AND** asked with its earliest era, it reads back the same

#### Scenario: a stopped commitment's usual amounts are declared and it stays stopped

- **WHEN** a roster given a commitment named "Protein" of the total kind with a target of 120, on a
  schedule listing all seven weekdays, kept from 1 January 2026, stops keeping it as of 30 August
  2026 and is then asked to declare on it a usual amount of 20 with no name
- **THEN** the roster reports that it declared it
- **AND** it reads back one commitment it has stopped, "Protein", declaring 20 with no name
- **AND** it reads back nothing it keeps

### Requirement: A total declares at most five usual amounts, no two alike, answered smallest first

A roster SHALL refuse to declare usual amounts on a commitment it does not hold, a deleted one
included, on one whose kind is not a total, where the list holds more than five, or where two in it
are alike; it SHALL report each refusal and SHALL be left exactly as it was. Two usual amounts SHALL
be alike where their amounts are equal and either neither has a name or their names are one name, as
two commitment names are one. A roster SHALL answer a commitment's usual amounts smallest amount
first, and SHALL NOT keep the order they were given in. Of two with one amount, the one with no name
SHALL come first, and two names SHALL be ordered character by character with the case of their
letters and blank space at either end disregarded, consulting no locale.

#### Scenario: declaring usual amounts on a commitment that is not a total is refused

- **WHEN** a roster given a commitment named "Gym" of the tick kind, one named "Weight" of the number
  kind with a range of 40 to 150 and one named "Journal" of the note kind, all on a schedule listing
  all seven weekdays and all kept from 1 January 2026, is asked to declare a usual amount of 20 with
  no name on each in turn
- **THEN** it reports each time that it did not declare it
- **AND** the roster is the same roster as one that was never asked

#### Scenario: declaring more than five usual amounts is refused

- **WHEN** a roster given a commitment named "Protein" of the total kind with a target of 120, on a
  schedule listing all seven weekdays, kept from 1 January 2026, is asked to declare on it usual
  amounts of 10, 20, 30, 40, 50 and 60, none of them named
- **THEN** it reports that it did not declare them
- **AND** it reads back no usual amounts for "Protein"
- **AND** asked to declare 10, 20, 30, 40 and 50 alone, it reports that it declared all five

#### Scenario: declaring two usual amounts alike is refused

- **WHEN** a roster given a commitment named "Protein" of the total kind with a target of 120, on a
  schedule listing all seven weekdays, kept from 1 January 2026, is asked to declare on it a usual
  amount of 35 named "Müesli" and one of 35 named " MÜESLI "
- **THEN** it reports that it did not declare them
- **AND** it reads back no usual amounts for "Protein"
- **AND** asked to declare one of 20 and one of 20.0, neither named, it refuses them too
- **AND** asked to declare 35 named "Müesli", 35 named "Muesli" and 35 with no name, it declares all
  three

#### Scenario: declaring usual amounts on a commitment a roster does not hold is refused

- **WHEN** a roster given a commitment named "Protein" of the total kind with a target of 120 and one
  named "Creatine" of the total kind with a target of 5, both on a schedule listing all seven
  weekdays and both kept from 1 January 2026, deletes "Creatine" and is then asked to declare on it a
  usual amount of 5 with no name
- **THEN** it reports that it did not declare it
- **AND** the roster is the same roster as one that deleted "Creatine" and was never asked
- **AND** asked to declare it on a commitment alike to "Protein" in every part that it has never
  held, it reports that it did not declare it either

#### Scenario: a roster answers usual amounts smallest first, an unnamed one before a named one of the same amount

- **WHEN** a roster given a commitment named "Protein" of the total kind with a target of 120, on a
  schedule listing all seven weekdays, kept from 1 January 2026, is asked to declare on it, in this
  order, usual amounts of 45 named "Chicken breast", 35 named "Müesli", 20 with no name, 35 named
  "almonds" and 35 with no name
- **THEN** it reports that it declared them
- **AND** it reads back 20 with no name, 35 with no name, 35 named "almonds", 35 named "Müesli" and
  45 named "Chicken breast", in that order

### Requirement: A roster store keeps each commitment's usual amounts, and refuses usual amounts no total could declare

A roster store SHALL keep the usual amounts every commitment declares at its place across the app
being closed and opened again, in the order a roster answers them, each amount with no digit added
and none dropped and each name exactly as it was declared, and SHALL write them on every era of the
commitment. A roster store holding usual amounts no roster could declare — on a commitment whose
kind is not a total, more than five on one commitment, two alike, an amount not above zero, or eras
of one commitment declaring different ones — SHALL be refused as holding something that could not
be a roster, SHALL say it is not a roster store rather than a later form, and SHALL leave the
content at its place byte-for-byte as it was.

#### Scenario: usual amounts declared through a commitments screen are held by a roster store opened afterwards at the same place

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where nothing
  has been kept; a commitment named "Protein" of the total kind with a target of 120, on a
  weekday-set rhythm of all seven weekdays, kept from 1 January 2026, is defined through it with
  usual amounts typed as "35" named "Müesli" and "0.50" with a blank name; and "Protein" is then
  changed through it to a target of 150, on everything else it already has
- **THEN** a roster store opened afterwards at that place reads back two eras of "Protein"
- **AND** it reads back the usual amounts 0.5 with no name and 35 named "Müesli" for it, in that
  order

#### Scenario: a roster store holding usual amounts no total could declare is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose one commitment, named "Gym", is of the tick kind and declares a usual amount of 20
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** a roster store at a place holding one commitment of the total kind declaring six usual
  amounts, one declaring 35 named "Müesli" twice, or one declaring an amount of 0, is refused the
  same way
- **AND** the content at each place is byte-for-byte what it was before

#### Scenario: a roster store holding eras of one commitment declaring different usual amounts is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose one commitment, named "Protein", is of the total kind and has two eras, the newer declaring a
  usual amount of 35 named "Müesli" and the earlier declaring none
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** the content at that place is byte-for-byte what it was before

### Requirement: A commitments screen reads the usual amounts typed on its sheet, and refuses one it cannot keep under its row

A commitments screen SHALL take, with a total defined or changed through it, the usual amounts typed
on its sheet, each an amount and a name as typed, declaring them in the same save as the rest. An
amount SHALL be read as a target is. One with both fields blank SHALL be no usual amount and SHALL
NOT be refused. The screen SHALL refuse the first usual amount, in the order typed, whose amount is
blank or not a number above zero, that is alike with one typed before it, or that is the sixth, each
a refusal of its own, about the usual amounts field and naming that usual amount's place in the
order typed. It SHALL refuse one only where nothing else typed is refused, and before any other
refusal. Usual amounts typed for another kind SHALL be ignored. A refused ask SHALL keep nothing.

#### Scenario: a total commitment defined with usual amounts through a commitments screen declares them

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where nothing
  has been kept, and a commitment named "Protein" of the total kind with a target of 120, on a
  weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it with usual
  amounts typed as "35" named "Müesli" and then "20" with a blank name
- **THEN** nothing is refused
- **AND** what it says "Protein" is made of names 20 with no name and 35 named "Müesli", in that
  order
- **AND** a roster store opened afterwards at that place reads back the same two for "Protein"

#### Scenario: a usual amount's amount is read as a target is read

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where nothing
  has been kept, and a commitment named "Protein" of the total kind with a target of 120, on a
  weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it with usual
  amounts typed as two spaces, then "35,5", then a line break, named "Müesli", and "0000030.50" with a
  blank name
- **THEN** nothing is refused
- **AND** what it says "Protein" is made of names 30.5 with no name and 35.5 named "Müesli"

#### Scenario: a usual amount typed with both its fields blank is no usual amount and is not refused

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where nothing
  has been kept, and a commitment named "Protein" of the total kind with a target of 120, on a
  weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it with usual
  amounts typed as "20", "25", "30", "35" and "40", each with a blank name, with an empty amount and
  an empty name typed between the second and the third, and an amount of two spaces with a name of one
  tab typed between the fourth and the fifth
- **THEN** nothing is refused
- **AND** what it says "Protein" is made of names 20, 25, 30, 35 and 40, none named

#### Scenario: a usual amount that is not an amount is refused under its row

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where nothing
  has been kept, and a commitment named "Protein" of the total kind with a target of 120, on a
  weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it with usual
  amounts typed as "20" with a blank name and then an empty amount named "Shake"
- **THEN** it is refused as a usual amount that is not an amount, about the usual amounts field of
  its sheet, naming the second usual amount typed
- **AND** "abc", "0", "-5" and a whole number of thirty-nine nines, each typed in the second one's
  place named "Shake", are refused the same way
- **AND** a roster store opened afterwards at that place holds no commitment

#### Scenario: a usual amount alike with one typed before it is refused under its row

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where nothing
  has been kept, and a commitment named "Protein" of the total kind with a target of 120, on a
  weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it with usual
  amounts typed as "35" named "Müesli", "20" with a blank name and "35" named " müesli "
- **THEN** it is refused as a usual amount alike with one typed before it, about the usual amounts
  field of its sheet, naming the third usual amount typed
- **AND** "20" and then "20.0", both with a blank name, are refused the same way, naming the second
- **AND** "35" named "Müesli" and then "35" named "Muesli" are not refused

#### Scenario: a sixth usual amount is refused under its row

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where nothing
  has been kept, and a commitment named "Protein" of the total kind with a target of 120, on a
  weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it with usual
  amounts typed as "10", "20", "30", "40", "50" and "60", every name blank
- **THEN** it is refused as more than five usual amounts, about the usual amounts field of its sheet,
  naming the sixth usual amount typed
- **AND** a roster store opened afterwards at that place holds no commitment

#### Scenario: usual amounts typed on a kind that is not a total are ignored rather than refused

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where nothing
  has been kept, and a commitment named "Gym" of the tick kind, on a weekday-set rhythm of all seven
  weekdays, kept from that same day, is defined through it with usual amounts typed as "abc" named
  "Shake" and "20" with a blank name
- **THEN** nothing is refused
- **AND** what it says "Gym" is made of names the tick kind and no usual amounts
- **AND** a commitment named "Weight" of the number kind with a range of 40 to 150 and one named
  "Journal" of the note kind, defined alike with those same usual amounts typed, are refused nothing
  and declare none

#### Scenario: a usual amount is refused only where nothing else typed on the sheet is, and before the roster is asked

- **WHEN** a commitment named "Protein" of the total kind with a target of 120, on a schedule listing
  all seven weekdays, kept from 1 January 2026, is taken on at a roster place; a commitments screen
  is opened at that roster place as of Monday 31 August 2026; and a commitment named "   " of the
  total kind with a target of 50, on a weekday-set rhythm of all seven weekdays, kept from that same
  day, is defined through it with a usual amount typed as "abc" named "Shake"
- **THEN** it is refused as a name that says nothing
- **AND** the same defined with the name "Creatine" and a target typed as "abc" is refused as a target
  that is not a target
- **AND** the same defined with the name "PROTEIN" and a target of 50 is refused as a usual amount
  that is not an amount, and not as a name already in use

#### Scenario: what a commitments screen tells about a usual amount ends when its usual amounts are edited

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where nothing
  has been kept; a commitment named "Protein" of the total kind with a target of 120, on a
  weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it with a
  usual amount typed as "abc" named "Shake" and refused; and its sheet's name field and target field
  are told edited
- **THEN** it still tells a usual amount that is not an amount, about the usual amounts field of its
  sheet
- **AND** once its usual amounts field is told edited, it tells nothing on its sheet

### Requirement: A commitments screen offers another usual amount only while fewer than five are on its sheet

A commitments screen SHALL say, of the usual amounts on its sheet, whether it offers another. It
SHALL offer another while fewer than five are on the sheet and SHALL NOT offer one once five or more
are, counting every usual amount on the sheet whether typed or left with both fields blank, and
whatever is typed in them. What it offers SHALL NOT change what it refuses: a sixth usual amount
handed to it in a define or a change, however it arrives, SHALL still be refused as more than five.

#### Scenario: a commitments screen offers another usual amount while fewer than five are on its sheet, blank ones counted

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where nothing
  has been kept, and is asked whether it offers another usual amount after usual amounts typed as
  "10", "20", "30" and "40", every name blank
- **THEN** it offers another
- **AND** after none it offers another
- **AND** after "10", "20", "30", "40" and "50", every name blank, it offers none
- **AND** after "10", "20", "30", "40" and one with both its fields blank, it offers none
- **AND** after "10", "20", "30", "40", "abc" and "10", every name blank, it offers none

### Requirement: A commitment is an identity, a name, a schedule, the day it is kept from, the kind its days take and its shifts

A commitment SHALL be exactly six things: an identity, a name, the schedule deciding which days it
is due on, the calendar date it is kept from, the kind its days take, and the shifts made of its due
days, none where no shift has been made. It SHALL carry nothing else: no record of what was ticked,
no position in a list, no state that can be paused or archived. It SHALL read back its name and its
kind, and no identity SHALL ever be shown to a person.

An identity SHALL be given when a commitment is first formed, SHALL NOT be derived from any other
part, and SHALL NOT change afterwards. Forming two commitments SHALL give two identities however
alike every other part is. A commitment formed as a further era of one already formed SHALL be
formed with that one's identity and its shifts rather than with an identity of its own, and a
commitment renamed SHALL keep its shifts.

Two commitments SHALL be the same commitment exactly when their identities are the same, whatever
their names, schedules, days kept from, kinds and shifts; two whose identities differ SHALL be different
commitments, and no other part SHALL enter into it.

The name, the schedule and the day kept from SHALL be required: the system MUST NOT form a
commitment without a day it is kept from, MUST NOT supply one of its own, and MUST NOT consult the
present moment. The kind SHALL default to the plain kind, a tick, SHALL be fixed when the commitment
is formed and SHALL NOT change afterwards.

#### Scenario: a commitment reads back the name it was given

- **WHEN** a commitment is formed with the name "Gym", a schedule listing Monday, Wednesday and
  Saturday, and kept from 1 January 2026
- **THEN** the commitment's name reads back as "Gym"

#### Scenario: two commitments formed alike in every part are two different commitments

- **WHEN** two commitments are formed, both named "Gym", both on a schedule listing Monday,
  Wednesday and Saturday, both kept from 1 January 2026 and both of the tick kind
- **THEN** the two are different commitments
- **AND** neither reads back the other's identity

#### Scenario: a commitment formed as a further era of another is the same commitment

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is formed, and a second is formed as a further era of it, on a schedule listing
  Tuesday and Thursday, kept from 1 September 2026
- **THEN** the two are the same commitment
- **AND** the second reads back the name "Gym" and the tick kind
- **AND** a third formed with that same name, schedule and day, but not as an era of the first, is a
  different commitment from both

#### Scenario: two commitments differing only in name are different commitments

- **WHEN** two commitments are formed on the same schedule listing Monday, Wednesday and Saturday
  and kept from the same 1 January 2026, one named "Gym" and one named "Run"
- **THEN** the two are different commitments

#### Scenario: two commitments differing only in schedule are different commitments

- **WHEN** two commitments are formed, both named "Gym" and both kept from 1 January 2026, one on a
  schedule listing Monday and one on a schedule listing Tuesday
- **THEN** the two are different commitments

#### Scenario: two commitments differing only in the day they are kept from are different commitments

- **WHEN** two commitments are formed, both named "Gym" and both on a schedule listing Monday,
  Wednesday and Saturday, one kept from 1 January 2026 and one kept from 2 January 2026
- **THEN** the two are different commitments

#### Scenario: two commitments differing only in the kind their days take are different commitments

- **WHEN** two commitments are formed, both named "Gym", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, one of the tick kind and one of the note
  kind
- **THEN** the two are different commitments

#### Scenario: two number commitments differing only in their range are different commitments

- **WHEN** two commitments are formed, both named "Weight", both on a schedule listing Monday,
  Wednesday and Saturday, both kept from 1 January 2026 and both of the number kind, one with a
  range of 40 to 150 and one with no range at all
- **THEN** the two are different commitments
- **AND** a third alike in every way but carrying a range of 40 to 200 is a different commitment
  again

### Requirement: A commitment is due exactly when its schedule is due, on and after the day it is kept from, but where a shift moved a due day

On the day a commitment is kept from and on every date after it, the commitment SHALL be due exactly
when the schedule it carries is due on that date, and SHALL NOT be due on any other such date, but
that a date a shift of it took a due day from SHALL NOT be due, though another shift put one on it,
and any other date a shift of it put a due
day on SHALL be due, whatever its schedule says of either. Where a shift leads from each of two dates
to the other, the later SHALL NOT be a date a shift took a due day from. On an every-N-days schedule,
the count SHALL run from the latest day on or before the date asked about that a shift put a due day on,
in place of the schedule's start date, where that day is on or after the earlier of that start date and
the day the commitment is kept from, and so is either the day the shift took the due day from or, another
shift having put it there, the day that one took it from.
Beyond its shifts it SHALL add nothing and
take nothing away: the system MUST NOT consider the commitment's name, the
current time, the device's time zone, the locale, or whether the commitment has been ticked. The
question SHALL be asked of a calendar date rather than of the present moment, and a date in the past
SHALL answer today as it did when it was today.

Delegation SHALL hold for every schedule shape the `schedule` capability defines and for every shape
added to it later. A commitment on a schedule due on no date SHALL answer that it is not due, rather
than the system treating it as an error.

#### Scenario: a commitment on a weekday-set schedule is due on a listed weekday and not on another

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is asked about Monday 31 August 2026
- **THEN** the commitment is due on that date
- **AND** the same commitment asked about Tuesday 1 September 2026 answers that it is not due

#### Scenario: a commitment on a day-of-month schedule is due on the last day of a month too short for its day

- **WHEN** a commitment named "Finances" on a schedule on the 31st of the month, kept from 1 January
  2026, is asked about 28 February 2027
- **THEN** the commitment is due on that date
- **AND** the same commitment asked about 1 March 2027 answers that it is not due

#### Scenario: a commitment on an every-N-days schedule is due on its start date and not on the day before it

- **WHEN** a commitment named "Contact lenses" on a schedule of every 14 days starting on 25 August
  2026, kept from that same 25 August 2026, is asked about 25 August 2026
- **THEN** the commitment is due on that date
- **AND** the same commitment asked about 24 August 2026 answers that it is not due

#### Scenario: two commitments with different names and the same schedule are due on the same dates

- **WHEN** a commitment named "Gym" and a commitment named "Run", both on a schedule listing Monday,
  Wednesday and Saturday and both kept from 1 January 2026, are each asked about every date from
  Monday 31 August through Sunday 6 September 2026
- **THEN** the two answer identically on all seven dates — due on 31 August, 2 September and
  5 September 2026, and not due on the other four

#### Scenario: a commitment on a schedule that is due on no date is never due

- **WHEN** a commitment named "Gym" on a schedule listing no weekday at all, kept from 1 January
  2026, is asked about each date from Monday 31 August through Sunday 6 September 2026
- **THEN** the commitment is due on none of those seven dates

#### Scenario: a commitment on a weekly-quota schedule is due on every date on and after the day it is kept from

- **WHEN** a commitment named "Reading" on a weekly quota of 3 times a week, kept from 1 January
  2026, is asked about each date from Monday 31 August through Sunday 6 September 2026
- **THEN** the commitment is due on all seven of those dates

#### Scenario: a commitment is not due on the day a shift took its due day from, and is due on the day it put it on

- **WHEN** a roster holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Monday 31 August 2026 is shifted to Tuesday
  1 September 2026, and the commitment it keeps is asked about each date from Monday 31 August
  through Monday 7 September 2026
- **THEN** it is due on Tuesday 1, Wednesday 2, Saturday 5 and Monday 7 September 2026
- **AND** it is due on none of the other four, Monday 31 August 2026 among them

#### Scenario: an every-N-days commitment is due counting on from the day a shift put its due day on

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026, and the commitment it keeps is asked about each date from Wednesday 26
  August through Tuesday 8 September 2026
- **THEN** it is due on Wednesday 26 August, Monday 31 August, Friday 4 September and Tuesday
  8 September 2026
- **AND** it is due on none of the other ten, Sunday 30 August, Thursday 3 September and Monday
  7 September 2026 among them
- **AND** a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday
  25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026 is shifted to
  Saturday 5 September 2026, is due on Saturday 5 and Saturday 19 September 2026 and on neither
  Tuesday 8 nor Tuesday 22 September 2026

#### Scenario: an every-N-days count runs on from a shift only where the shift took a due day on or after its start date

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026, and a further era of "Nails", on a schedule of every 5 days starting on
  Tuesday 1 September 2026, kept from that day, is then put on it
- **THEN** the commitment it answers on Monday 31 August 2026 is due on that date
- **AND** the ones it answers on Tuesday 1 and Sunday 6 September 2026 are due on those dates, and
  the one it answers on Friday 4 September 2026 is not

#### Scenario: a new interval's count does not run on from a shift made before it, though the shift took its due day from the day that count starts

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Saturday 29 August 2026, and a further era of "Nails", on a schedule of every 5 days starting on
  Sunday 30 August 2026, kept from that day, is then put on it
- **THEN** the commitment it answers on Saturday 29 August 2026 is due on that date, and the one it
  answers on Sunday 30 August 2026 is not
- **AND** the ones it answers on Friday 4 and Wednesday 9 September 2026 are due on those dates, and
  the ones it answers on Thursday 3 and Tuesday 8 September 2026 are not
- **AND** a roster holding a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Saturday 5 September 2026 is shifted to
  Friday 4 September 2026, and given a further era on a schedule of every 3 days starting on Saturday
  5 September 2026, kept from that day, answers due on Tuesday 8, Friday 11 and Monday 14 September
  2026 and not on Monday 7, Thursday 10 or Sunday 13 September 2026

#### Scenario: a commitment is not due on a day one shift put a due day on and another took it from, and its count runs on from the last

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026 and moved from there to Thursday 3 September 2026 by a keeping, and the
  commitment it keeps is asked about each date from Wednesday 26 August through Friday 11 September
  2026
- **THEN** it is due on Wednesday 26 August, Thursday 3 September, Monday 7 September and Friday 11
  September 2026
- **AND** it is due on none of the other thirteen, Sunday 30 August, Monday 31 August and Friday 4
  September 2026 among them

#### Scenario: a commitment is due on the later of two days a shift leads from each to the other, and its count runs on from it

- **WHEN** a roster holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026
  is shifted to Saturday 5 September 2026 and moved from there back to Tuesday 8 September 2026 by a
  keeping, and the commitment it keeps is asked about each date from Tuesday 25 August through
  Tuesday 22 September 2026
- **THEN** it is due on Tuesday 25 August, Tuesday 8 and Tuesday 22 September 2026
- **AND** it is due on none of the other twenty-six, Saturday 5 and Saturday 19 September 2026 among
  them
- **AND** a roster store opened at a place holding that roster, each of its two shifts a person's, is
  not refused, and the commitment it holds answers alike on every one of those dates

### Requirement: A commitments screen refuses a change deciding due days, and a stop, while a shift has a day after the day it was handed

A commitments screen SHALL refuse, as **a shifted day ahead**, a change asking for a different
rhythm, day kept from, range or target, and a stop, wherever a shift of the commitment has either
day later than the day the screen was handed; a shift with both days on or before it SHALL refuse
neither. It SHALL be told apart from every other refusal, keep nothing at either place, and be about
the field a recorded-day refusal of the same change is about. A change to the name, the category or
the usual amounts alone SHALL NOT be refused for a shift, and a change kept SHALL leave every shift
as it was. The refusal SHALL be the screen's alone: a roster SHALL stop, or change an era of, a
commitment whatever its shifts.

#### Scenario: a rhythm change is refused while a shift has a day after the day handed

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place and its due day on Monday 31 August 2026 is shifted
  there to Thursday 3 September 2026; a commitments screen is opened at that roster place and a
  record place where nothing has been kept as of Tuesday 1 September 2026; and "Gym" is changed
  through it to a weekday-set rhythm of Tuesday and Thursday, on everything else it already has
- **THEN** it is refused as a shifted day ahead, about the rhythm field of its sheet, told apart from
  a day already recorded on that the change would leave not due
- **AND** what the screen keeps is one entry named "Gym", and the content at both places is
  byte-for-byte what it was immediately after the screen was opened
- **AND** the same change is refused the same way where the due day on Saturday 5 September 2026 is
  shifted to Friday 4 September 2026 instead and the screen is opened as of Friday 4 September 2026

#### Scenario: a range or a target change is refused while a shift has a day after the day handed

- **WHEN** a commitment named "Weight" of the number kind with a range of 40 to 150, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, is taken on at a roster place
  and its due day on Monday 31 August 2026 is shifted there to Thursday 3 September 2026; a
  commitments screen is opened at that roster place as of Tuesday 1 September 2026; and "Weight" is
  changed through it to a range of 40 to 200, on everything else it already has
- **THEN** it is refused as a shifted day ahead, about the range field of its sheet
- **AND** a commitment named "Protein" of the total kind with a target of 120, held and shifted the
  same way, changed to a target of 150 is refused as a shifted day ahead, about the target field

#### Scenario: a move of the day kept from is refused while a shift has a day after the day handed

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place and its due day on Monday 31 August 2026 is shifted
  there to Thursday 3 September 2026; a commitments screen is opened at that roster place as of
  Tuesday 1 September 2026; and "Gym" is changed through it to the day kept from 1 February 2026, on
  everything else it already has
- **THEN** it is refused as a shifted day ahead, about the day-kept-from field of its sheet
- **AND** what the screen keeps is one entry named "Gym", kept from 1 January 2026

#### Scenario: a stop is refused while a shift has a day after the day handed

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place and its due day on Monday 31 August 2026 is shifted
  there to Thursday 3 September 2026; a commitments screen is opened at that roster place as of
  Tuesday 1 September 2026; and it is asked to stop keeping "Gym" and the stop is confirmed
- **THEN** it is refused as a shifted day ahead, told apart from a roster that could not be written
- **AND** what it keeps is one entry, named "Gym", what it has stopped is nothing, and the content at
  that place is byte-for-byte what it was immediately after the screen was opened

#### Scenario: a rename and a category are not refused while a shift has a day after the day handed

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place and its due day on Monday 31 August 2026 is shifted
  there to Thursday 3 September 2026; a commitments screen is opened at that roster place as of
  Tuesday 1 September 2026; and "Gym" is changed through it to the name "Lifting", under "Sport", on
  everything else it already has
- **THEN** nothing is refused
- **AND** the commitment named "Lifting" a roster store opened afterwards at that place keeps is due
  on Thursday 3 September 2026 and not on Monday 31 August 2026

#### Scenario: a shift with no day after the day handed refuses no change and stands through it

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place and its due day on Monday 31 August 2026 is shifted
  there to Tuesday 1 September 2026; a tick for it on Tuesday 1 September 2026 is kept at a record
  place; a commitments screen is opened at those places as of Tuesday 1 September 2026; and "Gym" is
  changed through it to the name "Lifting" and a weekday-set rhythm of Wednesday and Friday
- **THEN** nothing is refused
- **AND** a day screen opened afterwards at those places as of Tuesday 1 September 2026 holds one
  row, named "Lifting", saying "from Mon 31 Aug" and saying its commitment is kept
- **AND** the day view it says of the day before holds a row named "Lifting" saying "to Tue 1 Sep"

### Requirement: A roster store keeps every shift at its place, and refuses a shift no roster could hold

A roster store SHALL keep every shift its roster holds at its place across the app being closed and
opened again, the day each took a due day from and the day it put it on, writing the same shifts on
every era of the commitment. It SHALL read a shift whose two days lie in two
Monday-to-Sunday weeks, whatever rhythm the eras holding them run on. A roster store holding a shift
no roster could hold — one day twice, two shifts of one commitment from one day or onto one day, or
eras of one commitment carrying different shifts — SHALL be refused as holding
something that could not be a roster, SHALL say it is not a roster store rather than a later form,
and SHALL leave the content at its place byte-for-byte as it was.

#### Scenario: a shift kept at a roster place is held by a roster store opened afterwards at the same place

- **WHEN** a roster store is opened at a roster place where nothing has been kept; a commitment
  named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, is
  taken on through it; its due day on Monday 31 August 2026 is shifted to Tuesday 1 September 2026;
  and a further era of "Gym", on a schedule listing Tuesday and Thursday, kept from Monday
  7 September 2026, is then put on it
- **THEN** a roster store opened afterwards at that place reads back two eras of "Gym"
- **AND** the commitment it answers on Tuesday 1 September 2026 is due on that date, and the one it
  answers on Monday 31 August 2026 is not

#### Scenario: a roster store holding a shift no roster could hold is refused

- **WHEN** a roster store is opened at a place holding a roster store in the form this app writes,
  whose one commitment, named "Gym", on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, holds a shift from Monday 31 August 2026 to that same day
- **THEN** opening is refused with an error
- **AND** the error says the content is not a roster store rather than that it is from a later form
- **AND** a roster store at a place whose "Gym" holds two shifts from Monday 31 August 2026, or two
  eras carrying different shifts, is refused the same way
- **AND** the content at each place is byte-for-byte what it was before

#### Scenario: an every-N-days shift across a week is held by a roster store opened afterwards

- **WHEN** a roster store is opened at a roster place where nothing has been kept; a commitment
  named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25 August 2026, kept
  from that day, is taken on through it; and its due day on Tuesday 8 September 2026 is shifted to
  Saturday 5 September 2026
- **THEN** opening a roster store afterwards at that place is not refused
- **AND** the commitment it keeps is due on Saturday 5 and Saturday 19 September 2026 and on neither
  Tuesday 8 nor Tuesday 22 September 2026

#### Scenario: a weekday-set or day-of-month shift across a week is held by a roster store opened afterwards

- **WHEN** a roster store is opened at a roster place where nothing has been kept; a commitment
  named "Pool" on a schedule listing Friday and one named "Finances" on a schedule on the 31st of
  the month, both kept from 1 January 2026, are taken on through it; and the due day of "Pool" on
  Friday 4 September 2026 is shifted to Monday 7 September 2026, and that of "Finances" on Monday
  31 August 2026 to Tuesday 29 September 2026
- **THEN** opening a roster store afterwards at that place is not refused
- **AND** the "Pool" it keeps is due on Monday 7 September 2026 and not on Friday 4 September 2026,
  and its "Finances" is due on Tuesday 29 September 2026 and not on Monday 31 August 2026

### Requirement: A roster shifts an every-N-days due day onto a day between the due days either side of it, and runs its count on from there

A roster SHALL shift a due day of a commitment it holds, kept or stopped, where the era holding it
runs every N days, only onto a free day of it, and SHALL refuse every other such shift, changing
nothing. A free day SHALL be after any due day before it and before the due day after it; held by
the era holding the due day; and no day another shift of the commitment took a due day from or put
one on. It SHALL refuse the shift while another shift has a day after it, or an era of it is kept
from a day after it. A day a shift put a due day on SHALL be shifted as
the day it came from would be without that shift, keeping that day, and shifted to that day SHALL
leave no such shift. This SHALL bind no keeping's shift.

#### Scenario: a roster shifts an every-N-days due day onto any day between the due days either side of it, a week crossed or not

- **WHEN** six rosters each hold a commitment named "Nails" on a schedule of every 4 days starting
  on Thursday 6 August 2026, kept from that day, and each is asked to shift its due day on Sunday 30
  August 2026 to one of Thursday 27, Friday 28 and Saturday 29 August, and Monday 31 August, Tuesday
  1 and Wednesday 2 September 2026
- **THEN** each of the six answers that it shifted it
- **AND** each still holds one era of "Nails", kept from Thursday 6 August 2026 and saying "Every
  4 days"
- **AND** a roster holding a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, shifts its due day on Tuesday 8 September
  2026 to Saturday 5 September 2026, a day of the week before

#### Scenario: a roster refuses to shift an every-N-days due day onto a due day either side of it, a day beyond them, or itself

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, and is asked to shift its due day on Sunday 30 August
  2026 to Wednesday 26 August, Tuesday 25 August, Thursday 3 September and Friday 4 September 2026,
  and to Sunday 30 August 2026 itself
- **THEN** the roster refuses each of the five
- **AND** the commitment it keeps is still due on Sunday 30 August and Thursday 3 September 2026

#### Scenario: an era's first every-N-days due day is shifted back no further than the day that era is kept from

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from Tuesday 4 August 2026, and is asked to shift its due day on
  Thursday 6 August 2026 to Monday 3 August 2026 and then to Tuesday 4 August 2026
- **THEN** it refuses the first and shifts the second
- **AND** the commitment it keeps is due on Tuesday 4 and Saturday 8 August 2026, and on neither
  Thursday 6 nor Monday 10 August 2026
- **AND** a roster holding a commitment named "Mood" of the number kind with a range of 1 to 10, on
  a schedule of every 4 days starting on Thursday 6 August 2026, kept from that day, given a further
  era ranging 1 to 5 on that same schedule, kept from Tuesday 1 September 2026, refuses to shift its
  due day on Thursday 3 September 2026 to Monday 31 August 2026 and shifts it to Tuesday 1 September
  2026

#### Scenario: a roster refuses to shift an every-N-days due day while a later shift or a later era of it stands

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Thursday 3 September 2026 is shifted
  to Friday 4 September 2026, and is asked to shift its due day on Sunday 30 August 2026 to Monday
  31 August 2026
- **THEN** the roster refuses it, and the commitment it keeps is still due on Sunday 30 August 2026
- **AND** a roster holding "Nails" alike, unshifted but given a further era on a schedule of every
  5 days starting on Tuesday 1 September 2026, kept from that day, refuses the same shift

#### Scenario: an every-N-days day a shift put a due day on, shifted again, keeps the day it came from and that day's bounds

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026, and is asked to shift Monday 31 August 2026 to Wednesday 2 September 2026
- **THEN** the roster answers that it shifted it
- **AND** the commitment it keeps is due on Wednesday 2 and Sunday 6 September 2026, and on none of
  Sunday 30 August, Monday 31 August and Friday 4 September 2026
- **AND** the roster then refuses to shift Wednesday 2 September 2026 to Thursday 3 September 2026
- **AND** it shifts Wednesday 2 September 2026 to Sunday 30 August 2026, leaving the commitment due
  on Sunday 30 August and Thursday 3 September 2026 and on neither Monday 31 August nor Wednesday
  2 September 2026

#### Scenario: a roster refuses to shift an every-N-days due day onto a day another shift took a due day from

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Saturday 29 August 2026, and is asked to shift its due day on Wednesday 2 September 2026 to Sunday
  30 August 2026 and then to Monday 31 August 2026
- **THEN** it refuses the first and shifts the second
- **AND** the commitment it keeps is due on Saturday 29 August, Monday 31 August and Friday
  4 September 2026, and on neither Sunday 30 August nor Wednesday 2 September 2026

#### Scenario: a roster shifts an every-N-days day of a commitment it has stopped only onto a day it held

- **WHEN** a roster holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, stopped as of the day it was kept until, Monday 31
  August 2026, and is asked to shift its due day on Sunday 30 August 2026 to Tuesday 1 September
  2026 and then to Monday 31 August 2026
- **THEN** it refuses the first and shifts the second
- **AND** a roster holding "Nails" alike, not stopped, whose due day on Sunday 30 August 2026 is
  shifted to Saturday 29 August 2026 and which is then stopped as of the day it was kept until,
  Saturday 29 August 2026, refuses to shift Saturday 29 August 2026 to Sunday 30 August 2026, and
  the commitment it holds is still due on Saturday 29 August 2026

#### Scenario: a roster shifts an every-N-days due day before days away said over it

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 1 October
  2026, kept from that day, is taken on at a roster place; days away from Tuesday 20 through Sunday
  25 October 2026 are said over it through a commitments screen opened at that roster place as of
  Monday 12 October 2026; and a roster store opened afterwards at that place is asked to shift its due
  day on Tuesday 13 October 2026 to Wednesday 14 October 2026
- **THEN** it shifts it
- **AND** the commitment it holds is due on Wednesday 14 and Sunday 18 October 2026, on neither
  Tuesday 13 nor Saturday 17 October 2026, and on Monday 26 and Friday 30 October 2026
- **AND** the roster store then refuses to shift its due day on Sunday 18 October 2026 to Tuesday
  20 October 2026

### Requirement: A commitments screen keeps an every-N-days count running through a change of range or target alone

A change of range or target alone, on a commitment whose newest era runs every N days, SHALL put on
the new era with the schedule of the era it gives way to, its start date included, and the count
SHALL run on through the change from that start date, or from the day a shift put a due day on, as
*A commitment is due exactly when its schedule is due, on and after the day it is kept from, but
where a shift moved a due day* says. A change naming a different interval, or a rhythm of another
shape, SHALL start the new era's count on the day that era is kept from. An era already kept SHALL
be read with the start date it was kept with, whichever change put it on.

#### Scenario: a range or a target change keeps an every-N-days count running from its start date

- **WHEN** a commitment named "Mood" of the number kind with a range of 1 to 10, on a schedule of
  every 4 days starting on Thursday 6 August 2026, kept from that day, is taken on at a roster
  place; a commitments screen is opened at that roster place and a record place where nothing has
  been kept as of Monday 31 August 2026; and "Mood" is changed through it to a range of 1 to 5, on
  everything else it already has
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place reads back two eras of "Mood", the newer
  ranging 1 to 5, on every 4 days starting on Thursday 6 August 2026, kept from Monday 31 August
  2026
- **AND** the commitment it answers on Thursday 3 September 2026 is due on that date, and the ones
  it answers on Monday 31 August and Friday 4 September 2026 are not
- **AND** a commitment named "Protein" of the total kind with a target of 120, held alike and
  changed to a target of 150, reads back its newer era on every 4 days starting on Thursday
  6 August 2026
- **AND** "Mood" held alike and changed to a range of 1 to 5 on an interval rhythm of 5 days reads
  back its newer era on every 5 days starting on Monday 31 August 2026

#### Scenario: a range change keeps an every-N-days count running from the day a shift put a due day on

- **WHEN** a commitment named "Mood" of the number kind with a range of 1 to 10, on a schedule of
  every 4 days starting on Thursday 6 August 2026, kept from that day, is taken on at a roster place
  and its due day on Sunday 30 August 2026 is shifted there to Monday 31 August 2026; a commitments
  screen is opened at that roster place and a record place where nothing has been kept as of Tuesday
  1 September 2026; and "Mood" is changed through it to a range of 1 to 5, on everything else it
  already has
- **THEN** nothing is refused
- **AND** the commitment a roster store opened afterwards at that place answers on Friday
  4 September 2026 is due on that date, and the one it answers on Thursday 3 September 2026 is not

### Requirement: Reading the places undoes a torn save as it was, before anything is drawn from them

A day screen and a commitments screen SHALL read the save in progress each time they read their
places — when opened, when shown again and when returned to — before drawing anything from either
place. Where one stands and the roster place holds, in any state, the commitment it names
the records carried to, the screen SHALL take the save in progress away and SHALL write nothing else.
Where one stands and the roster place holds no such commitment, the screen SHALL carry every record
of that commitment back to the commitment they were carried from, SHALL keep that at the record
place, SHALL then take the save in progress away, and SHALL say nothing of it.

#### Scenario: a rename torn between its two places is undone when a commitments screen is opened

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a tick on Monday 3 August 2026 for a commitment named
  "Gym 🏋️" alike in every other way is kept at a record place; a save in progress naming records
  carried from "Gym" to "Gym 🏋️" is kept beside that record place; and a commitments screen is
  opened at those places as of Monday 31 August 2026
- **THEN** what it keeps is one entry, named "Gym"
- **AND** a store opened afterwards at that record place answers that "Gym" was kept on Monday
  3 August 2026 and that "Gym 🏋️" was not
- **AND** no save in progress is kept beside that record place, and the screen does not say that
  records belong to no commitment

#### Scenario: a torn save is undone when a day screen is opened

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August
  2026, kept from Saturday 1 August 2026, is taken on at a roster place; ticks on Thursday 6 August
  2026 and Monday 10 August 2026 for a commitment named "Nails" on a schedule of every 4 days
  starting on Sunday 2 August 2026, kept from that day, are kept at a record place; a save in
  progress naming records carried from the first to the second is kept beside that record place; and
  a day screen of no commitments is opened at those places as of Monday 10 August 2026
- **THEN** its day view holds one row, named "Nails", saying the commitment is kept
- **AND** a store opened afterwards at that record place answers that the first "Nails" was kept on
  both days and the second on neither
- **AND** no save in progress is kept beside that record place

#### Scenario: a save in progress for a save its roster took is taken away and nothing else is written

- **WHEN** a commitment named "Gym 🏋️" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place and stopped there as of Sunday 30 August 2026; a tick for it on
  Monday 3 August 2026 is kept at a record place; a save in progress naming records carried from a
  commitment named "Gym" alike in every other way to "Gym 🏋️" is kept beside that record place; the
  content at both places is read; and a commitments screen is opened at those places as of Monday
  31 August 2026
- **THEN** no save in progress is kept beside that record place
- **AND** the content at both places is byte-for-byte what was read

#### Scenario: a torn save is undone when a day screen is shown again

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a day screen of no commitments is opened at that roster place
  and at a record place where nothing has been kept as of Monday 31 August 2026; a tick on that day
  for a commitment named "Gym 🏋️" alike in every other way, and a save in progress naming records
  carried from "Gym" to "Gym 🏋️", are then kept at those places by something else; and the screen is
  shown again as of Monday 31 August 2026
- **THEN** its day view holds one row, named "Gym", saying the commitment is kept
- **AND** no save in progress is kept beside that record place

#### Scenario: a torn save is undone when a day screen is returned to

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a day screen of no commitments is opened at that roster place
  and at a record place where nothing has been kept as of Monday 31 August 2026; a tick on that day
  for a commitment named "Gym 🏋️" alike in every other way, and a save in progress naming records
  carried from "Gym" to "Gym 🏋️", are then kept at those places by something else; and the screen is
  returned to
- **THEN** its day view holds one row, named "Gym", saying the commitment is kept
- **AND** a store opened afterwards at that record place answers that "Gym 🏋️" was not kept on that
  day, and no save in progress is kept beside that record place

#### Scenario: a torn save is undone when a commitments screen is returned to

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place and at a
  record place where nothing has been kept as of Monday 31 August 2026; a tick on that day for a
  commitment named "Gym 🏋️" alike in every other way, and a save in progress naming records carried
  from "Gym" to "Gym 🏋️", are then kept at those places by something else; and the screen is returned
  to
- **THEN** what it keeps is one entry, named "Gym", whose look-back counts that day as kept
- **AND** no save in progress is kept beside that record place, and the screen does not say that
  records belong to no commitment

### Requirement: What a commitments screen tells on its sheet lasts until that field is edited, the next definition or change, the sheet closing or the app being shown again

What a commitments screen holds about a refusal on its sheet SHALL stand until the field it is about
is edited, until the next commitment is defined or changed through the screen, until the sheet is
closed, or until the app is shown again, and SHALL then be held no longer; nothing else
SHALL end it. A field being edited SHALL end only what is about that field, and what is about the
whole change SHALL be ended by no edit at all. An ask that is kept SHALL end it, an ask that is
refused SHALL replace it, and a call asking for no change at all SHALL leave it exactly as it was.
It SHALL be held beside what the screen holds about a refused change, which SHALL go on lasting as
long as its own requirement says.

#### Scenario: what a commitments screen tells on its sheet ends when the field it is about is edited

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept; a commitment named "   " on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it and refused; and its sheet's name field is told
  edited
- **THEN** the screen tells nothing on its sheet
- **AND** it still holds a name that says nothing, against defining a commitment

#### Scenario: what a commitments screen tells on its sheet stands when another field is edited

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept; a commitment named "   " on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it and refused; and its sheet's rhythm field, its
  day-kept-from field, its range field and its target field are each told edited
- **THEN** it still tells a name that says nothing, about the name field of its sheet

#### Scenario: what a commitments screen tells at the foot of its sheet stands when a field is edited

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 31 August 2026; what is at that place is then made impossible to write; a commitment named
  "Journaling" on that same rhythm and kept-from day is defined through it and refused; and its
  sheet's name field is told edited
- **THEN** it still tells a place that could not be written, about the whole change and about no
  field of its sheet

#### Scenario: what a commitments screen tells on its sheet ends when the sheet is closed

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it and refused; and its sheet is told closed
- **THEN** the screen tells nothing on its sheet
- **AND** a screen whose sheet is told closed after a second commitment named "Gym" was defined
  through it and refused tells nothing on its sheet either

#### Scenario: a refused change replaces what a refused definition told on a commitments screen's sheet

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  and at a record place where nothing has been kept as of Monday 31 August 2026; a commitment named
  "   " on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it
  and refused; and "Gym" is then changed through it to a weekday-set rhythm of no weekdays at all,
  under no category, and refused
- **THEN** it tells a rhythm due on no day, about the rhythm field of its sheet
- **AND** a screen asked for the two the other way about tells a name that says nothing, about the
  name field of its sheet

#### Scenario: what a commitments screen tells on its sheet ends when an ask is kept

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept; a commitment named "   " on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it and refused; and a commitment named "Journaling"
  on that same rhythm and kept-from day is then defined through it
- **THEN** "Journaling" is not refused
- **AND** the screen tells nothing on its sheet

#### Scenario: what a commitments screen tells on its sheet ends when the app is shown again

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept; a commitment named "   " on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it and refused; and the app is then shown again as of
  that same day
- **THEN** the screen tells nothing on its sheet

#### Scenario: what a commitments screen tells on its sheet stands when a call asks for no change at all

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 31 August 2026; a commitment named "   " on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it and refused; and "Gym" is then changed through it
  to exactly the name, rhythm, day kept from and category it already has
- **THEN** that call refuses nothing
- **AND** the screen still tells a name that says nothing, about the name field of its sheet

### Requirement: A commitments screen says which field of its sheet a refused definition or change is about, or that it is about no field

Where a commitments screen refuses a commitment defined through it or a change to one, it SHALL hold
that refusal with which field of its sheet it is about — at most one, the last ask's. A name that says nothing SHALL be about the name field. A rhythm
due on no day, and a rhythm number the calendar will not take, SHALL be about the rhythm field. A
range that is not a range SHALL be about the range field, and a target that is not a target about
the target field. A name a commitment its roster keeps or has stopped keeping already has SHALL be about the name
field. A place that could not be written SHALL be about the whole change and no field.

#### Scenario: a refusal that a name says nothing is about the name field

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "   " on a weekday-set rhythm of all seven weekdays,
  kept from that same day, is defined through it
- **THEN** it is refused as a name that says nothing, about the name field of its sheet
- **AND** the screen holds that refusal against defining a commitment as well

#### Scenario: a refusal that a rhythm is due on no day is about the rhythm field

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Gym" on a weekday-set rhythm of no weekdays at all,
  kept from that same day, is defined through it
- **THEN** it is refused as a rhythm due on no day, about the rhythm field of its sheet

#### Scenario: a refusal that the calendar will not take a rhythm's number is about the rhythm field

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Contact lenses" on an interval rhythm of 0 days,
  kept from that same day, is defined through it
- **THEN** it is refused as a rhythm number the calendar will not take, about the rhythm field of
  its sheet
- **AND** one named "Finances" on a day-of-the-month rhythm of the 32nd is about that field too

#### Scenario: a refusal that a range is not a range is about the range field

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Mood" on a weekday-set rhythm of all seven
  weekdays, kept from that same day, under no category, of the number kind with a lowest of "10" and
  a highest of "1", is defined through it
- **THEN** it is refused as a range that is not a range, about the range field of its sheet

#### Scenario: a refusal that a target is not a target is about the target field

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept, and a commitment named "Water" on a weekday-set rhythm of all seven
  weekdays, kept from that same day, under no category, of the total kind with a target of "0", is
  defined through it
- **THEN** it is refused as a target that is not a target, about the target field of its sheet

#### Scenario: a refusal that a name is already in use is about the name field

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 31 August 2026; and a commitment named "Gym" on that same rhythm and day is defined through the screen
- **THEN** it is refused as a name already in use, about the name field of its sheet

#### Scenario: a refusal that a roster could not be written is about the whole change and no field

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place where
  nothing has been kept; what is at that place is then made impossible to write; and a commitment
  named "Journaling" on a weekday-set rhythm of all seven weekdays, kept from that same day, is
  defined through it
- **THEN** it is refused as a place that could not be written, about the whole change and about no
  field of its sheet

### Requirement: A commitments screen keeps no era a change leaves holding no day, and a change back leaves the commitment as it was

A commitments screen SHALL put on the era a change asks for as *A roster puts a new era on a
commitment it is keeping, from a day, and keeps no era holding no day* says.

Where, with the eras holding no day dropped, the era a change's new era would give way to runs on
the rhythm the change names and carries the range or target it names, no new era SHALL be put on,
and that era SHALL run on as the newest with the schedule it had, an interval's start date
included. A change back SHALL be refused for a recorded day it leaves not due as any change is.

#### Scenario: a rhythm changed and changed back on one day leaves the commitment as it was that morning

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  and at a record place where nothing has been kept as of Monday 31 August 2026; and "Gym" is
  changed through it to a weekday-set rhythm of Tuesday and Thursday and then back to one of Monday,
  Wednesday and Saturday, each on the name and the day kept from it already has, under no category
- **THEN** neither is refused
- **AND** a roster store opened afterwards at that place reads back one era of "Gym", on Monday,
  Wednesday and Saturday, kept from 1 January 2026, and answers about 31 August 2026 with that era
  alone
- **AND** a commitment named "Mood" of the number kind with a range of 1 to 10, changed alike to a
  range of 1 to 5 and back to one of 1 to 10, reads back one era, ranging 1 to 10, kept from
  1 January 2026

#### Scenario: a rhythm changed three times on one day leaves one era for that day and a roster that can be read

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  and at a record place where nothing has been kept as of Monday 31 August 2026; and "Gym" is
  changed through it to a weekday-set rhythm of Tuesday and Thursday, back to one of Monday,
  Wednesday and Saturday, and to one of Tuesday and Thursday again, each under no category
- **THEN** none of the three is refused
- **AND** a roster store opened afterwards at that place opens without error and reads back two eras
  of "Gym", the one on Tuesday and Thursday, kept from 31 August 2026, first and the one on Monday,
  Wednesday and Saturday, kept from 1 January 2026, second
- **AND** the screen shown again as of that day keeps one entry, named "Gym", saying "Tue, Thu"

#### Scenario: a commitment defined and changed on one day keeps one era, kept from that day

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place and a record
  place where nothing has been kept; a commitment named "Gym" on a weekday-set rhythm of Monday,
  Wednesday and Saturday, kept from that same day, is defined through it; and "Gym" is changed
  through it to a weekday-set rhythm of Tuesday and Thursday and then back to one of Monday,
  Wednesday and Saturday, each under no category
- **THEN** none is refused
- **AND** a roster store opened afterwards at that place opens without error and reads back one era
  of "Gym", on Monday, Wednesday and Saturday, kept from 31 August 2026

#### Scenario: an interval rhythm changed away and back on one day keeps the start date it had

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August
  2026, kept from Tuesday 4 August 2026, is taken on at a roster place; a commitments screen is
  opened at that roster place and at a record place where nothing has been kept as of Monday
  31 August 2026; and "Nails" is changed through it to a weekday-set rhythm of Sunday and then back
  to an interval rhythm of 4 days, each under no category
- **THEN** neither is refused
- **AND** a roster store opened afterwards at that place reads back one era of "Nails", on every
  4 days starting on Thursday 6 August 2026, kept from Tuesday 4 August 2026
- **AND** that commitment is due on Sunday 30 August 2026 and on Thursday 3 September 2026, and not
  on Monday 31 August 2026

#### Scenario: a change back on one day is refused where a record made that day would be left not due

- **WHEN** a commitment named "Gym" on a schedule listing Tuesday and Thursday, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place and at a
  record place where nothing has been kept as of Monday 31 August 2026; "Gym" is changed through it
  to a weekday-set rhythm of Monday, under no category; a tick for "Gym" on Monday 31 August 2026 is
  then kept at that record place and the screen is shown again as of that day; and "Gym" is changed
  back to a weekday-set rhythm of Tuesday and Thursday
- **THEN** the change back is refused as a day already recorded on that the change would leave not
  due
- **AND** a roster store opened afterwards at that place answers about Monday 31 August 2026 with the
  era on Monday alone

### Requirement: What a commitments screen tells about days away lasts until its sheet is edited or closed, days away are kept, or the app is shown again

A commitments screen SHALL hold the last refusal of days away said, changed or removed through it, and
only that one, apart from what it holds about any other change. It SHALL end that refusal when a days
away sheet is edited, when that sheet is closed, when days away are said, changed or removed through
it and kept at the roster place, and when the app is shown again, and at no other moment: a commitment
stopped, changed or deleted through it SHALL leave that refusal standing.

#### Scenario: a refusal of days away is told until the sheet is edited or closed, days away are kept, or the app is shown again

- **WHEN** commitments named "Gym" and "Run" on schedules listing all seven weekdays, kept from
  1 January 2026, are taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 12 October 2026; and days away from Wednesday 14 through Tuesday 13 October 2026 are
  said through it over "Gym"
- **THEN** it tells that refusal, and still tells it once "Run" is stopped through it
- **AND** it tells nothing once the days away sheet is edited
- **AND** the same days away said again are told until the sheet is closed, said again until the app
  is shown again as of that day, said again until days away from Tuesday 13 through Sunday 18 October
  2026 are said through it over "Gym" and kept, and said again until those are changed through it to
  end on Saturday 17 October 2026 and kept

### Requirement: A roster store keeps days away at its place, reads a roster kept before them as holding none, and refuses days away no roster could hold

A roster store SHALL keep every days away a roster holds, its name or none, its days and its
commitments in their order, across the app being closed and opened again, past ones included.
A roster in a form written before days away could be said SHALL be read as holding none, and reading
it MUST NOT change what is at its place. Days away SHALL be said once, of the whole roster, exactly in
the forms written since, empty where none; a store saying them where its form does
not, or not where it does, SHALL be refused as content that is not a roster store. So SHALL a store
holding days away over no commitment, over one it does not hold or one twice, ending before their
first day, named with what says nothing, or sharing an identity, or a day and a commitment, with
other days away.

#### Scenario: days away kept at a roster place are read back after the app is closed and opened again

- **WHEN** commitments named "Gym", "Run" and "Creatine" on schedules listing all seven weekdays,
  kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday 1
  through Saturday 3 October 2026 are said over "Creatine" through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; and days away named "Mallorca" from Tuesday 13 through
  Sunday 18 October 2026 over "Run" and "Gym", and days away with no name from Tuesday 20 through
  Tuesday 20 October 2026 over "Creatine", are said through one opened there as of Monday 12 October
  2026
- **THEN** a roster store opened afterwards at that place holds three days away: "Flu", from Thursday
  1 through Saturday 3 October 2026, over "Creatine"; "Mallorca", from Tuesday 13 through Sunday
  18 October 2026, over "Gym" and "Run"; and one with no name, Tuesday 20 October 2026, over "Creatine"

#### Scenario: a roster kept before days away could be said is read with none, and its place left as it was

- **WHEN** a roster store is opened at a place holding a roster written in the form used before days
  away could be said, whose one commitment is named "Gym" on a schedule listing all seven weekdays,
  kept from 1 January 2026
- **THEN** it opens without error, and its roster holds "Gym" and no days away
- **AND** the content at that place is byte-for-byte what it was before the store was opened

#### Scenario: a roster store holding days away no roster could hold is refused

- **WHEN** a roster store is opened at each of eight places, each holding a roster in the form this
  app writes now whose commitments are "Gym" and "Run", and whose days away are, one place each: over
  no commitment; over a commitment the roster does not hold; over "Gym" twice; from Wednesday 14
  through Tuesday 13 October 2026; named "   "; over "Gym" from Tuesday 13 through Sunday 18 October
  2026 beside days away over "Gym" and "Run" from Sunday 18 through Monday 19 October 2026; over "Gym"
  from Tuesday 13 through Wednesday 14 October 2026 beside days away over "Run" from Tuesday 20
  through Wednesday 21 October 2026 carrying the same identity; and, as a control, over "Gym" from
  Tuesday 13 through Sunday 18 October 2026 beside days away over "Run" alone on those same days
- **THEN** each of the first seven is refused as content that is not a roster store
- **AND** the eighth opens without error, holding both days away

#### Scenario: a roster store whose shape and declared form disagree about days away is refused

- **WHEN** a roster store is opened at a place holding a roster declaring the form used before days
  away could be said and saying days away, and at a place holding a roster declaring the form this app
  writes now and leaving days away unsaid
- **THEN** each is refused as content that is not a roster store

### Requirement: A commitments screen changes the name, days and commitments of days away it lists, judged as saying judges them and never against themselves

A commitments screen SHALL change days away it lists, past ones included, to a name, a first day, a
last day and the commitments picked, keeping the change at the roster place before it lists them,
and the days away changed SHALL stay the same days away. The name and the days SHALL be read as days
away said read them. The commitments picked SHALL be ones it keeps, or stopped ones those days away
are over. A change SHALL be refused for every reason days away said are refused, judged against
every other days away the roster holds and never against those changed, and a refused change SHALL
keep nothing and leave its lists as they were. Asked to change days away it does not list, or over a
commitment it neither keeps nor those days away are over, it SHALL do nothing and say nothing.

#### Scenario: days away renamed keep their days and commitments and stay the same days away

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; a commitments screen is opened at that
  roster place as of Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday
  18 October 2026 are said through it over "Gym" and "Run"; and they are changed through it to the
  name " Majorca ", their own days and both commitments
- **THEN** nothing is refused
- **AND** it lists one days away, "Majorca", "Tue 13 Oct – Sun 18 Oct", over "Gym" and "Run", equal to
  the days away it listed before the change
- **AND** changed again to a name that says nothing, it lists them as "Away", and a roster store opened
  afterwards at that place holds "Gym" and "Run" due on Monday 19 October 2026 and on none of Tuesday
  13 through Sunday 18 October 2026

#### Scenario: a change ending before it begins, or over nothing, is refused and keeps nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October 2026
  are said through it over "Gym"; the content at that place is read; and they are changed through it
  to run from Wednesday 14 through Tuesday 13 October 2026 over "Gym", and to their own days over
  nothing
- **THEN** the first is refused as a last day before the first and the second as days away over
  nothing
- **AND** it lists "Mallorca", "Tue 13 Oct – Sun 18 Oct", over "Gym", and the content at that place is
  byte-for-byte what was read

#### Scenario: a change is judged against other days away and never against the days away changed

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October 2026
  and days away named "Lisbon" from Tuesday 20 through Wednesday 21 October 2026 are said through it
  over "Gym"; and "Mallorca" is changed through it to run from Wednesday 14 through Monday 19 October
  2026 over "Gym"
- **THEN** it is not refused
- **AND** changed again to run through Tuesday 20 October 2026, it is refused as overlapping days away,
  naming "Lisbon", and it lists "Mallorca", "Wed 14 Oct – Mon 19 Oct"

#### Scenario: a commitment picked by a change is refused where it is kept from their first day or later or has a shift on one of their days, naming it

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, one named "Swim" on a
  schedule listing Monday, Wednesday and Saturday, both kept from 1 January 2026, and one named
  "Yoga" on a schedule listing all seven weekdays, kept from Wednesday 14 October 2026, are taken on
  at a roster place; the due day of "Swim" on Monday 12 October 2026 is shifted there to Tuesday
  13 October 2026; a commitments screen is opened at that roster place as of Monday 12 October 2026;
  days away named "Mallorca" from Tuesday 13 through Sunday 18 October 2026 are said through it over
  "Gym"; and they are changed through it over "Gym" and "Yoga", and then over "Gym" and "Swim"
- **THEN** the first is refused as over a commitment kept from a later day, naming "Yoga", and the
  second as over a commitment with a shift on one of their days, naming "Swim"
- **AND** it lists "Mallorca" over "Gym" alone

#### Scenario: a change asked of days away it does not list, or over a stopped commitment they are not over, does nothing

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place, and "Run" is stopped there as of
  Sunday 11 October 2026; a commitments screen is opened at that roster place as of Monday 12 October
  2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October 2026 are said through it
  over "Gym"; the content at that place is read; and "Mallorca" is changed through it over "Gym" and
  "Run"
- **THEN** nothing is refused, it lists "Mallorca" over "Gym" alone, and the content at that place is
  byte-for-byte what was read
- **AND** once "Mallorca" is removed through it, the removal confirmed, and the content read again,
  "Mallorca" changed through it to end on Saturday 17 October 2026 is not refused, it lists no days
  away, and the content is byte-for-byte what was read the second time

#### Scenario: a change a commitments screen cannot keep at its roster place is refused and the days away stay as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October 2026
  are said through it over "Gym"; what is at that place is then made impossible to write; and
  "Mallorca" is changed through it to end on Saturday 17 October 2026
- **THEN** it is refused as a roster that could not be written
- **AND** it lists "Mallorca", "Tue 13 Oct – Sun 18 Oct"

### Requirement: Days away hide the days they are over from each commitment they are over, and leave its eras as they are

Days away SHALL hide from each commitment they are over every day from their first day through
their last on which the record holds no tick, number, note, addition or decline of that commitment;
where no record is read, every such day SHALL be hidden. A hidden day SHALL be due on no rhythm, and
every reader of a commitment's days SHALL read it as a day of a gap. A day holding a record SHALL NOT
be hidden, and SHALL be hidden again once that record is taken back. An every-N-days era SHALL be
counted again from the latest day after days away over the commitment that it holds, on or before
the day read. Saying, changing or removing days away, and ticking or unticking a commitment on them,
SHALL change no era, stop or take-up of any commitment.

#### Scenario: days away said, changed and removed leave the eras of the commitments they are over as they were

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and one named "Nails" on a schedule of every 4 days starting on Thursday 1 October
  2026, kept from that day, are taken on at a roster place; a commitments screen is opened at that
  roster place as of Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday
  18 October 2026 are said through it over both; they are changed through it to end on Tuesday
  20 October 2026 over "Gym" alone; and they are removed through it, the removal confirmed
- **THEN** nothing is refused
- **AND** after each of the three, a roster store opened at that place holds one era of "Gym", kept from
  1 January 2026 and saying "Mon, Wed, Sat", and one era of "Nails", kept from Thursday 1 October 2026
  and saying "Every 4 days", and has stopped neither

#### Scenario: days away from today hide no day holding a record of a commitment picked, and hide it once the record is taken back

- **WHEN** a commitment named "Creatine" and one named "Magnesium", both on schedules listing all
  seven weekdays and kept from 1 January 2026, are taken on at a roster place; a tick for "Creatine"
  on Monday 12 October 2026 is kept at a record place; a commitments screen is opened at those places
  as of that day; and days away from Monday 12 through Wednesday 14 October 2026 are said through it
  over both
- **THEN** nothing is refused
- **AND** a day screen opened at those places as of Monday 12 October 2026 holds one row, named
  "Creatine", saying it is kept; one opened as of Tuesday 13 October 2026 holds no row; one opened
  as of Thursday 15 October 2026 holds both
- **AND** once that tick is taken back at the record place, a day screen opened there as of Monday
  12 October 2026 holds no row

#### Scenario: a day holding a record under days away keeps its row through every later change of them

- **WHEN** a commitment named "Creatine" and one named "Magnesium", both on schedules listing all
  seven weekdays and kept from 1 January 2026, are taken on at a roster place; a tick for "Creatine"
  on Monday 12 October 2026 is kept at a record place; days away from that Monday through Wednesday
  14 October 2026 are said over both through a commitments screen opened at those places as of that
  Monday; and through one opened there as of Tuesday 13 October 2026 they are changed to end on
  Friday 16 October 2026, and then to begin on Sunday 11 October 2026
- **THEN** neither is refused
- **AND** a day screen opened at those places as of Monday 12 October 2026 holds one row, named
  "Creatine", saying it is kept; one opened as of Sunday 11 or Thursday 15 October 2026 holds no row;
  and one opened as of Saturday 17 October 2026 holds both

#### Scenario: a day under days away holding a number, a note, an addition or a decline keeps its row

- **WHEN** a commitment named "Weight" of the number kind with a range of 40 to 150, one named
  "Journal" of the note kind, one named "Water" of the total kind with a target of 120 and one named
  "Creatine", each on a schedule listing all seven weekdays and kept from 1 January 2026, are taken on
  at a roster place; kept at a record place on Monday 12 October 2026 are a number of 70.5 for
  "Weight", a note for "Journal", an addition of 30 for "Water" and a decline of "Creatine"; a
  commitments screen is opened at those places as of that Monday; and days away from that Monday
  through Wednesday 14 October 2026 are said through it over all four
- **THEN** nothing is refused
- **AND** a day screen opened at those places as of Monday 12 October 2026 holds rows named "Weight",
  "Journal", "Water" and "Creatine", and one opened as of Tuesday 13 October 2026 holds no row

#### Scenario: an every-N-days count begins again on the day after each days away over it, and runs on unbroken once those days away are removed

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 1 October
  2026, kept from that day, is taken on at a roster place; a commitments screen is opened at that
  roster place as of Monday 12 October 2026; and days away named "Lisbon" from Tuesday 13 through
  Wednesday 14 October 2026 and days away named "Mallorca" from Tuesday 20 through Wednesday
  21 October 2026 are said through it over "Nails"
- **THEN** neither is refused
- **AND** a roster store opened afterwards at that place holds "Nails" due on Friday 9, Thursday 15,
  Monday 19, Thursday 22 and Monday 26 October 2026, and on none of Tuesday 13, Saturday 17, Friday 23
  and Sunday 25 October 2026
- **AND** once "Lisbon" is removed through it, the removal confirmed, one holds "Nails" due on Tuesday
  13, Saturday 17, Thursday 22 and Monday 26 October 2026, and on neither Thursday 15 nor Monday
  19 October 2026

### Requirement: A commitments screen says days away over the commitments it keeps that are picked, hiding their days

A commitments screen SHALL say days away from a name, a first day, a last day and the commitments it
keeps that are picked, keeping them at the roster place before it lists them. The name SHALL be
trimmed of blank space at either end, one that says nothing meaning none, and SHALL NOT be refused for
being one other days away carry. The first day SHALL be any day, however long gone, and the last day
the first or later, unlimited. Each commitment picked SHALL have their days hidden as *Days away hide
the days they are over from each commitment they are over, and leave its eras as they are* says, and
every other commitment SHALL be left as it was.

#### Scenario: days away said over two commitments leave them no row on their days and rows again from the day after

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, one named
  "Run" on a schedule listing Tuesday, Thursday and Sunday, and one named "Creatine" on a schedule
  listing all seven weekdays, each kept from 1 January 2026, are taken on at a roster place; a
  commitments screen is opened at that roster place and a record place where nothing has been kept,
  as of Monday 12 October 2026; and days away named "Mallorca" from Tuesday 13 through Sunday
  18 October 2026 are said through it over "Gym" and "Run"
- **THEN** nothing is refused
- **AND** what it keeps is three entries, named "Gym", "Run" and "Creatine", and it has stopped nothing
- **AND** a day screen opened at those places as of Monday 12 October 2026 holds rows named "Gym" and
  "Creatine"; one opened as of Wednesday 14, Thursday 15 or Saturday 17 October 2026 holds one row,
  named "Creatine"
- **AND** one opened as of Monday 19 October 2026 holds rows named "Gym" and "Creatine", and one opened
  as of Tuesday 20 October 2026 rows named "Run" and "Creatine"

#### Scenario: days away keep their name trimmed, and a name that says nothing is none

- **WHEN** commitments named "Gym", "Run" and "Creatine" on schedules listing all seven weekdays,
  kept from 1 January 2026, are taken on at a roster place; a commitments screen is opened at that
  roster place as of Monday 12 October 2026; and days away named " Mallorca " from Tuesday 13 through
  Sunday 18 October 2026 over "Gym", days away named "   " from Tuesday 20 through Tuesday 20 October
  2026 over "Creatine", and days away named "Mallorca" from Monday 19 through Tuesday 20 October 2026
  over "Run" are said through it
- **THEN** none of the three is refused
- **AND** the days away it lists are named "Mallorca", "Mallorca" and none

#### Scenario: days away of one day are said, and so are days away of any length however far ahead

- **WHEN** a commitment named "Creatine" and one named "Run", both on schedules listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; a commitments screen is
  opened at that roster place and a record place where nothing has been kept, as of Monday 12 October
  2026; and days away from Tuesday 13 through Tuesday 13 October 2026 over "Creatine", and days away
  from Tuesday 1 June 2027 through Saturday 31 December 2033 over "Run", are said through it
- **THEN** neither is refused
- **AND** a day screen opened at those places as of Tuesday 13 October 2026 holds one row, named
  "Run", and one opened as of Wednesday 14 October 2026 holds rows named "Creatine" and "Run"
- **AND** one opened as of Wednesday 15 September 2027 holds one row, named "Creatine"

#### Scenario: a commitment is taken up again after days away on the rhythm, range and target it had, an every-N-days count beginning again

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 1 October
  2026, kept from that day, and one named "Weight" of the number kind with a range of 40 to 150 on a
  schedule listing all seven weekdays, kept from 1 January 2026, are taken on at a roster place; a
  commitments screen is opened at that roster place as of Monday 12 October 2026; and days away from
  Tuesday 13 through Sunday 18 October 2026 are said through it over both
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds "Nails" due on Friday 9, Monday 19 and
  Friday 23 October 2026, and on none of Tuesday 13, Saturday 17 and Wednesday 21 October 2026
- **AND** a day screen opened at that roster place as of Monday 19 October 2026, at a record place
  where nothing has been kept, holds a row named "Weight" whose number entry says the range "40–150"

#### Scenario: days away said over days already gone hide those days, however far back

- **WHEN** a commitment named "Gym" and one named "Creatine", both on schedules listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; a commitments screen is
  opened at that roster place and a record place where nothing has been kept, as of Monday 12 October
  2026; and days away named "Sick" from Monday 5 through Wednesday 7 October 2026 over "Gym", days
  away named "Lisbon" from Friday 28 through Monday 31 August 2026 over "Gym", and days away from
  Saturday 10 through Wednesday 14 October 2026 over "Creatine" are said through it
- **THEN** none of the three is refused
- **AND** a day screen opened at those places as of Tuesday 6 October 2026 holds one row, named
  "Creatine"; one opened as of Thursday 8 October 2026 holds rows named "Gym" and "Creatine"; and one
  opened as of Monday 12 October 2026 holds one row, named "Gym"
- **AND** a roster store opened afterwards at that place holds "Gym" due on Thursday 27 August and
  Tuesday 1 September 2026, and not on Saturday 29 August 2026

### Requirement: A change of days away gives back the days a commitment no longer has under them and takes those it newly has

A kept change SHALL hide from each commitment the changed days away are over exactly the days they
now cover, and SHALL give back every day they no longer cover as that commitment's own eras have it:
on the rhythm, range and target of the era holding it, owing nothing where no era holds it, an
every-N-days count beginning again on the day after their new last day. A commitment newly picked
SHALL have their days hidden as saying hides them, and one unpicked SHALL be left as a removal leaves
it. The same days reached in one change or several SHALL leave every commitment, stopped or not,
owing the same days, and a change moved back SHALL give back exactly what it took.

#### Scenario: a last day moved later keeps commitments away through it and takes them up again the day after, an every-N-days count beginning there

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, and one named "Nails" on a schedule of every 4 days starting on Thursday 1 October 2026, kept
  from that day, are taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October
  2026 are said through it over both; and they are changed through it to end on Tuesday 20 October
  2026
- **THEN** nothing is refused, and it lists "Mallorca", "Tue 13 Oct – Tue 20 Oct"
- **AND** a roster store opened afterwards at that place holds "Gym" due on Wednesday 21 October 2026
  and on neither Monday 19 nor Tuesday 20 October 2026, and "Nails" due on Wednesday 21 and Sunday
  25 October 2026 and on neither Monday 19 nor Friday 23 October 2026

#### Scenario: a last day moved earlier gives its days back, owed again, and takes commitments up again the day after

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, and one named "Nails" on a schedule of every 4 days starting on Thursday 1 October 2026, kept
  from that day, are taken on at a roster place; days away named "Mallorca" from Tuesday 13 through
  Sunday 18 October 2026 are said over both through a commitments screen opened at that roster place
  as of Monday 12 October 2026; and they are changed to end on Thursday 15 October 2026 through one
  opened there as of that Thursday
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds "Gym" due on Friday 16 and Saturday
  17 October 2026 and not on Thursday 15 October 2026, and "Nails" due on Friday 16 and Tuesday
  20 October 2026 and not on Monday 19 October 2026
- **AND** a day screen opened at that roster place and a record place where nothing has been kept, as
  of Friday 16 October 2026, holds rows named "Gym" and "Nails"

#### Scenario: a first day moved earlier takes days already gone, and moved later gives days back on the rhythm held before

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  and a record place where nothing has been kept, as of Monday 12 October 2026; days away named
  "Mallorca" from Tuesday 13 through Sunday 18 October 2026 are said through it over "Gym"; and they
  are changed through it to begin on Thursday 8 October 2026, and then to begin on Thursday
  15 October 2026
- **THEN** neither is refused
- **AND** after the first, a roster store opened at that place holds "Gym" due on Wednesday 7 October
  2026 and on neither Saturday 10 nor Monday 12 October 2026
- **AND** after the second, one holds "Gym" due on Saturday 10, Monday 12 and Wednesday 14 October 2026
  and on neither Tuesday 13 nor Saturday 17 October 2026

#### Scenario: a commitment ticked onto days away has their days hidden, and one unticked is left as though it had never been picked

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, and one named "Nails" on a schedule of every 4 days starting on
  Thursday 1 October 2026, kept from that day, are taken on at a roster place; a commitments screen is
  opened at that roster place as of Monday 12 October 2026; days away named "Mallorca" from Tuesday 13
  through Sunday 18 October 2026 are said through it over "Gym" and "Nails"; and they are changed
  through it over "Gym" and "Run"
- **THEN** nothing is refused, and it lists "Mallorca" over "Gym" and "Run"
- **AND** a roster store opened afterwards at that place holds "Run" due on Monday 19 October 2026 and
  not on Thursday 15 October 2026, and "Nails" due on Tuesday 13, Saturday 17 and Wednesday 21 October
  2026 and not on Monday 19 October 2026

### Requirement: A change through a commitments screen keeps a commitment's days away and puts its era on from the day handed, inside them or not

A change of rhythm, range or target through a commitments screen SHALL leave every days away the
commitment is over where they were, and SHALL put its era on from the day the screen was handed as it
would without them, whether or not days away over the commitment hide that day. Those days away SHALL
hide the era's days through their last day, an every-N-days count beginning again the day after them.
Days a later change or a removal gives back SHALL be owed on the era holding each, those before the
day of the change on the era held before it. A change moving the day the commitment is kept from onto
or past the first day of days away it is over SHALL be refused as moving it into those days away,
naming them, and SHALL change nothing.

#### Scenario: a rhythm changed before days away begin holds before them and after them, and not on their days

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October
  2026 are said through it over "Gym"; and "Gym" is changed through it to a schedule listing all seven
  weekdays
- **THEN** nothing is refused, and it still lists "Mallorca" over "Gym"
- **AND** a roster store opened afterwards at that place holds "Gym" due on Monday 12, Monday 19 and
  Tuesday 20 October 2026, and on none of Tuesday 13 through Sunday 18 October 2026

#### Scenario: a rhythm changed while days away are under way holds from the day it was changed, hidden until the day after them

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; days away named "Mallorca" from Tuesday 13 through
  Sunday 18 October 2026 are said over "Gym" through a commitments screen opened at that roster place
  as of Monday 12 October 2026; and "Gym" is changed to a schedule listing all seven weekdays through
  a commitments screen opened there as of Thursday 15 October 2026
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds "Gym" due on Monday 12, Monday 19 and
  Tuesday 20 October 2026, and on none of Tuesday 13 through Sunday 18 October 2026
- **AND** once "Mallorca" is removed through that screen, the removal confirmed, one holds "Gym" due on
  Wednesday 14, Thursday 15 and Friday 16 October 2026, and not on Tuesday 13 October 2026

#### Scenario: an every-N-days count changed before days away begins again on the day after them

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 1 October
  2026, kept from that day, is taken on at a roster place; a commitments screen is opened at that
  roster place as of Monday 12 October 2026; days away from Tuesday 13 through Sunday 18 October 2026
  are said through it over "Nails"; and "Nails" is changed through it to every 3 days
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds "Nails" due on Monday 12, Monday 19 and
  Thursday 22 October 2026, and on none of Thursday 15, Wednesday 21 and Saturday 24 October 2026

#### Scenario: the day kept from moved onto or past days away is refused, naming them

- **WHEN** a commitment named "Creatine" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October 2026
  are said through it over "Creatine"; the content at that place is read; and "Creatine" is changed
  through it to be kept from Tuesday 13 October 2026, and then from Monday 19 October 2026
- **THEN** both are refused as moving the day kept from into days away, naming "Mallorca", and the
  content at that place is byte-for-byte what was read
- **AND** "Creatine" changed through it to be kept from Monday 12 October 2026 is not refused

#### Scenario: a commitment changed while away keeps its new rhythm from the day it was changed wherever the days away move, and once they are removed

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; days away named "Mallorca" from Tuesday 13 through
  Sunday 18 October 2026 are said over "Gym" through a commitments screen opened at that roster place
  as of Monday 12 October 2026; "Gym" is changed to a schedule listing all seven weekdays through one
  opened there as of Thursday 15 October 2026; and through that screen "Mallorca" is changed to end on
  Friday 16 October 2026, then to end on Tuesday 20 October 2026, then to run from Saturday 17 through
  Tuesday 20 October 2026, and then to run from Tuesday 13 through Tuesday 20 October 2026
- **THEN** nothing is refused
- **AND** after the first, a roster store opened at that place holds "Gym" due on Saturday 17 and Sunday
  18 October 2026 and on neither Thursday 15 nor Friday 16 October 2026
- **AND** after the second, one holds "Gym" due on Wednesday 21 and Thursday 22 October 2026 and on
  none of Saturday 17, Sunday 18 and Monday 19 October 2026
- **AND** after the third, one holds "Gym" due on Wednesday 14, Thursday 15 and Friday 16 October 2026
  and on neither Tuesday 13 nor Saturday 17 October 2026; after the fourth, one holds it due on
  Wednesday 21 October 2026 and on none of Wednesday 14 through Tuesday 20 October 2026
- **AND** removed then through it, the removal confirmed, one holds "Gym" due on Wednesday 14, Thursday
  15, Tuesday 20 and Thursday 22 October 2026 and not on Tuesday 13 October 2026

#### Scenario: a change of rhythm made before days away that a change then covers holds from its own day again when they move back

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; days away named "Mallorca" from Tuesday 20 through
  Sunday 25 October 2026 are said over "Gym" through a commitments screen opened at that roster place
  as of Monday 12 October 2026; "Gym" is changed to a schedule listing all seven weekdays through one
  opened there as of Thursday 15 October 2026; and through that screen "Mallorca" is changed to begin
  on Tuesday 13 October 2026, and then to begin on Tuesday 20 October 2026
- **THEN** neither is refused
- **AND** after the first, a roster store opened at that place holds "Gym" due on Tuesday 27 October
  2026 and on none of Wednesday 14 through Sunday 25 October 2026
- **AND** after the second, one holds "Gym" due on Wednesday 14, Thursday 15, Friday 16 and Monday
  19 October 2026, and on none of Tuesday 13 and Tuesday 20 through Sunday 25 October 2026

### Requirement: A commitments screen refuses days away said or changed that would put a recorded day under them, naming the commitment and the day

A commitments screen SHALL refuse days away said or changed that would newly put within their days,
for a commitment picked, a day on which its record holds a tick, a number, a note, an addition or a
decline of that commitment, naming the first such commitment the roster holds and that commitment's
earliest such day. A first day that is the day the screen was handed SHALL NOT be judged, nor SHALL
days a change gives back or days within those days away before the change. A screen that cannot read
its record SHALL judge no day as holding a record. A refused saying or change SHALL keep nothing and
leave its lists as they were.

#### Scenario: days away said over a day holding any record of a commitment picked are refused, naming it and the day

- **WHEN** commitments named "Gym", "Run" and "Creatine", one named "Weight" of the number kind with a
  range of 40 to 150, one named "Journal" of the note kind and one named "Water" of the total kind
  with a target of 120, each on a schedule listing all seven weekdays and kept from 1 January 2026, are
  taken on at a roster place; "Run" is put under the category "Sport" there; kept at a record place
  are a tick for "Run" on Monday 5 October 2026, a
  tick for "Gym" on Tuesday 6 and on Wednesday 7 October 2026, and on Tuesday 6 October 2026 a
  number of 70.5 for "Weight", a note for "Journal", an addition of 30 for "Water" and a decline of
  "Creatine"; a commitments screen is opened at those places as of Monday 12 October 2026; the content
  at the roster place is read; and days away from Monday 5 through Wednesday 7 October 2026 are said
  through it over each of "Weight", "Journal", "Water" and "Creatine" alone, and over "Run" and "Gym",
  picked in that order
- **THEN** each of the first four is refused as over a recorded day, naming that commitment and
  Tuesday 6 October 2026, and the fifth naming "Gym" and Tuesday 6 October 2026
- **AND** it lists no days away, and the content at the roster place is byte-for-byte what was read

#### Scenario: a commitment ticked onto days away over a day holding its record is refused, naming it and the day

- **WHEN** a commitment named "Gym" and one named "Yuno", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; a tick for "Yuno" on Saturday
  10 October 2026 is kept at a record place; a commitments screen is opened at those places as of
  Monday 12 October 2026; days away named "Mallorca" from Saturday 10 through Sunday 18 October 2026
  are said through it over "Gym"; and they are changed through it over "Gym" and "Yuno"
- **THEN** the change is refused as over a recorded day, naming "Yuno" and Saturday 10 October 2026
- **AND** it lists "Mallorca" over "Gym" alone, and changed through it to run from Sunday 11 through
  Sunday 18 October 2026 over both, it is not refused

#### Scenario: days away moved over a recorded day are refused, and days they give back or already hold are not judged

- **WHEN** a commitment named "Creatine" and one named "Magnesium", both on schedules listing all
  seven weekdays and kept from 1 January 2026, are taken on at a roster place; ticks for "Creatine" on
  Saturday 10 and Monday 12 October 2026 are kept at a record place; days away from that Monday
  through Friday 16 October 2026 are said over both through a commitments screen opened at those
  places as of that Monday; ticks for "Magnesium" on Wednesday 14 and Friday 16 October 2026 are then
  kept at the record place; and through a commitments screen opened at those places as of Tuesday
  13 October 2026 the days away are changed to begin on Saturday 10 October 2026, then to begin on
  Sunday 11 October 2026, then to end on Thursday 15 October 2026, and then to the name "Flu"
- **THEN** the first is refused as over a recorded day, naming "Creatine" and Saturday 10 October 2026,
  and none of the other three is refused
- **AND** a day screen opened at those places as of Friday 16 October 2026 holds a row named
  "Magnesium" saying it is kept, and one opened as of Monday 12 October 2026 a row named "Creatine"
  saying it is kept

#### Scenario: a first day moved onto the day handed keeps through it a commitment holding a record there

- **WHEN** a commitment named "Creatine" and one named "Magnesium", both on schedules listing all
  seven weekdays and kept from 1 January 2026, are taken on at a roster place; a tick for "Creatine"
  on Monday 12 October 2026 is kept at a record place; a commitments screen is opened at those places
  as of that Monday; days away from Tuesday 13 through Sunday 18 October 2026 are said through it over
  both; and they are changed through it to begin on Monday 12 October 2026
- **THEN** it is not refused
- **AND** a day screen opened at those places as of Monday 12 October 2026 holds one row, named
  "Creatine", saying it is kept, and one opened as of Tuesday 13 October 2026 holds no row

#### Scenario: a commitments screen that cannot read its record refuses no days away for a record

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place and at a
  record place holding a run of bytes that is not what a record is written as, as of Monday
  12 October 2026; and days away from Monday 5 through Wednesday 7 October 2026 are said through it
  over "Gym"
- **THEN** they are not refused
- **AND** a roster store opened afterwards at that place holds "Gym" due on neither Monday 5 nor
  Wednesday 7 October 2026

### Requirement: A commitments screen refuses days away said, changed or removed that would leave a recorded day not due, naming the commitment and the day

A commitments screen SHALL refuse days away said, changed or removed, a commitment ticked onto or
unticked from them included, where a day due before, on which the record holds a tick, a number, a
note, an addition or a decline of a commitment they are or were over, would not be due after, as
where an every-N-days count would begin again on another day. It SHALL name the first such
commitment the roster holds and its earliest such day, judged after every other refusal of days away
but a roster that could not be written, so a recorded day put under them SHALL be named where both
apply. A screen that cannot read its record SHALL judge no day as holding a record. A refusal SHALL
keep nothing, leave its lists as they were and leave none awaiting removal.

#### Scenario: days away said over past days are refused where the every-N-days count begun again after them leaves a recorded day not due, naming it and the day

- **WHEN** a commitment named "Nails" on a schedule of every 3 days starting on Thursday 1 October
  2026, kept from that day, and one named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, are taken on at a roster place; a tick for "Nails" on Tuesday 13 October 2026 is kept
  at a record place; a commitments screen is opened at those places as of Wednesday 14 October 2026;
  the content at the roster place is read; and days away from Thursday 8 through Thursday 8 October
  2026 are said through it over "Gym" and "Nails"
- **THEN** they are refused as leaving a recorded day not due, naming "Nails" and Tuesday 13 October
  2026
- **AND** it lists no days away, and the content at the roster place is byte-for-byte what was read
- **AND** days away from Thursday 8 through Friday 9 October 2026 said through it over both are not
  refused, and a day screen opened at those places as of Tuesday 13 October 2026 holds a row named
  "Nails" saying it is kept

#### Scenario: days away whose removal would leave a recorded day not due on the count running on through them are refused and stay listed, naming it and the day

- **WHEN** a commitment named "Nails" on a schedule of every 3 days starting on Thursday 1 October
  2026, kept from that day, is taken on at a roster place; days away named "Sick" from Monday 5 through
  Wednesday 7 October 2026 are said over it through a commitments screen opened at that roster place
  as of Monday 12 October 2026; ticks for "Nails" on Thursday 8 and Sunday 11 October 2026 are then
  kept at a record place; the content at the roster place is read; and through a commitments screen
  opened at those places as of that Monday "Sick" is asked to be removed and the removal is confirmed
- **THEN** it is refused as leaving a recorded day not due, naming "Nails" and Thursday 8 October 2026
- **AND** it lists "Sick" as past, nothing awaits removal, and the content at the roster place is
  byte-for-byte what was read
- **AND** a day screen opened at those places as of Sunday 11 October 2026 holds a row named "Nails"
  saying it is kept

#### Scenario: days away changed, or a commitment unticked from them, are refused where the every-N-days count begun again on another day leaves a recorded day not due

- **WHEN** a commitment named "Nails" on a schedule of every 3 days starting on Thursday 1 October
  2026, kept from that day, and then one named "Gym" on a schedule listing all seven weekdays, kept
  from 1 January 2026, are taken on at a roster place; days away named "Sick" from Monday 5 through
  Wednesday 7 October 2026 are said over both through a commitments screen opened at that roster place
  as of Monday 12 October 2026; a tick for "Nails" on Sunday 11 October 2026 is then kept at a record
  place; and through a commitments screen opened at those places as of that Monday "Sick" is changed to
  end on Thursday 8 October 2026, then over "Gym" alone, and then to end on Saturday 10 October 2026
  over both
- **THEN** the first two are refused as leaving a recorded day not due, each naming "Nails" and Sunday
  11 October 2026, and the third is not refused
- **AND** it lists "Sick", "Mon 5 Oct – Sat 10 Oct", as past over "Nails" and "Gym"
- **AND** a roster store opened afterwards at that place holds "Nails" due on Sunday 11 and Wednesday
  14 October 2026 and not on Thursday 8 October 2026

#### Scenario: days away that would put one recorded day under them and leave another not due are refused naming the day put under them

- **WHEN** a commitment named "Nails" on a schedule of every 3 days starting on Thursday 1 October
  2026, kept from that day, and then one named "Gym" on a schedule listing all seven weekdays, kept
  from 1 January 2026, are taken on at a roster place; days away named "Sick" from Monday 5 through
  Wednesday 7 October 2026 are said over both through a commitments screen opened at that roster place
  as of Monday 12 October 2026; a tick for "Nails" on Sunday 11 October 2026 and one for "Gym" on
  Thursday 8 October 2026 are then kept at a record place; and through a commitments screen opened at
  those places as of that Monday "Sick" is changed to end on Thursday 8 October 2026
- **THEN** it is refused as over a recorded day, naming "Gym" and Thursday 8 October 2026
- **AND** it lists "Sick", "Mon 5 Oct – Wed 7 Oct", as past

### Requirement: A change of days away keeps every stopped commitment they are over that stays picked, wherever it moves them

A change through a commitments screen SHALL keep over the changed days away every stopped commitment
they are over that stays picked, wherever it moves their first and last days, before its stop, across
it or wholly after it, and SHALL give one no longer picked back their days as a removal gives them
back. No change SHALL take a picked commitment out of days away, and none SHALL move the day a
stopped commitment was kept until. Days the changed days away cover after that day SHALL owe nothing,
as they owe nothing without them, and days on or before it that a change moves them back over SHALL
be hidden again.

#### Scenario: a stopped commitment in days away already past stays picked through a change, and unticked has their days back up to its stop

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over both through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened
  there as of Monday 12 October 2026; and through that screen "Flu" is changed to the name "Fever"
  over both, and then over "Run" alone
- **THEN** neither is refused
- **AND** after the first it lists "Fever" as past over "Gym" and "Run", and after the second over
  "Run" alone
- **AND** a day screen opened at that roster place and a record place where nothing has been kept, as
  of Friday 2 October 2026, holds one row, named "Gym"
- **AND** a roster store opened afterwards at that place answers with "Gym" when asked what it had not
  stopped keeping on Sunday 11 October 2026 and not on Monday 12 October 2026

#### Scenario: days away moved past the last day a stopped commitment was kept leave it stopped on the day it was

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over both through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened
  there as of Monday 5 October 2026; and "Flu" is changed to end on Wednesday 7 October 2026 through
  one opened there as of Monday 12 October 2026
- **THEN** it is not refused, and that screen lists "Flu" as past over "Gym" and "Run"
- **AND** a roster store opened afterwards at that place answers with "Gym" when asked what it had not
  stopped keeping on Sunday 4 October 2026 and not on Monday 5 October 2026, holds "Gym" due on none of
  Thursday 1 through Sunday 4 October 2026, and holds "Run" due on Thursday 8 October 2026 and not on
  Monday 5 October 2026

#### Scenario: a stopped commitment kept until the day before days away stays picked through a later change of them, owing no day after its stop

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over both through a commitments screen opened at that
  roster place as of Thursday 1 October 2026, and "Gym" is stopped through it, the stop confirmed; and
  through one opened there as of Monday 12 October 2026 "Flu" is changed to end on Wednesday 7 October
  2026, and then to the name "Fever", from Thursday 1 through Wednesday 7 October 2026, over both
- **THEN** neither is refused, and that screen lists "Fever" as past over "Gym" and "Run"
- **AND** a day screen opened at that roster place and a record place where nothing has been kept, as
  of Thursday 1 October 2026, holds no row
- **AND** a roster store opened afterwards at that place answers with "Gym" when asked what it had not
  stopped keeping on Wednesday 30 September 2026 and not on Thursday 1 October 2026

#### Scenario: days away over nothing but a commitment stopped the day after them are renamed, and moved earlier, still over it

- **WHEN** a commitment named "Gym", on a schedule listing all seven weekdays and kept from 1 January
  2026, is taken on at a roster place; days away named "Flu" from Thursday 1 through Saturday
  3 October 2026 are said over it through a commitments screen opened at that roster place as of
  Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened there as of Sunday
  4 October 2026; and through one opened there as of Monday 12 October 2026 "Flu" is changed to the
  name "Fever", from Thursday 1 through Saturday 3 October 2026, over "Gym", and then to run from
  Monday 28 September through Saturday 3 October 2026 over "Gym"
- **THEN** neither is refused, and that screen lists "Fever" as past, "Mon 28 Sep – Sat 3 Oct", over
  "Gym"
- **AND** a roster store opened afterwards at that place answers with "Gym" when asked what it had not
  stopped keeping on Saturday 3 October 2026 and not on Sunday 4 October 2026, and holds "Gym" due on
  Sunday 27 September 2026 and on none of Monday 28 September through Saturday 3 October 2026

#### Scenario: days away moved wholly past the last day a stopped commitment was kept keep it picked, and are not refused where it was all they were over

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 over both, and days away named "Cold" from Tuesday 1 through
  Wednesday 2 September 2026 over "Gym", are said through a commitments screen opened at that roster
  place as of Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened there
  as of Monday 5 October 2026; and through one opened there as of Monday 12 October 2026 "Cold" is
  changed to run from Tuesday 6 through Thursday 8 October 2026 over "Gym", and "Flu" to run from
  Friday 9 through Saturday 10 October 2026 over both
- **THEN** neither is refused
- **AND** that screen lists as past "Flu", "Fri 9 Oct – Sat 10 Oct", over "Gym" and "Run", and then
  "Cold", "Tue 6 Oct – Thu 8 Oct", over "Gym"
- **AND** a day screen opened at that roster place and a record place where nothing has been kept, as
  of Friday 2 October 2026, holds rows named "Gym" and "Run"
- **AND** a roster store opened afterwards at that place holds "Gym" due on Tuesday 1 and Wednesday
  2 September 2026, and answers with "Gym" when asked what it had not stopped keeping on Sunday
  4 October 2026 and not on Monday 5 October 2026

#### Scenario: a stopped commitment unticked from days away moved past its stop has their days back up to its stop and none after

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over both through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened
  there as of Monday 5 October 2026; and through one opened there as of Monday 12 October 2026 "Flu"
  is changed to end on Wednesday 7 October 2026, and then over "Run" alone
- **THEN** neither is refused, and that screen lists "Flu" as past over "Run" alone
- **AND** a day screen opened at that roster place and a record place where nothing has been kept, as
  of Thursday 1 October 2026, holds one row, named "Gym", and one opened as of Monday 5 October 2026
  holds no row
- **AND** a roster store opened afterwards at that place answers with "Gym" when asked what it had not
  stopped keeping on Sunday 4 October 2026 and not on Monday 5 October 2026

#### Scenario: days away moved past a stop and then wholly past it keep the stopped commitment picked and give it back its days up to its stop

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over both through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened
  there as of Monday 5 October 2026; and through one opened there as of Monday 12 October 2026 "Flu"
  is changed to end on Wednesday 7 October 2026, and then to run from Tuesday 6 through Thursday
  8 October 2026 over both
- **THEN** neither is refused, and that screen lists "Flu" as past, "Tue 6 Oct – Thu 8 Oct", over
  "Gym" and "Run"
- **AND** a day screen opened at that roster place and a record place where nothing has been kept, as
  of Thursday 1 October 2026, holds rows named "Gym" and "Run"
- **AND** a roster store opened afterwards at that place answers with "Gym" when asked what it had not
  stopped keeping on Sunday 4 October 2026 and not on Monday 5 October 2026

#### Scenario: days away moved past a stop and back again give the stopped commitment back its days up to its stop

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over both through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened
  there as of Monday 5 October 2026; and through one opened there as of Monday 12 October 2026 "Flu"
  is changed to end on Wednesday 7 October 2026, and then to end on Saturday 3 October 2026
- **THEN** neither is refused, and that screen lists "Flu" as past, "Thu 1 Oct – Sat 3 Oct", over
  "Gym" and "Run"
- **AND** a day screen opened at that roster place and a record place where nothing has been kept, as
  of Sunday 4 October 2026, holds rows named "Gym" and "Run"
- **AND** a roster store opened afterwards at that place answers with "Gym" when asked what it had not
  stopped keeping on Sunday 4 October 2026 and not on Monday 5 October 2026

#### Scenario: days away moved wholly past a stop and back again hide the stopped commitment's days again

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over both through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened
  there as of Monday 5 October 2026; and through one opened there as of Monday 12 October 2026 "Flu"
  is changed to run from Tuesday 6 through Thursday 8 October 2026 over both, and then back to run
  from Thursday 1 through Saturday 3 October 2026 over both
- **THEN** neither is refused, and that screen lists "Flu" as past, "Thu 1 Oct – Sat 3 Oct", over
  "Gym" and "Run"
- **AND** a day screen opened at that roster place and a record place where nothing has been kept, as
  of Friday 2 October 2026, holds no row
- **AND** a roster store opened afterwards at that place holds "Gym" due on Sunday 4 October 2026 and
  on none of Thursday 1 through Saturday 3 October 2026

#### Scenario: days away moved over a stopped commitment's days in one change or through days wholly past its stop leave it owing the same days

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at each of two roster places; at each, days away named
  "Flu" from Thursday 1 through Saturday 3 October 2026 are said over both through a commitments screen
  opened there as of Thursday 1 October 2026, and "Gym" is stopped, the stop confirmed, through one
  opened there as of Monday 5 October 2026; and through one opened there as of Monday 12 October 2026
  "Flu" is changed at the first to run from Friday 2 through Sunday 4 October 2026 over both, and at
  the second to run from Wednesday 7 through Thursday 8 October 2026 over both and then from Friday
  2 through Sunday 4 October 2026 over both
- **THEN** nothing is refused, and each screen lists "Flu" as past, "Fri 2 Oct – Sun 4 Oct", over
  "Gym" and "Run"
- **AND** a roster store opened afterwards at each place holds "Gym" due on Thursday 1 October 2026
  and on none of Friday 2 through Sunday 4 October 2026

### Requirement: Days away said, moved, unticked or removed leave every stop and take-up where it was made, and give back exactly the days they hid

Every stop and take-up of a commitment SHALL stay on the day it was made, whatever days away over it
are said, changed, unticked or removed, before or after it was made, and through whichever commitments
screen, opened as of whichever day. A removal confirmed, an untick, and a change no longer covering a
day SHALL give each commitment back exactly the days those days away hid from it, each owed only where
its own eras hold it and its rhythm is due. No day between a stop and its take-up, and no day after a
stop not taken up, SHALL be owed for any of them.

#### Scenario: days away over a commitment stopped the day after them, removed, give it back every day of them

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over both through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened
  there as of Sunday 4 October 2026; and "Flu" is removed, the removal confirmed, through one opened
  there as of Monday 12 October 2026
- **THEN** nothing is refused, and that screen lists no days away
- **AND** a day screen opened at that roster place and a record place where nothing has been kept, as
  of Friday 2 October 2026, holds rows named "Gym" and "Run"
- **AND** a roster store opened afterwards at that place answers with "Gym" when asked what it had not
  stopped keeping on Saturday 3 October 2026 and not on Sunday 4 October 2026

#### Scenario: days away moved past a stop and then removed give the stopped commitment back its days up to its stop and none after

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over both through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened
  there as of Monday 5 October 2026; and through one opened there as of Monday 12 October 2026 "Flu"
  is changed to end on Wednesday 7 October 2026, and then removed, the removal confirmed
- **THEN** neither is refused, and that screen lists no days away
- **AND** a day screen opened at that roster place and a record place where nothing has been kept, as
  of Sunday 4 October 2026, holds rows named "Gym" and "Run", and one opened as of Tuesday 6 October
  2026 holds one row, named "Run"
- **AND** a roster store opened afterwards at that place answers with "Gym" when asked what it had not
  stopped keeping on Sunday 4 October 2026 and not on Monday 5 October 2026

#### Scenario: a stopped commitment taken up again after days away moved past its stop owes, once they are removed, its days up to its stop and none before it was taken up again

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over both through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened
  there as of Monday 5 October 2026; and through one opened there as of Monday 12 October 2026 "Flu"
  is changed to end on Wednesday 7 October 2026, "Gym" is taken up again, and "Flu" is removed, the
  removal confirmed
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds "Gym" due on Sunday 4 and Monday
  12 October 2026, and on neither Monday 5 nor Sunday 11 October 2026

#### Scenario: a commitment taken up again after days away whose first day then moves past its stop and back owes, once they are removed, no day between its stop and its take-up

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over both through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened
  there as of Monday 5 October 2026; and through one opened there as of Monday 12 October 2026 "Flu"
  is changed to end on Wednesday 7 October 2026, "Gym" is taken up again, "Flu" is changed to begin
  on Tuesday 6 October 2026 and then to begin on Thursday 1 October 2026, and "Flu" is removed, the
  removal confirmed
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds "Gym" due on Sunday 4 and Monday
  12 October 2026, and on none of Monday 5, Tuesday 6, Wednesday 7 and Sunday 11 October 2026

#### Scenario: days away said over the days of a stop and take-up already made give the commitment back, once removed, no day between them

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; "Gym" is stopped, the stop confirmed,
  through a commitments screen opened at that roster place as of Monday 5 October 2026, and taken up
  again through one opened there as of Monday 12 October 2026; days away named "Sick" from Thursday
  1 through Wednesday 7 October 2026 are said through that screen over both; and "Sick" is removed
  through it, the removal confirmed
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds "Gym" due on Sunday 4 and Monday
  12 October 2026 and on none of Monday 5, Wednesday 7 and Sunday 11 October 2026, and "Run" due on
  Monday 5 October 2026

#### Scenario: days away moved to end before a stop made inside them, then removed, give the commitment back its days up to its stop and none after

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026; and through one opened there as of Friday 16 October
  2026 "Mallorca" is changed to end on Tuesday 13 October 2026 over both
- **THEN** it is not refused
- **AND** a roster store opened afterwards at that place holds "Gym" due on Wednesday 14 October 2026
  and on neither Tuesday 13 nor Thursday 15 October 2026
- **AND** once "Mallorca" is removed through that screen, the removal confirmed, one holds "Gym" due on
  Tuesday 13 and Wednesday 14 October 2026 and on none of Thursday 15 through Monday 19 October 2026

#### Scenario: a take-up after days away that a change then covers comes back to its own day when they move back

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over both through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; "Gym" is stopped, the stop confirmed, through one opened
  there as of Monday 5 October 2026, and taken up again through one opened there as of Thursday
  8 October 2026; and through one opened there as of Monday 12 October 2026 "Flu" is changed to end
  on Saturday 10 October 2026 over both, and then to end on Saturday 3 October 2026 over both
- **THEN** neither is refused
- **AND** after the first, a roster store opened at that place holds "Gym" due on Sunday 11 October
  2026 and on neither Thursday 8 nor Saturday 10 October 2026
- **AND** after the second, one holds "Gym" due on Sunday 4, Thursday 8 and Saturday 10 October 2026
  and on neither Monday 5 nor Wednesday 7 October 2026

#### Scenario: days away said, moved and removed over the days of a stop leave the commitment owing none of them

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; "Run" is stopped, the stop confirmed,
  through a commitments screen opened at that roster place as of Friday 16 October 2026, and taken up
  again through one opened there as of Wednesday 28 October 2026; through that Wednesday screen, days
  away named "A" from Monday 12 through Sunday 18 October 2026 are said over "Run", and days away named
  "B" on Saturday 24 October 2026 over "Gym" and "Run"; "B" is removed through it, the removal
  confirmed; and "A" is changed through it to run from Tuesday 20 through Monday 26 October 2026 over
  "Run", then back to run from Monday 12 through Sunday 18 October 2026 over "Run", and is then removed,
  the removal confirmed
- **THEN** nothing is refused
- **AND** once "B" is removed, a roster store opened at that place holds "Run" due on none of Friday 16
  through Tuesday 27 October 2026, Saturday 24 October 2026 included, and "Gym" due on Saturday
  24 October 2026
- **AND** after the last removal, one holds "Run" due on Thursday 15 and Wednesday 28 October 2026 and
  on none of Friday 16 through Tuesday 27 October 2026

#### Scenario: a stop undone through a screen opened as of an earlier day leaves the days away over the commitment hiding their days

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026; and through one opened there as of Monday 12 October
  2026 "Gym" is taken up again, and "Mallorca" is changed to run from Tuesday 20 through Sunday
  25 October 2026 and then back to run from Tuesday 13 through Sunday 18 October 2026
- **THEN** nothing is refused, and that screen keeps "Gym" and lists "Mallorca" over "Gym" and "Run"
- **AND** before "Mallorca" is changed, a roster store opened at that place holds "Gym" due on Monday 12
  and Monday 19 October 2026 and on none of Tuesday 13 through Sunday 18 October 2026, and after both
  changes one holds it so again

#### Scenario: a stop made through a screen opened as of a day before the commitment's take-up leaves days away giving back only its days before the stop

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026, and taken up again through one opened there as of
  Saturday 17 October 2026; "Gym" is stopped again, the stop confirmed, through one opened there as of
  Friday 16 October 2026; and through that Friday screen "Mallorca" is changed to end on Sunday
  25 October 2026, then back to end on Sunday 18 October 2026, and is then removed, the removal
  confirmed
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds "Gym" due on Tuesday 13 and Wednesday
  14 October 2026 and on none of Friday 16 through Monday 26 October 2026, and "Run" due on every day
  of those

### Requirement: A commitments screen takes a commitment up again inside days away over it on the day it is handed, its days hidden until the day after them

A commitments screen asked to take up again a stopped commitment on a day inside days away over it
SHALL take it up on that day as on any other, on the rhythm, range and target it had, and those days
away SHALL stay over it, hiding its days through their last day. No later change, untick or removal
of those days away SHALL move that take-up. Days away changed to end before it SHALL leave every day
between its stop and its take-up owing nothing, and days given back on or after it SHALL be owed on
the era it began.

#### Scenario: a commitment taken up again inside days away over it is taken up on the day it is handed, its days hidden until the day after them

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026; and "Gym" is taken up again through one opened there as
  of Friday 16 October 2026
- **THEN** nothing is refused, that screen keeps "Gym", and it lists "Mallorca" over "Gym" and "Run"
- **AND** a roster store opened afterwards at that place holds "Gym" due on Monday 19 October 2026 and
  on none of Friday 16, Saturday 17 and Sunday 18 October 2026
- **AND** once "Mallorca" is removed through that screen, the removal confirmed, one holds "Gym" due on
  Tuesday 13, Wednesday 14, Friday 16 and Monday 19 October 2026, and not on Thursday 15 October 2026

#### Scenario: a commitment taken up again inside days away stays picked through a later change moving their first day past its stop

- **WHEN** commitments named "Gym", "Run" and "Yoga", each on a schedule listing all seven weekdays and
  kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from Tuesday 13
  through Sunday 18 October 2026 over "Gym" and "Run", and days away named "Lisbon" over those days
  over "Yoga" alone, are said through a commitments screen opened at that roster place as of Monday
  12 October 2026; "Gym" and "Yoga" are stopped, each stop confirmed, through one opened there as of
  Thursday 15 October 2026; and through one opened there as of Friday 16 October 2026 "Gym" and
  "Yoga" are taken up again, "Mallorca" is changed to run from Saturday 17 through Sunday 18 October
  2026 over "Gym" and "Run", and "Lisbon" is changed to those days over "Yoga"
- **THEN** nothing is refused, and that screen lists "Mallorca", "Sat 17 Oct – Sun 18 Oct", over "Gym"
  and "Run", and "Lisbon", "Sat 17 Oct – Sun 18 Oct", over "Yoga"
- **AND** a roster store opened afterwards at that place holds "Gym" and "Yoga" each due on Tuesday 13,
  Wednesday 14, Friday 16 and Monday 19 October 2026, and on none of Thursday 15, Saturday 17 and
  Sunday 18 October 2026

#### Scenario: days away whose first day moved past the stop of a commitment taken up again inside them, removed, leave it owing no day between its stop and its take-up

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026; and through one opened there as of Friday 16 October
  2026 "Gym" is taken up again, "Mallorca" is changed to run from Saturday 17 through Sunday
  18 October 2026 over both, and "Mallorca" is removed, the removal confirmed
- **THEN** nothing is refused, and that screen lists no days away
- **AND** a roster store opened afterwards at that place holds "Gym" due on Tuesday 13, Wednesday 14,
  Friday 16 and Monday 19 October 2026 and not on Thursday 15 October 2026, and "Run" due on Thursday
  15 and Saturday 17 October 2026

#### Scenario: days away whose first day moved past the stop of a commitment taken up again inside them, moved back over it and removed, leave it owing no day between its stop and its take-up

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026; and through one opened there as of Friday 16 October
  2026 "Gym" is taken up again, "Mallorca" is changed to run from Saturday 17 through Sunday
  18 October 2026 over both, then to begin on Thursday 15 October 2026, and is then removed, the
  removal confirmed
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds "Gym" due on Tuesday 13, Wednesday 14,
  Friday 16 and Monday 19 October 2026, and not on Thursday 15 October 2026

#### Scenario: days away moved to end before a take-up made inside them leave the days between its stop and its take-up owing nothing

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Wednesday 14 October 2026, and taken up again through one opened there as of
  Saturday 17 October 2026; and through that Saturday screen "Mallorca" is changed to end on Thursday
  15 October 2026, and then to end on Tuesday 20 October 2026
- **THEN** neither is refused
- **AND** after the first, a roster store opened at that place holds "Gym" due on Saturday 17 and Sunday
  18 October 2026 and on none of Wednesday 14, Thursday 15 and Friday 16 October 2026, and "Run" due on
  Friday 16 October 2026
- **AND** after the second, one holds "Gym" due on Wednesday 21 October 2026 and on none of Saturday 17
  through Tuesday 20 October 2026

#### Scenario: days away moved past a later stop of a commitment taken up again inside them, and back again, give it back the days between its take-up and that stop

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026; through one opened there as of Friday 16 October 2026
  "Gym" is taken up again and "Mallorca" is changed to run from Saturday 17 through Sunday 18 October
  2026 over both; "Gym" is stopped again, the stop confirmed, through one opened there as of Sunday
  25 October 2026; and through one opened there as of Monday 26 October 2026 "Mallorca" is changed to
  end on Friday 30 October 2026 over both, and then to end on Sunday 18 October 2026 over both
- **THEN** neither change is refused
- **AND** after the first, a roster store opened at that place holds "Gym" due on Wednesday 14 and
  Friday 16 October 2026 and on none of Saturday 17, Monday 19 and Saturday 24 October 2026
- **AND** after the second, that screen lists "Mallorca" as past over "Gym" and "Run", and one holds
  "Gym" due on Wednesday 14, Friday 16, Monday 19 and Saturday 24 October 2026 and on none of Thursday
  15, Sunday 18 and Sunday 25 October 2026

#### Scenario: days away renamed leave the take-up of a commitment taken up again inside them where it was

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026; and through one opened there as of Friday 16 October
  2026 "Gym" is taken up again and "Mallorca" is changed to the name "Majorca", from Tuesday 13
  through Sunday 18 October 2026, over both
- **THEN** nothing is refused, and that screen lists "Majorca" over "Gym" and "Run"
- **AND** a roster store opened afterwards at that place holds "Gym" due on Monday 19 October 2026 and
  on none of Tuesday 13 through Sunday 18 October 2026

#### Scenario: a commitment taken up again inside days away and then unticked from them owes its days up to its stop and from its take-up

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026; and through one opened there as of Friday 16 October
  2026 "Gym" is taken up again and "Mallorca" is changed over "Run" alone
- **THEN** nothing is refused, and that screen lists "Mallorca" over "Run" alone
- **AND** a roster store opened afterwards at that place holds "Gym" due on Tuesday 13, Wednesday 14,
  Friday 16 and Monday 19 October 2026, and not on Thursday 15 October 2026

#### Scenario: days away moved to end before the stop of a commitment taken up again inside them leave its take-up on the day it was made

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026; and through one opened there as of Friday 16 October
  2026 "Gym" is taken up again and "Mallorca" is changed to end on Tuesday 13 October 2026 over both
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds "Gym" due on Wednesday 14, Friday 16 and
  Monday 19 October 2026, and on neither Tuesday 13 nor Thursday 15 October 2026

#### Scenario: days away moved off a stop and take-up made inside them, and back over them, leave both where they were made

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026; and through one opened there as of Friday 16 October
  2026 "Gym" is taken up again, "Mallorca" is changed to run from Monday 5 through Saturday 10 October
  2026 over both, then to run from Tuesday 13 through Sunday 18 October 2026 over both, and then to
  end on Tuesday 20 October 2026 over both
- **THEN** nothing is refused
- **AND** after the first change, a roster store opened at that place holds "Gym" due on Sunday 11,
  Wednesday 14, Friday 16 and Monday 19 October 2026, and on none of Monday 5, Saturday 10 and
  Thursday 15 October 2026
- **AND** after the third, one holds "Gym" due on Wednesday 21 October 2026 and on none of Thursday
  15 through Tuesday 20 October 2026
- **AND** once "Mallorca" is removed through that Friday screen, the removal confirmed, one holds "Gym"
  due on Tuesday 13, Wednesday 14, Friday 16 and Wednesday 21 October 2026, and not on Thursday
  15 October 2026

#### Scenario: days away moved past the take-up of a commitment taken up again inside them leave it owing the same days whether moved in one change or two

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at each of two roster places; at each, days away named
  "Mallorca" from Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments
  screen opened there as of Monday 12 October 2026, "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026, and "Gym" is taken up again through one opened there as
  of Friday 16 October 2026; and through that Friday screen "Mallorca" is changed at the first to run
  from Tuesday 20 through Sunday 25 October 2026 over both, and at the second to end on Sunday
  25 October 2026 over both and then to begin on Tuesday 20 October 2026 over both
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at each place holds "Gym" due on Tuesday 13, Wednesday 14,
  Friday 16, Monday 19 and Monday 26 October 2026, and on none of Thursday 15 and Tuesday 20 through
  Sunday 25 October 2026

### Requirement: Every roster a commitments screen keeps is one a roster store reads

Every roster a commitments screen keeps at its roster place SHALL be read without error by a roster
store opened there afterwards, whatever sequence of days away said, changed or removed, commitments
stopped, taken up again, changed or deleted, and copies restored, through commitments screens opened
as of any days, made it. No stop, take-up or change of a commitment confirmed through a commitments
screen SHALL be refused for days away over it.

#### Scenario: a commitment stopped, taken up again and stopped again around days away over it leaves a roster a roster store reads, and stays over them through a later change

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at each of three roster places; at the first, days away
  named "Mallorca" from Tuesday 13 through Sunday 18 October 2026 are said over both through a
  commitments screen opened there as of Monday 12 October 2026, "Gym" is stopped, the stop confirmed,
  through one opened there as of Thursday 15 October 2026, "Gym" is taken up again and "Mallorca" is
  changed to run from Saturday 17 through Sunday 18 October 2026 over both through one opened there as
  of Friday 16 October 2026, and "Gym" is stopped, the stop confirmed, through one opened there as of
  Sunday 25 October 2026; at the second, days away named "Flu" from Thursday 1 through Saturday
  3 October 2026 are said over both through one opened there as of Thursday 1 October 2026, "Gym" is
  stopped, the stop confirmed, through one opened there as of Monday 5 October 2026, "Flu" is changed
  to end on Wednesday 7 October 2026, "Gym" is taken up again and "Flu" is changed to begin on Tuesday
  6 October 2026 through one opened there as of Monday 12 October 2026, and "Gym" is stopped, the stop
  confirmed, through one opened there as of Tuesday 20 October 2026; and at the third, "Mallorca" is
  said as at the first, and "Gym" is stopped, the stop confirmed, taken up again, and stopped again,
  the stop confirmed, through one opened there as of Thursday 15 October 2026
- **THEN** nothing is refused, and a roster store opened at each place afterwards opens without error
- **AND** a commitments screen opened at the first as of Monday 26 October 2026 lists "Mallorca" as
  past over "Gym" and "Run", and "Gym" as stopped; and "Mallorca" changed through it to the name
  "Majorca", from Saturday 17 through Sunday 18 October 2026, over both, is not refused and is listed
  over "Gym" and "Run"
- **AND** once "Mallorca" is removed at the third through that Thursday screen, the removal
  confirmed, a roster store opened there holds "Gym" due on Tuesday 13 and Wednesday 14 October 2026
  and on neither Thursday 15 nor Monday 19 October 2026

### Requirement: A commitments screen refuses days away ending before they begin, over nothing, or clashing with what it holds, and keeps nothing of them

A commitments screen SHALL refuse days away whose last day is before their first, or that are over no
commitment. It SHALL refuse days away over a
commitment other days away it holds are over on a shared day, naming those, and SHALL NOT refuse days
away sharing days with others over no commitment in common. It SHALL refuse days away over a
commitment kept from their first day or later, or holding a shift with a day among theirs, naming that
commitment. Days away it cannot keep at the roster place, or asked of it while it cannot read its
roster, SHALL be refused as a roster that could not be written. A refusal SHALL keep nothing and leave
its lists as they were. Asked over a commitment it does not keep, it SHALL do nothing and say
nothing.

#### Scenario: days away ending before they begin, or over nothing, are refused and keep nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 12 October 2026; the content at that place is read; and days away from Wednesday 14 through
  Tuesday 13 October 2026 over "Gym", and from Tuesday 13 through Sunday 18 October 2026 over
  nothing, are said through it
- **THEN** the first is refused as a last day before the first and the second as days away over
  nothing
- **AND** it lists no days away, and the content at that place is byte-for-byte what was read

#### Scenario: days away over a commitment other days away are over on a shared day are refused, naming those days away

- **WHEN** commitments named "Gym", "Run" and "Creatine" on schedules listing all seven weekdays,
  kept from 1 January 2026, are taken on at a roster place; a commitments screen is opened at that
  roster place as of Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through
  Sunday 18 October 2026 are said through it over "Gym" and "Run"; and days away from Saturday 17
  through Tuesday 20 October 2026 are said through it over "Run" and "Creatine"
- **THEN** they are refused as overlapping days away, naming "Mallorca"
- **AND** the same days said over "Creatine" alone are not refused, nor are days away from Monday 19
  through Tuesday 20 October 2026 said over "Gym"

#### Scenario: days away over a commitment kept from their first day or later are refused, naming it

- **WHEN** a commitment named "Yoga" kept from Wednesday 14 October 2026 and one named "Pilates" kept
  from Tuesday 13 October 2026, both on schedules listing all seven weekdays, are taken on at a
  roster place; a commitments screen is opened at that roster place as of Monday 12 October 2026; and
  days away from Tuesday 13 through Sunday 18 October 2026 are said through it over "Yoga", and then
  over "Pilates"
- **THEN** the first is refused as over a commitment kept from a later day, naming "Yoga", and the
  second likewise, naming "Pilates"
- **AND** it lists no days away

#### Scenario: days away over a commitment with a shift on one of their days are refused, naming it

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; its due day on Monday 12 October 2026 is shifted
  there to Tuesday 13 October 2026; a commitments screen is opened at that roster place as of Monday
  12 October 2026; and days away from Tuesday 13 through Sunday 18 October 2026 are said through it
  over "Gym"
- **THEN** they are refused as over a commitment with a shift on one of their days, naming "Gym"
- **AND** days away from Wednesday 14 through Sunday 18 October 2026 said over "Gym" are not refused

#### Scenario: days away a commitments screen cannot keep at its roster place are refused

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 12 October 2026; what is at that place is then made impossible to write; and days away from
  Tuesday 13 through Sunday 18 October 2026 are said through it over "Gym"
- **THEN** they are refused as a roster that could not be written, and it lists no days away
- **AND** a commitments screen opened as of that day at a roster place holding a run of bytes that is
  not what a roster is written as refuses days away said through it the same way

#### Scenario: a commitments screen asked to say days away over a commitment it does not keep does nothing

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place, and "Run" is stopped there as of
  Sunday 11 October 2026; a commitments screen is opened at that roster place as of Monday 12 October
  2026; and days away from Tuesday 13 through Sunday 18 October 2026 are said through it over "Gym"
  and "Run"
- **THEN** nothing is refused and it lists no days away
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened

### Requirement: A commitments screen lists every days away, those not over earliest first and past ones apart, latest first

A commitments screen SHALL list every days away its roster holds, in two lists. The first SHALL hold
those whose last day is the day it was handed or a later one, in the order of their first days, days
away sharing a first day in the order they were said; the second, apart from them, those whose last
day has passed, by first day latest first, days away sharing a first day the last said first. Each SHALL say its name, or "Away" where it has none; its days in words, each as its weekday, its day and its
month's three letters, "Tue 13 Oct – Sun 18 Oct", one day said once, "Tue 20 Oct"; and the
commitments it is over, under the names they now carry, in the order the roster holds them. A
commitments screen that cannot read its roster SHALL list none.

#### Scenario: a commitments screen lists days away by name or Away, with their days in words and their commitments, earliest first

- **WHEN** commitments named "Gym", "Run" and "Creatine" on schedules listing all seven weekdays,
  kept from 1 January 2026, are taken on at a roster place; a commitments screen is opened at that
  roster place as of Monday 12 October 2026; days away with no name from Tuesday 20 through Tuesday
  20 October 2026 over "Creatine", then days away named "Mallorca" from Tuesday 13 through Sunday
  18 October 2026 over "Run" and "Gym", then days away named "Lisbon" from Tuesday 13 through
  Wednesday 14 October 2026 over "Creatine" are said through it; and "Gym" is renamed through it
  "Gym 🏋️"
- **THEN** it lists three days away: "Mallorca", "Tue 13 Oct – Sun 18 Oct", over "Gym 🏋️" and "Run";
  then "Lisbon", "Tue 13 Oct – Wed 14 Oct", over "Creatine"; then "Away", "Tue 20 Oct", over
  "Creatine"
- **AND** it lists none as past

#### Scenario: days away move to the past list once their last day has passed, latest first, and stay at the roster place

- **WHEN** commitments named "Gym" and "Creatine" on schedules listing all seven weekdays, kept from
  1 January 2026, are taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October
  2026 over "Gym" and days away from Tuesday 20 through Tuesday 20 October 2026 over "Creatine" are
  said through it; and the app is shown again as of Sunday 18 October 2026
- **THEN** it lists both, and none as past
- **AND** shown again as of Monday 19 October 2026 it lists the one of Tuesday 20 October 2026 alone,
  and "Mallorca" as past
- **AND** shown again as of Wednesday 21 October 2026, and days away named "Flu" from Tuesday 13
  through Wednesday 14 October 2026 then said through it over "Creatine", it lists none, and as past
  "Away", "Flu" and "Mallorca" in that order
- **AND** a roster store opened afterwards at that place holds all three days away

#### Scenario: a commitments screen that cannot read its roster lists no days away

- **WHEN** a commitments screen is opened as of Monday 12 October 2026 at a roster place holding a run
  of bytes that is not what a roster is written as
- **THEN** it lists no days away, none as past, and says the roster could not be read

### Requirement: A commitments screen asks before it removes days away, offers removing any it lists, and removes them as though they had never been said

A commitments screen SHALL offer removing every days away it lists, and remove them only once asked
and confirmed. Being asked SHALL change nothing but hold which days away await removal, replacing any
change awaiting confirmation; being asked to stop or delete a commitment SHALL leave none awaiting
removal. A cancel, and an ask about days away it does not list, SHALL change nothing. A confirmed
removal SHALL be kept at the roster place before the list says so, leaving each commitment they were
over as though never said: past days and a day holding a record included, an every-N-days count
running on through their days, and every stop, take-up and change standing on its own day. A removal
SHALL be refused, still listed, as a roster that could not be written where the roster place cannot
keep it, and where it would leave a recorded day not due.

#### Scenario: asking to remove days away changes nothing until it is confirmed, and a cancel changes nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October 2026
  are said through it over "Gym"; the content at that place is read; and it is asked to remove them
- **THEN** it offers removing them, "Mallorca" awaits removal, and it still lists "Mallorca"
- **AND** once the removal is cancelled nothing awaits removal, it still lists "Mallorca", and the
  content at that place is byte-for-byte what was read

#### Scenario: days away removed before they begin leave their commitments as though never said

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, and one named "Nails" on a schedule of every 4 days starting on Thursday 1 October 2026, kept
  from that day, are taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October
  2026 are said through it over both; and it is asked to remove them and the removal is confirmed
- **THEN** nothing is refused and it lists no days away
- **AND** a roster store opened afterwards at that place holds "Gym" due on Thursday 15 October 2026,
  and "Nails" due on Tuesday 13, Saturday 17 and Wednesday 21 October 2026 and not on Monday 19
  October 2026

#### Scenario: days away under way or past are offered for removal, and removed leave their days owed again and open to a record

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; a commitments screen is opened at that
  roster place and a record place where nothing has been kept, as of Monday 12 October 2026; days away
  from Monday 12 through Wednesday 14 October 2026 over "Gym", and days away named "Sick" from Monday
  5 through Wednesday 7 October 2026 over "Run", are said through it; and each is asked to be removed
  through it and the removal confirmed
- **THEN** it offers removing both before either is asked, neither removal is refused, and it lists
  no days away
- **AND** asked again to remove the first, nothing awaits removal
- **AND** a day screen opened at those places as of Tuesday 6 October 2026 holds rows named "Gym" and
  "Run", neither saying it is kept, and the row named "Run" ticked there is kept at the record place;
  one opened as of Monday 12 October 2026 holds both

#### Scenario: days away begun on a first day a commitment was kept through are removed whole

- **WHEN** a commitment named "Creatine" and one named "Magnesium", both on schedules listing all
  seven weekdays and kept from 1 January 2026, are taken on at a roster place; a tick for "Creatine"
  on Monday 12 October 2026 is kept at a record place; days away from that Monday through Wednesday
  14 October 2026 are said over both through a commitments screen opened at those places as of that
  Monday; and they are removed, the removal confirmed, through one opened there as of Tuesday
  13 October 2026
- **THEN** nothing is refused and it lists no days away
- **AND** a roster store opened afterwards at that place holds "Creatine" and "Magnesium" each due on
  Tuesday 13 and Wednesday 14 October 2026
- **AND** a day screen opened at those places as of Monday 12 October 2026 holds rows named "Creatine",
  saying it is kept, and "Magnesium"

#### Scenario: a commitments screen awaits one removal, stop or deletion at a time

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; a commitments screen is opened at that
  roster place as of Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday
  18 October 2026 are said through it over "Gym"; it is asked to stop keeping "Run"; and it is then
  asked to remove "Mallorca"
- **THEN** "Mallorca" awaits removal and nothing awaits confirmation of a stop
- **AND** once it is asked to delete "Run", nothing awaits removal and "Run" awaits deletion

#### Scenario: days away removed beside other days away over the same commitment leave the other's gap where it was

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October 2026
  and days away named "Lisbon" from Monday 19 through Wednesday 21 October 2026 are said through it
  over "Gym"; and "Mallorca" is removed through it, the removal confirmed
- **THEN** it lists "Lisbon" alone
- **AND** a roster store opened afterwards at that place holds "Gym" due on Thursday 15 and Thursday
  22 October 2026, and not on Monday 19 or Wednesday 21 October 2026

#### Scenario: days away removed after a change of rhythm leave that change standing from the day it was made

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place
  as of Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October
  2026 are said through it over "Gym"; "Gym" is changed through it to a schedule listing all seven
  weekdays; and "Mallorca" is removed through it, the removal confirmed
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds "Gym" due on every day from Monday
  12 October 2026 on, Tuesday 13 and Thursday 15 October 2026 included, and due on Saturday 10 and
  not on Friday 9 October 2026

#### Scenario: a removal a commitments screen cannot keep at its roster place is refused and the days away stay listed

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October 2026
  are said through it over "Gym"; what is at that place is then made impossible to write; and
  "Mallorca" is removed through it, the removal confirmed
- **THEN** it is refused as a roster that could not be written
- **AND** it still lists "Mallorca"

### Requirement: A stop through a commitments screen takes a commitment out of days away not begun and leaves it in those begun, a deletion out of every days away, and days away left over none go

A stop confirmed through a commitments screen SHALL take the commitment out of every days away it is
over whose first day is after the day the screen was handed. Days away begun, under way or past, SHALL
keep it, and the stop SHALL be kept on the day it was made, as on any other day. A deletion confirmed
through it SHALL take the commitment out of every days away it is over, those whose last day has
passed included. Days away a stop or a deletion leaves over no commitment SHALL go from the roster.
What a stop or a deletion does to days away SHALL be kept at the roster place with it, before either
list says so.

#### Scenario: a commitment stopped before its days away begin leaves them, and they stay over the others

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; a commitments screen is opened at that
  roster place as of Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday
  18 October 2026 are said through it over both; and "Gym" is stopped through it, the stop confirmed
- **THEN** nothing is refused
- **AND** it lists "Mallorca" over "Run" alone
- **AND** what it has stopped is one entry, named "Gym", and a roster store opened afterwards at that
  place answers with "Gym" when asked what it had not stopped keeping on Sunday 11 October 2026 and
  not on Monday 12 October 2026

#### Scenario: a commitment stopped while its days away are under way stays in them, stopped on the day it was made

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened
  at that roster place as of Monday 12 October 2026; and "Gym" is stopped, the stop confirmed, through
  a commitments screen opened there as of Thursday 15 October 2026
- **THEN** nothing is refused, and that screen lists "Mallorca" over "Gym" and "Run"
- **AND** a roster store opened afterwards at that place answers with "Gym" when asked what it had not
  stopped keeping on Wednesday 14 October 2026 and not on Thursday 15 October 2026, and holds "Gym" due
  on none of Tuesday 13 through Monday 19 October 2026
- **AND** once "Mallorca" is removed through that screen, the removal confirmed, one holds "Gym" due on
  Tuesday 13 and Wednesday 14 October 2026 and not on Thursday 15 October 2026

#### Scenario: days away a stop leaves over no commitment go from the roster

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place as of
  Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday 18 October 2026
  are said through it over "Gym"; and "Gym" is stopped through it, the stop confirmed
- **THEN** it lists no days away
- **AND** a roster store opened afterwards at that place holds no days away

#### Scenario: a deletion takes a commitment out of its days away, past ones included, and days away left over none go

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Flu" from Thursday
  1 through Saturday 3 October 2026 are said over "Gym" through a commitments screen opened at that
  roster place as of Thursday 1 October 2026; days away named "Mallorca" from Tuesday 13 through
  Sunday 18 October 2026 are said over both through one opened there as of Monday 12 October 2026;
  and "Gym" is deleted through that second screen, its name typed back
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds one days away, "Mallorca", over "Run"

#### Scenario: a stopped commitment stays in days away already past

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; days away named "Flu" from Thursday 1 through Saturday
  3 October 2026 are said over "Gym" through a commitments screen opened at that roster place as of
  Thursday 1 October 2026; and "Gym" is stopped, the stop confirmed, through one opened there as of
  Monday 12 October 2026
- **THEN** nothing is refused
- **AND** a roster store opened afterwards at that place holds one days away, "Flu", over "Gym"

### Requirement: A roster reads a commitment's due days and free days for a shift as days away over it leave them

For every shift a roster is asked for, whatever the rhythm, a commitment's due days and free days
SHALL be those its eras give once days away over it are laid over them, as *Days away hide the days
they are over from each commitment they are over, and leave its eras as they are* says: a day those
days away hide SHALL be neither a due day nor a free day, and an every-N-days era SHALL be counted
again from the day after them. A shift asked from or onto a day so read as neither SHALL be refused,
changing nothing. An every-N-days due day before days away SHALL be shifted onto none of their days
nor the first due day after them, and that first due day back onto no day before the day after them.

#### Scenario: a roster refuses to shift a weekday-set due day onto, or from, a day days away hide

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; days away from Tuesday 13 through Sunday 18 October
  2026 are said over it through a commitments screen opened at that roster place as of Monday
  12 October 2026; and a roster store opened afterwards at that place is asked to shift its due day on
  Monday 12 October 2026 to Tuesday 13 October 2026, its day Wednesday 14 October 2026 to Tuesday
  13 October 2026, and its due day on Saturday 10 October 2026 to Sunday 11 October 2026
- **THEN** it refuses the first two and shifts the third
- **AND** the commitment it holds is due on Monday 12 and Sunday 11 October 2026 and not on Saturday
  10 October 2026

#### Scenario: a roster shifts an every-N-days due day after days away on the count begun again the day after them

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 1 October
  2026, kept from that day, is taken on at a roster place; days away from Tuesday 20 through Sunday
  25 October 2026 are said over it through a commitments screen opened at that roster place as of
  Monday 12 October 2026; and a roster store opened afterwards at that place is asked to shift its day
  Thursday 29 October 2026 to Wednesday 28 October 2026, and then its due day on Friday 30 October
  2026 to Saturday 31 October 2026
- **THEN** it refuses the first and shifts the second
- **AND** the commitment it holds is due on Monday 26 and Saturday 31 October and Wednesday 4 November
  2026, and on none of Thursday 29 and Friday 30 October and Tuesday 3 November 2026

#### Scenario: a roster refuses to shift an every-N-days due day across days away, or onto the first due day of the count begun again after them

- **WHEN** a commitment named "Nails" on a schedule of every 4 days starting on Thursday 1 October
  2026, kept from that day, is taken on at a roster place; days away from Sunday 11 through Monday
  12 October 2026 are said over it through a commitments screen opened at that roster place as of
  Thursday 1 October 2026; and a roster store opened afterwards at that place is asked to shift its due
  day on Friday 9 October 2026 to Tuesday 13 October 2026, and to Sunday 11 October 2026, its due day
  on Tuesday 13 October 2026 to Saturday 10 October 2026, and then its due day on Friday 9 October
  2026 to Saturday 10 October 2026
- **THEN** it refuses the first three and shifts the fourth
- **AND** the commitment it holds is due on Saturday 10, Tuesday 13 and Saturday 17 October 2026, and
  on none of Friday 9, Sunday 11 and Wednesday 14 October 2026

#### Scenario: a roster refuses to shift a weekday-set day a shift put a due day on onto a day days away hide

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; days away from Friday 16 through Friday 16 October
  2026 are said over it through a commitments screen opened at that roster place as of Monday
  12 October 2026; and a roster store opened afterwards at that place is asked to shift its due day on
  Monday 12 October 2026 to Tuesday 13 October 2026, then Tuesday 13 October 2026 to Friday 16 October
  2026, and then Tuesday 13 October 2026 to Thursday 15 October 2026
- **THEN** it shifts the first, refuses the second and shifts the third
- **AND** the commitment it holds is due on Wednesday 14, Thursday 15 and Saturday 17 October 2026, and
  on none of Monday 12, Tuesday 13 and Friday 16 October 2026

### Requirement: A roster store reads a roster kept while days away cut gaps into eras with those eras as written

A roster store SHALL read a roster written in the form before days away were laid over eras with
every era of every commitment exactly as written and its days away laid over them, as over any eras.
A gap such days away cut SHALL be read as the stop and take-up it is written as, and removing or
changing those days away SHALL NOT give back its days. Reading it MUST NOT change what is at its
place, and the next roster written there SHALL be in the form written now.

#### Scenario: a roster kept while days away cut gaps into eras is read with those eras as written, and removing those days away gives back none of their days

- **WHEN** a roster store is opened at a place holding a roster written in the form used before days
  away were laid over eras, whose one commitment is named "Gym", on a schedule listing all seven
  weekdays, kept from 1 January 2026 until Monday 12 October 2026 and again from Monday 19 October
  2026, and whose one days away, named "Mallorca", run from Tuesday 13 through Sunday 18 October 2026
  over "Gym"
- **THEN** it opens without error, holding two eras of "Gym" and "Mallorca" over it, and the content at
  that place is byte-for-byte what it was before the store was opened
- **AND** once "Mallorca" is removed through a commitments screen opened there as of Monday 12 October
  2026, the removal confirmed, a roster store opened there holds "Gym" due on Monday 12 and Monday
  19 October 2026 and on none of Tuesday 13 through Sunday 18 October 2026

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

### Requirement: A roster tells a shift a keeping made from one a person made, and lets it take a due day from the day another shift put it on

A roster SHALL hold, of every shift of a commitment, whether a keeping made it or a person did. It
SHALL make a keeping's shift only of a commitment it holds, from the day waiting on the date it is
handed onto that date, as `day-screen` says which day waits, and SHALL refuse every other, changing
nothing. A keeping's shift from a day another shift put a due day on SHALL stand beside that shift,
leaving it as it was.

A keeping's shift SHALL answer which days are due as any other shift does. A new name, category, set
of usual amounts, range, target or rhythm, a stop and a taking up again SHALL each leave it a
keeping's. Shifted again by a person it SHALL be a shift a person made.

#### Scenario: a keeping's shift is still one once its commitment is renamed and put under another category

- **WHEN** a day screen is opened as of Thursday 10 September 2026, at places where nothing has been
  kept, of a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day; its one row is ticked; a commitments screen opened at the same
  places as of that day names it "Lenses" and puts it under the category "Care"; the day screen is
  returned to; and its one row is ticked again
- **THEN** the row it then holds is named "Lenses", is waiting and says "since Tue 8 Sep"

#### Scenario: a roster makes a keeping's shift only from the day waiting on the date it is handed

- **WHEN** a roster holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, and one named "Gym" on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, and is asked, against a history that has
  taken no record, to move the day waiting of "Contact lenses" to Tuesday 22 September 2026, a day
  it is due on, that of "Gym" to Thursday 10 September 2026, and that of a commitment it does not
  hold to that same day
- **THEN** it refuses all three, and holds no shift
- **AND** it refuses to move the day waiting of "Contact lenses" to Thursday 10 September 2026
  against a history holding a tick for it on Tuesday 8 September 2026
- **AND** against the history that has taken no record it moves it there, and "Contact lenses" is
  then due on Thursday 10 and Thursday 24 September 2026 and on neither Tuesday 8 nor Tuesday 22
  September 2026

### Requirement: A roster store keeps which shifts a keeping made, and reads a roster written before it said so as holding none

A roster store SHALL keep beside every shift whether a keeping made it, alike on every era of the
commitment, across the app being closed and opened again, and SHALL say so of every shift, one a
person made included, in every form written since. A roster in an earlier form SHALL be read with
every shift standing and none a keeping's, and what is at its place SHALL stay byte-for-byte as it
was until a change is kept.

A roster store saying it where its form does not, leaving it unsaid where its form does, or whose
eras of one commitment disagree about one shift SHALL be refused as holding something that could not
be a roster, rather than as a later form, and SHALL leave the content at its place byte-for-byte as
it was.

#### Scenario: a roster store opened again tells a keeping's shift from one a person made

- **WHEN** a roster store is opened at a roster place where nothing has been kept; a commitment
  named "Nails" on a schedule of every 4 days starting on Thursday 6 August 2026, kept from that
  day, is taken on through it; its due day on Sunday 30 August 2026 is shifted to Monday 31 August
  2026; and the day waiting is then moved to Thursday 3 September 2026 by a keeping
- **THEN** a roster store opened afterwards at that place holds "Nails" with both shifts, the one
  from Sunday 30 August 2026 a person's and the one from Monday 31 August 2026 a keeping's
- **AND** "Nails" is due there on Thursday 3 and Monday 7 September 2026 and on none of Sunday 30
  August, Monday 31 August and Friday 4 September 2026

#### Scenario: a roster written before a keeping's shift was told apart is read with every shift a person's, and left as it was

- **WHEN** a roster store is opened at a place holding a roster in the form this app wrote last
  before a keeping's shift was told apart, whose one commitment, named "Contact lenses" on a
  schedule of every 14 days starting on Tuesday 25 August 2026, kept from that day, holds a shift
  from Tuesday 8 to Thursday 10 September 2026
- **THEN** opening is not refused, and "Contact lenses" holds that shift, a person's
- **AND** the content at the place is byte-for-byte what it was before
- **AND** once a second commitment is taken on through it, a roster store opened afterwards at that
  place holds the same shift, a person's

#### Scenario: a roster store whose shape and declared form disagree about which shifts a keeping made is refused

- **WHEN** a roster store is opened at a place holding a roster in the form this app writes, whose
  one commitment, named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, holds a shift from Tuesday 8 to Thursday 10 September 2026 and
  leaves unsaid whether a keeping made it
- **THEN** opening is refused with an error that says the content is not a roster store rather than
  that it is from a later form
- **AND** a roster in the form this app wrote last before a keeping's shift was told apart, saying
  of that shift that a keeping made it, is refused the same way
- **AND** the content at each place is byte-for-byte what it was before

#### Scenario: a roster store whose eras of one commitment disagree about which shift a keeping made is refused

- **WHEN** a roster store is opened at a place holding a roster in the form this app writes, whose
  two eras of one commitment named "Nails" each hold a shift from Sunday 30 August to Tuesday 1
  September 2026, one saying a keeping made it and the other that a person did
- **THEN** opening is refused with an error that says the content is not a roster store rather than
  that it is from a later form
- **AND** the content at the place is byte-for-byte what it was before

### Requirement: A roster store never writes over what it has not read

A roster store SHALL make every change on the roster its place holds when the change is asked, read
again where something else has written there since, and SHALL answer from then on the roster it then
kept. Where what is there cannot be read as a roster this version writes, the store SHALL refuse the
change as one that could not be kept. Handed a whole roster to keep, it SHALL refuse it in the same
way where the place holds anything the store has not read. A store that refuses SHALL leave the place
as it was and go on answering what it answered. Where nothing is at the place, the store SHALL make
the change on the roster it holds.

#### Scenario: commitments taken on through two roster stores open at one place are both kept

- **WHEN** two roster stores are opened at one place where nothing has been kept; a commitment named
  "Gym" is taken on through the first and one named "Run" through the second, both on a schedule
  listing all seven weekdays and kept from 1 January 2026; and "Gym" is then renamed "Gym 🏋️" through
  the first
- **THEN** a store opened afterwards at that place answers "Gym 🏋️" and "Run", in that order
- **AND** the first store answers the same roster

#### Scenario: a roster store refuses a change where something else has written what it cannot read

- **WHEN** a commitment named "Gym" is taken on through a roster store; what is at its place is then
  replaced by a run of bytes that is not what a roster is written as; and a commitment named "Run" is
  offered to it, both on a schedule listing all seven weekdays and kept from 1 January 2026
- **THEN** it refuses "Run", naming its place as one that could not be written
- **AND** the content at that place is byte-for-byte that run of bytes
- **AND** the store still answers "Gym" alone

#### Scenario: a whole roster handed to a roster store is refused where its place holds what it has not read

- **WHEN** two roster stores are opened at one place where nothing has been kept; a commitment named
  "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, is taken on through the
  second; and the first is handed a whole roster holding nothing
- **THEN** the first refuses it, naming its place as one that could not be written
- **AND** the content at that place is byte-for-byte what the second wrote

#### Scenario: a roster store whose place has gone keeps the next change on the roster it holds

- **WHEN** a commitment named "Gym" is taken on through a roster store; what is at its place is taken
  away; and a commitment named "Run" is then taken on through it, both on a schedule listing all seven
  weekdays and kept from 1 January 2026
- **THEN** a store opened afterwards at that place answers "Gym" and "Run", in that order

### Requirement: A commitments screen judges and keeps every change on what its places hold when it is asked

A commitments screen SHALL judge every change asked of it, and SHALL keep it, on what the roster, the
record and the happenings hold at their places when it is asked, whatever something else has kept
there since the screen read them, and whether or not the screen has been returned to. Everything kept
there SHALL hold afterwards but for what the change itself changes. A change the screen refuses, and
one it takes back because a second place could not be written, SHALL leave each place holding what it
held when the change was asked.

#### Scenario: a commitment changed on a commitments screen keeps a shift made on a day screen since that screen was opened

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" on a schedule listing Monday, kept from 1 January 2026; a commitments
  screen is opened at the same places as of that day; that Monday's "Gym" is shifted to Tuesday
  1 September 2026 on the day screen; and the commitments screen renames it "Gym 🏋️" and puts it
  under a category "Body", its rhythm and the day it is kept from as they were
- **THEN** a roster store opened afterwards at the roster place answers one commitment, named
  "Gym 🏋️", holding that shift

#### Scenario: a commitment ticked on a day screen and then stopped on a commitments screen opened before the tick is still due that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026; a
  commitments screen is opened at the same places as of that day; "Gym" is ticked on the day screen;
  and the commitments screen is asked to stop keeping it, and that is confirmed
- **THEN** a roster store opened afterwards at the roster place answers "Gym" as due on that Monday and
  on no day after it

#### Scenario: a commitment deleted on a commitments screen takes no other commitment's tick made since that screen was opened

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of commitments named "Gym" and "Run" on a schedule listing all seven weekdays, both kept from
  1 January 2026, and "Gym" is ticked; a commitments screen is opened at the same places as of that
  day; "Run" is ticked on the day screen; and the commitments screen deletes "Gym", its name typed back
- **THEN** a record store opened afterwards at the record place answers a record of "Run" on that
  Monday and none of "Gym"

#### Scenario: a deletion a commitments screen takes back leaves a tick made on a day screen since that screen was opened

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of commitments named "Gym" and "Run" on a schedule listing all seven weekdays, both kept from
  1 January 2026, and "Gym" is ticked; a commitments screen is opened at the same places as of that
  day; "Run" is ticked on the day screen; the roster place is made impossible to write; and the
  commitments screen is asked to delete "Gym", its name typed back
- **THEN** it refuses, as a change that could not be kept
- **AND** a record store opened afterwards at the record place answers a record of each on that Monday

#### Scenario: days away are refused over a day recorded on a day screen since the commitments screen was opened

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026; a
  commitments screen is opened at the same places as of that day; "Gym" is ticked on the day screen on
  Sunday 30 August 2026; and the commitments screen is asked to say days away from that Sunday through
  that Monday over "Gym"
- **THEN** it refuses, naming "Gym" and Sunday 30 August 2026 as a day with a record on it
- **AND** a roster store opened afterwards at the roster place holds no days away

#### Scenario: a happening made on a commitments screen loses no occurrence noted on a day screen since that screen was opened

- **WHEN** a commitments screen is opened as of Monday 31 August 2026, at places where nothing has been
  kept, and makes a happening named "Kopfweh"; a day screen is opened at the same places as of that
  day and an occurrence of "Kopfweh" at 09:10 is noted on it; and the commitments screen makes a
  happening named "Augenmigräne"
- **THEN** a happening store opened afterwards at the happening place answers both happenings, in the
  order made, and that one occurrence

### Requirement: A commitments screen returned to reads its places again and ends nothing it was telling

A commitments screen SHALL be told when a person comes back to it from the day screen. It SHALL then
read the roster, the record and the happenings again, each where it is keeping it, and SHALL list and
look back on what they then hold. It SHALL take no new day. It SHALL go on telling every refusal it was
telling and asking every question it was asking, with the name typed back for a deletion. Where a place
it was keeping can no longer be read, it SHALL go on listing what it listed from there and saying it is
keeping it, and SHALL refuse every change there as one that could not be kept. A place it was not
keeping SHALL stay so. Both SHALL last until the app is shown again.

#### Scenario: a commitments screen returned to lists and looks back on what has been kept since it was opened

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026,
  is taken on at a roster place and a happening named "Kopfweh" is kept at a happening place; a
  commitments screen and a day screen are opened there as of Monday 31 August 2026; "Gym" is ticked
  and an occurrence of "Kopfweh" noted on the day screen, and a commitment named "Run" is taken on at
  that roster place by something else; and the commitments screen is returned to
- **THEN** what it keeps is "Gym" and "Run", in that order, and the whole its look-back at "Gym" says
  counts one day kept, where it counted none before it was returned to
- **AND** its look-back at "Kopfweh" says that occurrence
- **AND** the day it offers to keep a commitment from is still Monday 31 August 2026

#### Scenario: a commitments screen returned to goes on telling what it refused and asking what it asked

- **WHEN** a commitments screen keeping commitments named "Gym" and "Run" is asked for a happening with
  a blank name, for days away over "Gym" whose last day is before their first, and to stop keeping
  "Gym" while its roster place cannot be written; that place can then be written again; it is asked to
  delete "Run", with "Ru" typed back; "Gym" is ticked on a day screen opened at the same places; and
  the commitments screen is returned to
- **THEN** it still tells each of those three refusals, and still asks whether to delete "Run" with "Ru"
  typed back
- **AND** asked to stop keeping "Gym" and returned to once more, it still asks that

#### Scenario: a commitments screen returned to where a place can no longer be read lists what it listed and writes nothing there

- **WHEN** a commitments screen keeping a commitment named "Gym" and a happening named "Kopfweh" is
  opened as of Monday 31 August 2026; what is at its roster place and at its happening place is then
  replaced by runs of bytes that are neither a roster nor happenings; it is returned to; and it is
  asked to make a happening named "Augenmigräne" and to stop keeping "Gym", which is confirmed
- **THEN** it still lists "Gym" and "Kopfweh" and says it is keeping a roster, and it refuses both
  changes as ones that could not be kept
- **AND** the content at both places is byte-for-byte those runs of bytes
- **AND** once the app is shown again as of that day it says it is keeping neither

#### Scenario: a commitments screen returned to does not start keeping a roster it was not keeping

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a run of
  bytes that is not what a roster is written as; what is at that place is then replaced by a roster
  holding a commitment named "Gym"; and the screen is returned to
- **THEN** it still says it is not keeping a roster, and lists nothing
- **AND** once the app is shown again as of that day it says it is keeping one, and lists "Gym"

### Requirement: A commitments screen changes a commitment as its roster holds it, whatever the one it is handed says

A commitments screen asked to change a commitment SHALL change the one its roster holds under that
commitment's identity when it is asked. The name, the rhythm, the day it is kept from and what its days
take SHALL each be the roster's where the change does not ask for another, and none of them SHALL be
taken from the commitment the screen is handed, which may have been read before an earlier change. Where a
change puts a new era on, that era SHALL carry the name the roster holds, or the new name asked for, so
that every era of a commitment says one name.

#### Scenario: a rhythm changed on a commitment handed as it was before a rename keeps the name it was renamed to

- **WHEN** a commitments screen opened as of Monday 31 August 2026 keeps a commitment named "Gym" on a
  schedule listing Monday, kept from 1 January 2026, and is asked twice to change it, handed it both times
  as it stood at the start: first to the name "Strength", and then, by that name, to a schedule listing
  Monday and Friday
- **THEN** neither change is refused, and it keeps one commitment, named "Strength", on the rhythm
  "Mon, Fri"
- **AND** a roster store opened afterwards at its roster place says "Strength" of both its eras

### Requirement: What has read a commitments screen is told to read it again once a commitment is changed and when the screen is returned to

A commitments screen SHALL tell whatever has read its lists, or a look-back on it, to read them again once
it has kept a change to a commitment, and once it has been returned to. Its lists SHALL here be the
commitments it keeps, the ones it has stopped and its days away, which say the names of the commitments
they are over. It SHALL tell them whether or not those lists compare equal to the ones read: a commitment
is its identity, so lists on which only a name, a rhythm or what a day takes has changed do.

#### Scenario: what has read a commitments screen's lists or a look-back is told to read again once a commitment is renamed

- **WHEN** a commitments screen opened as of Monday 31 August 2026 keeps a commitment named "Gym" on a
  schedule listing all seven weekdays, kept from 1 January 2026, with days away said over it from Tuesday
  1 September 2026 through Wednesday 2 September 2026; the commitments it keeps, its days away and its
  look-back at "Gym" are each read; and it renames "Gym" "Strength"
- **THEN** what read each of the three is told to read it again
- **AND** each of the three then says "Strength"

#### Scenario: what has read a commitments screen's lists is told to read again when the screen is returned to after another renamed a commitment

- **WHEN** a commitments screen opened as of Monday 31 August 2026 keeps a commitment named "Gym" and has
  stopped one named "Run", both on a schedule listing all seven weekdays, kept from 1 January 2026; both
  its lists are read; another commitments screen opened at the same places renames them "Strength" and
  "Laps"; and the first is returned to
- **THEN** what read each list is told to read it again
- **AND** the first screen keeps "Strength" and has stopped "Laps"
