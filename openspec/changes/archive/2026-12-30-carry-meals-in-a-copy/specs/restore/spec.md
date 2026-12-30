## ADDED Requirements

### Requirement: A copy holds the meals at the meal place, and is refused whole where they cannot be read

Forming a copy SHALL read the meal place when the copy is asked for, and the copy SHALL hold every
meal kept there with its identity, its name, its link if any and its place in the whole list, and
the selected ones in their order. A meal place where nothing has been kept SHALL count as holding no
meals and SHALL NOT refuse the copy. Where the meals cannot be read, or were written by a later
version of DayByDay, the copy SHALL be refused whole for that cause, and the store named SHALL be
the meals only where the record, the roster, the one-offs, the birthday ticks, the happenings and
the present ideas could all be read; a copy the app makes on its own at the copy place SHALL stop
naming them the same way. Forming one SHALL leave the meal place as it found it.

#### Scenario: a copy holds every meal the meal place holds and the selected ones in their order, and none where nothing has been kept there

- **WHEN** "Lasagne", "Risotto" with the link "example.com/risotto", "Ofengemüse" and "Pizza" are
  added in that order through a Meals screen at a meal place, and "Pizza" and then "Lasagne" are
  selected; a commitments screen is opened as of Wednesday 30 December 2026 at that meal place and
  at six other places where nothing has been kept; and a copy is asked for as of that day at 14:32,
  written into a directory of its own
- **THEN** the copy is not refused
- **AND** what is written holds "Lasagne", "Risotto" with that link, "Ofengemüse" and "Pizza" in
  that order, each with the identity the Meals screen lists it with, and as the selected ones
  "Pizza" and then "Lasagne"
- **AND** the content at that meal place is byte-for-byte what it was before the copy was asked for
- **AND** a copy asked for the same way where nothing has been kept at the meal place is not
  refused, holds no meals, and leaves nothing written at that meal place

#### Scenario: a copy is refused whole where the meals cannot be read, naming them only where the other six stores read

- **WHEN** a commitments screen is opened as of Wednesday 30 December 2026 at a meal place holding a
  run of bytes that is not what meals are written as and at six other places where nothing has been
  kept, and a copy is asked for as of that day at 14:32, written into a directory of its own
- **THEN** it is refused as a store that could not be read, naming the meals
- **AND** no file stands in that directory, and the content at that meal place is byte-for-byte what
  it was before the copy was asked for
- **AND** a copy asked for where the meal place holds "Lasagne" and, among the selected ones, the
  identity of a meal it does not hold is refused the same way
- **AND** a copy asked for where the meal place holds meals written in a form one later than the
  form this app writes is refused as a store written by a later version of DayByDay, naming the
  meals
- **AND** a copy asked for where the present-idea place also holds a run of bytes that is not a
  present-idea store is refused as a store that could not be read, naming the present ideas

#### Scenario: a change kept where the meals cannot be read is kept, and the stop names the meals

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a day screen is opened at that roster place and at a record
  place, a one-off place, a birthday place and a happening place where nothing has been kept as of
  Wednesday 30 December 2026, keeping its copy place at a place of its own and asking a clock that
  answers a later minute each time it is asked, from that day at 14:32; a directory of its own is
  given as its copy place through a commitments screen opened at those same places; what is at the
  meal place beside that record place is then made a run of bytes that is not what meals are written
  as; and the row named "Gym" is ticked
- **THEN** the tick is not refused, and a record store opened at that record place holds that tick
- **AND** the stop is a store that could not be read, naming the meals, as of Wednesday 30 December
  2026 at 14:33
- **AND** a copy place opened again at the place it is kept at says that same stop
- **AND** with meals written in a form one later than the form this app writes made to stand there
  instead, the stop is a store written by a later version of DayByDay, naming the meals

### Requirement: A copy place and a commitments screen given no meal place read the meals beside the record place

A copy place and a commitments screen SHALL each be opened with a meal place or with none. One
opened at a record place and given none SHALL read and write the meals in the file of the meal
place's name beside that record place, and a restore a day screen undoes SHALL be put back at the
meal place beside that day screen's record place. Where that record place is the one a day screen
keeps its record at by default, the file beside it SHALL be the place the app names for meals.

#### Scenario: a copy place given no meal place copies the meals kept beside its record place

- **WHEN** "Lasagne" is added through a Meals screen at the file of the meal place's name beside a
  record place in a directory of its own; a commitments screen is opened as of Wednesday 30 December
  2026 at that record place and at a roster place and a one-off place beside it where nothing has
  been kept, given no meal place, and a copy place opened at that record place the same way, given
  no meal place and asking a clock that answers that day at 14:32, is handed to it; and a directory
  of its own is given to it as its copy place
- **THEN** that directory's one file named `DayByDay.daybyday` holds one meal, "Lasagne"
- **AND** a copy that commitments screen is asked for as of that day at 14:33, written into a
  directory of its own, holds the same one meal
- **AND** the file of the meal place's name beside the place a day screen keeps its record at by
  default is the place the app names for meals

### Requirement: A copy made before copies held meals says nothing of them, and a copy's meals are read whole

What is written for a copy SHALL say a form later than the form copies were written in before they
held meals. A file that reads as a copy's form and moment, in an earlier form, SHALL be read as
saying nothing of meals, told apart from a copy that holds none, and SHALL NOT be refused for it. A
copy of a later form SHALL be refused as a damaged copy where the meals are missing from it, where
they do not read as the shape their form has, or where they hold anything that would make a meal
place one that cannot be read. Meals of a form later than the meal store reads SHALL make the copy
one from a later version, whatever else it holds.

#### Scenario: a copy made before copies held meals is read as saying nothing of them, and restoring it leaves the meals on the phone as they are

- **WHEN** "Lasagne" and "Risotto" are added through a Meals screen at a meal place and "Risotto" is
  selected; a commitments screen is opened as of Wednesday 30 December 2026 at that meal place and
  at six other places where nothing has been kept; and it is asked to restore from a file holding a
  copy in the form copies were written in before they held meals, made on that day at 09:07, holding
  a roster of one commitment named "Gym" on a schedule listing all seven weekdays, kept from 1
  January 2026
- **THEN** it is not refused, and the restore awaiting confirmation gives the copy no count of meals
- **AND** once the restore is confirmed, the content at that meal place is byte-for-byte what it
  was, and what the screen keeps is one entry, named "Gym"
- **AND** a copy made through that screen afterwards says a form later than the form that file was
  written in, and holds "Lasagne" and "Risotto", "Risotto" selected
- **AND** a file holding a copy in each of the forms written before that one is read the same way

#### Scenario: a copy whose meals contradict each other is refused as a damaged copy, and one whose meals are of a later form as a copy from a later version

