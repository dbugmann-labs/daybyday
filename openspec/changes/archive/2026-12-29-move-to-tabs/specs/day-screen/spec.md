## ADDED Requirements

### Requirement: A day screen says whether the app shown again is to stand on the day

Told that the app has been shown, a day screen SHALL answer whether the app is to stand on the day
screen. It SHALL answer that it is where the day shown on is later than the today the screen held
before it was told and nothing is open in front of the app, whatever day the screen was showing. It
SHALL answer that it is not in every other case: on the same day or an earlier one, and while
something is open, over the day or over another page. The answer SHALL be about that one showing and
MUST NOT be held back for a later one.

#### Scenario: the app shown again on a later day with nothing open is to stand on the day, on that day

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1 January
  2026; it is moved to the day before twice; and the app is then shown again as of Wednesday
  2 September 2026 with nothing open
- **THEN** it answers that the app is to stand on the day
- **AND** its day picker opens on Wednesday 2 September 2026, and it offers no way back to today

#### Scenario: the app shown again on the same day or an earlier one is to stand where it was

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1 January
  2026; it is moved to the day before twice; and the app is then shown again as of that same Monday,
  and then as of Sunday 30 August 2026, each time with nothing open
- **THEN** it answers both times that the app is not to stand on the day
- **AND** after each its day picker opens on Saturday 29 August 2026

#### Scenario: the app shown again on a later day with something open over the day stays on that day, and what is entered is kept on it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Weight" on a schedule listing all seven weekdays, kept from 1 January 2026,
  whose days take a number; the app is shown again as of Tuesday 1 September 2026 with something open
  over the day; and "70.5" is then entered on the row the screen held before that
- **THEN** it answers that the app is not to stand on the day, its day picker opens on Monday 31 August
  2026, and it offers the way back to today
- **AND** a record store opened afterwards at its record place answers 70.5 for that commitment on
  Monday 31 August 2026 and no number on Tuesday 1 September 2026
- **AND** shown once more as of that same Tuesday with nothing open, it answers the same and still
  shows Monday 31 August 2026

#### Scenario: the app shown again on a later day with something open over another page shows that day behind it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from 1 January
  2026; it is moved to the day before; and the app is then shown again as of Wednesday 2 September
  2026 with something open over another page
- **THEN** it answers that the app is not to stand on the day
- **AND** its day picker opens on Wednesday 2 September 2026, and it offers no way back to today

### Requirement: A change made on a day screen leaves what has been kept at its places since it read them

A day screen SHALL keep every change made on it on what the record, the roster and the happenings
hold at their places when the change is made, whatever something else has kept there since the screen
read them. Everything kept there SHALL hold afterwards but for what the change itself changes, and
nothing taken away there since SHALL be brought back.

#### Scenario: a tick and a shift made on a day screen bring back no deleted commitment's record and lose no commitment defined since

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept,
  of commitments named "Gym" and "Journaling" on a schedule listing all seven weekdays and "Run" on a
  schedule listing Monday, all kept from 1 January 2026, and "Gym" is ticked; a commitments screen is
  opened at the same places as of that day, deletes "Gym" with its records and defines a commitment
  named "Swim"; and on the day screen, neither shown nor returned to since, "Journaling" is ticked and
  "Run" is shifted to Tuesday 1 September 2026
- **THEN** a roster store opened afterwards at the roster place answers "Journaling", "Run" and "Swim",
  in that order, "Run" holding that shift
- **AND** a record store opened afterwards at the record place answers a record of "Journaling" on
  that Monday and none of "Gym"

#### Scenario: an occurrence noted on a day screen loses no happening made since the screen was opened

- **WHEN** a happening named "Kopfweh" is kept at a happening place; a day screen is opened at that
  place as of Monday 31 August 2026; a commitments screen opened at the same place makes a happening
  named "Augenmigräne"; and an occurrence of "Kopfweh" with no time and no note is then noted on the
  day screen, neither shown nor returned to since
