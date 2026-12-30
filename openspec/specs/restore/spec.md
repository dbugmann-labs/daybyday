# restore Specification

## Purpose
The ways a history leaves a phone and comes back: the copy a person asks for, the file it leaves
as, and — as later Stories land — where the app copies on its own and how a copy is put back.

## Requirements

### Requirement: A copy is what the three places hold, read when it is asked for

Forming a copy SHALL read the record place, the roster place and the one-off place the way the app
reads them when it opens, undoing a save in progress first, at the moment the copy is asked for and
never from what a screen already holds. The copy SHALL hold the history, the roster and the
one-offs those places hold when they are read. A place where nothing has been kept SHALL count as
holding nothing and SHALL NOT refuse the copy. Where any of the three cannot be read the copy SHALL
be refused whole, and the store named SHALL be the record, or the roster where the record could be
read, or the one-offs where both could. Forming a copy SHALL leave the three places as it found
them, apart from a save in progress undone.

#### Scenario: a copy holds the history, the roster and the one-offs the three places hold

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Sunday 30 August 2026 is kept at a
  record place; a one-off named "Book dentist" on 25 September 2026 is kept at a one-off place; a
  commitments screen is opened at those three places as of Monday 31 August 2026; and a copy is
  asked for as of that day at 14:32, written into a directory of its own
- **THEN** the copy is not refused
- **AND** what is written holds a roster of one entry named "Gym", a history keeping "Gym" on
  Sunday 30 August 2026, and one one-off named "Book dentist" on 25 September 2026
- **AND** the content at all three places is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a copy of three places where nothing has been kept is made and holds nothing

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, and a copy is asked for as of that day at
  14:32, written into a directory of its own
- **THEN** the copy is not refused
- **AND** what is written holds a roster keeping nothing, a history keeping nothing and no one-offs
- **AND** nothing is written at any of the three places

#### Scenario: a copy is formed from what the places hold when it is asked for, not from what a screen read

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster
  place, a record place and a one-off place where nothing has been kept as of Monday 31 August 2026;
  a commitment named "Journaling" alike in every other way is then taken on at that roster place
  by something other than the screen; and a copy is asked for as of that day at 14:32
- **THEN** what is written holds a roster of two entries, named "Gym" and then "Journaling"
- **AND** what the screen keeps is still one entry, named "Gym"

#### Scenario: a copy taken where a save was torn holds what undoing the torn save leaves

- **WHEN** a change carrying records is left having reached a record place and not the roster place
  beside it, with the save in progress it left standing; a commitments screen is opened at those
  places and at a one-off place where nothing has been kept as of Monday 31 August 2026; and a copy
  is asked for as of that day at 14:32
- **THEN** the copy is not refused
- **AND** what is written holds the history the record place held before that change reached it
- **AND** the content at that record place is what undoing the torn save leaves, and no save in
  progress stands

#### Scenario: a copy is refused whole where one of the three places cannot be read

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a one-off named "Book dentist" on 25 September 2026
  is kept at a one-off place; a commitments screen is opened at those places and at a record place
  where nothing has been kept as of Monday 31 August 2026; what is at that record place is then
  made a run of bytes that is not a record; and a copy is asked for as of that day at 14:32
- **THEN** it is refused as a store that could not be read, naming the record
- **AND** no file stands in the directory the copy was to be written into
- **AND** a copy asked for where the roster place, rather than the record place, is a run of bytes
  that is not a roster is refused the same way, naming the roster, and one where the one-off place
  is a run of bytes that is not a one-off holder is refused the same way, naming the one-offs

#### Scenario: a copy refused with more than one place unreadable names the record before the roster and the roster before the one-offs

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a record place, a roster
  place and a one-off place each holding a run of bytes that is not a store of its kind, and a copy
  is asked for as of that day at 14:32
- **THEN** it is refused as a store that could not be read, naming the record
- **AND** a copy asked for where the record place can be read and the other two cannot names the
  roster
- **AND** a copy asked for where the record place and the roster place can be read and the one-off
  place cannot names the one-offs

### Requirement: A copy carries the moment it was made and a form of its own

A copy SHALL carry the moment it was made — a calendar date, an hour of that day and a minute of
that hour — exactly as it is handed it, and SHALL read no clock of its own. A moment SHALL be
refused where its hour is not one of the twenty-four or its minute is not one of the sixty. A copy
SHALL carry a form of its own, saying the shape it is written in, and that form SHALL move
independently of the forms the three stores are written in. What is written for a copy SHALL hold
that form, the moment, and what each store holds written in the form that store writes now,
whatever form the place it was read from was in.

#### Scenario: a copy carries the moment it was handed, and the places it was read from carry none

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, and a copy is asked for as of that day at
  14:32
- **THEN** what is written holds Monday 31 August 2026 at 14:32 as the moment it was made
- **AND** a copy asked for as of that same day at 09:07 holds that moment instead
- **AND** nothing written at any of the three places holds a moment at all

#### Scenario: a moment is refused where its hour or its minute is not one the clock has

- **WHEN** a moment on Monday 31 August 2026 at the twenty-fourth hour is formed
- **THEN** it is refused
- **AND** a moment at the sixtieth minute of an hour, at an hour below zero and at a minute below
  zero are each refused the same way
- **AND** a moment at the twenty-third hour and the fifty-ninth minute, and one at the zeroth hour
  and the zeroth minute, are each formed

#### Scenario: what is written for a copy holds its own form, its moment and the three stores as they are written now

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Sunday 30 August 2026 is kept at a
  record place; a commitments screen is opened at those places and at a one-off place where nothing
  has been kept as of Monday 31 August 2026; and a copy is asked for as of that day at 14:32
- **THEN** what is written says the form a copy is written in
- **AND** the record, the roster and the one-offs it holds are each written in the form that store
  writes now
- **AND** what it holds for each store is what that store writes at its own place for the same value

#### Scenario: a copy of a place kept in an earlier form is written in the form that store writes now

- **WHEN** a roster place holding a roster kept in the earliest form a roster store reads, and a
  record place holding a history kept in the earliest form a record store reads, are opened by a
  commitments screen as of Monday 31 August 2026 with a one-off place where nothing has been kept,
  and a copy is asked for as of that day at 14:32
- **THEN** what is written holds that roster and that history written in the form each store writes
  now
- **AND** the content at both places is byte-for-byte what it was immediately after the screen was
  opened

### Requirement: A commitments screen makes a copy when it is asked, and holds nothing about one it made

A commitments screen SHALL offer making a copy whatever its lists hold and whether or not it can
read its roster. Asked for one, it SHALL form a copy as of the moment it is handed, write it as a
single file in the directory it is given to write copies into, and answer where it wrote it. It
SHALL write nothing else anywhere. A copy it made SHALL leave the screen exactly as it was: what it
keeps, what it has stopped, the commitment awaiting confirmation, the commitment awaiting deletion
and the name typed back SHALL each be what they were before the copy was asked for.

#### Scenario: a commitments screen asked for a copy writes one file and answers where it wrote it

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster
  place, a record place and a one-off place where nothing has been kept as of Monday 31 August 2026;
  and a copy is asked for as of that day at 14:32, written into a directory of its own
- **THEN** it answers where it wrote the copy, and a file stands there
- **AND** that directory holds that one file and no other

#### Scenario: a copy made leaves a commitments screen's lists and what it is awaiting exactly as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, and one named "Journaling" alike in every other way are taken on at a roster
  place; "Journaling" is stopped there as of Sunday 30 August 2026; a commitments screen is opened
  at that roster place, a record place and a one-off place where nothing has been kept as of Monday
  31 August 2026; it is asked to delete "Gym" and "Gym" is typed back; and a copy is asked for as of
  that day at 14:32
- **THEN** what it keeps is one entry, named "Gym", and what it has stopped is one entry, named
  "Journaling"
- **AND** "Gym" is still awaiting deletion, with "Gym" still typed back
- **AND** nothing is awaiting confirmation

#### Scenario: a commitments screen that cannot read its roster is still asked for a copy

- **WHEN** a roster place holding a run of bytes that is not a roster is opened by a commitments
  screen as of Monday 31 August 2026, with a record place and a one-off place where nothing has been
  kept, and a copy is asked for as of that day at 14:32
- **THEN** the screen says it is not keeping a roster
- **AND** the copy is refused as a store that could not be read, naming the roster

### Requirement: A copy is a file named for the minute it was made, of the app's own kind

A copy SHALL be written as one file whose name is the app's name, then the day it was made as a
four-digit year, a two-digit month and a two-digit day joined by hyphens, then the hour and the
minute of that day in twenty-four-hour form, each padded to two digits and separated by a full
stop, with a single space between the three parts. Its extension SHALL be `daybyday` and no other.
Where a file of that name already stands in the directory a copy is written into, the copy SHALL
replace it and SHALL NOT be refused for it.

#### Scenario: a copy's name says the day and the minute it was made, each part padded

- **WHEN** a commitments screen is opened as of Monday 5 January 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, and a copy is asked for as of that day at
  09:07
- **THEN** the file it wrote is named `DayByDay 2026-01-05 09.07.daybyday`
- **AND** a copy asked for as of Monday 31 August 2026 at 14:32 is named
  `DayByDay 2026-08-31 14.32.daybyday`

#### Scenario: a copy written where a copy of that name already stands replaces it

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept; a copy is asked for as of that day at
  14:32; a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is then taken on through the screen; and a copy is asked for again as of that same
  day and minute
- **THEN** neither copy is refused, and both were written at the same file
- **AND** that directory holds that one file
- **AND** what is written there holds a roster of one entry, named "Gym"

### Requirement: A copy that cannot be made leaves nothing behind

Where a store cannot be read, or the file cannot be written, a commitments screen SHALL make no
copy and SHALL answer why: a store that could not be read, a store written by a later version of
DayByDay, or a place that could not be written, each told apart from the others. Where the store it
names was written by a later version, it SHALL say so rather than that the store could not be read.
It SHALL leave no file of its own in the directory it was to write
into, and the record place, the roster place and the one-off place SHALL be byte-for-byte what they
were, save for a save in progress undone. What the screen then holds about the refused copy is the
refused change it holds for every other change it would not make.

#### Scenario: a copy that cannot be written is refused as a place that could not be written

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster
  place, a record place and a one-off place where nothing has been kept as of Monday 31 August 2026;
  and a copy is asked for as of that day at 14:32, written into a directory that cannot be written
  to
- **THEN** it is refused as a place that could not be written, told apart from a store that could
  not be read
- **AND** no file stands in that directory
- **AND** the content at the roster place is byte-for-byte what it was immediately after the screen
  was opened

#### Scenario: a copy refused because a store could not be read leaves the three places as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a one-off named "Book dentist" on 25 September 2026
  is kept at a one-off place; a commitments screen is opened at those places and at a record place
  where nothing has been kept as of Monday 31 August 2026; what is at that one-off place is then
  made a run of bytes that is not a one-off holder; and a copy is asked for as of that day at 14:32
- **THEN** it is refused as a store that could not be read
- **AND** the content at the roster place and at that one-off place is byte-for-byte what it was
  immediately before the copy was asked for
- **AND** nothing is written at the record place

#### Scenario: a copy refused over a store written by a later version says so rather than that it could not be read

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place holding a
  roster written in a form one later than the form this app writes, and at a record place and a
  one-off place where nothing has been kept, and a copy is asked for as of that day at 14:32
- **THEN** it is refused as a store written by a later version of DayByDay, naming the roster, told
  apart from a store that could not be read
- **AND** a copy asked for where the record place, rather than the roster place, holds a record
  written in a later form is refused the same way, naming the record, and one where the one-off place
  holds one-offs written in a later form is refused the same way, naming the one-offs
- **AND** a copy asked for where the record place holds a run of bytes that is not a record and the
  roster place holds a roster written in a later form is refused as a store that could not be read,
  naming the record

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

### Requirement: A commitments screen says what a restore takes away and brings before anything is restored

A commitments screen SHALL offer restoring whatever its lists hold and whether or not its places can
be read. Asked to restore from a file that reads as a copy, it SHALL hold a restore awaiting
confirmation and SHALL write nothing at the three places, save a save in progress undone. That
restore SHALL say the moment the copy was made; how many commitments the copy keeps and has stopped,
and how many one-offs it holds; and the same three counts for the three places, read as a copy reads
them. A commitment a copy's roster holds removed SHALL be counted as neither, being read as deleted. Where a place cannot be read, it SHALL say so
in place of any count that store gives. Cancelling SHALL leave the screen and the three places as
they were. A restore awaiting confirmation SHALL stand until it is confirmed, cancelled or replaced
by another ask.

#### Scenario: a commitments screen asked to restore says the copy's moment and what the copy and the phone keep, have stopped and hold as one-offs

- **WHEN** commitments named "Gym" and "Journaling", each on a schedule listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; a one-off named "Book dentist" on
  25 September 2026 is kept at a one-off place; a commitments screen is opened at those places and a
  record place where nothing has been kept as of Monday 31 August 2026; a copy is made through it as
  of that day at 14:32; "Journaling" is then stopped through it, a commitment named "Reading" alike
  in every other way is taken on through it, and "Gym" is deleted through it; a one-off named "Post
  the form" on 1 September 2026 is kept at the one-off place; and the screen is asked to restore from
  that copy
- **THEN** it is not refused, and the restore awaiting confirmation says Monday 31 August 2026 at 14:32
- **AND** it says the copy keeps two commitments, has stopped none and holds one one-off
- **AND** it says the phone keeps one commitment, has stopped one and holds two one-offs
- **AND** the content at all three places is byte-for-byte what it was immediately before it was asked

#### Scenario: a commitments screen asked to restore where a place cannot be read says that store cannot be read in place of its counts

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept; a copy is made through it as of that day at
  14:32; what is at the roster place is then made a run of bytes that is not a roster; and the screen
  is asked to restore from that copy
- **THEN** it is not refused
- **AND** the restore awaiting confirmation says the roster cannot be read, gives the phone no count
  of commitments kept or stopped, and says the phone holds no one-offs
- **AND** where the record place rather than the roster place is unreadable it says the record cannot
  be read and gives all three counts, and where the one-off place is it says the one-offs cannot be
  read and gives no count of one-offs

#### Scenario: a restore asked for and cancelled leaves a commitments screen and its three places as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place,
  a record place and a one-off place where nothing has been kept as of Monday 31 August 2026; a copy
  is made through it as of that day at 14:32; it is asked to delete "Gym" and "Gym" is typed back;
  and it is asked to restore from that copy and the restore is cancelled
