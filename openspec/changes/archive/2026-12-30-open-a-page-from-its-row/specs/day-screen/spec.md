## ADDED Requirements

### Requirement: A day screen offers a look-back from every commitment's row of the day it is showing

A day screen SHALL offer a look-back from every row of a commitment its day view holds, whatever that
row says: open, kept, short of its target, declined, waiting, a weekly quota's, or one whose due day a
shift took away or brought. It SHALL do so whether the day it is showing is past, today or to come. It
SHALL offer none, and SHALL open none, where it is not keeping its record, and none from a row only a
day view either side holds. Asking SHALL change nothing at the screen or its places.

#### Scenario: a day screen offers a look-back from every row, whatever the row says and whichever day it is on

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of
  commitments named "Gym" of the tick kind, "Weight" of the number kind with no range, "Journal" of the
  note kind and "Protein" of the total kind with a target of 120, each on a schedule listing all seven
  weekdays, "Run" on a schedule listing Monday and "Yuno" on a weekly quota of 2 times a week, all kept
  from 1 January 2026, and "Nails" every 4 days, kept from 25 August 2026; "Gym" is ticked, "Weight" is
  declined with the reason "Away", "30" is entered on "Protein", and "Run" is shifted to Tuesday
  1 September 2026
- **THEN** it offers a look-back from each of the seven rows its day view then holds, "Run" saying "to
  Tue 1 Sep" and "Nails" saying "since Sat 29 Aug" among them
- **AND** once moved to Sunday 30 August 2026, a day already past, it offers one from every row, and so
  it does once moved to Tuesday 1 September 2026, a day not yet arrived, "Run" there saying "from Mon
  31 Aug"
- **AND** the content at every place is byte-for-byte what it was before it was asked

#### Scenario: a day screen offers and opens no look-back where it is not keeping its record, nor from a row of a day either side

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a roster place where nothing has been
  kept and a record place holding a run of bytes that is not what a record is written as, of a commitment
  named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026
- **THEN** it offers no look-back from its one row, and asked to open one it opens none
- **AND** a day screen opened as of that Monday, at places where nothing has been kept, of a commitment
  named "Run" on a schedule listing Tuesday, kept from 1 January 2026, neither offers nor opens one from
  the row of the day view it says of the day after

### Requirement: A day screen opens a row's look-back as of the today it was last handed, over its own places

Where it offers a look-back from a row, a day screen SHALL open it by handing out the row's commitment
and a commitments screen to look back on. That screen SHALL be opened as of the today the day screen was
last handed, never the day it is showing, at the day screen's own places, and copying to its copy place
where it was handed one. What that screen answers at the commitment SHALL be what any commitments screen
opened there as of that today answers, for a commitment changed or stopped since the day shown as for any
other. Opening one SHALL leave the day the day screen is showing as it was.

#### Scenario: a look-back opened from a past day's row, and from a row of a day to come, is the look-back of today

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, whose days
  take a tick; "Gym" is ticked; the day screen is moved to Monday 3 August 2026; and a look-back is opened
  from its row there
- **THEN** it is the look-back a commitments screen opened at the same places as of that 31 August answers
  at "Gym", its whole saying "1/243"
- **AND** the day screen still shows Monday 3 August 2026
- **AND** one opened from the row of Wednesday 2 September 2026, once moved there, is that same look-back

#### Scenario: a look-back opened from a past day's row says a commitment renamed and stopped since as it now is

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of a
  commitment named "Gym" on a schedule listing Monday, kept from 1 January 2026; a commitments screen
  opened at the same places as of that day renames it "Strength" and stops keeping it; the day screen is
  returned to and moved to Monday 24 August 2026; and a look-back is opened from its row there
- **THEN** it says the name "Strength", the day kept from "1 January 2026" and the day kept until
  "30 August 2026"

#### Scenario: a commitment changed on a look-back opened from a row is kept at the day screen's places and in its copy

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, and with a
  copy place whose directory is given; a look-back is opened from its row; and the commitment is renamed
  "Strength" on the screen it was opened on
- **THEN** the change is not refused, and a roster store opened afterwards at the day screen's roster place
  holds one commitment, named "Strength"
