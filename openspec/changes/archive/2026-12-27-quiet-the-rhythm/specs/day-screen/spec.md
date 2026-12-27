## ADDED Requirements

### Requirement: A day screen says in the rhythm's place only what is news, while its rhythm switch is off

Asked about a row, a day screen SHALL answer what it says in that row's rhythm's place. While its
rhythm switch is off, it SHALL answer the row's own words where the row's commitment is on a weekly
quota, and where a shift put the row's due day on its date or took it from there. It SHALL answer
nothing for every other row, whatever the rhythm and the kind of its commitment, and whether its day
is kept, declined, empty or not yet arrived. It SHALL answer alike for a row of the day it is showing
and for one of the day either side as it says that day. A day screen handed no rhythm switch SHALL
answer as one whose switch is off. What a row offers, and what its entry says, SHALL NOT depend on
the switch.

#### Scenario: a row on a weekday set, an interval or a day of the month says nothing in the rhythm's place while the rhythm switch is off

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  with a rhythm switch that is off, of a commitment named "Creatine" on a schedule listing all seven
  weekdays, one named "Gym" on a schedule listing Monday, Wednesday and Saturday, one named "Contact
  lenses" on a schedule of every 14 days starting on 31 August 2026 and one named "Finances" on a
  schedule on the 31st of the month, all kept from 1 January 2026
- **THEN** it says nothing in the rhythm's place of any of its four rows
- **AND** the rows themselves still say "Every day", "Mon, Wed, Sat", "Every 14 days" and "The 31st"
- **AND** a day screen opened the same way, handed no rhythm switch, says nothing there either

#### Scenario: a weekly-quota row says its standing in the rhythm's place while the rhythm switch is off, met or not and on any day

- **WHEN** a day screen is opened as of Wednesday 2 September 2026, at a record place holding a tick
  for "Reading" on Monday 31 August 2026, with a rhythm switch that is off, of a commitment named
  "Reading" on a weekly quota of 3 times a week, kept from 1 January 2026
- **THEN** it says "1/3x a week" in the rhythm's place of its one row
- **AND** it says "1/3x a week" there for the row of the day view it says of the day before, and for
  the row of the one it says of the day after
- **AND** a day screen opened the same way at a record place holding ticks for "Reading" on Monday
  31 August, Tuesday 1 and Wednesday 2 September 2026 says "3/3x a week" there

#### Scenario: a shifted row says where its due day came from or went in the rhythm's place while the rhythm switch is off

- **WHEN** a roster place holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Monday 31 August 2026 is shifted to Tuesday
  1 September 2026, and a day screen is opened at it as of that Tuesday, at a record place where
  nothing has been kept, with a rhythm switch that is off
- **THEN** it says "from Mon 31 Aug" in the rhythm's place of its one row
- **AND** it says "to Tue 1 Sep" there for the row of the day view it says of the day before
- **AND** once it is moved to the day after, it says nothing there for that day's "Gym" row

#### Scenario: a row that is kept, declined or on a day not yet arrived says nothing in the rhythm's place while the rhythm switch is off

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding a tick for
  "Creatine" on that day and a decline of "Gym" on that day with the reason "Ill", with a rhythm
  switch that is off, of a commitment named "Creatine" on a schedule listing all seven weekdays and
  one named "Gym" on a schedule listing Monday, Wednesday and Saturday, both kept from
  1 January 2026
- **THEN** its "Creatine" row says it is kept, its "Gym" row says it is declined and gives back the
  reason "Ill", and the day screen says nothing in the rhythm's place of either
- **AND** it says nothing there for the "Creatine" row of the day view it says of the day before, nor
  for that of the one it says of the day after

#### Scenario: a total row's entry says its sum of its target whether the rhythm switch is off or on

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding an addition
  of 37 for "Protein" on that day, with a rhythm switch that is off, of a commitment named "Protein"
  of the total kind with a target of 140, on a schedule listing all seven weekdays, kept from
  1 January 2026