- **THEN** no restore is awaiting confirmation, and it holds no copy restored
- **AND** "Gym" is still awaiting deletion, with "Gym" still typed back
- **AND** the content at all three places is byte-for-byte what it was immediately before the restore
  was asked for

#### Scenario: a restore awaiting confirmation stands when the app is shown again and is replaced by another ask

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept; a copy is made through it as of that day at
  14:32; it is asked to restore from that copy; and the app is then shown again as of that same day
- **THEN** the restore awaiting confirmation still says Monday 31 August 2026 at 14:32
- **AND** a copy made as of that day at 09:07, asked to be restored from next, is the one then
  awaiting confirmation

### Requirement: A restore confirmed makes the three places what the copy holds, and nothing of what was there

Confirming a restore SHALL write the history, the roster and the one-offs the copy holds at the
record place, the roster place and the one-off place, each in the form that store writes now, and
SHALL take away a save in progress standing beside the record place. Nothing the places held before
SHALL remain or be merged, whether or not it could be read, and a copy holding nothing SHALL leave
all three holding nothing. The screen SHALL then read its places as it reads them when the app is
shown, SHALL hold no restore, commitment or deletion awaiting confirmation and no name typed back, and
SHALL hold the moment of the copy it restored until the app is shown again or a change is kept.

#### Scenario: a restore confirmed makes the three places hold what the copy holds, and what they held is gone

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Sunday 30 August 2026 is kept at a
  record place; a one-off named "Book dentist" on 25 September 2026 is kept at a one-off place; a
  commitments screen is opened at those places as of Monday 31 August 2026; a copy is made through it
  as of that day at 14:32; a commitment named "Journaling" alike in every other way is then taken on
  through it, a tick for "Gym" on Monday 31 August 2026 is kept at the record place, and a one-off
  named "Post the form" on 1 September 2026 is kept at the one-off place; and the screen is asked to
  restore from that copy and the restore is confirmed
- **THEN** it is not refused
- **AND** the content at each of the three places is byte-for-byte what that store writes for a
  roster of one entry named "Gym", a history keeping "Gym" on Sunday 30 August 2026 and on no other
  day, and one one-off named "Book dentist" on 25 September 2026

#### Scenario: a restore confirmed over places that cannot be read replaces what is there

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a first roster place, and a copy is made as of Monday 31 August 2026
  at 14:32 through a commitments screen opened there, at a record place and a one-off place where
  nothing has been kept; a second roster place, record place and one-off place each hold a run of
  bytes that is not a store of its kind; and a commitments screen opened at those as of that day is
  asked to restore from that copy and the restore is confirmed
- **THEN** it is not refused, and it says it is keeping a roster
- **AND** what it keeps is one entry, named "Gym"
- **AND** a record store and a one-off store opened at the second places hold nothing

#### Scenario: a copy of nothing restored leaves the three places holding nothing

- **WHEN** a copy is made as of Monday 31 August 2026 at 14:32 through a commitments screen opened at
  a roster place, a record place and a one-off place where nothing has been kept; a commitment named
  "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, and a tick for it on
  Sunday 30 August 2026 are then kept at those places, with a one-off named "Book dentist" on
  25 September 2026; and a commitments screen opened there is asked to restore from that copy and
  the restore is confirmed
- **THEN** it is not refused, and what it keeps and what it has stopped are each no entries
- **AND** a roster store, a record store and a one-off store opened at those places each hold nothing

#### Scenario: a copy holding stores in earlier forms is restored in the forms each store writes now

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, and it is asked to restore from a copy
  holding a roster of one commitment named "Gym" in the earliest form a roster store reads and a
  history keeping it on Sunday 30 August 2026 in the earliest form a record store reads, and the
  restore is confirmed
- **THEN** the content at the roster place and at the record place is each written in the form that
  store writes now
- **AND** what it keeps is one entry, named "Gym"

#### Scenario: a restore confirmed takes away a save in progress that could not be undone

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a first roster place, and a copy is made as of Monday 31 August 2026
  at 14:32 through a commitments screen opened there, at a record place and a one-off place where
  nothing has been kept; a run of bytes that is not a save in progress stands where a save in
  progress is kept beside a second record place; and a commitments screen opened at that record place
  and a roster place and a one-off place beside it is asked to restore from that copy and the
  restore is confirmed
- **THEN** it is not refused
- **AND** nothing stands where a save in progress is kept beside the second record place
- **AND** a commitments screen opened afterwards at the second places keeps one entry, named "Gym"

#### Scenario: a commitments screen that restored a copy lists what the copy holds and has nothing awaiting

- **WHEN** commitments named "Gym" and "Journaling", each on a schedule listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place, and "Journaling" is stopped there as
  of Sunday 30 August 2026; a commitments screen is opened at that roster place, a record place and a
  one-off place where nothing has been kept as of Monday 31 August 2026; a copy is made through it as
  of that day at 14:32; "Journaling" is then taken up again through it; it is asked to delete "Gym"
  and "Gym" is typed back; and it is asked to restore from that copy and the restore is confirmed
- **THEN** what it keeps is one entry, named "Gym", and what it has stopped is one entry, named
  "Journaling"
- **AND** nothing is awaiting deletion, no name is typed back, and no restore is awaiting confirmation
- **AND** a screen asked to stop keeping "Gym" rather than to delete it, before the restore was asked
  for, has nothing awaiting confirmation afterwards

#### Scenario: a commitments screen that restored a copy holds that copy's moment until the app is shown again or a change is kept

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept; a copy is made through it as of that day at
  14:32; it is asked to restore from that copy and the restore is confirmed; and a commitment named
  "   " on a weekday-set rhythm of all seven weekdays, kept from that same day, is defined through it
  and refused
- **THEN** it holds Monday 31 August 2026 at 14:32 as the moment of the copy it restored
- **AND** once the app is shown again as of that same day it holds no copy restored
- **AND** a screen that instead defines and keeps a commitment named "Gym" on that rhythm, after the
  restore, holds no copy restored

### Requirement: A restore that cannot be made whole leaves the three places as they were

Where the record place, the roster place, the one-off place, or the place a restore in progress is
kept beside the record place cannot be written, confirming a restore SHALL refuse it as a place that
could not be written. Each of the three places SHALL then be byte-for-byte what it was before the
restore was confirmed, a place where nothing had been kept still holding nothing, and the screen's
lists SHALL be as they were, with no copy restored and no restore awaiting confirmation. A restore
stopped before it was whole SHALL be undone when a commitments screen or a day screen next opens
those places, before anything is read from them, putting back what the three places and a save in
progress held before it began, and saying nothing. Where it cannot be undone, nothing SHALL be read
from those places nor written over them.

#### Scenario: a restore refused where the one-off place cannot be written leaves the record and the roster places as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place, and a tick for it on Sunday 30 August 2026 is kept
  at a record place; a commitments screen is opened as of Monday 31 August 2026 at those places and
  at a one-off place where nothing can be written — a path beneath an existing ordinary file; and it
  is asked to restore from a copy holding a commitment named "Journaling" and a one-off named "Book
  dentist", and the restore is confirmed
- **THEN** it is refused as a place that could not be written
- **AND** the content at the record place and at the roster place is byte-for-byte what it was
  immediately before the restore was confirmed, and nothing stands at the one-off place
- **AND** what it keeps is one entry, named "Gym", it holds no copy restored and no restore is
  awaiting confirmation
- **AND** a restore refused where the roster place rather than the one-off place cannot be written
  leaves the record place as it was

#### Scenario: a restore stopped before it was whole is undone when the places are next opened

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Sunday 30 August 2026 is kept at a
  record place; a one-off named "Book dentist" on 25 September 2026 is kept at a one-off place; a
  restore of a copy holding a commitment named "Journaling" and nothing else is left having written
  the record place and the roster place and not the one-off place, with the restore in progress it
  left standing; and a commitments screen is opened at those places as of Monday 31 August 2026
- **THEN** what it keeps is one entry, named "Gym"
- **AND** the content at all three places is byte-for-byte what it was before that restore began,
  and no restore in progress stands
- **AND** a day screen of no commitments at all opened at those places instead, on that day, holds
  one row, named "Gym"

#### Scenario: a restore in progress that cannot be undone leaves a screen reading nothing from the three places

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a run of bytes that is not a restore in progress
  stands where one is kept beside a record place where nothing has been kept; and a commitments
  screen is opened at those places and a one-off place where nothing has been kept as of Monday
  31 August 2026
- **THEN** it says it is not keeping a roster
- **AND** the content at the roster place is byte-for-byte what it was, and nothing is written at the
  record place or the one-off place
- **AND** a day screen of a commitment named "Journaling" opened at those places instead says it is
  keeping no record, no roster and no one-offs, and writes nothing at any of them

### Requirement: A day screen returned to from a commitments screen that restored a copy draws what the copy holds

A day screen returned to from a commitments screen that has restored a copy since that screen was
opened SHALL open its record place, its roster place and its one-off place afresh, whether or not it
was keeping each, and SHALL form its day view from what it then reads, taking on the commitments it
was handed where the roster it reads holds nothing at all. It SHALL NOT take a new today, nor move the
day it is showing. It SHALL then tell nothing on any row and nothing under any one-off name field.
Returned to from a commitments screen that has restored no copy, it SHALL be returned to exactly as
being returned to is.

#### Scenario: a day screen returned to after a restore draws the copy's commitments, records and one-offs

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a one-off named "Book dentist" on 31 August 2026 is
  kept at a one-off place; a day screen of no commitments at all is opened at those places and a
  record place where nothing has been kept as of Monday 31 August 2026; a commitments screen is
  opened at the same places and a copy is made through it as of that day at 14:32; the day screen's
  "Gym" row is then ticked, a commitment named "Journaling" alike in every other way is taken on
  through the commitments screen, and "Book dentist" is removed through the day screen; the
  commitments screen restores that copy; and the day screen is returned to from it
- **THEN** its day view holds one row, named "Gym", which says its commitment was not kept
- **AND** its One-offs group holds one row, named "Book dentist"

#### Scenario: a day screen that was keeping no record keeps the copy's record once returned to after a restore

- **WHEN** a record place holds a run of bytes that is not a record, and a one-off place a run of
  bytes that is not a one-off holder; a day screen of a commitment named "Gym" on a schedule listing
  all seven weekdays, kept from 1 January 2026, is opened at those places and a roster place where
  nothing has been kept as of Monday 31 August 2026; a commitments screen opened at the same places
  restores a copy holding that commitment and a tick for it on that day; and the day screen is
  returned to from it
- **THEN** it says it is keeping a record and keeping one-offs
- **AND** its day view holds one row, named "Gym", which says its commitment was kept

#### Scenario: a day screen returned to after a restore tells nothing it was telling

- **WHEN** a commitment named "Sleep" of the number kind, taking 0 to 24, on a schedule listing all
  seven weekdays and kept from 1 January 2026, is taken on at a roster place; a one-off named "Book
  dentist" on 31 August 2026 is kept at a one-off place; a day screen of no commitments at all is
  opened at those places and a record place where nothing has been kept as of Monday 31 August 2026;
  25 is committed in the "Sleep" row's number entry and refused; "Book dentist" is committed in its
  one-off entry and refused; a commitments screen opened at the same places restores a copy made
  there; and the day screen is returned to from it
- **THEN** it tells nothing on any row
- **AND** it tells nothing under its one-off entry

#### Scenario: a day screen returned to after a restore keeps the today it was handed and the day it was showing

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen of no commitments at all is opened at
  that roster place, a record place and a one-off place where nothing has been kept as of Monday
  31 August 2026 and moved to the day before; a commitments screen opened at the same places restores
  a copy made there; and the day screen is returned to from it
- **THEN** its day picker opens on Sunday 30 August 2026, and it offers the way back to today
- **AND** its day view holds one row, named "Gym"

#### Scenario: a day screen returned to from a commitments screen that restored no copy does not read its record again

- **WHEN** a record place holds a run of bytes that is not a record; a day screen of a commitment
  named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, is opened at that
  place and a roster place and a one-off place where nothing has been kept as of Monday 31 August
  2026; a commitments screen is opened at the same places; what is at the record place is removed; a
  copy is made through the commitments screen as of that day at 14:32; and the day screen is returned
  to from it
- **THEN** it still says it is keeping no record

#### Scenario: a day screen returned to from a commitments screen that restored a copy and then kept a change opens all three places

- **WHEN** a record place holds a run of bytes that is not a record; a day screen of no commitments
  at all is opened at that place and a roster place and a one-off place where nothing has been kept
  as of Monday 31 August 2026; a commitments screen opened at the same places restores a copy holding
  a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, and a
  tick for it on that day; a commitment named "Journaling" alike in every other way is then defined
  and kept through the commitments screen; and the day screen is returned to from it
- **THEN** it says it is keeping a record
- **AND** its day view holds two rows, named "Gym" and then "Journaling", the first saying its
  commitment was kept

#### Scenario: a day screen returned to after a copy of nothing was restored takes on the commitments it was handed

- **WHEN** a day screen of a commitment named "Journaling" on a schedule listing all seven weekdays,
  kept from 1 January 2026, is opened at a roster place, a record place and a one-off place where
  nothing has been kept as of Monday 31 August 2026, where a copy of three places holding nothing is
  then restored through a commitments screen opened at the same places; and the day screen is
  returned to from it
- **THEN** a roster store opened afterwards at that roster place holds one commitment, named
  "Journaling"
- **AND** its day view holds one row, named "Journaling"

### Requirement: A copy place is one folder, kept at a place of its own across the app being closed

The copy place SHALL be one folder, kept at a place of its own — neither the record place, the
roster place nor the one-off place — together with the moment of the last copy written there and,
where the last attempt failed, why it failed and the moment it first did. All three SHALL be read
back as they were left when the app is opened again. A copy SHALL hold nothing of the copy place,
and confirming a restore SHALL leave the folder that is the copy place exactly as it was. Where no
folder has been given, the copy place SHALL hold no folder, no last copy and no stop.

#### Scenario: a copy place is read back as it was left by one opened again at the same place

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its
  own and asking a clock that answers that day at 14:32; a directory of its own is given to it as
  its copy place; and a second copy place is opened at the place the first was kept at
- **THEN** the second holds that directory as the copy place, and Monday 31 August 2026 at 14:32 as
  the last copy made there
- **AND** it holds no stop
- **AND** the place a copy place is kept at is none of the record place, the roster place and the
  one-off place

#### Scenario: a copy place where nothing has been kept holds no folder, no last copy and no stop