- **THEN** a happening store opened afterwards at that place answers both happenings, in the order
  made, and that one occurrence

### Requirement: A day screen says the seven days of the week its day lies in as its week strip

A day screen SHALL say its week strip: the seven days of the week the day being shown lies in,
Monday to Sunday. Each day SHALL say its letter, "M", "T", "W", "T", "F", "S" and "S" in that order,
and its date; a day outside the calendar SHALL keep its letter and hold no date. The letters SHALL
be this capability's own English and MUST NOT come from the device's language, region, locale or
calendar. The strip SHALL mark the day being shown as shown and the today last handed where that
week holds it, and SHALL mark nothing else but days away and the earliest kept-from day. It SHALL
follow the day being shown and the today, read no clock and take no day from the caller, and what
it holds and marks MUST NOT depend on the record or on the rows of any day.

#### Scenario: a day screen says the seven days of its week, Monday first, each by its letter

- **WHEN** a day screen is opened as of Wednesday 2 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026
- **THEN** its week strip holds Monday 31 August 2026 to Sunday 6 September 2026, in that order,
  saying "M", "T", "W", "T", "F", "S" and "S"
- **AND** Wednesday 2 September 2026 is marked as shown and as the today, and no other day is marked

#### Scenario: a day screen's week strip marks the today apart from the day it is showing

- **WHEN** a day screen is opened as of Thursday 3 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day before twice
- **THEN** its week strip still holds Monday 31 August 2026 to Sunday 6 September 2026
- **AND** Tuesday 1 September 2026 is marked as shown and Thursday 3 September 2026 as the today, and
  no other day is marked

#### Scenario: a day screen moved into another week holds that week in its strip and marks no day as the today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day before
- **THEN** its week strip holds Monday 24 August 2026 to Sunday 30 August 2026, with Sunday 30 August
  2026 marked as shown and no day marked as the today
- **AND** moved to the day after, its week strip holds Monday 31 August 2026 to Sunday 6 September
  2026, with Monday 31 August 2026 marked as shown and as the today

#### Scenario: a day screen's week strip runs across the turn of a month and a year

- **WHEN** a day screen is opened as of Thursday 31 December 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026
- **THEN** its week strip holds Monday 28 December 2026 to Sunday 3 January 2027, in that order,
  saying "M", "T", "W", "T", "F", "S" and "S"

#### Scenario: a day screen's week strip holds no date for a day outside the calendar

- **WHEN** a day screen is opened as of Saturday 1 January 1583, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 1583
- **THEN** its week strip holds seven days saying "M", "T", "W", "T", "F", "S" and "S", the first
  five holding no date and none of them marked, then Saturday 1 January 1583 marked as shown and as
  the today, then Sunday 2 January 1583
- **AND** a day screen opened the same way as of Friday 31 December 9999 holds Monday 27 December
  9999 to Friday 31 December 9999, then two days saying "S" and holding no date

#### Scenario: a day screen shown again on a later day holds in its week strip the week of the day it then shows

- **WHEN** a day screen is opened as of Sunday 6 September 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and the app is then shown again as of Monday 7 September 2026
- **THEN** its week strip holds Monday 7 September 2026 to Sunday 13 September 2026, with Monday 7
  September 2026 marked as shown and as the today
- **AND** a second day screen opened the same way, moved to the day before and then shown again as
  of Monday 7 September 2026, holds that same week with those same marks
- **AND** a third, moved to the day before and then shown again as of Monday 7 September 2026 with
  something open over the day, holds Monday 31 August 2026 to Sunday 6 September 2026, with Saturday
  5 September 2026 marked as shown and no day marked as the today

#### Scenario: a day screen's week strip is the same whatever its record holds and whatever is ticked

- **WHEN** a day screen is opened as of Wednesday 2 September 2026, at a record place holding a run
  of bytes that is not what a record is written as, of a commitment named "Journaling" on a schedule
  listing all seven weekdays, kept from 1 January 2026