- **WHEN** a commitments screen is opened as of Wednesday 30 December 2026 at seven places where
  nothing has been kept; a copy is made through it as of that day at 14:32; the meals that copy
  holds are then made to hold "Lasagne" and, among the selected ones, the identity of a meal they do
  not hold; and the screen is asked to restore from it
- **THEN** it is refused as a damaged copy, and no restore is awaiting confirmation
- **AND** copies whose meals hold two meals of one identity, "Lasagne" beside "LASAGNE", "Lasagne"
  with the link "focaccia rezept", or "Lasagne" selected twice, and one whose meals are taken out of
  it, are each refused the same way
- **AND** a copy whose meals say a form one later than the meal store writes is refused as a copy
  from a later version, and so is one holding such meals beside a roster that lacks a field its form
  always writes

### Requirement: A commitments screen says how many meals a restore takes away and brings, or that the copy says nothing of them

Asking to restore SHALL write nothing at the meal place. What the restore awaiting confirmation says
SHALL count, for the copy and for the phone, every meal held, selected or not, as one number, and
SHALL say nothing of which are selected. The phone's meals SHALL be read as a copy reads them; where
they cannot be read, for either cause, it SHALL say so in place of the phone's meal count, and SHALL
give every other count as it gives it where they can be read.

Where the copy says nothing of meals, it SHALL give the copy no meal count, and SHALL say that the
meals on the phone stay unless they can be read and there are none. Of any other copy, one that
holds none included, it MUST NOT say that they stay.

#### Scenario: a commitments screen asked to restore says how many meals the copy and the phone hold, selected and not selected together

- **WHEN** "Lasagne", "Risotto" and "Pizza" are added through a Meals screen at a meal place and
  "Risotto" is selected; a commitments screen is opened as of Wednesday 30 December 2026 at that
  meal place and at six other places where nothing has been kept; a copy is made through it as of
  that day at 14:32; "Chili" and "Focaccia" are then added through the Meals screen and "Pizza" is
  deleted; and the commitments screen is asked to restore from that copy
- **THEN** it is not refused, and the restore awaiting confirmation says the copy holds three meals
  and the phone holds four
- **AND** it says no place that cannot be read, and does not say that the meals on the phone stay
- **AND** the content at that meal place is byte-for-byte what it was immediately before it was
  asked

#### Scenario: a commitments screen asked to restore from a copy that holds no meals counts none for it, and does not say the phone's stay

- **WHEN** a commitments screen is opened as of Wednesday 30 December 2026 at seven places where
  nothing has been kept; a copy is made through it as of that day at 14:32; "Lasagne" is then added
  through a Meals screen at that meal place; and the commitments screen is asked to restore from
  that copy
- **THEN** it is not refused, and the restore awaiting confirmation says the copy holds none, as a
  count, and the phone holds one
- **AND** it does not say that the meals on the phone stay

#### Scenario: a commitments screen asked to restore from a copy that says nothing of meals gives it no count, and says the phone's stay unless there are none

- **WHEN** "Lasagne" is added through a Meals screen at a meal place; a commitments screen is opened
  as of Wednesday 30 December 2026 at that meal place and at six other places where nothing has been
  kept; and it is asked to restore from a file holding a copy in the form copies were written in
  before they held meals
- **THEN** it is not refused, the restore awaiting confirmation gives the copy no count of meals and
  says the phone holds one, and it says that the meals on the phone stay
- **AND** where the meal place holds a run of bytes that is not what meals are written as instead,
  it says the meals cannot be read, and that the meals on the phone stay
- **AND** where nothing has been kept at the meal place instead, and where its one meal has been
  deleted, it gives the copy no count, says the phone holds none, and does not say that they stay

#### Scenario: a commitments screen asked to restore where the meal place cannot be read says the meals cannot be read in place of their count

- **WHEN** a commitments screen is opened as of Wednesday 30 December 2026 at seven places where
  nothing has been kept; a copy is made through it as of that day at 14:32; what is at that meal
  place is then made a run of bytes that is not what meals are written as; and the screen is asked
  to restore from that copy
- **THEN** it is not refused
- **AND** the restore awaiting confirmation says the meals cannot be read, gives the phone no count
  of meals, and gives the phone every other count
- **AND** it says the copy holds none
- **AND** it says the same where the meal place holds meals written in a form one later than the
  form this app writes

### Requirement: A restore confirmed makes the meal place hold the copy's meals, and leaves the phone's where the copy says nothing of them

Confirming a restore of a copy that holds meals, or holds none, SHALL write them at the meal place
in the form the meal store writes now, every identity, name and link and both orders with them. No
meal held there before SHALL remain or be merged, whether or not it could be read. Confirming a
restore of a copy that says nothing of meals SHALL leave the meal place exactly as it is, and SHALL
NOT be refused because that place cannot be read or written.

Where a place the restore writes cannot be written, confirming SHALL be refused as a place that
could not be written, and the meal place and the other six places SHALL each be byte-for-byte what
they were. A Meals screen shown again SHALL give back what the meal place then holds, and SHALL keep
a change to it as any other.

#### Scenario: a restore confirmed makes the meal place hold the copy's meals, and the meals there are gone

- **WHEN** "Lasagne", "Risotto" with the link "example.com/risotto" and "Pizza" are added through a
  Meals screen at a meal place, and "Pizza" and then "Lasagne" are selected; a commitments screen is
  opened as of Wednesday 30 December 2026 at that meal place and at six other places where nothing
  has been kept; a copy is made through it as of that day at 14:32; "Lasagne" is then deleted
  through the Meals screen, "Risotto" selected and "Focaccia" added; and the commitments screen is
  asked to restore from that copy and the restore is confirmed
- **THEN** it is not refused
- **AND** the content at that meal place is byte-for-byte what it was when the copy was made
- **AND** the Meals screen, shown again, gives back "Pizza" and then "Lasagne" as the selected ones,
  and "Risotto" with that link as the only other
- **AND** a restore of that copy confirmed where that meal place holds a run of bytes that is not
  what meals are written as leaves the same content there

#### Scenario: a restore confirmed of a copy that holds no meals leaves the phone with none

- **WHEN** a commitments screen is opened as of Wednesday 30 December 2026 at seven places where
  nothing has been kept; a copy is made through it as of that day at 14:32; "Lasagne" is then added
  through a Meals screen at that meal place and selected; and the commitments screen is asked to
  restore from that copy and the restore is confirmed
- **THEN** it is not refused
- **AND** the Meals screen, shown again, lists no meal and says its meals are kept

#### Scenario: a restore confirmed of a copy that says nothing of meals leaves a meal place that cannot be read, or cannot be written, as it was