- **THEN** it says nothing in the rhythm's place of its one row, and the entry that row offers says
  "37 of 140"
- **AND** once the switch is turned on, it says "Every day" there, and the entry still says "37 of
  140"

### Requirement: A day screen says every row's words in the rhythm's place while its rhythm switch is on

While its rhythm switch is on, a day screen SHALL answer, in the rhythm's place of every row, exactly
the words the row itself says. A switch turned on or off SHALL be followed by the day screen's next
answer, without the screen being returned to or shown again. Turning the switch SHALL leave every day
view the screen holds or says the same day view, SHALL leave what the screen is telling on a row as it
was, and SHALL change nothing at its record place or its roster place.

#### Scenario: every row says its own words in the rhythm's place while the rhythm switch is on

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  with a rhythm switch that is on, of a commitment named "Creatine" on a schedule listing all seven
  weekdays, one named "Gym" on a schedule listing Monday, Wednesday and Saturday, one named "Contact
  lenses" on a schedule of every 14 days starting on 31 August 2026, one named "Finances" on a
  schedule on the 31st of the month and one named "Reading" on a weekly quota of 3 times a week, all
  kept from 1 January 2026
- **THEN** it says "Every day", "Mon, Wed, Sat", "Every 14 days", "The 31st" and "0/3x a week" in the
  rhythm's place of its five rows, in that order
- **AND** once its "Gym" row is shifted to Tuesday 1 September 2026 through the screen, it says "to
  Tue 1 Sep" there for the "Gym" row it then holds, and "from Mon 31 Aug" for the "Gym" row of the day
  view it says of the day after

#### Scenario: a rhythm switch turned on or off is followed at once, and changes nothing else a day screen holds

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  with a rhythm switch that is off, of a commitment named "Weight" of the number kind with a range of
  40 to 150, on a schedule listing all seven weekdays, kept from 1 January 2026; "200" is committed on
  its one row; and the switch is turned on
- **THEN** it says "Every day" in the rhythm's place of its one row, and of the row of the day view it
  says of the day before and of the one it says of the day after
- **AND** its day view is the same day view as the one it held before the switch was turned on, and it
  still tells "Must be between 40 and 150" on its one row
- **AND** the content at its record place and at its roster place is byte-for-byte what it was before
  the switch was turned on
- **AND** once the switch is turned off again, it says nothing in the rhythm's place of any of the
  three

### Requirement: A rhythm switch is kept at a place of its own, off until it is turned on

A rhythm switch SHALL be opened at a place, and whether it is turned on SHALL be kept there each time
it changes. A switch opened there afterwards SHALL be on exactly when it was left on. A switch opened
where nothing has been kept, or where what is kept cannot be read as a switch, including one written
in a later form than this app writes, SHALL be off, SHALL NOT be refused and SHALL leave that place as
it was. Turning on a switch already on, or turning off one already off, SHALL change nothing at its
place. Where its place cannot be written, a switch SHALL still be on or off as it was last turned for
as long as it is open. The place a switch is kept at by default SHALL be none of the places this app
keeps anything else at by default.

#### Scenario: a rhythm switch opened where nothing has been kept is off

- **WHEN** a rhythm switch is opened at a place where nothing has ever been kept
- **THEN** it opens without error, and it is off
- **AND** nothing has been kept at that place by opening it
- **AND** the place a rhythm switch is kept at by default is none of the record place, the roster
  place, the one-off place, the birthday place, the happening place, the present-idea place, the place
  a birthday switch is kept at and the place the copy place is kept at

#### Scenario: a rhythm switch opened again is on or off as it was left

- **WHEN** a rhythm switch is opened at a place where nothing has been kept and is turned on, and a
  second switch is then opened at the same place
- **THEN** the second switch is on
- **AND** with the first switch turned off before a third is opened at that place, the third is off

#### Scenario: a rhythm switch opened where what is kept cannot be read is off, and leaves it as it was

- **WHEN** a rhythm switch is opened at a place holding a run of bytes that is not what a rhythm
  switch writes