- **WHEN** a copy place is opened at a place where no copy place has ever been kept
- **THEN** it opens without error, and holds no folder, no last copy and no stop

#### Scenario: a restore confirmed leaves the folder that is the copy place as it was

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place,
  a record place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping
  its copy place at a place of its own and asking a clock that answers a later minute each time it is
  asked, from that day at 14:32; a directory of its own is given to it as its copy place; and it is
  asked to restore from a copy holding a roster of one commitment named "Journaling" on that rhythm
  and the restore is confirmed
- **THEN** the copy place is still that directory
- **AND** a copy place opened at the place this one is kept at holds that same directory

### Requirement: A folder given to a commitments screen becomes the copy place, and a copy is written there at once

A commitments screen given a folder SHALL make it the copy place and SHALL write a copy there at
once, as of the moment its clock then answers. Every copy written at the copy place SHALL be one
file named `DayByDay.daybyday`, holding what a copy holds, and SHALL replace a file of that name
already standing in that folder. Where the copy is written, its moment SHALL become the last copy
and no stop SHALL stand. Where it cannot be written the folder SHALL still become the copy place,
no last copy SHALL stand, and the stop SHALL be held as of that moment. A folder given while another
is the copy place SHALL leave the file at the folder it replaces exactly as it is.

#### Scenario: a folder given as the copy place holds a copy of the three places at once

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Sunday 30 August 2026 is kept at a
  record place; a one-off named "Book dentist" on 25 September 2026 is kept at a one-off place; a
  commitments screen is opened at those three places as of Monday 31 August 2026, keeping its copy
  place at a place of its own and asking a clock that answers that day at 14:32; and a directory of
  its own is given to it as its copy place
- **THEN** that directory holds one file, named `DayByDay.daybyday`
- **AND** what is written there is a copy made at Monday 31 August 2026 at 14:32, holding a roster of
  one entry named "Gym", a history keeping "Gym" on Sunday 30 August 2026 and on no other day, and
  one one-off named "Book dentist" on 25 September 2026
- **AND** the last copy made is that same moment, and no stop stands

#### Scenario: a copy written at the copy place replaces the file of that name already standing there

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory of its own is given to it as its copy place; and a commitment named "Gym" on a schedule
  listing all seven weekdays, kept from 1 January 2026, is then defined through it
- **THEN** that directory holds one file, named `DayByDay.daybyday`
- **AND** what is written there is a copy made at Monday 31 August 2026 at 14:33, holding a roster of
  one entry named "Gym"
- **AND** the last copy made is that same moment

#### Scenario: a folder given as the copy place that cannot be written becomes the copy place with a stop and no last copy

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers that day at 14:32; and a directory that cannot be written to is
  given to it as its copy place
- **THEN** the copy place is that directory, and no last copy stands
- **AND** the stop is the folder that cannot be written, as of Monday 31 August 2026 at 14:32

#### Scenario: a folder given in another's stead leaves the file at the folder it replaces as it was

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  first directory of its own is given to it as its copy place; and a second directory of its own is
  then given to it as its copy place
- **THEN** the copy place is the second directory, and it holds one file named `DayByDay.daybyday`
  made at Monday 31 August 2026 at 14:33
- **AND** the file at the first directory is byte-for-byte what it was before the second was given

### Requirement: A folder that already holds a copy asks to restore it before it becomes the copy place

Where the folder a commitments screen is given holds a file named `DayByDay.daybyday` that reads as
a copy, the screen SHALL set no copy place and SHALL write nothing, and SHALL hold a restore
awaiting confirmation for that file saying exactly what it says for a restore asked for from any
file. Confirming it SHALL restore that copy as any confirmed restore is made, and SHALL then make
that folder the copy place. The screen SHALL also offer replacing the copy standing there with this
phone's: that SHALL restore nothing, leave nothing awaiting a restore, and make that folder the copy
place as any folder given becomes one. Cancelling SHALL set no copy place and SHALL leave the file
in that folder exactly as it is.

#### Scenario: a folder holding a copy asks to restore that copy and sets no copy place

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place,
  a record place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping
  its copy place at a place of its own and asking a clock that answers a later minute each time it is
  asked, from that day at 14:32; and a directory holding a file named `DayByDay.daybyday` that is a
  copy made at Sunday 30 August 2026 at 09:07, keeping two commitments and holding one one-off, is
  given to it as its copy place
- **THEN** it is not refused, and the restore awaiting confirmation says Sunday 30 August 2026 at
  09:07, that the copy keeps two commitments, has stopped none and holds one one-off, and that the
  phone keeps one commitment, has stopped none and holds no one-offs
- **AND** no copy place is set, and that directory's file is byte-for-byte what it was

#### Scenario: a restore confirmed from a folder given as the copy place makes that folder the copy place

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place,
  a record place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping
  its copy place at a place of its own and asking a clock that answers a later minute each time it is
  asked, from that day at 14:32; a directory holding a file named `DayByDay.daybyday` that is a copy
  holding a roster of one entry named "Journaling" on that rhythm is given to it as its copy place;
  and the restore is confirmed
- **THEN** what it keeps is one entry, named "Journaling", and the copy place is that directory
- **AND** that directory holds one file named `DayByDay.daybyday`, made at Monday 31 August 2026 at
  14:32, holding a roster of one entry named "Journaling"

#### Scenario: a copy at a folder given as the copy place replaced with this phone's makes that folder the copy place

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place,
  a record place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping
  its copy place at a place of its own and asking a clock that answers a later minute each time it is
  asked, from that day at 14:32; a directory holding a file named `DayByDay.daybyday` that is a copy
  holding a roster of one entry named "Journaling" on that rhythm is given to it as its copy place;
  and the copy there is replaced with this phone's
- **THEN** what it keeps is one entry, named "Gym", and nothing is awaiting a restore
- **AND** the copy place is that directory, and its one file named `DayByDay.daybyday` is a copy made
  at Monday 31 August 2026 at 14:32 holding a roster of one entry named "Gym"

#### Scenario: a folder given as the copy place whose restore is cancelled becomes no copy place and is left as it was

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory holding a file named `DayByDay.daybyday` that is a copy holding a roster of one entry
  named "Journaling" on a schedule listing all seven weekdays, kept from 1 January 2026, is given to
  it as its copy place; and the restore is cancelled
- **THEN** nothing is awaiting a restore, no copy place is set, and no last copy and no stop stand
- **AND** that directory's file is byte-for-byte what it was before the directory was given
- **AND** the content at all three places is byte-for-byte what it was before the directory was given

### Requirement: A folder holding a copy that cannot be read is refused as a copy place

Where the folder a commitments screen is given holds a file named `DayByDay.daybyday` that does not
read as a copy, the screen SHALL refuse the folder for that file's own reason, told apart exactly as
a file asked to be restored from is: not a copy, a damaged copy, or a copy from a later version. It
SHALL set no copy place, SHALL write nothing, SHALL leave no restore awaiting confirmation, and
SHALL leave a copy place already set, its last copy and its stop exactly as they were. It SHALL hold
that refusal apart from the change it holds refused, SHALL hold at most one at a time, and SHALL end
it when the app is shown again or another folder is given.

#### Scenario: a folder holding a file of a copy's name that is not a copy is refused, and no copy place is set

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers that day at 14:32; and a directory holding a file named
  `DayByDay.daybyday` that is a run of bytes that is not a copy is given to it as its copy place
- **THEN** it is refused as not a copy, and no copy place is set
- **AND** nothing is awaiting a restore, and that directory's file is byte-for-byte what it was

#### Scenario: a folder holding a damaged copy and one holding a copy from a later version are each refused for their own reason

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers that day at 14:32; and a directory holding a file named
  `DayByDay.daybyday` that is a copy whose roster lacks a field its form always writes is given to it
  as its copy place
- **THEN** it is refused as a damaged copy, and no copy place is set
- **AND** a directory whose `DayByDay.daybyday` says a form later than a copy is written in now is
  refused as a copy from a later version

#### Scenario: a folder refused leaves the copy place already set, its last copy and its stop as they were

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  first directory of its own is given to it as its copy place; and a second directory holding a file
  named `DayByDay.daybyday` that is a run of bytes that is not a copy is then given to it
- **THEN** it is refused as not a copy
- **AND** the copy place is still the first directory, the last copy made is still Monday
  31 August 2026 at 14:32, and no stop stands

#### Scenario: a folder refused is held apart from a refused change, and ends when the app is shown again

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place,
  a record place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping
  its copy place at a place of its own and asking a clock that answers that day at 14:32; a second
  commitment named "Gym" on that same rhythm and day is defined through it and refused for its name;
  and a directory holding a file named `DayByDay.daybyday` that is a run of bytes that is not a copy
  is then given to it as its copy place
- **THEN** it holds the folder refused as not a copy, and still holds the refused definition against
  defining a commitment
- **AND** once the app is shown again as of that same day it holds no folder refused
- **AND** a second directory of its own given to it afterwards leaves it holding no folder refused

### Requirement: A copy that cannot be made at the copy place refuses no change

A change a person keeps SHALL be kept whether or not the copy that follows it can be made, and the
caller SHALL be answered exactly as it is where the copy is made. Where the copy cannot be made, the
app SHALL hold why and the moment it first could not, SHALL leave the last copy made exactly as it
was, and MUST NOT hold it as a change it refused. Why SHALL be told apart as the folder that cannot
be reached, the folder that cannot be written, a store that could not be read, and a store written
by a later version of DayByDay, each of the last two naming which store. A later change that also
fails SHALL leave that moment where it is. The next change kept
SHALL try again, and a copy made SHALL end the stop and become the last copy.

#### Scenario: a tick kept where the copy place cannot be written is kept and is not refused

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen is opened at that roster place, a record
  place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping its copy
  place at a place of its own and asking a clock that answers a later minute each time it is asked,
  from that day at 14:32; a directory that cannot be written to is given as its copy place through a
  commitments screen opened at those same places; and the row named "Gym" is ticked
- **THEN** the tick is not refused, and the day view says the commitment is kept on that date
- **AND** a record store opened at that record place holds that tick
- **AND** the stop is the folder that cannot be written, as of Monday 31 August 2026 at 14:32

#### Scenario: a folder that cannot be reached is told apart from one that cannot be written

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory of its own is given to it as its copy place; that directory is then taken away; and a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, is
  defined through it
- **THEN** the commitment is not refused, and what it keeps is one entry, named "Gym"
- **AND** the stop is the folder that cannot be reached, as of Monday 31 August 2026 at 14:33, and
  the last copy made is still Monday 31 August 2026 at 14:32

#### Scenario: a change kept where a store cannot be read is kept, and the stop names that store

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen is opened at that roster place, a record
  place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping its copy
  place at a place of its own and asking a clock that answers a later minute each time it is asked,
  from that day at 14:32; a directory of its own is given as its copy place through a commitments
  screen opened at those same places; what is at that one-off place is then made a run of bytes that
  is not a one-off holder; and the row named "Gym" is ticked
- **THEN** the tick is not refused, and a record store opened at that record place holds that tick
- **AND** the stop is a store that could not be read, naming the one-offs, as of Monday 31 August
  2026 at 14:33

#### Scenario: a change kept where a store was written by a later version stops with that cause rather than a store that could not be read

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen is opened at that roster place, a record
  place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping its copy
  place at a place of its own and asking a clock that answers a later minute each time it is asked,
  from that day at 14:32; a directory of its own is given as its copy place through a commitments
  screen opened at those same places; what is at that one-off place is then made one-offs written in
  a form one later than the form this app writes; and the row named "Gym" is ticked
- **THEN** the tick is not refused, and a record store opened at that record place holds that tick
- **AND** the stop is a store written by a later version of DayByDay, naming the one-offs, as of
  Monday 31 August 2026 at 14:33, told apart from a store that could not be read

#### Scenario: a stop keeps the moment it began over later changes that also fail

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory that cannot be written to is given to it as its copy place; and a commitment named "Gym"
  on a schedule listing all seven weekdays, kept from 1 January 2026, is defined through it and then
  stopped
- **THEN** neither change is refused
- **AND** the stop is still the folder that cannot be written, as of Monday 31 August 2026 at 14:32,
  and no last copy stands

#### Scenario: a change kept after a stop, where the folder can be written again, ends the stop and becomes the last copy

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory that cannot be written to is given to it as its copy place; a commitment named "Gym" on a
  schedule listing all seven weekdays, kept from 1 January 2026, is defined through it; that directory
  is then made writable; and "Gym" is stopped through it
- **THEN** no stop stands, and the last copy made is Monday 31 August 2026 at 14:34
- **AND** that directory's one file named `DayByDay.daybyday` holds a roster whose one entry is
  stopped

#### Scenario: a copy that could not be made is not held as a refused change

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, is
  defined through it twice, the second refused for its name; and a directory that cannot be written
  to is given to it as its copy place
- **THEN** the copy that could not be made there is not held as a refused change: the screen holds
  the refused definition against defining a commitment exactly as it did
- **AND** the stop is the folder that cannot be written
- **AND** a commitment named "Journaling" on that rhythm then defined through it is not refused and
  leaves the screen holding no refused change — neither the definition refused before, which keeping
  "Journaling" ended, nor the copy that again could not be made — with the stop still the folder that
  cannot be written

### Requirement: A commitments screen says its copy place, the last copy made there and a stop

A commitments screen SHALL say the name of the folder that is its copy place, the moment of the last
copy written there and, where the last attempt failed, the stop and the moment it began, beside that
last copy. Where no copy place is set it SHALL say no folder, no last copy and no stop. A copy it
made because it was asked for one MUST NOT be the last copy it says. It MUST NOT read the folder in
order to say any of this: only a folder given or a change kept SHALL find out that a folder cannot
be reached, so a screen opened or shown again SHALL say exactly what the last attempt left.

#### Scenario: a commitments screen says the name of the folder that is its copy place and the last copy made there

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers that day at 14:32; and a directory of its own named "Backups" is
  given to it as its copy place
- **THEN** it says its copy place is named "Backups"
- **AND** it says the last copy made there is Monday 31 August 2026 at 14:32, and says no stop

#### Scenario: a commitments screen says the stop and the moment it began beside the last copy made

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory of its own named "Backups" is given to it as its copy place; that directory is then made
  unwritable; and a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is defined through it
- **THEN** it says the last copy made is Monday 31 August 2026 at 14:32
- **AND** it says the stop is the folder that cannot be written, since Monday 31 August 2026 at 14:33

#### Scenario: a commitments screen with no copy place says no folder, no last copy and no stop

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place where no
  copy place has ever been kept