- **WHEN** a commitments screen is opened as of Wednesday 30 December 2026 at a meal place holding a
  run of bytes that is not what meals are written as and at six other places where nothing has been
  kept; it is asked to restore from a file holding a copy in the form copies were written in before
  they held meals, holding a commitment named "Gym"; and the restore is confirmed
- **THEN** it is not refused, and what the screen keeps is one entry, named "Gym"
- **AND** the content at that meal place is byte-for-byte what it was
- **AND** where nothing has been kept at the meal place instead, nothing stands there afterwards
- **AND** where nothing can be written at the meal place instead — a path beneath an existing
  ordinary file — the restore is not refused either

#### Scenario: meals a restore put back take further changes, and keep the rest of what the copy held

- **WHEN** a copy holding "Lasagne", "Risotto", "Ofengemüse" and "Pizza" in that order, with "Pizza"
  and then "Risotto" selected, is restored through a commitments screen opened as of Wednesday 30
  December 2026 at a meal place holding "Chili" and at six other places where nothing has been kept;
  and a Meals screen opened at that meal place afterwards is asked to move "Risotto" before "Pizza",
  to change "Ofengemüse" to that name with the link "example.com/ofen", and to add "Chili"
- **THEN** none of the three is refused
- **AND** a Meals screen opened there once more gives back "Risotto" and then "Pizza" as the
  selected ones, and "Lasagne", "Ofengemüse" with that link and then "Chili" as the others
- **AND** a copy asked for afterwards is not refused, and holds the same

#### Scenario: a restore refused where the meal place cannot be written leaves the seven places as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; the idea "Book voucher" is added to the contact "kate" in a
  present-idea store at a present-idea place; a commitments screen is opened as of Wednesday 30
  December 2026 at those places, at a record place, a one-off place, a birthday place and a
  happening place where nothing has been kept, and at a meal place where nothing can be written — a
  path beneath an existing ordinary file; and it is asked to restore from a copy holding a
  commitment named "Journaling" and the meal "Lasagne", and the restore is confirmed
- **THEN** it is refused as a place that could not be written
- **AND** the content at the roster place and the present-idea place is byte-for-byte what it was
  immediately before the restore was confirmed, and nothing stands at the other five places
- **AND** what it keeps is one entry, named "Gym", it holds no copy restored and no restore is
  awaiting confirmation
- **AND** where the meal place holds "Risotto" and the present-idea place is the one where nothing
  can be written, a restore of a copy that says nothing of meals is refused the same way, and the
  content at the meal place is byte-for-byte what it was

### Requirement: A restore stopped before it was whole is undone at the meal place too

A restore that writes the meal place SHALL keep what stood there, or that nothing stood there, in
the restore in progress it keeps before it writes anything. One stopped before it was whole SHALL be
undone at the meal place with every other place it was to write when a commitments screen or a day
screen next opens them, before anything is read from them, putting back what stood at the meal place
before it began and saying nothing. A restore in progress that says nothing of the meal place, kept
before restores wrote it or by a restore of a copy that says nothing of meals, SHALL be undone
leaving the meal place as it then stands.

#### Scenario: a restore stopped before it was whole is undone at the meal place when the places are next opened

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; "Lasagne" is added through a Meals screen at the meal place
  beside a record place; a restore of a copy holding a commitment named "Journaling" and the meal
  "Risotto", selected, and nothing else, is left having written all seven places, with the restore
  in progress it left standing; and a commitments screen is opened at those places as of Wednesday
  30 December 2026
- **THEN** what it keeps is one entry, named "Gym"
- **AND** the content at all seven places is byte-for-byte what it was before that restore began,
  and no restore in progress stands
- **AND** a day screen of that commitment opened at those places instead, on that day, leaves the
  same content at all seven places and no restore in progress standing

#### Scenario: a stopped restore that says nothing of the meal place is undone leaving the meals as they stand

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a restore of a copy holding a commitment named "Journaling"
  is left having written the record place, the roster place, the one-off place, the birthday place,
  the happening place and the present-idea place, with a restore in progress in the form it had
  before restores wrote the meal place standing beside the record place; "Lasagne" is added through
  a Meals screen at the meal place beside that record place; and a commitments screen is opened at
  those places as of Wednesday 30 December 2026
- **THEN** what it keeps is one entry, named "Gym", and no restore in progress stands
- **AND** the content at that meal place is byte-for-byte what the Meals screen left there
- **AND** a restore of a copy that says nothing of meals, left having written those same six places
  with the restore in progress it left standing, is undone the same way and leaves the meal place
  the same

### Requirement: A change a person keeps to a meal writes a copy at the copy place

Where a copy place is set, a Meals screen handed it SHALL write one copy there after every change a
person keeps at its meal place, as of the moment its clock answers once that change is kept: a meal
added, changed, deleted once the deletion is confirmed, selected, taken back or moved. That copy
SHALL hold the meals as they then stand. An ask that is refused, and one that asks for no change,
SHALL write no copy and SHALL leave the last copy as it was, and so SHALL asking for a deletion,
cancelling it and the screen being shown again. A copy that cannot be made SHALL refuse no meal
change, as it refuses no other change.

#### Scenario: a meal added, changed, selected, moved, taken back and deleted through a Meals screen each write a copy at the copy place

- **WHEN** a Meals screen is opened at a meal place beside six other places, nothing kept at any of
  the seven, handed a copy place kept at a place of its own and asking a clock that answers a later
  minute each time it is asked, from Wednesday 30 December 2026 at 14:32; a directory of its own is
  given as that copy place through a commitments screen opened at those same places; and, through
  the Meals screen, "Lasagne" is added, "Risotto" is added, "Lasagne" is selected, "Risotto" is
  selected, "Risotto" is moved before "Lasagne", "Risotto" is taken back, "Risotto" is changed to
  the name "Risotto verde", and it is deleted once the deletion is confirmed
- **THEN** none of the eight is refused
- **AND** the copy at that directory after each of the eight holds the meals and the selected ones
  exactly as that change left them at the meal place
- **AND** the last copy made is Wednesday 30 December 2026 at 14:40, and holds "Lasagne" alone,
  selected

#### Scenario: an ask of a Meals screen that is refused, or that asks for no change, writes no copy at the copy place

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne" and "Risotto", with "Risotto"
  selected, beside six other places where nothing has been kept, handed a copy place kept at a place
  of its own and asking a clock that answers a later minute each time it is asked, from Wednesday 30
  December 2026 at 14:32; a directory of its own is given as that copy place through a commitments
  screen opened at those same places; and, through the Meals screen, an empty name is added and
  refused, "Lasagne" is changed to the name "risotto" and refused, "Lasagne" is changed to the name
  it has, "Risotto" is selected again, "Lasagne" is taken back, "Lasagne" is moved to the end, its
  deletion is asked for and cancelled, and the screen is shown again