- **THEN** it opens without error, it is off, and the content at that place is byte-for-byte what it
  was before
- **AND** a switch opened at a place holding a switch turned on, written in a form one later than the
  form this app writes, is off and leaves that place as it was the same way
- **AND** the first switch, then turned on, is on, and a switch opened again at its place is on

#### Scenario: a rhythm switch turned the way it already is changes nothing at its place

- **WHEN** a rhythm switch is opened at a place holding a run of bytes that is not what a rhythm
  switch writes, and is turned off
- **THEN** it is off, and the content at that place is byte-for-byte what it was before
- **AND** one opened at a place where nothing has been kept and turned off has kept nothing there
- **AND** one turned on and then turned on again is on, and the content at its place is byte-for-byte
  what it was after it was first turned on

#### Scenario: a rhythm switch whose place cannot be written is still turned for as long as it is open

- **WHEN** a rhythm switch is opened at a place where nothing can be written — a path beneath an
  existing ordinary file — and is turned on
- **THEN** it is on, without an error
- **AND** turned off, it is off
- **AND** turned on again, it is on, and a switch opened afterwards at the same place is off

### Requirement: A rhythm switch is in no copy, and a restore leaves it as it was

A copy SHALL hold nothing of a rhythm switch: two copies asked for as of the same moment, one with a
switch on and one with it off and nothing else changed between them, SHALL be the same copy. Confirming
a restore SHALL leave whether a rhythm switch is turned on exactly as it was, whichever way it stood
when the copy was made.

#### Scenario: a restore confirmed leaves the rhythm switch as it was before the restore

- **WHEN** a rhythm switch is opened at a place of its own where nothing has been kept and is turned
  on; a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, is
  taken on at a roster place; a commitments screen is opened at that roster place, a record place and
  a one-off place where nothing has been kept as of Monday 31 August 2026, and a copy is asked for as
  of that day at 14:32, written into a directory of its own; the switch is turned off; a second copy
  is asked for as of that same moment, written into another directory; and the commitments screen is
  asked to restore from the first copy and the restore is confirmed
- **THEN** the two copies are byte-for-byte the same
- **AND** a rhythm switch opened again at the switch's place is off
- **AND** with the switch turned on again before the same copy is restored and confirmed once more, a
  rhythm switch opened again at its place is on

## MODIFIED Requirements

### Requirement: A row gives back what a screen draws and what a tap makes

A row SHALL be reachable only through the day view holding it, and SHALL give back six things: its
commitment's name, its rhythm in words, whether it is kept, whether it is declined, the reason it is
declined with, whole, or none, and what it offers — a tick or the entry
its commitment's kind takes. It MUST NOT give back the commitment, its schedule, the day it is kept
from, the date or its standing, and SHALL give out the number, the note and the sum only inside the
entry it offers.

The words SHALL be `schedule`'s for the commitment's schedule, said given the row's standing and
what its week owes on a weekly quota and plainly otherwise, and composed by no other capability.
Both SHALL be counted as `look-back` counts a week, the standing through the row's date, whatever the
kind and whether or not it has arrived. A row of a day a shift put its due day on SHALL say instead
"from" and the day that due day came from, named as a day screen offers a day, as "from Mon
31 Aug", and a row of a day a shift took its due day from SHALL say "to" and the day it went to, as
"to Tue 1 Sep", each in place of its rhythm, in this package's own English and whatever rhythm its
commitment runs on. Every other row SHALL say its rhythm,
kept or not and whatever it offers. A row's words SHALL NOT depend on a rhythm switch; a day
screen SHALL answer which of them it says.

#### Scenario: a row says the rhythm its commitment runs on in words

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick,
  of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, one named
  "Finances" on a schedule on the 31st of the month, one named "Contact lenses" on a schedule of
  every 14 days starting on 31 August 2026, and one named "Reading" on a schedule of 3 times a
  week, all kept from 1 January 2026
