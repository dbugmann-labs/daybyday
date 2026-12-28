## ADDED Requirements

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

## MODIFIED Requirements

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