- **THEN** the last copy made is still Wednesday 30 December 2026 at 14:32, and no stop stands
- **AND** the content at that meal place is byte-for-byte what it was before
- **AND** once the meal place is made so that it can be read from but not written to, "Pizza" added
  is refused as not kept, and the last copy made is still the same

#### Scenario: a meal added where the copy place cannot be written is kept and is not refused

- **WHEN** a Meals screen is opened at a meal place beside six other places, nothing kept at any of
  the seven, handed a copy place kept at a place of its own and asking a clock that answers a later
  minute each time it is asked, from Wednesday 30 December 2026 at 14:32; a directory that cannot be
  written to is given as that copy place through a commitments screen opened at those same places;
  and "Lasagne" is added through the Meals screen
- **THEN** the add is not refused, and a Meals screen opened afterwards at that meal place lists
  "Lasagne"
- **AND** the stop is the folder that cannot be written, as of Wednesday 30 December 2026 at 14:32

### Requirement: A Meals screen that cannot read its meals says a copy can be restored and where

A Meals screen SHALL say that a copy can be restored and SHALL name Settings as where, exactly while
it says that its meals are not kept for a cause that is not a later version of DayByDay. It MUST NOT
say it where its meals were written by a later version, and MUST NOT say it where it is keeping
them. What it says SHALL be words alone, offering nothing to act on, and saying it SHALL read no
place and change nothing. Whether a day screen says a copy can be restored MUST NOT depend on the
meals.

#### Scenario: a Meals screen that cannot read its meals says a copy can be restored, and says nothing of it where they were written by a later version

- **WHEN** a run of bytes that is not what meals are written as is written at a meal place, and a
  Meals screen is opened at it
- **THEN** it says its meals are not kept, and says a copy can be restored, naming Settings as where
- **AND** one opened at a meal place holding meals written in a form one later than the form this
  app writes, and one opened where nothing has been kept, each say nothing about restoring a copy
- **AND** a day screen of no commitments at all opened as of Wednesday 30 December 2026 at a record
  place beside that first meal place, and at a roster place, a one-off place, a birthday place and a
  happening place, nothing kept at any of the five, says nothing about restoring a copy
- **AND** once that first meal place holds "Lasagne" instead and the Meals screen is shown again, it
  says nothing about restoring a copy

## RENAMED Requirements

- FROM: `### Requirement: A take-out is the files at the six places exactly as they lie`
- TO: `### Requirement: A take-out is the files at the seven places exactly as they lie`

## MODIFIED Requirements

### Requirement: A copy is read whole, and a file that cannot be restored is refused for its own reason

A commitments screen asked to restore from a file SHALL read that file whole when it is asked, and
SHALL write nothing anywhere in reading it. A file that cannot be read, or whose content does not
read as a copy's own form and a moment, SHALL be refused as not a copy, whatever it is named. A file
that does read as a copy's form and moment, whose own form or the form of any store it holds is
later than this app reads, SHALL be refused as a copy from a later version. Any other such file
lacking a store its form holds, or holding one not reading as the shape its form has, SHALL be
refused as a damaged copy. A store held in an earlier form SHALL be read as the value that form
holds. A refused file SHALL leave no restore awaiting confirmation.

#### Scenario: a file that does not read as a copy's form and moment is refused as not a copy

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, and it is asked to restore from a file named
  `DayByDay 2026-08-31 14.32.daybyday` holding a run of bytes that is not a copy
- **THEN** it is refused as not a copy
- **AND** no restore is awaiting confirmation, and nothing is written at any of the three places
- **AND** a file holding a copy's form and no moment, a file holding a form number no version of the
  app writes, and a location where no file stands are each refused the same way

#### Scenario: a copy whose own form is later than this app reads is refused as a copy from a later version

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept; a copy is made through it as of that day at
  14:32; the form that copy says it is written in is then made one later than a copy is written in
  now; and the screen is asked to restore from it
- **THEN** it is refused as a copy from a later version
- **AND** a copy of the form written now, holding a roster whose form is one later than a roster
  store writes, is refused the same way

#### Scenario: a copy holding a store that does not read is refused as a damaged copy

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place,
  a record place and a one-off place where nothing has been kept as of Monday 31 August 2026; a copy
  is made through it as of that day at 14:32; the roster that copy holds is then made to lack a field
  its form always writes; and the screen is asked to restore from it
- **THEN** it is refused as a damaged copy
- **AND** a copy holding no one-offs at all, and one whose record carries a field its form has no
  place for, are each refused the same way

#### Scenario: a copy holding a store of a later form beside a store that does not read is refused as a copy from a later version

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept; a copy is made through it as of that day at
  14:32; the roster that copy holds is then made one form later than a roster store writes, and its
  record is made a value that is not a record; and the screen is asked to restore from it
- **THEN** it is refused as a copy from a later version

#### Scenario: a copy holding stores in the earliest forms they are read in is read as what those forms hold

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, and it is asked to restore from a copy of
  the form written now, made on that day at 14:32, holding a roster of one commitment named "Gym" in
  the earliest form a roster store reads and a history keeping it on Sunday 30 August 2026 in the
  earliest form a record store reads
- **THEN** it is not refused
- **AND** the restore awaiting confirmation says the copy keeps one commitment, has stopped none and
  holds no one-offs

### Requirement: A restore confirmed makes the present-idea place hold the copy's present ideas, and nothing of what was there

Confirming a restore SHALL write the present ideas the copy holds at the present-idea place, in the
form the present-idea store writes now, each against its contact, in its order and with its mark,
and no idea held there before SHALL remain or be merged, whether or not what was there could be
read. Where the present-idea place cannot be written, confirming SHALL be refused as a place that
could not be written, and the present-idea place and the other six places SHALL each be
byte-for-byte what they were before it was confirmed. A Birthdays screen shown again afterwards
SHALL give back what the restore wrote there, as it reads its place whenever it is shown again.

#### Scenario: a restore confirmed makes the present-idea place hold the copy's present ideas, and the ideas there are gone

- **WHEN** the idea "Book voucher" is added to the contact "kate" in a present-idea store at a
  present-idea place; a Birthdays screen is opened at it as of Tuesday 13 October 2026 with
  birthdays on and a calendar handing the contact "kate"'s birthday worded "Kate Bell's 48th
  Birthday" on 14 November 2026 and the contact "john"'s worded "John Appleseed's 40th Birthday" on
  5 June 2027; a commitments screen is opened on that day at that present-idea place and at a record
  place, a roster place, a one-off place, a birthday place and a happening place where nothing has
  been kept; a copy is made through it as of that day at 14:32; "Book voucher" is then marked given
  through the Birthdays screen and the idea "Scarf" added through it to John's line; and the
  commitments screen is asked to restore from that copy and the restore is confirmed