- **THEN** its week strip is the same week strip as that of a day screen opened the same way at a
  place where nothing has been kept
- **AND** that second day screen's week strip is the same after its one row is ticked as before

## MODIFIED Requirements

### Requirement: A day screen re-reads its day and its places when the app is shown again

A day screen SHALL be told when the app has been shown — opened from nothing, or brought back in
front of a person — and SHALL be handed the day it has been shown on and what stands open in front of
the app for a person to fill in or answer: nothing, something over the day, or something over another
page. It SHALL then take that day as its today and form its day view again from the record, the
roster and the one-offs read again at their places, whatever day it is showing, a tick made on it
being no such moment. With something open over the day it SHALL go on showing the day it shows. In
every other case it SHALL show the day it has now been shown on where that day is later than the
today it was last handed or it was showing that today, and SHALL otherwise go on showing the day it
shows; that comparison SHALL be made against the today the screen held before it was told, and
against nothing kept for the purpose. A day screen shown again on the day it is already showing SHALL
hold that day's day view, formed again rather than merely kept.

Reading either place again SHALL be a fresh opening there, so a change made since SHALL be seen, and
what the screen says about the record, about the roster and about its one-offs SHALL each be formed
again from what is then there, the reason included and nothing carried over. A roster read again
that holds nothing at all SHALL have the commitments the screen was handed taken on into it. Nothing
else SHALL survive being shown again: what the screen was opened from and the day it is showing are
all a day screen carries across.

#### Scenario: a day screen shown again on a later day holds that day's day view

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Run" on a schedule listing Tuesday, Thursday and Sunday, both kept from 1 January
  2026, and it is then shown as of Tuesday 1 September 2026
- **THEN** its day view holds one row, for "Run"

#### Scenario: a day screen shown again on the day it is already on holds that day's day view

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, and it is then shown as of Monday 31 August 2026
- **THEN** its day view is the same day view as the one it held when it was opened

#### Scenario: a day screen that could not read its record starts keeping one when it is shown again and the record can be read

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes
  that is not what a record is written as, of a commitment named "Gym" on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026; what is at that place is then replaced by a
  record holding a tick for that commitment on that date; and the day screen is shown as of Monday
  31 August 2026
- **THEN** it says it is keeping a record
- **AND** its day view says the commitment is kept on that date

#### Scenario: a day screen that was keeping a record stops when it is shown again and the record cannot be read

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026; what is at that place is then replaced by a run of bytes that is not what a record
  is written as; and the day screen is shown as of Monday 31 August 2026
- **THEN** it says it is not keeping a record
- **AND** its day view says the commitment is not kept on that date

#### Scenario: a day screen shown again where the record is from a later version says so

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026; what is at that place is then replaced by a record written in a form one later
  than the form this app writes, holding no ticks; and the day screen is shown as of Monday 31
  August 2026
- **THEN** it says it is not keeping a record
- **AND** it says the record was written by a later version of DayByDay
- **AND** its day view says the commitment is not kept on that date

#### Scenario: a day screen does not change day when a tick is made on it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Run" on a schedule listing Tuesday, Thursday and Sunday, both kept from 1 January
  2026, and its one row is ticked
- **THEN** its day view is the same day view as one formed directly of those two commitments, in
  that order and of one-offs holding nothing, on Monday 31 August 2026 as of that same day, from a
  history holding exactly that one tick

#### Scenario: a day screen shown again reads its roster again

- **WHEN** a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place as of Monday 31 August 2026, at a record place where nothing has been kept; a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from that same
  day, is then taken on at that roster place by something else; and the day screen is shown as of
  Monday 31 August 2026
- **THEN** its day view holds two rows, named "Journaling" and then "Gym"