- **THEN** it says no copy place, no last copy and no stop
- **AND** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, defined through it is not refused and leaves all three as they are

#### Scenario: a copy asked for and made is not the last copy a commitments screen says

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers that day at 14:32; a directory of its own is given to it as its copy
  place; and a copy is then asked for as of that day at 16:05, written into a directory of its own
- **THEN** the copy asked for is not refused
- **AND** it says the last copy made is Monday 31 August 2026 at 14:32, and says no stop
- **AND** the copy place holds one file named `DayByDay.daybyday` made at 14:32

#### Scenario: a commitments screen shown again with its folder gone says what the last attempt left

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory of its own named "Backups" is given to it as its copy place; that directory is then taken
  away; and the app is shown again as of that same day
- **THEN** it says its copy place is named "Backups", says the last copy made is Monday 31 August
  2026 at 14:32, and says no stop
- **AND** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026,
  then defined through it leaves it saying the folder cannot be reached, since Monday 31 August 2026
  at 14:33

### Requirement: A commitments screen forgets its copy place

Asked to forget its copy place, a commitments screen SHALL afterwards hold no folder, no last copy
and no stop, and a copy place opened again at the place it is kept at SHALL hold none of the three.
Forgetting SHALL write nothing at the record place, the roster place or the one-off place, and SHALL
leave the file at the folder it forgot exactly as it is. A change kept afterwards SHALL write no copy
anywhere and SHALL be kept exactly as it is with a copy place set. Asked to forget where no copy
place is set, the screen SHALL change nothing.

#### Scenario: a copy place forgotten leaves no folder, no last copy and no stop

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory of its own is given to it as its copy place; and it is asked to forget its copy place
- **THEN** it says no copy place, no last copy and no stop
- **AND** a copy place opened at the place it is kept at holds none of the three

#### Scenario: a copy place forgotten leaves the file at the folder it forgot as it was

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory of its own is given to it as its copy place; and it is asked to forget its copy place
- **THEN** that directory's one file named `DayByDay.daybyday` is byte-for-byte what it was before
  the copy place was forgotten
- **AND** the content at all three places is byte-for-byte what it was before it was forgotten

#### Scenario: a change kept after the copy place is forgotten writes no copy and is not refused

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory of its own is given to it as its copy place; it is asked to forget its copy place; and a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, is
  defined through it
- **THEN** the commitment is not refused, and what it keeps is one entry, named "Gym"
- **AND** that directory's one file named `DayByDay.daybyday` is byte-for-byte what it was before the
  copy place was forgotten, and it says no last copy and no stop

#### Scenario: forgetting where no copy place is set changes nothing

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place where no
  copy place has ever been kept, and it is asked to forget its copy place
- **THEN** it says no copy place, no last copy and no stop
- **AND** the content at all three places is byte-for-byte what it was before it was asked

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

### Requirement: A day screen that is not keeping a store says a copy can be restored and where

A day screen SHALL say that a copy can be restored and SHALL name Settings as where,
exactly while it could not read its record, could not read its one-offs, is not keeping its roster
for either of that roster's two causes, says its birthday ticks could not be read, or is not keeping
its happenings for a cause that is not a later version of DayByDay. However many of the five are so, it SHALL say it once and no more. It MUST NOT say it where the only store it is not
keeping was written by a later version of DayByDay, and MUST NOT say it where it is keeping all three
and its happenings and does not say its birthday ticks could not be read. What it says SHALL be words alone,
offering nothing to act on, and saying it SHALL read no place and change nothing.

#### Scenario: a day screen that cannot read its record says a copy can be restored and where

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding a run of
  bytes that is not a record, with a roster place and a one-off place where nothing has been kept, of
  a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026
- **THEN** it says a copy can be restored, and names Settings as where
- **AND** a day screen that is not keeping its roster, and one that cannot read its one-offs, each say
  the same
- **AND** a day screen that cannot read its record beside a roster written by a later version of
  DayByDay says the same

#### Scenario: a day screen not keeping any of its three stores says a copy can be restored once

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place, a roster place and
  a one-off place each holding a run of bytes that is not a store of its kind, of a commitment named
  "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026
- **THEN** it says a copy can be restored, once and no more, whatever the number of stores it is not
  keeping

#### Scenario: a day screen whose only store not kept was written by a later version says nothing about restoring a copy

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding a record
  written in a form one later than the form this app writes, with a roster place and a one-off place
  where nothing has been kept, of a commitment named "Gym" on a schedule listing all seven weekdays,
  kept from 1 January 2026
- **THEN** it does not say a copy can be restored
- **AND** a day screen whose roster alone, and one whose one-offs alone, were written in a form one
  later than the form this app writes each say nothing about restoring a copy either

#### Scenario: a day screen keeping all three of its stores says nothing about restoring a copy

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place, a roster place and
  a one-off place where nothing has been kept, of a commitment named "Gym" on a schedule listing all
  seven weekdays, kept from 1 January 2026
- **THEN** it does not say a copy can be restored
- **AND** a day screen that could not read its record, once what is at that place is made readable and
  the app is shown again, says nothing about restoring a copy either

#### Scenario: a day screen that says its birthday ticks could not be read says a copy can be restored, and says nothing of it while birthdays are off

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at a record
  place, a roster place and a one-off place where nothing has been kept and a birthday place holding
  a run of bytes that is not what birthday ticks are written as, with birthdays on and a calendar
  holding the contact "kate"'s birthday worded "Kate Bell's 48th Birthday" on 20 January 2026
- **THEN** it says its birthday ticks could not be read, and says a copy can be restored, naming Settings
  as where
- **AND** with its record place also holding a run of bytes that is not a record, it says so once and
  no more
- **AND** a day screen opened the same way with birthdays off, one whose calendar cannot be read, and
  one whose birthday place holds birthday ticks written in a form one later than the form this app
  writes each say nothing about restoring a copy

#### Scenario: a day screen that cannot read its happenings says a copy can be restored, and says nothing of it where they were written by a later version

- **WHEN** a day screen of no commitments at all is opened as of Saturday 3 October 2026 at a record
  place, a roster place, a one-off place and a birthday place where nothing has been kept and a
  happening place holding a run of bytes that is not a happening store
- **THEN** it says it is not keeping happenings, and says a copy can be restored, naming Settings as
  where
- **AND** with its record place also holding a run of bytes that is not a record, it says so once and
  no more
- **AND** a day screen opened the same way at a happening place holding a happening store written in
  a form one later than the form this app writes says nothing about restoring a copy

### Requirement: A copy carries whether its roster was emptied, and holds no commitment removed

A copy SHALL carry whether its roster was emptied, and a restore confirmed from a copy of an emptied
roster SHALL leave the roster place holding an emptied roster, so that a day screen opened or
returned to afterwards SHALL take nothing on. A copy made after a deletion SHALL hold neither the
deleted commitment nor any record against it. A copy whose roster holds a commitment removed SHALL
be read as a roster store reads one, that commitment as deleted, and every record against it in the
copy SHALL be left out of what the restore says it brings and of what it writes at the record place.
A copy SHALL NOT be refused for holding one.

#### Scenario: a copy of an emptied roster restores an emptied roster, and a day screen takes nothing on

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place, a record
  place and a one-off place where nothing has been kept as of Monday 31 August 2026; "Gym" is deleted
  through it; a copy is made through it as of that day at 14:32; a commitment named "Run" alike in
  every other way is then defined through it; the screen is asked to restore from that copy and the
  restore is confirmed; and a day screen of a commitment named "Journaling" alike in every other way
  is opened at those places as of Monday 31 August 2026
- **THEN** the commitments screen keeps nothing and has stopped nothing
- **AND** the day screen's day view holds no rows, and "Journaling" is not at that roster place

#### Scenario: a copy made after a deletion holds neither the commitment nor its records

- **WHEN** a commitment named "Gym" and one named "Run", both on a schedule listing all seven
  weekdays and kept from 1 January 2026, are taken on at a roster place; ticks for each on Monday
  3 August 2026 are kept at a record place; a commitments screen is opened at those places and a
  one-off place where nothing has been kept as of Monday 31 August 2026; "Gym" is deleted through it;
  and a copy is made through it as of that day at 14:32
- **THEN** the copy's roster keeps one commitment, named "Run"
- **AND** the copy's history answers that "Run" was kept on Monday 3 August 2026 and holds no other
  record

#### Scenario: a copy holding a removed commitment restores none of it and none of its records

- **WHEN** a file holds a copy whose roster is in the form used before a commitment could be deleted,
  its entries "Gym" held removed and kept until 30 August 2026 and "Run" kept, both on a schedule
  listing all seven weekdays and kept from 1 January 2026, and whose history holds a tick for each on
  Monday 3 August 2026; a commitments screen is opened as of Monday 31 August 2026 at a roster place,
  a record place and a one-off place where nothing has been kept; and it is asked to restore from
  that file
- **THEN** it is not refused, and the restore awaiting confirmation says the copy keeps one
  commitment and has stopped none
- **AND** once the restore is confirmed, what it keeps is one entry, named "Run", and a store opened
  at that record place holds one record, that "Run" was kept on Monday 3 August 2026

### Requirement: A copy is written at the copy place after every change a person keeps, a deletion included

Where a copy place is set, the app SHALL write a copy there after every change a person keeps at the
record place, the roster place or the one-off place, as of the moment its clock answers once that
change is kept: a tick made or taken back on a commitment or on a one-off; a number, a note or a
total entered or taken back; the last addition taken back; a one-off added, renamed or removed; a
commitment defined, changed, stopped, deleted, taken up again, moved, or moved as a
group; and a restore confirmed. One change SHALL write exactly one copy however many places it
reached, a deletion that erased records at the record place and wrote the roster place included, and that copy SHALL hold the three places as they stand once the change is kept. A call
that keeps nothing anywhere SHALL write no copy and SHALL leave the last copy as it was.

#### Scenario: a tick kept on a day screen writes a copy at the copy place holding that tick

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen is opened at that roster place, a record
  place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping its copy
  place at a place of its own and asking a clock that answers a later minute each time it is asked,
  from that day at 14:32; a directory of its own is given as its copy place through a commitments
  screen opened at those same places; and the row named "Gym" is ticked
- **THEN** the tick is not refused, and the day view says the commitment is kept on that date
- **AND** that directory's one file named `DayByDay.daybyday` is a copy made at Monday 31 August 2026
  at 14:33, holding a history keeping "Gym" on Monday 31 August 2026
- **AND** the row ticked again writes a copy made at 14:34 holding a history keeping "Gym" on no day

#### Scenario: a one-off added, renamed and removed on a day screen each write a copy at the copy place

- **WHEN** a day screen is opened as of Monday 31 August 2026 at a roster place, a record place and a
  one-off place where nothing has been kept, keeping its copy place at a place of its own and asking
  a clock that answers a later minute each time it is asked, from that day at 14:32; a directory of
  its own is given as its copy place through a commitments screen opened at those same places; and a
  one-off named "Book dentist" is added, renamed to "Book the dentist", and then removed
- **THEN** none of the three is refused
- **AND** the copy at that directory after the add holds one one-off named "Book dentist", after the
  rename one named "Book the dentist", and after the removal no one-offs at all
- **AND** the last copy made after the removal is Monday 31 August 2026 at 14:35

#### Scenario: a number, a note and a total entered on a day screen each write a copy at the copy place

- **WHEN** commitments named "Weight" of the number kind, "Journal" of the note kind and "Protein" of
  the total kind with a target of 120, each on a schedule listing all seven weekdays and kept from
  1 January 2026, are taken on at a roster place; a day screen is opened at that roster place, a
  record place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping
  its copy place at a place of its own and asking a clock that answers a later minute each time it is
  asked, from that day at 14:32; a directory of its own is given as its copy place through a
  commitments screen opened at those same places; and "82.5" is entered on "Weight", "Ran far." on
  "Journal" and "30" on "Protein"
- **THEN** none of the three is refused
- **AND** the copy at that directory holds a history keeping 82.5 for "Weight", the note "Ran far."
  for "Journal" and an addition of 30 for "Protein", each on Monday 31 August 2026
- **AND** the last copy made is Monday 31 August 2026 at 14:35

#### Scenario: a commitment defined, stopped, taken up again and deleted through a commitments screen each write a copy at the copy place

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a roster place, a record
  place and a one-off place where nothing has been kept, keeping its copy place at a place of its own
  and asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory of its own is given to it as its copy place; and a commitment named "Gym" on a schedule
  listing all seven weekdays, kept from 1 January 2026, is defined through it, then stopped, then
  taken up again, then deleted
- **THEN** none of the four is refused
- **AND** the copy at that directory after each of the four holds a roster in exactly the state that
  change left at the roster place
- **AND** the last copy made after the deletion is Monday 31 August 2026 at 14:36, and holds no
  commitment at all

#### Scenario: a change reaching the record place and the roster place writes exactly one copy holding both

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Sunday 30 August 2026 is kept at a
  record place; a commitments screen is opened at that roster place, that record place and a one-off
  place where nothing has been kept as of Monday 31 August 2026, keeping its copy place at a place of
  its own and asking a clock that answers a later minute each time it is asked, from that day at
  14:32; a directory of its own is given to it as its copy place; and "Gym" is changed through it to
  the name "Gym 🏋️", under no category
- **THEN** the change is not refused
- **AND** the copy at that directory holds a roster of one entry named "Gym 🏋️" and a history keeping
  "Gym 🏋️" on Sunday 30 August 2026
- **AND** the last copy made is Monday 31 August 2026 at 14:33

#### Scenario: a restore confirmed writes a copy at the copy place holding what was restored

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place,
  a record place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping
  its copy place at a place of its own and asking a clock that answers a later minute each time it is
  asked, from that day at 14:32; a directory of its own is given to it as its copy place; and it is
  asked to restore from a file holding a copy of a roster of one entry named "Journaling" on that
  rhythm and the restore is confirmed
- **THEN** the restore is not refused
- **AND** the copy at that directory holds a roster of one entry named "Journaling"
- **AND** the last copy made is Monday 31 August 2026 at 14:33

#### Scenario: a call that keeps nothing writes no copy at the copy place

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened at that roster place,
  a record place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping
  its copy place at a place of its own and asking a clock that answers a later minute each time it is
  asked, from that day at 14:32; a directory of its own is given to it as its copy place; and "Gym"
  is moved to the place it already holds
- **THEN** the last copy made is still Monday 31 August 2026 at 14:32
- **AND** a second commitment named "Gym" on that same rhythm and day defined through it and refused
  for its name leaves the last copy made at that same moment