- **THEN** it is not refused
- **AND** the content at that present-idea place is byte-for-byte what a present-idea store writes
  for "Book voucher" against "kate", not given, and nothing else
- **AND** the Birthdays screen, shown again on that day, says "1 idea" on Kate's line and nothing of
  ideas on John's
- **AND** a restore of that copy confirmed where that present-idea place holds a run of bytes that is
  not a present-idea store leaves the same content there

#### Scenario: a restore refused where the present-idea place cannot be written leaves the six places as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Monday 12 October 2026 is kept at
  a record place; a one-off named "Book dentist" on 25 October 2026 is kept at a one-off place; a
  commitments screen is opened as of Tuesday 13 October 2026 at those places, at a birthday place
  and a happening place where nothing has been kept, and at a present-idea place where nothing can
  be written — a path beneath an existing ordinary file; and it is asked to restore from a copy
  holding a commitment named "Journaling" and the idea "Book voucher" against the contact "kate",
  and the restore is confirmed
- **THEN** it is refused as a place that could not be written
- **AND** the content at the record place, the roster place and the one-off place is byte-for-byte
  what it was immediately before the restore was confirmed, and nothing stands at the birthday place,
  the happening place or the present-idea place
- **AND** what it keeps is one entry, named "Gym", it holds no copy restored and no restore is
  awaiting confirmation

### Requirement: A restore stopped before it was whole is undone at the present-idea place too

A restore SHALL keep what stood at the present-idea place, or that nothing stood there, in the
restore in progress it keeps before it writes anything. A restore stopped before it was whole SHALL
be undone at the present-idea place with every other place it was to write when a commitments screen
or a day screen next opens them, before anything is read from them, putting back what stood at the
present-idea place before it began and saying nothing. A restore in progress kept before restores
wrote the present-idea place SHALL be undone leaving the present-idea place as it stands.

#### Scenario: a restore stopped before it was whole is undone at the present-idea place when the places are next opened

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; the idea "Book voucher" is added to the contact
  "kate" in a present-idea store at the present-idea place beside a record place; a restore of a
  copy holding a commitment named "Journaling" and the idea "Scarf" against the contact "john", and
  nothing else, is left having written the record place, the roster place, the one-off place, the
  birthday place, the happening place and the present-idea place, with the restore in progress it
  left standing; and a commitments screen is opened at those places as of Tuesday 13 October 2026
- **THEN** what it keeps is one entry, named "Gym"
- **AND** the content at all six places is byte-for-byte what it was before that restore began, and
  no restore in progress stands
- **AND** a day screen of that commitment opened at those places instead, on that day, leaves the
  same content at all six places and no restore in progress standing
- **AND** a restore in progress kept in the form it had before restores wrote the present-idea place,
  standing beside that record place instead, is undone the same way and leaves the content at the
  present-idea place byte-for-byte what it was

### Requirement: A take-out is the files at the seven places exactly as they lie

A take-out SHALL be the file standing at each of the record place, the roster place, the one-off
place, the birthday place, the happening place, the present-idea place and the meal place, each as
it lies and under the name it lies under, together with a save in progress and a restore in progress
still standing beside them. A place where no file stands SHALL contribute none and SHALL NOT refuse
the take-out. Forming a take-out SHALL read no store as a value, SHALL bring nothing to the form the
app writes now, SHALL undo no save in progress and no restore in progress, and SHALL leave every one
of those files byte-for-byte as it found them. The copy place SHALL NOT be taken out.

#### Scenario: a take-out hands out the three files byte-for-byte under the names they lie under

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a one-off named "Book dentist" on 25 September 2026
  is kept at a one-off place; what is at the record place beside them is made a run of bytes that is
  not a record; and a commitments screen opened at those three places as of Monday 31 August 2026 is
  asked for a take-out, written into a directory of its own
- **THEN** it is not refused, and three files stand there, named as the files at the three places are
  named
- **AND** each holds byte-for-byte what stands at the place it was taken from
- **AND** a take-out of a roster kept in the earliest form a roster store reads hands out those same
  bytes, unchanged

#### Scenario: a take-out where nothing has been kept at a place hands out only the files that stand

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a run
  of bytes that is not a roster, and at a record place and a one-off place where nothing has been
  kept, and it is asked for a take-out, written into a directory of its own
- **THEN** it is not refused, and one file stands there, holding byte-for-byte what is at that roster
  place
- **AND** nothing is written at the record place or the one-off place

#### Scenario: a take-out hands out a save in progress and a restore in progress that could not be undone

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a run of bytes that is not a save in progress and a
  run of bytes that is not a restore in progress are each kept where one is kept beside the record
  place; and a commitments screen opened at those places and at a one-off place where nothing has
  been kept as of Monday 31 August 2026 is asked for a take-out, written into a directory of its own
- **THEN** it is not refused, and the file at the roster place, the save in progress and the restore
  in progress each stand there, byte-for-byte as they lie
- **AND** the save in progress and the restore in progress are still at their places, byte-for-byte
  what they were

#### Scenario: a take-out does not hand out the copy place

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a record place holding a run
  of bytes that is not a record, and at a roster place and a one-off place where nothing has been
  kept, keeping its copy place at a place of its own in the directory those three stand in and asking
  a clock that answers that day at 14:32; a directory of its own is given to it as its copy place;
  and it is asked for a take-out, written into a directory of its own
- **THEN** it is not refused, and one file stands there, holding byte-for-byte what is at that record
  place
- **AND** nothing it hands out was taken from the place the copy place is kept at, and the copy place
  still says the folder it was given

#### Scenario: a take-out hands out the file at the birthday place byte-for-byte under the name it lies under

- **WHEN** the birthday of the contact "kate" worded "Kate Bell's 48th Birthday" on 25 September 2026
  is ticked at a birthday place; what is at a record place is made a run of bytes that is not a
  record; and a commitments screen opened at those two places and at a roster place and a one-off
  place where nothing has been kept as of Monday 31 August 2026 is asked for a take-out, written into
  a directory of its own
- **THEN** it is not refused, and two files stand there, named as the files at the record place and
  the birthday place are named
- **AND** the one named as the file at the birthday place holds byte-for-byte what stands there

#### Scenario: a take-out hands out the file at the happening place byte-for-byte under the name it lies under

- **WHEN** a happening named "Kopfweh" is added to a happening store at a happening place, with one
  occurrence noted there on 2 October 2026 at 09:10; what is at a record place is made a run of
  bytes that is not a record; and a commitments screen opened at those two places and at a roster
  place, a one-off place and a birthday place where nothing has been kept as of Saturday
  3 October 2026 is asked for a take-out, written into a directory of its own
