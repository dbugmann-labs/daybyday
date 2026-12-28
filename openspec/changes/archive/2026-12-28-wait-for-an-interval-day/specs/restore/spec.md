## ADDED Requirements

### Requirement: A waiting row kept or taken back on a day screen writes one copy at the copy place, holding both places as they then stand

Where a copy place is set, a day screen SHALL write exactly one copy there for each record it keeps
on a waiting row, and for each take-back that puts a due day back, as of the moment its clock
answers once both places hold the change. That copy SHALL hold the record and the roster as they
then stand, and SHALL say which shifts a keeping made. A change refused at either place SHALL write
no copy and SHALL leave the last copy as it was. A restore confirmed SHALL make the roster place say
which shifts a keeping made exactly as the copy does.

#### Scenario: a waiting row ticked, and ticked again, writes one copy each time, holding both places as they then stand

- **WHEN** a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, is taken on at a roster place; a day screen is opened at that
  roster place, a record place and a one-off place where nothing has been kept as of Thursday 10
  September 2026, keeping its copy place at a place of its own and asking a clock that answers a
  later minute each time it is asked, from that day at 14:32; a directory of its own is given as its
  copy place through a commitments screen opened at those same places; and its one row is ticked
- **THEN** that directory's one file named `DayByDay.daybyday` is a copy made at Thursday 10
  September 2026 at 14:33, holding a tick for "Contact lenses" on that day and a roster whose
  "Contact lenses" is due on that day and not on Tuesday 8 September 2026
- **AND** the row it then holds, ticked again, writes a copy made at 14:34 holding no tick and a
  roster whose "Contact lenses" is due on Tuesday 8 September 2026 and not on Thursday 10 September
  2026

#### Scenario: a keeping refused at either place writes no copy at the copy place

- **WHEN** a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, is taken on at a roster place; a day screen is opened at that
  roster place, a record place and a one-off place where nothing has been kept as of Thursday 10
  September 2026, keeping its copy place at a place of its own and asking a clock that answers a
  later minute each time it is asked, from that day at 14:32; a directory of its own is given as its
  copy place through a commitments screen opened at those same places; what is at the record place
  is then made impossible to write; and its one row is ticked
- **THEN** the change is refused with an error
- **AND** the last copy made is still Thursday 10 September 2026 at 14:32
- **AND** the same is so where what is at the roster place, and not at the record place, is made
  impossible to write

#### Scenario: a kept waiting row, restored from a copy, is unticked back to waiting

- **WHEN** a commitment named "Contact lenses" on a schedule of every 14 days starting on Tuesday 25
  August 2026, kept from that day, is taken on at a roster place; a day screen is opened at that
  roster place, and at a record place and a one-off place where nothing has been kept, as of
  Thursday 10 September 2026; its one row is ticked; a copy is made through a commitments screen
  opened at those places; a commitments screen opened at three other places, where nothing has been
  kept, is asked to restore from that copy and the restore is confirmed; and a day screen is opened
  at those three other places, as of that day, and its one row is ticked
- **THEN** the row it then holds is waiting, and says "since Tue 8 Sep"

## MODIFIED Requirements

### Requirement: A write the app makes on its own writes no copy

A write the person did not ask for SHALL write no copy at the copy place and SHALL leave the last
copy and any stop exactly as they were: a torn save undone, a torn restore undone, an orphaned record
carried back to its one possible source when the places are read, a due day put back because the
record its keeping made was never kept, and the commitments a day screen
takes on where its roster place holds nothing. A copy SHALL follow only a change the person made.

#### Scenario: a torn save undone when a screen is opened writes no copy at the copy place

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Monday 3 August 2026 is kept at a
  record place; a rename of "Gym" to "Gym 🏋️" is torn between the record place and the roster place;
  and a commitments screen is opened at those places and a one-off place where nothing has been kept
  as of Monday 31 August 2026, keeping its copy place at a place of its own holding a directory of
  its own as the copy place and a last copy made at that day at 09:07
- **THEN** the torn save is undone, and what it keeps is one entry, named "Gym"
- **AND** the last copy made is still Monday 31 August 2026 at 09:07, no stop stands, and that
  directory holds no file

#### Scenario: a torn restore undone when a screen is opened writes no copy at the copy place

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a restore is stopped before it was whole across that
  roster place, a record place and a one-off place; and a commitments screen is opened at those places
  as of Monday 31 August 2026, keeping its copy place at a place of its own holding a directory of its
  own as the copy place and a last copy made at that day at 09:07
- **THEN** the torn restore is undone, and what it keeps is one entry, named "Gym"
- **AND** the last copy made is still Monday 31 August 2026 at 09:07, no stop stands, and that
  directory holds no file

#### Scenario: an orphaned record carried back writes no copy at the copy place

- **WHEN** a record place holds a record of a commitment a roster place holds in no state, with
  exactly one possible source among the commitments that roster holds; and a commitments screen is
  opened at those places and a one-off place where nothing has been kept as of Monday 31 August 2026,
  keeping its copy place at a place of its own holding a directory of its own as the copy place and a
  last copy made at that day at 09:07
- **THEN** the record is carried back to its one possible source
- **AND** the last copy made is still Monday 31 August 2026 at 09:07, no stop stands, and that
  directory holds no file

#### Scenario: the commitments a day screen takes on where its roster place holds nothing write no copy

- **WHEN** a day screen is opened as of Monday 31 August 2026 at a roster place, a record place and a
  one-off place where nothing has been kept, starting from a commitment named "Gym" on a schedule
  listing all seven weekdays, kept from 1 January 2026, keeping its copy place at a place of its own
  holding a directory of its own as the copy place and a last copy made at that day at 09:07
- **THEN** a roster store opened at that roster place holds one entry, named "Gym"
- **AND** the last copy made is still Monday 31 August 2026 at 09:07, no stop stands, and that
  directory holds no file

#### Scenario: a keeping undone when a day screen is opened writes no copy at the copy place

- **WHEN** a roster place holds a commitment named "Contact lenses" on a schedule of every 14 days
  starting on Tuesday 25 August 2026, kept from that day, whose due day on Tuesday 8 September 2026
  a keeping moved to Thursday 10 September 2026; and a day screen is opened at it, and at a record
  place and a one-off place where nothing has been kept, as of Thursday 10 September 2026, keeping
  its copy place at a place of its own holding a directory of its own as the copy place and a last
  copy made at that day at 09:07
- **THEN** its one row is waiting, and says "since Tue 8 Sep"
- **AND** the last copy made is still Thursday 10 September 2026 at 09:07, no stop stands, and that
  directory holds no file