#### Scenario: a day screen that could not read its roster starts keeping one when it is shown again and the roster can be read

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place holding a run of
  bytes that is not what a roster is written as, at a record place where nothing has been kept, of a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026; what is at that roster place is then replaced by a roster that has been given a commitment
  named "Journaling" on a schedule listing all seven weekdays, kept from that same day; and the day
  screen is shown as of Monday 31 August 2026
- **THEN** it says it is keeping a roster
- **AND** its day view holds one row, named "Journaling"

#### Scenario: a day screen that was keeping a roster stops when it is shown again and the roster cannot be read

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place and a record place
  where nothing has been kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026; what is at that roster place is then replaced by a roster
  written in a form one later than the form this app writes, holding no commitments; and the day
  screen is shown as of Monday 31 August 2026
- **THEN** it says it is not keeping a roster
- **AND** it says the roster was written by a later version of DayByDay
- **AND** its day view holds no rows

#### Scenario: a day screen moved off today keeps the day it is showing when the app is shown again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Journaling" on a schedule listing all seven weekdays, in that order and both kept
  from 1 January 2026; it is moved to the day before; and the app is then shown again as of that same
  Monday
- **THEN** its day view is the same day view as one formed directly of those two commitments, in
  that order and of one-offs holding nothing, on Sunday 30 August 2026 as of that same day, from a
  history that has taken no tick
- **AND** its day picker opens on Sunday 30 August 2026, and it offers the way back to today

#### Scenario: a day screen moved away and back onto today moves onto the new day when the app is shown again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday and a
  commitment named "Journaling" on a schedule listing all seven weekdays, in that order and both kept
  from 1 January 2026; it is moved to the day before and then to the day after; and the app is then
  shown again as of Wednesday 2 September 2026
- **THEN** its day view is the same day view as one formed directly of those two commitments, in
  that order and of one-offs holding nothing, on Wednesday 2 September 2026 as of that same day,
  from a history that has taken no tick
- **AND** its day picker opens on Wednesday 2 September 2026, and it offers no way back to today

#### Scenario: a day screen sent back to today moves onto the new day when the app is shown again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day before three times; it is sent back to today; and the app is
  then shown again as of Wednesday 2 September 2026
- **THEN** its day picker opens on Wednesday 2 September 2026, and it offers no way back to today

#### Scenario: a day screen kept on a day that has since arrived offers the tick it refused before

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day after, onto Tuesday 1 September 2026, and its one row is
  ticked; the app is then shown again as of Tuesday 1 September 2026; and the one row it then holds
  is ticked
- **THEN** the first ticking left the day view saying the commitment is not kept
- **AND** after being shown again its day picker opens on Tuesday 1 September 2026, and it offers
  no way back to today
- **AND** the second ticking makes its day view say the commitment is kept on Tuesday 1 September
  2026

#### Scenario: a day screen moved off today reads its record again when the app is shown again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day before; a tick for that commitment on Sunday 30 August 2026
  is then kept at that place by something else; and the app is shown again as of Monday 31 August
  2026
- **THEN** its day view says the commitment is kept on Sunday 30 August 2026
- **AND** its day picker still opens on Sunday 30 August 2026, the screen not having moved

#### Scenario: a day screen shown again carries over no reason it gave for not keeping its record or its roster

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding a record
  and a roster place holding a roster, each written in a form one later than the form this app
  writes and holding nothing, of a commitment named "Gym" on a schedule listing Monday, Wednesday
  and Saturday, kept from 1 January 2026; what is at each place is then replaced by a run of bytes
  that is not what a record or a roster is written as; and the app is shown again as of Monday
  31 August 2026
- **THEN** it says it is not keeping a record, and does not say the record was written by a later
  version of DayByDay
- **AND** it says it is not keeping a roster, and does not say the roster was written by a later
  version of DayByDay

#### Scenario: a day screen that could not read its one-offs starts keeping them when shown again and they can be read