- **THEN** it is not refused, and two files stand there, named as the files at the record place and
  the happening place are named
- **AND** the one named as the file at the happening place holds byte-for-byte what stands there

#### Scenario: a take-out hands out the file at the present-idea place byte-for-byte under the name it lies under

- **WHEN** the idea "Book voucher" is added to the contact "kate" in a present-idea store at a
  present-idea place; what is at a record place is made a run of bytes that is not a record; and a
  commitments screen opened at those two places and at a roster place, a one-off place, a birthday
  place and a happening place where nothing has been kept as of Tuesday 13 October 2026 is asked for
  a take-out, written into a directory of its own
- **THEN** it is not refused, and two files stand there, named as the files at the record place and
  the present-idea place are named
- **AND** the one named as the file at the present-idea place holds byte-for-byte what stands there

#### Scenario: a take-out hands out the file at the meal place byte-for-byte under the name it lies under

- **WHEN** "Lasagne" is added through a Meals screen at a meal place and selected; what is at a
  record place is made a run of bytes that is not a record; and a commitments screen opened at those
  two places and at five other places where nothing has been kept as of Wednesday 30 December 2026
  is asked for a take-out, written into a directory of its own
- **THEN** it is not refused, and two files stand there, named as the files at the record place and
  the meal place are named
- **AND** the one named as the file at the meal place holds byte-for-byte what stands there

### Requirement: A commitments screen offers a take-out only while a store cannot be read, and says which

A commitments screen SHALL offer a take-out exactly while at least one of its seven places cannot be
read, whether what lies there is not a store of its kind or was written by a later version of
DayByDay; where all seven read it SHALL offer none. With the offer it SHALL say every place that
cannot be read, in the order record, roster, one-offs, birthday ticks, happenings, present ideas,
meals, and for each SHALL say which of the two is so. It SHALL read the seven places when it is
opened, when the app is shown again and when a restore is confirmed, and MUST NOT read them because
it is drawn. A screen holding a save in progress or a restore in progress it could not undo SHALL
say the record, the roster and the one-offs could not be read, and the other four only where they
cannot.

#### Scenario: a commitments screen whose three places all read offers no take-out

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place, and a commitments screen is opened at that roster
  place, a record place and a one-off place where nothing has been kept as of Monday 31 August 2026
- **THEN** it offers no take-out, and says no place that could not be read

#### Scenario: a commitments screen offers a take-out naming every place that cannot be read, in the order record, roster, one-offs

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a record place, a roster
  place and a one-off place each holding a run of bytes that is not a store of its kind
- **THEN** it offers a take-out, and says the record, then the roster, then the one-offs, each as a
  place that could not be read
- **AND** a screen opened where only the one-off place holds such a run of bytes offers one and says
  the one-offs alone

#### Scenario: a commitments screen offers a take-out over a store written by a later version, and says so rather than that it could not be read

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a
  roster written in a form one later than the form this app writes, and at a record place and a
  one-off place where nothing has been kept
- **THEN** it offers a take-out, and says the roster as a place written by a later version of
  DayByDay, told apart from one that could not be read
- **AND** a screen opened where the record place holds a record written in a later form and the
  one-off place holds a run of bytes that is not a one-off holder says the record as written by a
  later version and the one-offs as a place that could not be read

#### Scenario: a commitments screen shown again says what the three places then hold

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept; what is at that record place is then made a
  run of bytes that is not a record; and the screen is shown again as of that same day
- **THEN** it offered no take-out before it was shown again, and offers one afterwards, saying the
  record
- **AND** with what is at that record place then made readable, it still offers one until it is shown
  again, and offers none once it is

#### Scenario: a commitments screen that confirmed a restore offers no take-out

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a record place holding a run
  of bytes that is not a record, and at a roster place and a one-off place where nothing has been
  kept; and it is asked to restore from a copy made on that day at 14:32 holding a roster of one
  commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, and the
  restore is confirmed
- **THEN** it offered a take-out before the restore was confirmed, and offers none afterwards

#### Scenario: a commitments screen holding a save in progress it could not undo offers a take-out naming all three

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a run of bytes that is not a save in progress is kept
  where one is kept beside a record place where nothing has been kept; and a commitments screen is
  opened at those places and at a one-off place where nothing has been kept as of Monday 31 August
  2026
- **THEN** it offers a take-out, and says the record, the roster and the one-offs, each as a place
  that could not be read

#### Scenario: a commitments screen offers a take-out over birthday ticks that cannot be read, naming them after the one-offs

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a record place, a roster
  place and a one-off place where nothing has been kept, and a birthday place holding a run of bytes
  that is not what birthday ticks are written as
- **THEN** it offers a take-out, and says the birthday ticks alone, as a place that could not be read
- **AND** a screen opened where the one-off place also holds a run of bytes that is not a one-off
  holder says the one-offs and then the birthday ticks
- **AND** a screen opened where the birthday place holds birthday ticks written in a form one later
  than the form this app writes says the birthday ticks as written by a later version of DayByDay,
  told apart from ones that could not be read

#### Scenario: a commitments screen holding a restore in progress it could not undo names the birthday ticks only where they cannot be read

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; the birthday of the contact "kate" worded "Kate
  Bell's 48th Birthday" on 25 September 2026 is ticked at a birthday place; a run of bytes that is
  not a restore in progress is kept where one is kept beside a record place where nothing has been
  kept; and a commitments screen is opened at those places and at a one-off place where nothing has
  been kept as of Monday 31 August 2026
- **THEN** it offers a take-out, and says the record, the roster and the one-offs, each as a place
  that could not be read, and says nothing of the birthday ticks
- **AND** with that birthday place holding a run of bytes that is not what birthday ticks are written
  as instead, it says the record, the roster, the one-offs and then the birthday ticks

#### Scenario: a commitments screen offers a take-out over happenings that cannot be read, naming them after the birthday ticks

- **WHEN** a commitments screen is opened as of Saturday 3 October 2026 at a record place, a roster
  place, a one-off place and a birthday place where nothing has been kept, and a happening place
  holding a run of bytes that is not a happening store
- **THEN** it offers a take-out, and says the happenings alone, as a place that could not be read
- **AND** a screen opened where the birthday place also holds a run of bytes that is not what
  birthday ticks are written as says the birthday ticks and then the happenings
- **AND** a screen opened where the happening place holds a happening store written in a form one
  later than the form this app writes says the happenings as written by a later version of DayByDay,
  told apart from ones that could not be read
- **AND** a screen holding a restore in progress it could not undo says the record, the roster and
  the one-offs and nothing of the happenings where the happening place holds "Kopfweh", and says the
  happenings after the one-offs where it holds that run of bytes