- **AND** a stop asked for and cancelled, and a restore asked for and cancelled, each leave it there
  too

### Requirement: A copy holds the birthday ticks at the birthday place, and is refused whole where they cannot be read

Forming a copy SHALL read the birthday place when the copy is asked for, whether or not birthdays are
on, and the copy SHALL hold every birthday tick kept there. A birthday place where nothing has been kept SHALL count as
holding no ticks and SHALL NOT refuse the copy. Where the birthday ticks cannot be read, or were
written by a later version of DayByDay, the copy SHALL be refused whole for that cause, and the
store named SHALL be the birthday ticks only where the record, the roster and the one-offs could all
be read; a copy the app makes on its own at the copy place SHALL stop naming them the same way.
Forming a copy SHALL leave the birthday place as it found it.

#### Scenario: a copy holds the birthday ticks the birthday place holds, and none where nothing has been kept there

- **WHEN** the birthday of the contact "kate" worded "Kate Bell's 48th Birthday" on 25 September 2026
  is ticked at a birthday place; a commitments screen is opened as of Monday 31 August 2026 at that
  birthday place and at a record place, a roster place and a one-off place where nothing has been
  kept; and a copy is asked for as of that day at 14:32, written into a directory of its own
- **THEN** the copy is not refused
- **AND** what is written holds the contact "kate"'s birthday on 25 September 2026 ticked, and no
  other birthday tick
- **AND** the content at that birthday place is byte-for-byte what it was immediately after the
  screen was opened
- **AND** a copy asked for the same way where nothing has been kept at the birthday place is not
  refused, holds no birthday ticks, and leaves nothing written at that birthday place

#### Scenario: a copy is refused whole where the birthday ticks cannot be read, naming them only where the other three stores read

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened as of Monday
  31 August 2026 at that roster place, a record place and a one-off place where nothing has been
  kept, and a birthday place holding a run of bytes that is not what birthday ticks are written as;
  and a copy is asked for as of that day at 14:32, written into a directory of its own
- **THEN** it is refused as a store that could not be read, naming the birthday ticks
- **AND** no file stands in that directory, and the content at that birthday place is byte-for-byte
  what it was before the copy was asked for
- **AND** a copy asked for where the birthday place holds birthday ticks written in a form one later
  than the form this app writes is refused as a store written by a later version of DayByDay, naming
  the birthday ticks
- **AND** a copy asked for where the one-off place is also a run of bytes that is not a one-off
  holder is refused as a store that could not be read, naming the one-offs

#### Scenario: a change kept where the birthday ticks cannot be read is kept, and the stop names the birthday ticks

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen is opened at that roster place and at a
  record place, a one-off place and a birthday place where nothing has been kept as of Monday
  31 August 2026, keeping its copy place at a place of its own and asking a clock that answers a
  later minute each time it is asked, from that day at 14:32; a directory of its own is given as its
  copy place through a commitments screen opened at those same places; what is at that birthday place
  is then made a run of bytes that is not what birthday ticks are written as; and the row named "Gym"
  is ticked
- **THEN** the tick is not refused, and a record store opened at that record place holds that tick
- **AND** the stop is a store that could not be read, naming the birthday ticks, as of Monday
  31 August 2026 at 14:33
- **AND** with birthday ticks written in a form one later than the form this app writes made to
  stand there instead, the stop is a store written by a later version of DayByDay, naming the
  birthday ticks

### Requirement: A commitments screen and a copy place keep the birthday ticks where a day screen keeps them

A commitments screen and a copy place SHALL read and write birthday ticks at the birthday place a day
screen keeps them at. A day screen, a commitments screen and a copy place opened at the same record
place and given no birthday place SHALL each keep birthday ticks at the same place, and that place
SHALL be the one a day screen keeps them at by default wherever the record place is the one it keeps
its record at by default.

#### Scenario: a day screen, a commitments screen and a copy place given no birthday place keep their birthday ticks at the same place

- **WHEN** a day screen of no commitments at all and a commitments screen are opened as of Tuesday
  20 January 2026 at a record place, a roster place and a one-off place in one directory of their own
  where nothing has been kept, each given no birthday place, the day screen with birthdays on and a
  calendar holding the contact "kate"'s birthday worded "Kate Bell's 48th Birthday" on 20 January
  2026, and a copy place opened the same way, asking a clock that answers a later minute each time
  it is asked from that day at 14:32, is handed to both; a directory of its own is given as the copy
  place through the commitments screen; and the day screen's one birthday row is ticked
- **THEN** the copy at that directory holds the contact "kate"'s birthday on 20 January 2026 ticked
- **AND** a copy asked for through the commitments screen as of that day at 14:40 holds it too
- **AND** the birthday place a day screen given no birthday place keeps beside the place it keeps its
  record at by default is the place it keeps its birthday ticks at by default

### Requirement: A copy made before copies held birthday ticks holds none, and a copy's birthday ticks are read whole

What is written for a copy SHALL say a form later than the form copies were written in before they
held birthday ticks. A file that reads as a copy's form and moment, in that earlier form, SHALL be
read as holding no birthday ticks and SHALL NOT be refused for it. A copy of a later form SHALL be
refused as a damaged copy where it holds no birthday ticks, where they do not read as the shape their
form has, or where they hold what could not be a tick: a contact that says nothing, a day that names
no day, or two ticks alike in contact and day. Birthday ticks of a form later than the birthday store
reads SHALL make the copy one from a later version, whatever else it holds. A refused file SHALL
leave no restore awaiting confirmation.

#### Scenario: a copy made before copies held birthday ticks is read as holding none, and restoring it leaves the birthday place holding none

- **WHEN** the birthday of the contact "kate" worded "Kate Bell's 48th Birthday" on 25 September 2026
  is ticked at a birthday place; a commitments screen is opened as of Monday 31 August 2026 at that
  birthday place and at a record place, a roster place and a one-off place where nothing has been
  kept; and it is asked to restore from a file holding a copy in the form copies were written in
  before they held birthday ticks, made on that day at 09:07, holding a roster of one commitment named
  "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026
- **THEN** it is not refused, and the restore awaiting confirmation says the copy keeps one
  commitment, has stopped none and holds no one-offs
- **AND** once the restore is confirmed, a birthday store opened at that birthday place holds no
  ticks, and what the screen keeps is one entry, named "Gym"
- **AND** a copy made through that screen afterwards says a form later than the form that file was
  written in

#### Scenario: a copy whose birthday ticks do not read is refused as a damaged copy, and one whose birthday ticks are of a later form as a copy from a later version

- **WHEN** a commitments screen is opened as of Monday 31 August 2026 at a record place, a roster
  place, a one-off place and a birthday place where nothing has been kept; a copy is made through it
  as of that day at 14:32; the birthday ticks that copy holds are then taken out of it; and the
  screen is asked to restore from it
- **THEN** it is refused as a damaged copy, and no restore is awaiting confirmation
- **AND** a copy whose birthday ticks hold two ticks both of the contact "kate" on 25 September 2026,
  and one whose birthday ticks hold one tick of a contact of blank space alone, are each refused the
  same way
- **AND** a copy whose birthday ticks say a form one later than the birthday store writes is refused
  as a copy from a later version, and so is one holding such birthday ticks beside a roster that
  lacks a field its form always writes

### Requirement: A restore puts the copy's birthday ticks at the birthday place, and counts none of them

Asking to restore SHALL write nothing at the birthday place, and what the restore awaiting
confirmation says SHALL count no birthday tick, of the copy or of the phone. Where the phone's
birthday ticks cannot be read, for either cause, it SHALL say so after what it says of the one-offs,
and only then. Confirming a
restore SHALL write the birthday ticks the copy holds at the birthday place, in the form the birthday
store writes now, whether or not birthdays are on, and no tick held there before SHALL remain or be
merged, whether or not what was there could be read. Where the birthday place cannot be written,
confirming SHALL be refused as a place that could not be written, and the birthday place and the
other three places SHALL each be byte-for-byte what they were before it was confirmed.

#### Scenario: a commitments screen asked to restore counts no birthday tick, and says the phone's birthday ticks cannot be read only where they cannot

- **WHEN** the birthday of the contact "kate" worded "Kate Bell's 48th Birthday" on 25 September 2026
  is ticked at a birthday place; a commitments screen is opened as of Monday 31 August 2026 at that
  birthday place and at a record place, a roster place and a one-off place where nothing has been
  kept; a copy is made through it as of that day at 14:32; the birthday of the contact "john" worded
  "John Appleseed's 40th Birthday" on 26 September 2026 is then ticked at that birthday place; and the
  screen is asked to restore from that copy
- **THEN** it is not refused, and the restore awaiting confirmation says the copy keeps no
  commitments, has stopped none and holds no one-offs, and says the same of the phone
- **AND** it says no place that cannot be read
- **AND** the content at that birthday place is byte-for-byte what it was immediately before it was
  asked
- **AND** where what is at that birthday place is instead made a run of bytes that is not what
  birthday ticks are written as before it is asked, it says the birthday ticks cannot be read and
  gives the phone every count as before, and it says the same where the birthday place holds birthday
  ticks written in a form one later than the form this app writes

#### Scenario: a restore confirmed makes the birthday place hold the copy's birthday ticks, and the ticks there are gone

- **WHEN** the birthday of the contact "kate" worded "Kate Bell's 48th Birthday" on 25 September 2026
  is ticked at a birthday place; a commitments screen is opened as of Monday 31 August 2026 at that
  birthday place and at a record place, a roster place and a one-off place where nothing has been
  kept; a copy is made through it as of that day at 14:32; the tick of Kate's birthday is then taken
  back at that birthday place and the birthday of the contact "john" worded "John Appleseed's 40th
  Birthday" on 26 September 2026 is ticked there; and the screen is asked to restore from that copy
  and the restore is confirmed
- **THEN** it is not refused
- **AND** the content at that birthday place is byte-for-byte what a birthday store writes for ticks
  holding the contact "kate"'s birthday on 25 September 2026 and nothing else
- **AND** a restore of that copy confirmed where that birthday place holds a run of bytes that is not
  what birthday ticks are written as leaves the same content there

#### Scenario: a restore refused where the birthday place cannot be written leaves the four places as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Sunday 30 August 2026 is kept at a
  record place; a one-off named "Book dentist" on 25 September 2026 is kept at a one-off place; a
  commitments screen is opened as of Monday 31 August 2026 at those places and at a birthday place
  where nothing can be written — a path beneath an existing ordinary file; and it is asked to restore
  from a copy holding a commitment named "Journaling" and the contact "kate"'s birthday on
  25 September 2026 ticked, and the restore is confirmed
- **THEN** it is refused as a place that could not be written
- **AND** the content at the record place, the roster place and the one-off place is byte-for-byte
  what it was immediately before the restore was confirmed, and nothing stands at the birthday place
- **AND** what it keeps is one entry, named "Gym", it holds no copy restored and no restore is
  awaiting confirmation

### Requirement: A restore stopped before it was whole is undone at the birthday place too

A restore SHALL keep what stood at the birthday place, or that nothing stood there, in the restore in
progress it keeps before it writes anything. A restore stopped before it was whole SHALL be undone at
the birthday place with the other three places when a commitments screen or a day screen next opens
them, before anything is read from them, putting back what stood at the birthday place before it
began and saying nothing. A restore in progress kept before restores wrote the birthday place SHALL
be undone leaving the birthday place as it stands.

#### Scenario: a restore stopped before it was whole is undone at the birthday place when the places are next opened

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; the birthday of the contact "kate" worded "Kate
  Bell's 48th Birthday" on 25 September 2026 is ticked at a birthday place; a restore of a copy
  holding a commitment named "Journaling" and the contact "john"'s birthday on 26 September 2026
  ticked, and nothing else, is left having written the record place, the roster place, the one-off
  place and the birthday place, with the restore in progress it left standing; and a commitments
  screen is opened at those places as of Monday 31 August 2026
- **THEN** what it keeps is one entry, named "Gym"
- **AND** the content at all four places is byte-for-byte what it was before that restore began, and
  no restore in progress stands
- **AND** a restore in progress kept in the form it had before restores wrote the birthday place,
  standing beside that record place instead, is undone the same way and leaves the content at the
  birthday place byte-for-byte what it was

### Requirement: A birthday tick kept on a day screen writes a copy at the copy place

Where a copy place is set, a day screen SHALL write a copy there after every birthday tick it makes
or takes back and keeps at its birthday place, as of the moment its clock answers once the tick is
kept, and that copy SHALL hold the birthday ticks as they then stand. A birthday tick that is
refused, and one asked of a row the day view does not hold or that offers no tick, SHALL write no
copy and SHALL leave the last copy as it was. A copy that cannot be made SHALL refuse no birthday
tick, as it refuses no other change.

#### Scenario: a birthday tick kept on a day screen writes a copy at the copy place holding that tick

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at four
  places where nothing has been kept, with birthdays on and a calendar holding the contact "kate"'s
  birthday worded "Kate Bell's 48th Birthday" on 20 January 2026, keeping its copy place at a place of
  its own and asking a clock that answers a later minute each time it is asked, from that day at
  14:32; a directory of its own is given as its copy place through a commitments screen opened at
  those same places; and its one birthday row is ticked
- **THEN** the tick is not refused
- **AND** that directory's one file named `DayByDay.daybyday` is a copy made at Tuesday 20 January
  2026 at 14:33, holding the contact "kate"'s birthday on 20 January 2026 ticked
- **AND** the row ticked again writes a copy made at 14:34 holding no birthday ticks

#### Scenario: a birthday tick refused, or asked of a row that offers none, writes no copy at the copy place

- **WHEN** a day screen of no commitments at all is opened as of Tuesday 20 January 2026 at a record
  place, a roster place and a one-off place where nothing has been kept and a birthday place where
  nothing can be written — a path beneath an existing ordinary file — with birthdays on and a
  calendar holding the contact "kate"'s birthday worded "Kate Bell's 48th Birthday" on 20 January
  2026, keeping its copy place at a place of its own and asking a clock that answers a later minute
  each time it is asked, from that day at 14:32; a directory of its own is given as its copy place
  through a commitments screen opened at those same places; and its one birthday row is ticked
- **THEN** ticking is refused with an error
- **AND** the last copy made is still Tuesday 20 January 2026 at 14:32, and no stop stands
- **AND** on a day screen opened the same way at a birthday place that can be written, with the
  contact "john"'s birthday on 21 January 2026 instead, ticking the birthday row of the day view it
  says of the day after, and then that row once it has moved to the day after, leaves the last copy
  made at 14:32