- **THEN** the day view holds four rows, saying "Mon, Wed, Sat", "The 31st", "Every 14 days" and
  "0/3x a week" in that order

#### Scenario: a row says its rhythm whether or not its commitment is kept

- **WHEN** two day views are formed on Monday 31 August 2026, each of a commitment named "Gym" on
  a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, the first from a
  history that has taken no tick and the second from a history holding a tick for that commitment
  on that date
- **THEN** the first day view's row says it is not kept and says "Mon, Wed, Sat"
- **AND** the second day view's row says it is kept and says "Mon, Wed, Sat"

#### Scenario: a row for a day that has not arrived says its rhythm

- **WHEN** a day view is formed on Friday 4 September 2026, from a history that has taken no tick,
  of a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026,
  and its row is asked for the tick it offers as of Thursday 3 September 2026
- **THEN** the row offers no tick
- **AND** the row says "Every day"

#### Scenario: two rows for commitments alike in name and not in rhythm say different rhythms

- **WHEN** a day view is formed on Monday 31 August 2026, from a history that has taken no tick,
  of a commitment named "Vitamins" on a schedule listing Monday and Wednesday and a commitment
  named "Vitamins" on a schedule listing all seven weekdays, both kept from 1 January 2026
- **THEN** the day view holds two rows, both named "Vitamins"
- **AND** the first says "Mon, Wed" and the second says "Every day"

#### Scenario: a weekly-quota row says its standing counted through its own date and from its own week's Monday

- **WHEN** day views are formed of a commitment named "Reading" on a weekly quota of 3 times a week,
  kept from 1 January 2026, from a history holding ticks for that commitment on Sunday 30 August,
  Monday 31 August, Wednesday 2 September and Friday 4 September 2026
- **THEN** the row on Sunday 30 August 2026 says "1/3x a week"
- **AND** the rows on Monday 31 August and Tuesday 1 September 2026 say "1/3x a week"
- **AND** the row on Wednesday 2 September 2026 says "2/3x a week" and the row on Sunday 6 September
  2026 says "3/3x a week"

#### Scenario: a weekly-quota row past its quota says the true count and still offers a tick

- **WHEN** day views are formed of a commitment named "Reading" on a weekly quota of 3 times a week,
  kept from 1 January 2026, from a history holding ticks for that commitment on each day from Monday
  31 August through Thursday 3 September 2026, and each row is asked as of Saturday 5 September 2026
- **THEN** the row on Thursday 3 September 2026 says "4/3x a week", says it is kept and offers a
  tick
- **AND** the row on Saturday 5 September 2026 says "4/3x a week", says it is not kept and offers a
  tick

#### Scenario: a weekly-quota row for a day that has not arrived says its standing through its own date

- **WHEN** a day view is formed on Friday 4 September 2026 of a commitment named "Reading" on a
  weekly quota of 3 times a week, kept from 1 January 2026, from a history holding ticks for that
  commitment on Monday 31 August and Thursday 3 September 2026, and its row is asked as of Wednesday
  2 September 2026
- **THEN** the row offers no tick
- **AND** the row says "2/3x a week"

#### Scenario: a weekly-quota row whose commitment is not a tick says its standing by the days kept

- **WHEN** day views are formed on Wednesday 2 September 2026, each on a weekly quota of 3 times a
  week and kept from 1 January 2026, of a commitment named "Weight" of the number kind from a
  history holding a number of 70.5 for it on Monday 31 August 2026, one named "Journal" of the note
  kind from a history holding a note of "Ran 8k." for it on that Monday, and one named "Protein" of
  the total kind with a target of 120 from a history holding an addition of 120 for it on that
  Monday and one of 30 on Tuesday 1 September 2026
- **THEN** each of the three rows says "1/3x a week"

#### Scenario: a row on a schedule that is not a weekly quota says its plain words whatever its week holds

- **WHEN** a day view is formed on Wednesday 2 September 2026 of a commitment named "Gym" on a
  schedule listing Monday, Wednesday and Saturday and one named "Vitamins" on a schedule listing all
  seven weekdays, both kept from 1 January 2026, from a history holding ticks for both on Monday
  31 August and Wednesday 2 September 2026