#### Scenario: a commitments screen offers a take-out over present ideas that cannot be read, naming them after the happenings

- **WHEN** a commitments screen is opened as of Tuesday 13 October 2026 at a record place, a roster
  place, a one-off place, a birthday place and a happening place where nothing has been kept, and a
  present-idea place holding a run of bytes that is not a present-idea store
- **THEN** it offers a take-out, and says the present ideas alone, as a place that could not be read
- **AND** a screen opened the same way, handed a birthday switch that is off, says the same
- **AND** a screen opened where the happening place also holds a run of bytes that is not a
  happening store says the happenings and then the present ideas
- **AND** a screen opened where the present-idea place holds a present-idea store written in a form
  one later than the form this app writes says the present ideas as written by a later version of
  DayByDay, told apart from ones that could not be read
- **AND** a screen holding a restore in progress it could not undo says the record, the roster and
  the one-offs and nothing of the present ideas where the present-idea place holds "Book voucher"
  against the contact "kate", and says the present ideas after the one-offs where it holds that run
  of bytes

#### Scenario: a commitments screen offers a take-out over meals that cannot be read, naming them after the present ideas

- **WHEN** a commitments screen is opened as of Wednesday 30 December 2026 at a meal place holding a
  run of bytes that is not what meals are written as and at six other places where nothing has been
  kept
- **THEN** it offers a take-out, and says the meals alone, as a place that could not be read
- **AND** a screen opened where the present-idea place also holds a run of bytes that is not a
  present-idea store says the present ideas and then the meals
- **AND** a screen opened where the meal place holds meals written in a form one later than the form
  this app writes says the meals as written by a later version of DayByDay, told apart from ones
  that could not be read
- **AND** a screen holding a restore in progress it could not undo says the record, the roster and
  the one-offs and nothing of the meals where the meal place holds "Lasagne", and says the meals
  after the one-offs where it holds that run of bytes

#### Scenario: a commitments screen that restored a copy saying nothing of meals still offers a take-out over meals that cannot be read

- **WHEN** a commitments screen is opened as of Wednesday 30 December 2026 at a meal place holding a
  run of bytes that is not what meals are written as and at six other places where nothing has been
  kept; it is asked to restore from a file holding a copy in the form copies were written in before
  they held meals; and the restore is confirmed
- **THEN** it offers a take-out, and says the meals alone, as a place that could not be read
- **AND** a take-out it is then asked for hands out, among the files, the one at the meal place,
  byte-for-byte what it was before the restore

#### Scenario: a commitments screen that restored a copy holding no meals over meals that cannot be read offers no take-out

- **WHEN** a copy is made through a commitments screen opened as of Wednesday 30 December 2026 at
  seven places where nothing has been kept; what is at that meal place is then made a run of bytes
  that is not what meals are written as; the screen is shown again as of that same day and asked to
  restore from that copy; and the restore is confirmed
- **THEN** it offered a take-out before the restore was confirmed, naming the meals, and offers none
  afterwards

### Requirement: A commitments screen takes out the files when it is asked, and holds nothing about one it took out

Asked for a take-out, a commitments screen SHALL write every file that take-out holds where it is
given to write take-outs into, each under the name it lies under at its place, and SHALL answer
where each was written, in the order record, roster, one-offs, birthday ticks, happenings, present
ideas, meals, save in progress, restore in progress. It SHALL write nothing else anywhere, and a
take-out it makes MUST NOT stand where the files of another it made stand. Asked for one where it
offers none, it SHALL hand out nothing and write nothing. A take-out it made SHALL leave the screen
exactly as it was: what it keeps, what it has stopped, the commitment awaiting confirmation, the
commitment awaiting deletion, the name typed back and the refused change it holds SHALL each be what
they were, and it SHALL say nothing of its own about a take-out it made.

#### Scenario: a commitments screen asked for a take-out answers where every file was written, in the order record, roster, one-offs

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a one-off named "Book dentist" on 25 September 2026
  is kept at a one-off place; what is at the record place beside them is made a run of bytes that is
  not a record; and a commitments screen opened at those three places as of Monday 31 August 2026 is
  asked for a take-out, written into a directory of its own
- **THEN** it answers three places, the record's first, then the roster's, then the one-offs', and a
  file stands at each
- **AND** the directory it was given holds those three files and no other

#### Scenario: a take-out made leaves a commitments screen's lists and what it is awaiting exactly as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, and one named "Journaling" alike in every other way are taken on at a roster place;
  "Journaling" is stopped there as of Sunday 30 August 2026; a one-off place beside them is made a
  run of bytes that is not a one-off holder; a commitments screen is opened at those places and at a
  record place where nothing has been kept as of Monday 31 August 2026; it is asked to delete "Gym"
  and "Gym" is typed back; and a take-out is asked for
- **THEN** what it keeps is one entry, named "Gym", and what it has stopped is one entry, named
  "Journaling"
- **AND** "Gym" is still awaiting deletion, with "Gym" still typed back
- **AND** nothing is awaiting confirmation

#### Scenario: a take-out made leaves a refused change standing and says nothing of its own

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a one-off place beside it is made a run of bytes
  that is not a one-off holder; a commitments screen is opened at those places and at a record place
  where nothing has been kept as of Monday 31 August 2026; a second commitment named "Gym" on that
  same rhythm and day is defined through it and refused for its name; and a take-out is asked for
- **THEN** the take-out is not refused, and the screen still holds that refused definition against
  defining a commitment
- **AND** it says nothing of its own about the take-out it made

#### Scenario: a take-out asked for where a commitments screen offers none hands out nothing and writes nothing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place, and a commitments screen opened at that roster
  place, a record place and a one-off place where nothing has been kept as of Monday 31 August 2026
  is asked for a take-out, written into a directory of its own
- **THEN** it answers no place at all, and is not refused
- **AND** no file stands in that directory, and the content at the roster place is byte-for-byte what
  it was immediately after the screen was opened

#### Scenario: a take-out asked for twice leaves the files of the first standing

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a run
  of bytes that is not a roster, and at a record place and a one-off place where nothing has been
  kept; a take-out is asked for, written into a directory of its own; and a take-out is asked for
  again, written into that same directory
- **THEN** neither is refused, and the two answer different places
- **AND** the file the first answered still holds byte-for-byte what it held

#### Scenario: a commitments screen asked for a take-out answers the birthday ticks' file after the one-offs' and before a save in progress

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a one-off named "Book dentist" on 25 September 2026
  is kept at a one-off place; the birthday of the contact "kate" worded "Kate Bell's 48th Birthday"
  on 25 September 2026 is ticked at a birthday place; a run of bytes that is not a save in progress
  is kept where one is kept beside a record place where nothing has been kept; and a commitments
  screen opened at those four places as of Monday 31 August 2026 is asked for a take-out, written
  into a directory of its own