### Requirement: A copy holds the happenings at the happening place, and is refused whole where they cannot be read

Forming a copy SHALL read the happening place when the copy is asked for, and the copy SHALL hold
every happening kept there, stopped or not, with its identity, its name and its place in their
order, and every occurrence kept there, in the order noted. A happening place where nothing has been
kept SHALL count as holding no happenings and SHALL NOT refuse the copy. Where the happenings cannot
be read, or were written by a later version of DayByDay, the copy SHALL be refused whole for that
cause, and the store named SHALL be the happenings only where the record, the roster, the one-offs
and the birthday ticks could all be read; a copy the app makes on its own at the copy place SHALL
stop naming them the same way. Forming a copy SHALL leave the happening place as it found it.

#### Scenario: a copy holds the happenings and occurrences the happening place holds, and none where nothing has been kept there

- **WHEN** happenings named "Augenmigräne" and "Kopfweh" are added to a happening store at a
  happening place; an occurrence of "Kopfweh" is noted there on 2 October 2026 at 09:10 with the
  note "links"; "Augenmigräne" is stopped there; a commitments screen is opened as of Saturday
  3 October 2026 at that happening place and at a record place, a roster place, a one-off place and
  a birthday place where nothing has been kept; and a copy is asked for as of that day at 14:32,
  written into a directory of its own
- **THEN** the copy is not refused
- **AND** what is written holds "Augenmigräne" and then "Kopfweh", "Augenmigräne" stopped and
  "Kopfweh" not, each the same happening the store holds under that name, and one occurrence, of
  "Kopfweh" on 2 October 2026 at 09:10 with the note "links"
- **AND** the content at that happening place is byte-for-byte what it was immediately after the
  screen was opened
- **AND** a copy asked for the same way where nothing has been kept at the happening place is not
  refused, holds no happenings, and leaves nothing written at that happening place

#### Scenario: a copy is refused whole where the happenings cannot be read, naming them only where the other four stores read

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened as of Saturday
  3 October 2026 at that roster place, a record place, a one-off place and a birthday place where
  nothing has been kept, and a happening place holding a run of bytes that is not a happening store;
  and a copy is asked for as of that day at 14:32, written into a directory of its own
- **THEN** it is refused as a store that could not be read, naming the happenings
- **AND** no file stands in that directory, and the content at that happening place is byte-for-byte
  what it was before the copy was asked for
- **AND** a copy asked for where the happening place holds a happening store written in a form one
  later than the form this app writes is refused as a store written by a later version of DayByDay,
  naming the happenings
- **AND** a copy asked for where the birthday place is also a run of bytes that is not what birthday
  ticks are written as is refused as a store that could not be read, naming the birthday ticks

#### Scenario: a change kept where the happenings cannot be read is kept, and the stop names the happenings

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen is opened at that roster place and at
  a record place, a one-off place, a birthday place and a happening place where nothing has been
  kept as of Saturday 3 October 2026, keeping its copy place at a place of its own and asking a
  clock that answers a later minute each time it is asked, from that day at 14:32; a directory of
  its own is given as its copy place through a commitments screen opened at those same places; what
  is at that happening place is then made a run of bytes that is not a happening store; and the row
  named "Gym" is ticked
- **THEN** the tick is not refused, and a record store opened at that record place holds that tick
- **AND** the stop is a store that could not be read, naming the happenings, as of Saturday
  3 October 2026 at 14:33
- **AND** with a happening store written in a form one later than the form this app writes made to
  stand there instead, the stop is a store written by a later version of DayByDay, naming the
  happenings

### Requirement: A copy place reads the happenings where a commitments screen and a day screen keep them

A copy place SHALL read the happenings at the happening place a commitments screen and a day screen
keep them at. A copy place opened at a record place and given no happening place SHALL read them in
the file of the happening place's name beside that record place, which is the file a commitments
screen and a day screen given no happening place keep them in. Where that record place is the one a
day screen keeps its record at by default, the copy place SHALL read the happenings at the place
the app names for them.

#### Scenario: a copy place given no happening place copies the happenings a commitments screen given none keeps

- **WHEN** a happening named "Kopfweh" is added to a happening store at the file of the happening
  place's name beside a record place in a directory of its own; a commitments screen is opened as of
  Saturday 3 October 2026 at that record place and at a roster place and a one-off place beside it
  where nothing has been kept, given no happening place, and a copy place opened at that record
  place the same way, given no happening place and asking a clock that answers that day at 14:32, is
  handed to it; and a directory of its own is given to it as its copy place
- **THEN** the commitments screen lists "Kopfweh"
- **AND** that directory's one file named `DayByDay.daybyday` holds one happening, named "Kopfweh"

### Requirement: A copy made before copies held happenings holds none, and a copy's happenings are read whole

What is written for a copy SHALL say a form later than the form copies were written in before they
held happenings. A file that reads as a copy's form and moment, in an earlier form, SHALL be read as
holding no happenings and SHALL NOT be refused for it. A copy of a later form SHALL be refused as a
damaged copy where it holds no happenings, where they do not read as the shape their form has, or
where they hold what a happening place could not hold: a name that says nothing, an identity that
is not one, two happenings with one name or one identity, or an occurrence of an identity none of
them has. Happenings of a form later than the happening store reads SHALL make the copy one from a
later version, whatever else it holds.

#### Scenario: a copy made before copies held happenings is read as holding none, and restoring it leaves the happening place holding none

- **WHEN** a happening named "Kopfweh" is added to a happening store at a happening place, with one
  occurrence noted there on 2 October 2026 at 09:10; a commitments screen is opened as of Saturday
  3 October 2026 at that happening place and at a record place, a roster place, a one-off place and
  a birthday place where nothing has been kept; and it is asked to restore from a file holding a
  copy in the form copies were written in before they held happenings, made on that day at 09:07,
  holding a roster of one commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026
- **THEN** it is not refused, and the restore awaiting confirmation says the copy holds no happening
  and has stopped none
- **AND** once the restore is confirmed, a happening store opened at that happening place holds no
  happening and no occurrence, the screen lists no happening, and what it keeps is one entry, named
  "Gym"
- **AND** a copy made through that screen afterwards says a form later than the form that file was
  written in
- **AND** a file holding a copy in the form copies were written in before they held birthday ticks
  is read the same way, as holding no happenings

#### Scenario: a copy whose happenings do not fit together is refused as a damaged copy, and one whose happenings are of a later form as a copy from a later version

- **WHEN** a commitments screen is opened as of Saturday 3 October 2026 at a record place, a roster
  place, a one-off place, a birthday place and a happening place where nothing has been kept; a copy
  is made through it as of that day at 14:32; the happenings that copy holds are then made to hold
  one happening named "Kopfweh" and one occurrence of an identity no happening it holds has; and the
  screen is asked to restore from it
- **THEN** it is refused as a damaged copy, and no restore is awaiting confirmation
- **AND** a copy whose happenings hold two happenings named "Kopfweh" and "kopfweh", and one whose
  happenings are taken out of it, are each refused the same way
- **AND** a copy whose happenings say a form one later than the happening store writes is refused as
  a copy from a later version, and so is one holding such happenings beside a roster that lacks a
  field its form always writes

### Requirement: A commitments screen says how many happenings a restore takes away and brings, and counts no occurrence

Asking to restore SHALL write nothing at the happening place. What the restore awaiting
confirmation says SHALL count, for the copy and for the phone, the happenings held that are not
stopped and, apart from them, the happenings held that are stopped, and SHALL count no occurrence.
A stopped happening MUST NOT be counted among those not stopped. The phone's happenings SHALL be
read as a copy reads them. Where the phone's happenings cannot be read, for either cause, it SHALL
say so in place of both of the phone's happening counts, and SHALL give every other count, of the
phone and of the copy, as it gives it where they can be read.

#### Scenario: a commitments screen asked to restore says how many happenings the copy and the phone hold and have stopped, and counts no occurrence

- **WHEN** happenings named "Augenmigräne", "Kopfweh" and "Schlecht geschlafen" are added to a
  happening store at a happening place, "Schlecht geschlafen" is stopped there, and three
  occurrences of "Kopfweh" are noted there on 2 October 2026 with no time; a commitments screen is
  opened as of Saturday 3 October 2026 at that happening place and at a record place, a roster
  place, a one-off place and a birthday place where nothing has been kept; a copy is made through it
  as of that day at 14:32; "Augenmigräne" is then deleted through it, its name typed back, and
  "Kopfweh" stopped through it; and the screen is asked to restore from that copy
- **THEN** it is not refused, and the restore awaiting confirmation says the copy holds two
  happenings not stopped and has stopped one
- **AND** it says the phone holds none not stopped and has stopped two, and says no place that
  cannot be read
- **AND** the content at that happening place is byte-for-byte what it was immediately before it was
  asked

#### Scenario: a commitments screen asked to restore where the happening place cannot be read says the happenings cannot be read in place of their counts

- **WHEN** a commitments screen is opened as of Saturday 3 October 2026 at a record place, a roster
  place, a one-off place, a birthday place and a happening place where nothing has been kept; a copy
  is made through it as of that day at 14:32; what is at that happening place is then made a run of
  bytes that is not a happening store; and the screen is asked to restore from that copy
- **THEN** it is not refused
- **AND** the restore awaiting confirmation says the happenings cannot be read, gives the phone no
  count of happenings not stopped or stopped, and gives the phone every other count
- **AND** it gives the copy no happening not stopped and none stopped
- **AND** it says the same where the happening place holds a happening store written in a form one
  later than the form this app writes

### Requirement: A restore confirmed makes the happening place hold the copy's happenings, and nothing of what was there

Confirming a restore SHALL write the happenings and the occurrences the copy holds at the happening
place, in the form the happening store writes now, and no happening or occurrence held there before
SHALL remain or be merged, whether or not what was there could be read. Where the happening place
cannot be written, confirming SHALL be refused as a place that could not be written, and the
happening place and the other four places SHALL each be byte-for-byte what they were before it was
confirmed. A restore confirmed SHALL leave the screen reading the happening place afresh and listing
what it then holds, with no happening awaiting a stop or a deletion and nothing typed back to
delete one.

#### Scenario: a restore confirmed makes the happening place hold the copy's happenings, and the happenings there are gone

- **WHEN** a happening named "Kopfweh" is added to a happening store at a happening place, with one
  occurrence noted there on 2 October 2026 at 09:10; a commitments screen is opened as of Saturday
  3 October 2026 at that happening place and at a record place, a roster place, a one-off place and
  a birthday place where nothing has been kept; a copy is made through it as of that day at 14:32;
  "Kopfweh" is then renamed through it to "Spannungskopfweh" and a happening named "Augenmigräne"
  is made through it; and the screen is asked to restore from that copy and the restore is confirmed
- **THEN** it is not refused
- **AND** the content at that happening place is byte-for-byte what a happening store writes for
  "Kopfweh", the same happening it was, with one occurrence on 2 October 2026 at 09:10, and nothing
  else
- **AND** a restore of that copy confirmed where that happening place holds a run of bytes that is
  not a happening store leaves the same content there

#### Scenario: a commitments screen that restored a copy lists the copy's happenings, and no happening is awaiting a stop or a deletion

- **WHEN** happenings named "Augenmigräne" and "Kopfweh" are added to a happening store at a
  happening place, and "Kopfweh" is stopped there; a commitments screen is opened as of Saturday
  3 October 2026 at that happening place and at a record place, a roster place, a one-off place and
  a birthday place where nothing has been kept; a copy is made through it as of that day at 14:32;
  "Augenmigräne" is then deleted through it, its name typed back, and "Kopfweh" resumed through it;
  it is asked to delete "Kopfweh" and "Kopfweh" is typed back; and it is asked to restore from that
  copy and the restore is confirmed
- **THEN** it lists "Augenmigräne" and then "Kopfweh", says "Kopfweh" alone is stopped, and says it
  is keeping happenings
- **AND** no happening is awaiting a stop or deletion, and nothing is typed back to delete one
- **AND** a screen asked to stop "Kopfweh" rather than to delete it, before the restore was asked
  for, has no happening awaiting a stop afterwards
- **AND** a commitments screen opened where that happening place held a run of bytes that is not a
  happening store, and restoring that copy, lists the same and says it is keeping happenings
- **AND** a day screen of no commitments at all opened at those places before the restore, returned
  to from the commitments screen that restored it, lists "Augenmigräne" alone

#### Scenario: a restore refused where the happening place cannot be written leaves the five places as they were

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a tick for it on Friday 2 October 2026 is kept at a
  record place; a one-off named "Book dentist" on 25 October 2026 is kept at a one-off place; a
  commitments screen is opened as of Saturday 3 October 2026 at those places, at a birthday place
  where nothing has been kept, and at a happening place where nothing can be written — a path
  beneath an existing ordinary file; and it is asked to restore from a copy holding a commitment
  named "Journaling" and a happening named "Kopfweh", and the restore is confirmed
- **THEN** it is refused as a place that could not be written
- **AND** the content at the record place, the roster place and the one-off place is byte-for-byte
  what it was immediately before the restore was confirmed, and nothing stands at the birthday place
  or at the happening place
- **AND** what it keeps is one entry, named "Gym", it lists no happening, it holds no copy restored
  and no restore is awaiting confirmation

### Requirement: A restore stopped before it was whole is undone at the happening place too

A restore SHALL keep what stood at the happening place, or that nothing stood there, in the restore
in progress it keeps before it writes anything. A restore stopped before it was whole SHALL be
undone at the happening place with the other four places when a commitments screen or a day screen
next opens them, before anything is read from them, putting back what stood at the happening place
before it began and saying nothing. A restore in progress kept before restores wrote the happening
place SHALL be undone leaving the happening place as it stands.

#### Scenario: a restore stopped before it was whole is undone at the happening place when the places are next opened

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a happening named "Kopfweh" is added to a happening
  store at a happening place; a restore of a copy holding a commitment named "Journaling" and a
  happening named "Augenmigräne", and nothing else, is left having written the record place, the
  roster place, the one-off place, the birthday place and the happening place, with the restore in
  progress it left standing; and a commitments screen is opened at those places as of Saturday
  3 October 2026
- **THEN** what it keeps is one entry, named "Gym", and it lists "Kopfweh" alone
- **AND** the content at all five places is byte-for-byte what it was before that restore began, and
  no restore in progress stands
- **AND** a day screen of no commitments at all opened at those places instead, on that day, lists
  "Kopfweh" alone, and so does one opened there before that restore was left and returned to after