- **WHEN** a day screen of no commitments at all is opened as of Monday 28 September 2026, at a
  one-off place holding a run of bytes that is not what one-offs are written as, at a record place
  and a roster place where nothing has been kept; what is at that one-off place is then replaced by a
  one-off store holding "Call mum" on 25 September 2026; and the app is shown again as of that same
  day
- **THEN** it says it is keeping one-offs
- **AND** its One-offs group holds one row, named "Call mum"

### Requirement: A day screen answers whether it offers the way back to today

A day screen SHALL say whether it offers the way back to the today it was handed, offering it where
the day being shown is not that today and none where it is. The answer SHALL be about the control
and not the position, about the day being shown and the today and nothing else, and MUST NOT stand
in for whether the screen shows its today. It SHALL take no day from the caller and read no clock,
and SHALL be measured against the today last handed. It SHALL follow the day being shown, a move
with nowhere to go MUST NOT change it, and a new today SHALL be answered against the days as they
stand. Offering none SHALL NOT make the way back a refusal: it is still done from whatever day the
screen shows, including its today, leaving it showing that today.

#### Scenario: a day screen moved into the past offers the way back to today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day before
- **THEN** it offers the way back to today
- **AND** a screen moved to the day before three times offers it too

#### Scenario: a day screen moved into the future offers the way back to today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is moved to the day after
- **THEN** it offers the way back to today
- **AND** a screen moved to the day after three times offers it too

#### Scenario: a day screen offers no way back to today once it has gone back

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day before twice; and it is then sent back to today
- **THEN** it offers no way back to today
- **AND** a second screen opened the same way, moved to the day before and then to the day after,
  offers none either

#### Scenario: going back to today on a day screen that offers no way back leaves it showing that today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and it is sent back to today without having been moved
- **THEN** its day picker opens on Monday 31 August 2026
- **AND** it offers no way back to today, exactly as it did before

#### Scenario: a day screen shown again on a later day offers the way back to today from the day it stayed on

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day before; and the app is then shown again as of Wednesday
  2 September 2026 with something open over the day
- **THEN** it offers the way back to today
- **AND** sent back, its day picker opens on Wednesday 2 September 2026 and it offers no way back

#### Scenario: a day screen showing its today when the app is shown again on a later day offers no way back to today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026, and the app is shown again as of Wednesday 2 September 2026 without it having been
  moved
- **THEN** it offers no way back to today
- **AND** its day picker opens on Wednesday 2 September 2026

#### Scenario: a day screen the day it is showing has caught up with offers no way back to today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 2026; it is moved to the day after; and the app is then shown again as of Tuesday
  1 September 2026
- **THEN** it offers no way back to today
- **AND** its day picker opens on Tuesday 1 September 2026

#### Scenario: a day screen whose move had nowhere to go offers no way back to today

- **WHEN** a day screen is opened as of Saturday 1 January 1583, at a place where nothing has been
  kept, of a commitment named "Journaling" on a schedule listing all seven weekdays, kept from
  1 January 1583, and it is moved to the day before; and a second day screen is opened the same way
  as of Friday 31 December 9999 and moved to the day after
- **THEN** neither offers a way back to today
- **AND** the first, moved to the day after, offers the way back

#### Scenario: a day screen that cannot read its record says whether it offers the way back to today like any other

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a place holding a run of bytes that
  is not what a record is written as, of a commitment named "Journaling" on a schedule listing all
  seven weekdays, kept from 1 January 2026, and it is moved to the day before
- **THEN** it offers the way back to today
- **AND** it says it is not keeping a record
- **AND** sent back, it offers no way back to today and still says it is not keeping a record

## REMOVED Requirements

### Requirement: A day screen says the week of the day it is showing as its week strip

**Reason**: one of its scenarios says that a day screen showing another day than its today does not
follow the app onto a later day, which is no longer so, and its title says it.

**Migration**: added back above as *A day screen says the seven days of the week its day lies in as its
week strip*, that scenario retitled and every other sentence as it was.