- **THEN** the first row says "Mon, Wed, Sat" and the second says "Every day"

#### Scenario: a weekly-quota row in a part week says what its week owes

- **WHEN** a day view is formed on Wednesday 2 September 2026 of a commitment named "Reading" on a
  weekly quota of 3 times a week, kept from that day, and one on Saturday 5 September 2026 of a
  commitment named "Stretch" on a weekly quota of 1 time a week, kept from that day, each from a
  history that has taken no tick
- **THEN** the row of "Reading" says "0/2x a week"
- **AND** the row of "Stretch" says "0/0x a week"

#### Scenario: a weekly-quota row counts a day kept before a stop in the week it was taken up again

- **WHEN** a commitment named "Reading" on a weekly quota of 3 times a week, kept from 1 January
  2026, is taken on at a roster place; a tick for it on Monday 31 August 2026 is kept at a record
  place; "Reading" is stopped at that roster place as of Monday 31 August 2026 and taken up again
  there from Thursday 3 September 2026; and a day screen of no commitments at all is opened at those
  places as of Thursday 3 September 2026
- **THEN** its day view holds one row, named "Reading", saying "1/2x a week"

#### Scenario: a row says where a shifted due day came from, and the row of the day it left says where it went

- **WHEN** a roster place holds a commitment named "Gym" on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, whose due day on Monday 31 August 2026 is shifted to Tuesday
  1 September 2026, and a day screen is opened at it as of Tuesday 1 September 2026, at a record
  place where nothing has been kept
- **THEN** its one row says "from Mon 31 Aug"
- **AND** the row of the day view it says of the day before says "to Tue 1 Sep", and the row of
  Wednesday 2 September 2026, once the screen is moved there, says "Mon, Wed, Sat"
- **AND** a commitment named "Finances" on a schedule on the 1st of the month, kept from 1 January
  2026, whose due day on Tuesday 1 September 2026 is shifted to Monday 31 August 2026, has a row
  saying "from Tue 1 Sep" on Monday 31 August 2026 and one saying "to Mon 31 Aug" on Tuesday
  1 September 2026
- **AND** a commitment named "Pool" on a schedule listing Friday, kept from 1 January 2026, whose
  due day on Friday 4 September 2026 is shifted to Monday 7 September 2026, has a row saying "from
  Fri 4 Sep" on Monday 7 September 2026 and one saying "to Mon 7 Sep" on Friday 4 September 2026

#### Scenario: an every-N-days row says where its shifted due day came from, and the row of the day it left where it went, each by weekday and date

- **WHEN** a roster place holds a commitment named "Nails" on a schedule of every 4 days starting on
  Thursday 6 August 2026, kept from that day, whose due day on Sunday 30 August 2026 is shifted to
  Monday 31 August 2026, and a day screen is opened at it as of Monday 31 August 2026, at a record
  place where nothing has been kept
- **THEN** its one row says "from Sun 30 Aug"
- **AND** the row of the day view it says of the day before says "to Mon 31 Aug"

#### Scenario: a declined row gives back that it is declined and its whole reason, and says its rhythm

- **WHEN** a day view is formed on Monday 31 August 2026 of a commitment named "Run" on a schedule
  listing Monday, Wednesday and Saturday, one named "Magnesium" on a schedule listing all seven
  weekdays and one named "Gym" on a schedule listing Monday, Wednesday and Saturday, all three kept
  from 1 January 2026, from a history holding a decline of "Run" on that date with the reason "Knee
  still sore after Tuesday's run, resting it until the weekend." and one of "Magnesium" with no
  reason
- **THEN** the row of "Run" says it is declined, gives back that reason whole, says "Mon, Wed, Sat"
  and says its commitment is not kept
- **AND** the row of "Magnesium" says it is declined, gives back no reason and says "Every day"
- **AND** the row of "Gym" says it is not declined and gives back no reason