- **AND** a restore in progress kept in the form it had before restores wrote the happening place,
  standing beside that record place instead, is undone the same way and leaves the content at the
  happening place byte-for-byte what it was

### Requirement: A change a person keeps to a happening or an occurrence writes a copy at the copy place

Where a copy place is set, the app SHALL write a copy there after every change a person keeps at the
happening place, as of the moment its clock answers once that change is kept: a happening made,
renamed, stopped, resumed or deleted through a commitments screen, and an occurrence noted, changed
or taken back through a day screen. That copy SHALL hold the happenings as they then stand. A
change that is refused, and one that asks for no change, SHALL write no copy and SHALL leave the
last copy as it was, and so SHALL asking for a stop or a deletion, typing a name back, and
cancelling either. A copy that cannot be made SHALL refuse no happening change, as it refuses no
other change.

#### Scenario: a happening made, renamed, stopped, resumed and deleted through a commitments screen each write a copy at the copy place

- **WHEN** a commitments screen is opened as of Saturday 3 October 2026 at a record place, a roster
  place, a one-off place, a birthday place and a happening place where nothing has been kept,
  keeping its copy place at a place of its own and asking a clock that answers a later minute each
  time it is asked, from that day at 14:32; a directory of its own is given to it as its copy place;
  and a happening named "Kopfweh" is made through it, renamed "Spannungskopfweh", stopped, resumed,
  and deleted with its name typed back
- **THEN** none of the five is refused
- **AND** the copy at that directory after each of the five holds happenings in exactly the state
  that change left at the happening place
- **AND** the last copy made after the deletion is Saturday 3 October 2026 at 14:37, and holds no
  happening at all

#### Scenario: an occurrence noted, changed and taken back on a day screen each write a copy at the copy place

- **WHEN** a day screen of no commitments at all is opened as of Saturday 3 October 2026 at a
  happening place holding "Kopfweh" and at a record place, a roster place, a one-off place and a
  birthday place where nothing has been kept, keeping its copy place at a place of its own and
  asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory of its own is given as its copy place through a commitments screen opened at those same
  places; and "Kopfweh" is noted through it at 09:10 with the note "links", that occurrence is
  changed through it to 08:00 with no note, and it is then taken back through it, it being 18:52 on
  that day
- **THEN** none of the three is refused
- **AND** the copy at that directory after the note holds one occurrence of "Kopfweh" on
  3 October 2026 at 09:10 with the note "links", after the change one at 08:00 with no note, and
  after the take-back none
- **AND** the last copy made after the take-back is Saturday 3 October 2026 at 14:35

#### Scenario: a happening change refused, or one that asks for no change, writes no copy at the copy place

- **WHEN** a commitments screen is opened as of Saturday 3 October 2026 at a happening place holding
  "Kopfweh" with one occurrence noted on 2 October 2026 at 09:10 with no note, and at a record place,
  a roster place, a one-off place and a birthday place where nothing has been kept, keeping its copy
  place at a place of its own and asking a clock that answers a later minute each time it is asked,
  from that day at 14:32; a directory of its own is given to it as its copy place; a happening is
  made through it from the name "kopfweh" and refused; "Kopfweh" is renamed through it to
  " Kopfweh "; it is asked to stop "Kopfweh" and the stop is cancelled; and it is asked to delete
  "Kopfweh", "Kopfweh" is typed back and the deletion is cancelled
- **THEN** the last copy made is still Saturday 3 October 2026 at 14:32, and no stop stands
- **AND** a day screen opened at those places with that copy place, through which "Kopfweh" is
  noted at 18:53, it being 18:52 on that day, is refused as not yet come and leaves the last copy
  made at that same moment
- **AND** that occurrence on 2 October 2026 changed through that day screen to 09:10 with no note
  asks for no change and leaves the last copy made at that same moment too

#### Scenario: an occurrence noted where the copy place cannot be written is kept and is not refused

- **WHEN** a day screen of no commitments at all is opened as of Saturday 3 October 2026 at a
  happening place holding "Kopfweh" and at a record place, a roster place, a one-off place and a
  birthday place where nothing has been kept, keeping its copy place at a place of its own and
  asking a clock that answers a later minute each time it is asked, from that day at 14:32; a
  directory that cannot be written to is given as its copy place through a commitments screen opened
  at those same places; and "Kopfweh" is noted through it at 09:10, it being 18:52 on that day
- **THEN** noting it is not refused, and a happening store opened at that place holds that occurrence
- **AND** the stop is the folder that cannot be written, as of Saturday 3 October 2026 at 14:32
- **AND** a happening named "Augenmigräne" then made through that commitments screen is not
  refused, and the stop keeps that moment

### Requirement: A shift kept on a day screen writes a copy at the copy place

Where a copy place is set, a day screen SHALL write a copy there after every shift it keeps at its
roster place, a shift back included, as of the moment its clock answers once the shift is kept, and
that copy SHALL hold the roster with its shifts as they then stand. A shift refused, and one asked
of a day the screen does not offer, SHALL write no copy and SHALL leave the last copy as it was. A
copy that cannot be made SHALL refuse no shift, as it refuses no other change.

#### Scenario: a shift kept on a day screen writes a copy at the copy place holding that shift

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a day screen is opened at that roster place, a
  record place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping
  its copy place at a place of its own and asking a clock that answers a later minute each time it
  is asked, from that day at 14:32; a directory of its own is given as its copy place through a
  commitments screen opened at those same places; and the row named "Gym" is shifted to Tuesday
  1 September 2026
- **THEN** the shift is not refused
- **AND** that directory's one file named `DayByDay.daybyday` is a copy made at Monday 31 August 2026
  at 14:33, holding a roster whose "Gym" is due on Tuesday 1 September 2026 and not on Monday
  31 August 2026
- **AND** the "Gym" row of the day after, shifted to Monday 31 August 2026 once the screen is moved
  there, writes a copy made at 14:34 holding a roster whose "Gym" is due on Monday 31 August 2026
  and not on Tuesday 1 September 2026

#### Scenario: a shift refused, or asked of a day not offered, writes no copy at the copy place

- **WHEN** a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, is taken on at a roster place; a day screen is opened at that roster place, a
  record place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping
  its copy place at a place of its own and asking a clock that answers a later minute each time it
  is asked, from that day at 14:32; a directory of its own is given as its copy place through a
  commitments screen opened at those same places; what is at the roster place is then made
  impossible to write; and the row named "Gym" is shifted to Tuesday 1 September 2026
- **THEN** shifting is refused with an error
- **AND** the last copy made is still Monday 31 August 2026 at 14:32
- **AND** on a day screen opened the same way at a roster place that can be written, shifting its
  "Gym" row to Wednesday 2 September 2026 leaves the last copy made at 14:32

### Requirement: A decline kept on a day screen writes a copy at the copy place, and a restore puts it back

Where a copy place is set, a day screen SHALL write a copy there after every decline it keeps at its
record place, a new reason and a take-back included, as of the moment its clock answers once the
change is kept, and that copy SHALL hold every decline the record place then holds, each with its
reason or none. A decline refused, and one asked of a row whose decline the screen does not offer,
SHALL write no copy and SHALL leave the last copy as it was. A restore confirmed SHALL make the record
place hold exactly the declines the copy holds, each with its reason or none, and nothing of a
decline it held before.

#### Scenario: a decline made, its reason changed and its take-back on a day screen each write a copy at the copy place

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen is opened at that roster place, a
  record place and a one-off place where nothing has been kept as of Monday 31 August 2026, keeping
  its copy place at a place of its own and asking a clock that answers a later minute each time it
  is asked, from that day at 14:32; a directory of its own is given as its copy place through a
  commitments screen opened at those same places; and the row named "Gym" is declined with "Away"
- **THEN** declining is not refused
- **AND** that directory's one file named `DayByDay.daybyday` is a copy made at Monday 31 August 2026
  at 14:33, holding a history declining "Gym" on Monday 31 August 2026 with the reason "Away"
- **AND** the row then declined with "Away at a wedding" writes a copy made at 14:34 holding that
  reason, and its decline then taken back writes one made at 14:35 holding a history that has taken
  no record
- **AND** on a day screen opened the same way whose record place is then made impossible to write,
  declining the "Gym" row is refused and the last copy made is still Monday 31 August 2026 at 14:32

#### Scenario: a copy holding a decline, restored, puts the decline and its reason back at the record place

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a decline of it with the reason "Away" on Sunday
  30 August 2026 is kept at a record place; a commitments screen is opened at those places as of
  Monday 31 August 2026; a copy is made through it as of that day at 14:32; the decline is then taken
  back at the record place and a tick for "Gym" on Monday 31 August 2026 is kept there; and the
  screen is asked to restore from that copy and the restore is confirmed
- **THEN** it is not refused
- **AND** a store opened afterwards at that record place holds a history the decline of "Gym" on
  Sunday 30 August 2026 with the reason "Away" alone was added to

### Requirement: A copy holds the present ideas at the present-idea place, and is refused whole where they cannot be read

Forming a copy SHALL read the present-idea place when the copy is asked for, and the copy SHALL hold
every present idea kept there as the store holds it, given or not, whatever its contact and the
birthday switch. A present-idea place where nothing has been kept SHALL count as holding no ideas
and SHALL NOT refuse the copy. Where the present ideas cannot be read, or were written by a later
version of DayByDay, the copy SHALL be refused whole for that cause, whatever the switch, and the
store named SHALL be the present ideas only where the record, the roster, the one-offs, the birthday
ticks and the happenings could all be read; a copy the app makes on its own at the copy place SHALL
stop naming them the same way. Forming a copy SHALL leave the present-idea place as it found it.

#### Scenario: a copy holds every present idea the present-idea place holds, given or not, and none where nothing has been kept there

- **WHEN** the ideas "Ceramics class voucher" and "Hiking socks, size 38" with the link
  "https://bergzeit.ch/socks" are added to the contact "kate" in a present-idea store at a
  present-idea place, and "Ceramics class voucher" is marked given there; the idea "Book voucher" is
  added there to the contact "anna"; a commitments screen is opened as of Tuesday 13 October 2026 at
  that present-idea place and at a record place, a roster place, a one-off place, a birthday place
  and a happening place where nothing has been kept, handed a birthday switch that is off; and a
  copy is asked for as of that day at 14:32, written into a directory of its own
- **THEN** the copy is not refused
- **AND** what is written holds, against "kate", "Ceramics class voucher", given, and then "Hiking
  socks, size 38" with the link "https://bergzeit.ch/socks", not given; against "anna", "Book
  voucher", not given; and nothing else
- **AND** the content at that present-idea place is byte-for-byte what it was immediately after the
  screen was opened
- **AND** a copy asked for the same way where nothing has been kept at the present-idea place is not
  refused, holds no ideas, and leaves nothing written at that present-idea place

#### Scenario: a copy is refused whole where the present ideas cannot be read, naming them only where the other five stores read

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a commitments screen is opened as of Tuesday
  13 October 2026 at that roster place, a record place, a one-off place, a birthday place and a
  happening place where nothing has been kept, and a present-idea place holding a run of bytes that
  is not a present-idea store; and a copy is asked for as of that day at 14:32, written into a
  directory of its own
- **THEN** it is refused as a store that could not be read, naming the present ideas
- **AND** no file stands in that directory, and the content at that present-idea place is
  byte-for-byte what it was before the copy was asked for
- **AND** a copy asked for through a screen opened the same way, handed a birthday switch that is
  off, is refused the same way, naming the present ideas
- **AND** a copy asked for where the present-idea place holds a present-idea store written in a form
  one later than the form this app writes is refused as a store written by a later version of
  DayByDay, naming the present ideas
- **AND** a copy asked for where the happening place is also a run of bytes that is not a happening
  store is refused as a store that could not be read, naming the happenings

#### Scenario: a change kept where the present ideas cannot be read is kept, and the stop names the present ideas

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, is taken on at a roster place; a day screen is opened at that roster place and at
  a record place, a one-off place, a birthday place and a happening place where nothing has been
  kept as of Tuesday 13 October 2026, keeping its copy place at a place of its own and asking a
  clock that answers a later minute each time it is asked, from that day at 14:32; a directory of
  its own is given as its copy place through a commitments screen opened at those same places; what
  is at the present-idea place beside that record place is then made a run of bytes that is not a
  present-idea store; and the row named "Gym" is ticked
- **THEN** the tick is not refused, and a record store opened at that record place holds that tick
- **AND** the stop is a store that could not be read, naming the present ideas, as of Tuesday
  13 October 2026 at 14:33
- **AND** a copy place opened again at the place it is kept at says that same stop
- **AND** with a present-idea store written in a form one later than the form this app writes made
  to stand there instead, the stop is a store written by a later version of DayByDay, naming the
  present ideas

### Requirement: A copy place and a commitments screen given no present-idea place read the present ideas beside the record place

A copy place and a commitments screen SHALL each be opened with a present-idea place or with none.
One opened at a record place and given none SHALL read and write the present ideas in the file of
the present-idea place's name beside that record place, and a restore a day screen undoes SHALL be
put back at the present-idea place beside that day screen's record place. Where that record place is
the one a day screen keeps its record at by default, the file beside it SHALL be the place the app
names for present ideas.

#### Scenario: a copy place given no present-idea place copies the present ideas kept beside its record place

- **WHEN** the idea "Book voucher" is added to the contact "kate" in a present-idea store at the file
  of the present-idea place's name beside a record place in a directory of its own; a commitments
  screen is opened as of Tuesday 13 October 2026 at that record place and at a roster place and a
  one-off place beside it where nothing has been kept, given no present-idea place, and a copy place
  opened at that record place the same way, given no present-idea place and asking a clock that
  answers that day at 14:32, is handed to it; and a directory of its own is given to it as its copy
  place
- **THEN** that directory's one file named `DayByDay.daybyday` holds one idea, "Book voucher",
  against "kate"
- **AND** a copy that commitments screen is asked for as of that day at 14:33, written into a
  directory of its own, holds the same one idea
- **AND** the file of the present-idea place's name beside the place a day screen keeps its record at
  by default is the place the app names for present ideas

### Requirement: A copy made before copies held present ideas holds none, and a copy's present ideas are read whole

What is written for a copy SHALL say a form later than the form copies were written in before they
held present ideas. A file that reads as a copy's form and moment, in an earlier form, SHALL be read
as holding no present ideas and SHALL NOT be refused for it. A copy of a later form SHALL be refused
as a damaged copy where it holds no present ideas, where they do not read as the shape their form
has, or where they hold anything a present-idea store would refuse at its own place as not such a
store, one contact held twice included. Present ideas of a form later than the present-idea store
reads SHALL make the copy one from a later version, whatever else it holds.