- **AND** the copy at the copy place's directory holds one commitment, named "Strength"

### Requirement: A look-back opened from a row, its day screen and a commitments screen each say and keep what the others have kept

A day screen, the commitments screen it opened a look-back on, and one opened at the same places by
anything else SHALL each keep a change on what the others have kept, in whatever order they change and
whether or not they were returned to. Each, once returned to, SHALL say what the others have kept. The
look-back SHALL go on being answered while the roster at those places holds its commitment, kept or
stopped, after a restore as after a change. Once it holds that commitment no longer none SHALL be
answered, and a change then asked of it SHALL keep nothing and bring nothing back. A day screen returned
to SHALL tell whatever has read its day view to read it again, whether or not that day view compares
equal to the one read.

#### Scenario: a commitment renamed on a look-back opened from its row is said by its new name there, on the day and on a commitments screen

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at places where
  nothing had been kept, of a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026; "Gym" is ticked; a look-back is opened from its row; the commitment is renamed "Strength"
  on the screen it was opened on; and the day screen and the commitments screen are returned to
- **THEN** the look-back says the name "Strength" and the whole "1/243"
- **AND** the day view holds one row, named "Strength", saying its commitment was kept
- **AND** the commitments screen keeps one commitment, named "Strength"

#### Scenario: what has read a day screen's day view is told to read it again when the screen is returned to after a rename

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026; a look-back
  is opened from its row and the commitment renamed "Strength" there; the day view is read; and the day
  screen is returned to
- **THEN** what read the day view is told to read it again, though the day view then held compares equal
  to the one read

#### Scenario: changes made in turn on a look-back opened from a row, on its day screen and on a commitments screen all stand, none of the three returned to

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at places where
  nothing had been kept, of commitments named "Gym" and "Run" on a schedule listing Monday, kept from
  1 January 2026; a look-back is opened from the row of "Gym"; it is renamed "Strength" on the screen that
  was opened on; "Gym" is ticked and "Run" shifted to Tuesday 1 September 2026 on the day screen; "Swim",
  on a schedule listing all seven weekdays, is defined on the commitments screen; and "Strength" is put
  under a category "Sport" on the screen the look-back was opened on
- **THEN** a roster store opened afterwards at the roster place answers "Strength" under "Sport", "Run"
  holding that shift, and "Swim", in that order
- **AND** a record store opened afterwards at the record place answers a record of "Strength" on that
  Monday

#### Scenario: a look-back opened from a row stands for a commitment stopped on a commitments screen, and says the day it was kept until

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at places where
  nothing had been kept, of a commitment named "Gym" on a schedule listing Monday, kept from 1 January
  2026; a look-back is opened from its row, saying no day kept until; the commitments screen stops keeping
  "Gym"; and the screen the look-back was opened on is returned to
- **THEN** it still answers a look-back at "Gym", saying the day kept until "30 August 2026"

#### Scenario: a commitment deleted on a commitments screen has no look-back left, and a change asked of it brings nothing back

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at places where
  nothing had been kept, of commitments named "Gym" and "Run" on a schedule listing all seven weekdays,
  kept from 1 January 2026; "Gym" is ticked; a look-back is opened from its row and one from the row of
  "Run"; the commitments screen deletes "Gym", its name typed back; the screen the look-back at "Gym" was
  opened on, not returned to, is asked to rename it "Strength"; and all three are returned to
- **THEN** a roster store opened afterwards at the roster place holds "Run" alone, and a record store
  opened afterwards at the record place answers no record of "Gym"
- **AND** no look-back at "Gym" is answered, and the one at "Run" still is

#### Scenario: after a restore, a look-back opened from a row is answered for a commitment the restored copy holds and for no other

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at places where
  nothing had been kept, of a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026; a copy is made; "Swim" is then defined on the commitments screen and the day screen
  returned to; a look-back is opened from each of its two rows; and the commitments screen restores that
  copy, the day screen and the two screens the look-backs were opened on then being returned to
- **THEN** the look-back at "Gym" is still answered, and none at "Swim"
- **AND** the day view holds one row, named "Gym"