- **THEN** it answers four places: the roster's, then the one-offs', then the birthday ticks', then
  the save in progress's
- **AND** the directory it was given holds those four files and no other

#### Scenario: a commitments screen asked for a take-out answers the happenings' file after the birthday ticks' and before a save in progress

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; the birthday of the contact "kate" worded "Kate
  Bell's 48th Birthday" on 25 September 2026 is ticked at a birthday place; a happening named
  "Kopfweh" is added to a happening store at a happening place; a run of bytes that is not a save in
  progress is kept where one is kept beside a record place where nothing has been kept; and a
  commitments screen opened at those places and at a one-off place where nothing has been kept as
  of Saturday 3 October 2026 is asked for a take-out, written into a directory of its own
- **THEN** it answers four places: the roster's, then the birthday ticks', then the happenings',
  then the save in progress's
- **AND** the directory it was given holds those four files and no other

#### Scenario: a commitments screen asked for a take-out answers the present ideas' file after the happenings' and before a save in progress

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a happening named "Kopfweh" is added to a happening
  store at a happening place; the idea "Book voucher" is added to the contact "kate" in a
  present-idea store at a present-idea place; a run of bytes that is not a save in progress is kept
  where one is kept beside a record place where nothing has been kept; and a commitments screen
  opened at those places and at a one-off place and a birthday place where nothing has been kept as
  of Tuesday 13 October 2026 is asked for a take-out, written into a directory of its own
- **THEN** it answers four places: the roster's, then the happenings', then the present ideas',
  then the save in progress's
- **AND** the directory it was given holds those four files and no other

#### Scenario: a commitments screen asked for a take-out answers the meals' file after the present ideas' and before a save in progress

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; the idea "Book voucher" is added to the contact "kate" in a
  present-idea store at a present-idea place; "Lasagne" is added through a Meals screen at a meal
  place; a run of bytes that is not a save in progress is kept where one is kept beside a record
  place where nothing has been kept; and a commitments screen opened at those places and at a
  one-off place, a birthday place and a happening place where nothing has been kept as of Wednesday
  30 December 2026 is asked for a take-out, written into a directory of its own
- **THEN** it answers four places: the roster's, then the present ideas', then the meals', then the
  save in progress's
- **AND** the directory it was given holds those four files and no other

### Requirement: A take-out that cannot be made hands out nothing and leaves the places as they were

Where a file the take-out holds cannot be handed over as it lies, or where the files cannot be
written where they are to be written, a commitments screen SHALL hand out no file at all and SHALL
answer why: a store that could not be taken out, naming it, or a place that could not be written,
naming none, told apart from one another. A save in progress and a restore in progress SHALL each be
named as the record, the place they stand beside. It SHALL leave no file of its own where it was to
write, and each of the seven places and both in-progress files SHALL be byte-for-byte what they
were. What the screen then holds about the refused take-out is the refused change it holds for every
other change it would not make.

#### Scenario: a take-out refused names the store that could not be taken out and hands out none of the others

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; the record place beside it is made a directory
  holding nothing rather than a file; and a commitments screen opened at those places and at a
  one-off place where nothing has been kept as of Monday 31 August 2026 is asked for a take-out,
  written into a directory of its own
- **THEN** it is refused as a store that could not be taken out, naming the record
- **AND** no file stands in that directory
- **AND** the content at that roster place is byte-for-byte what it was immediately after the screen
  was opened
- **AND** a take-out refused over a save in progress that cannot be handed over is refused the same
  way, naming the record

#### Scenario: a take-out that cannot be written where it is to be written is refused as a place that could not be written

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a run
  of bytes that is not a roster, and at a record place and a one-off place where nothing has been
  kept, and it is asked for a take-out, written into a directory that cannot be written to
- **THEN** it is refused as a place that could not be written, told apart from a store that could not
  be taken out, and naming no store
- **AND** no file stands in that directory

#### Scenario: a take-out refused replaces the refused change a commitments screen held

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place,
  a record place where nothing has been kept, and a one-off place holding a run of bytes that is not
  a one-off holder as of Monday 31 August 2026; a second commitment named "Gym" on that same rhythm
  and day is defined through it and refused for its name; and a take-out is asked for, written into
  a directory that cannot be written to
- **THEN** the screen holds the refused take-out, and no longer holds the refused definition

#### Scenario: a take-out refused over the birthday place names the birthday ticks and hands out none of the others

- **WHEN** a roster place holds a run of bytes that is not a roster; a birthday place beside it is
  made a directory holding nothing rather than a file; and a commitments screen opened at those places
  and at a record place and a one-off place where nothing has been kept as of Monday 31 August 2026
  is asked for a take-out, written into a directory of its own
- **THEN** it is refused as a store that could not be taken out, naming the birthday ticks
- **AND** no file stands in that directory
- **AND** the content at that roster place is byte-for-byte what it was, and that birthday place is
  still a directory holding nothing

#### Scenario: a take-out refused over the happening place names the happenings and hands out none of the others

- **WHEN** a roster place holds a run of bytes that is not a roster; a happening place beside it is
  made a directory holding nothing rather than a file; and a commitments screen opened at those
  places and at a record place, a one-off place and a birthday place where nothing has been kept as
  of Saturday 3 October 2026 is asked for a take-out, written into a directory of its own
- **THEN** it is refused as a store that could not be taken out, naming the happenings
- **AND** no file stands in that directory
- **AND** the content at that roster place is byte-for-byte what it was, and that happening place is
  still a directory holding nothing

#### Scenario: a take-out refused over the present-idea place names the present ideas and hands out none of the others

- **WHEN** a roster place holds a run of bytes that is not a roster; a present-idea place beside it
  is made a directory holding nothing rather than a file; and a commitments screen opened at those
  places and at a record place, a one-off place, a birthday place and a happening place where
  nothing has been kept as of Tuesday 13 October 2026 is asked for a take-out, written into a
  directory of its own
- **THEN** it is refused as a store that could not be taken out, naming the present ideas
- **AND** no file stands in that directory
- **AND** the content at that roster place is byte-for-byte what it was, and that present-idea place
  is still a directory holding nothing

#### Scenario: a take-out refused over the meal place names the meals and hands out none of the others

- **WHEN** a roster place holds a run of bytes that is not a roster; a meal place beside it is made
  a directory holding nothing rather than a file; and a commitments screen opened at those places
  and at five other places where nothing has been kept as of Wednesday 30 December 2026 is asked for
  a take-out, written into a directory of its own
- **THEN** it is refused as a store that could not be taken out, naming the meals
- **AND** no file stands in that directory
- **AND** the content at that roster place is byte-for-byte what it was, and that meal place is
  still a directory holding nothing