#### Scenario: a copy made before copies held present ideas is read as holding none, and restoring it leaves the present-idea place holding none

- **WHEN** the idea "Book voucher" is added to the contact "kate" in a present-idea store at a
  present-idea place; a commitments screen is opened as of Tuesday 13 October 2026 at that
  present-idea place and at a record place, a roster place, a one-off place, a birthday place and a
  happening place where nothing has been kept; and it is asked to restore from a file holding a copy
  in the form copies were written in before they held present ideas, made on that day at 09:07,
  holding a roster of one commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026
- **THEN** it is not refused, and the restore awaiting confirmation says the copy holds no present
  idea and the phone holds one
- **AND** once the restore is confirmed, a present-idea store opened at that present-idea place holds
  no idea against "kate", and what the screen keeps is one entry, named "Gym"
- **AND** a copy made through that screen afterwards says a form later than the form that file was
  written in
- **AND** a file holding a copy in the form copies were written in before they held happenings is
  read the same way, as holding no present ideas

#### Scenario: a copy holding present ideas the app never writes is refused as a damaged copy, and one whose present ideas are of a later form as a copy from a later version

- **WHEN** a commitments screen is opened as of Tuesday 13 October 2026 at a record place, a roster
  place, a one-off place, a birthday place, a happening place and a present-idea place where nothing
  has been kept; a copy is made through it as of that day at 14:32; the present ideas that copy
  holds are then made to hold one idea against the contact "kate" with neither a text nor a link;
  and the screen is asked to restore from it
- **THEN** it is refused as a damaged copy, and no restore is awaiting confirmation
- **AND** copies whose present ideas hold one idea against "kate" with the link "ask Anna", one with
  the link "amazon.de/xyz", or one with the text " Book voucher ", one holding "Book voucher"
  against a contact of blank space alone, one holding "kate" twice, and one whose present ideas are
  taken out of it, are each refused the same way
- **AND** a copy whose present ideas say a form one later than the present-idea store writes is
  refused as a copy from a later version, and so is one holding such present ideas beside a roster
  that lacks a field its form always writes

### Requirement: A commitments screen says how many present ideas a restore takes away and brings, given or not

Asking to restore SHALL write nothing at the present-idea place. What the restore awaiting
confirmation says SHALL count, for the copy and for the phone, every present idea held, given or
not, against whatever contact and whether or not birthdays are on, as one number. The phone's
present ideas SHALL be read as a copy reads them. Where the phone's present ideas cannot be read,
for either cause, it SHALL say so in place of the phone's present-idea count, and SHALL give every
other count, of the phone and of the copy, as it gives it where they can be read.

#### Scenario: a commitments screen asked to restore says how many present ideas the copy and the phone hold, given and not given together

- **WHEN** the ideas "Ceramics class voucher" and "Hiking socks, size 38" are added to the contact
  "kate" in a present-idea store at a present-idea place, "Ceramics class voucher" is marked given
  there, and the idea "Book voucher" is added there to the contact "anna"; a commitments screen is
  opened as of Tuesday 13 October 2026 at that present-idea place and at a record place, a roster
  place, a one-off place, a birthday place and a happening place where nothing has been kept, handed
  a birthday switch that is off; a copy is made through it as of that day at 14:32; the ideas "Scarf"
  and "Kite" are then added there to the contact "john", and "Book voucher" is deleted there; and the
  screen is asked to restore from that copy
- **THEN** it is not refused, and the restore awaiting confirmation says the copy holds three present
  ideas and the phone holds four
- **AND** it says no place that cannot be read
- **AND** the content at that present-idea place is byte-for-byte what it was immediately before it
  was asked

#### Scenario: a commitments screen asked to restore where the present-idea place cannot be read says the present ideas cannot be read in place of their count

- **WHEN** a commitments screen is opened as of Tuesday 13 October 2026 at a record place, a roster
  place, a one-off place, a birthday place, a happening place and a present-idea place where nothing
  has been kept; a copy is made through it as of that day at 14:32; what is at that present-idea
  place is then made a run of bytes that is not a present-idea store; and the screen is asked to
  restore from that copy
- **THEN** it is not refused
- **AND** the restore awaiting confirmation says the present ideas cannot be read, gives the phone no
  count of present ideas, and gives the phone every other count
- **AND** it gives the copy no present idea
- **AND** it says the same where the present-idea place holds a present-idea store written in a form
  one later than the form this app writes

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

### Requirement: A change a person keeps to a present idea writes a copy at the copy place

Where a copy place is set, a Birthdays screen handed it SHALL write a copy there after every change
a person keeps at its present-idea place, as of the moment its clock answers once that change is
kept: an idea added, changed, deleted once the deletion is confirmed, marked given, or its mark
taken back. That copy SHALL hold the present ideas as they then stand. A change that is refused, and
a mark already so, SHALL write no copy and SHALL leave the last copy as it was, and so SHALL asking
for a deletion and cancelling it. A copy that cannot be made SHALL refuse no present-idea change, as
it refuses no other change.

#### Scenario: an idea added, changed, marked given, unmarked and deleted through a Birthdays screen each write a copy at the copy place

- **WHEN** a Birthdays screen is opened as of Tuesday 13 October 2026 at a present-idea place where
  nothing has been kept, beside a record place, a roster place, a one-off place, a birthday place and
  a happening place where nothing has been kept, with birthdays on and a calendar handing the contact
  "kate"'s birthday worded "Kate Bell's 48th Birthday" on 14 November 2026, handed a copy place kept
  at a place of its own and asking a clock that answers a later minute each time it is asked, from
  that day at 14:32; a directory of its own is given as that copy place through a commitments screen
  opened at those same places; and the idea "Book voucher" is added through it to Kate's line,
  changed to "Book voucher" with the link "orellfuessli.ch", marked given, its mark taken back, and
  deleted once the deletion is confirmed
- **THEN** none of the five is refused
- **AND** the copy at that directory after each of the five holds the present ideas exactly as that
  change left them at the present-idea place
- **AND** the last copy made after the deletion is Tuesday 13 October 2026 at 14:37, and holds no
  idea

#### Scenario: a present-idea change refused, or a mark already so, writes no copy at the copy place

- **WHEN** a Birthdays screen is opened as of Tuesday 13 October 2026 at a present-idea place holding
  "Book voucher" against the contact "kate", not given, beside a record place, a roster place, a
  one-off place, a birthday place and a happening place where nothing has been kept, with birthdays
  on and a calendar handing the contact "kate"'s birthday worded "Kate Bell's 48th Birthday" on
  14 November 2026, handed a copy place kept at a place of its own and asking a clock that answers a
  later minute each time it is asked, from that day at 14:32; a directory of its own is given as that
  copy place through a commitments screen opened at those same places; and, through the Birthdays
  screen, an empty text with an empty link is added to Kate's line and refused, "Book voucher" is
  changed to the text "Book voucher" with the link "ask Anna" and refused, the third idea of Kate's
  line is marked given and refused, "Book voucher" is marked not given, and its deletion is asked for
  and cancelled
- **THEN** the last copy made is still Tuesday 13 October 2026 at 14:32, and no stop stands
- **AND** the content at that present-idea place is byte-for-byte what it was before

#### Scenario: an idea added where the copy place cannot be written is kept and is not refused

- **WHEN** a Birthdays screen is opened as of Tuesday 13 October 2026 at a present-idea place where
  nothing has been kept, beside a record place, a roster place, a one-off place, a birthday place and
  a happening place where nothing has been kept, with birthdays on and a calendar handing the contact
  "kate"'s birthday worded "Kate Bell's 48th Birthday" on 14 November 2026, handed a copy place kept
  at a place of its own and asking a clock that answers a later minute each time it is asked, from
  that day at 14:32; a directory that cannot be written to is given as that copy place through a
  commitments screen opened at those same places; and the idea "Book voucher" is added through it to
  Kate's line
- **THEN** the add is not refused, and a present-idea store opened at that present-idea place holds
  "Book voucher" against "kate"
- **AND** the stop is the folder that cannot be written, as of Tuesday 13 October 2026 at 14:32

### Requirement: A Birthdays screen that cannot read its present ideas says a copy can be restored and where

A Birthdays screen SHALL say that a copy can be restored and SHALL name Settings as where, exactly
while it says its present ideas could not be read, whether or not birthdays are on. It MUST NOT say
it where its present ideas were written by a later version of DayByDay, and MUST NOT say it where it
is keeping them. What it says SHALL be words alone, offering nothing to act on, and saying it SHALL
read no place and change nothing. Whether a day screen says a copy can be restored MUST NOT depend
on the present ideas.

#### Scenario: a Birthdays screen that cannot read its present ideas says a copy can be restored, and says nothing of it where they were written by a later version

- **WHEN** a run of bytes that is not a present-idea store is written at a present-idea place, and a
  Birthdays screen is opened at it as of Tuesday 13 October 2026 with birthdays on and a calendar
  handing the contact "kate"'s birthday worded "Kate Bell's 48th Birthday" on 14 November 2026
- **THEN** it says its present ideas could not be read, and says a copy can be restored, naming
  Settings as where
- **AND** one opened the same way with birthdays off says the same
- **AND** one opened at a present-idea place holding a present-idea store written in a form one later
  than the form this app writes, and one opened where nothing has been kept, each say nothing about
  restoring a copy
- **AND** a day screen of no commitments at all opened as of that day at a record place, a roster
  place, a one-off place, a birthday place and a happening place where nothing has been kept, beside
  that present-idea place, says nothing about restoring a copy
- **AND** once that content is replaced by a present-idea store holding "Book voucher" against
  "kate" and the Birthdays screen is shown again on that day, it says nothing about restoring a copy

### Requirement: Days away said, changed or removed on a commitments screen write a copy at the copy place, and a restore puts them back

Where a copy place is set, a commitments screen SHALL write a copy there after every days away it
says, changes or removes and keeps at its roster place, as of the moment its clock answers once the
change is kept, and that copy SHALL hold every days away the roster place then holds, each with its
name or none, its days and its commitments. Days away refused, a change refused, a removal asked for
or cancelled, and a removal refused SHALL write no copy and SHALL leave the last copy as it was. A
restore confirmed SHALL make the roster place hold exactly the days away the copy holds, and nothing
of the days away it held before, every commitment holding the eras the copy's roster holds, a copy in
an earlier roster form read as a roster store reads that form.

#### Scenario: days away said and removed on a commitments screen each write a copy at the copy place

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place and at a
  record place, a one-off place, a birthday place and a happening place where nothing has been kept,
  as of Monday 12 October 2026, keeping its copy place at a place of its own and asking a clock that
  answers a later minute each time it is asked, from that day at 14:32; a directory of its own is
  given to it as its copy place; and days away named "Mallorca" from Tuesday 13 through Sunday
  18 October 2026 are said through it over "Gym", and then removed through it, asked for and confirmed
- **THEN** neither is refused
- **AND** that directory's one file named `DayByDay.daybyday` after the days away are said is a copy
  made at Monday 12 October 2026 at 14:33, holding a roster holding "Mallorca" over "Gym"; after the
  removal it is one made at 14:34, holding a roster holding no days away
- **AND** days away from Wednesday 14 through Tuesday 13 October 2026 then said through it are refused,
  and the last copy made is still Monday 12 October 2026 at 14:34

#### Scenario: a copy holding days away, restored, puts them and their gaps back at the roster place

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; a commitments screen is opened at that
  roster place as of Monday 12 October 2026; days away named "Mallorca" from Tuesday 13 through Sunday
  18 October 2026 are said through it over "Gym"; a copy is made through it as of that day at 14:32;
  "Mallorca" is then removed through it, and days away named "Lisbon" from Monday 19 through Wednesday
  21 October 2026 are said through it over "Run"; and the screen is asked to restore from that copy
  and the restore is confirmed
- **THEN** it is not refused, and it lists "Mallorca" over "Gym" alone
- **AND** a roster store opened afterwards at that place holds one days away, "Mallorca", "Gym" due on
  neither Thursday 15 October 2026 nor any other day of "Mallorca", and "Run" due on Monday
  19 October 2026

#### Scenario: days away changed on a commitments screen write a copy at the copy place

- **WHEN** a commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January
  2026, is taken on at a roster place; a commitments screen is opened at that roster place and at a
  record place, a one-off place, a birthday place and a happening place where nothing has been kept,
  as of Monday 12 October 2026, keeping its copy place at a place of its own and asking a clock that
  answers a later minute each time it is asked, from that day at 14:32; a directory of its own is
  given to it as its copy place; days away named "Mallorca" from Tuesday 13 through Sunday 18 October
  2026 are said through it over "Gym"; and they are changed through it to end on Friday 16 October
  2026, and then to end on Monday 12 October 2026
- **THEN** the first change is not refused, and the second is refused
- **AND** that directory's one file named `DayByDay.daybyday` after the first change is a copy made at
  Monday 12 October 2026 at 14:34, holding a roster holding "Mallorca" from Tuesday 13 through Friday
  16 October 2026 over "Gym"
- **AND** after the second, the last copy made is still Monday 12 October 2026 at 14:34

#### Scenario: a copy made before days away moved, restored, gives a commitment taken up again inside them back the days it held then

- **WHEN** a commitment named "Gym" and one named "Run", both on schedules listing all seven weekdays
  and kept from 1 January 2026, are taken on at a roster place; days away named "Mallorca" from
  Tuesday 13 through Sunday 18 October 2026 are said over both through a commitments screen opened at
  that roster place as of Monday 12 October 2026; "Gym" is stopped, the stop confirmed, through one
  opened there as of Thursday 15 October 2026; and through one opened there as of Friday 16 October
  2026 "Gym" is taken up again, a copy is made as of that day at 14:32, "Mallorca" is changed to end
  on Thursday 15 October 2026, and that screen is asked to restore from that copy and the restore is
  confirmed
- **THEN** nothing is refused, and it lists "Mallorca", "Tue 13 Oct – Sun 18 Oct", over "Gym" and "Run"
- **AND** a roster store opened afterwards at that place holds "Gym" due on Monday 19 October 2026 and on
  none of Tuesday 13 through Sunday 18 October 2026
- **AND** once "Mallorca" is removed through that screen, the removal confirmed, one holds "Gym" due on
  Tuesday 13, Wednesday 14, Friday 16 and Monday 19 October 2026, and not on Thursday 15 October 2026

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
