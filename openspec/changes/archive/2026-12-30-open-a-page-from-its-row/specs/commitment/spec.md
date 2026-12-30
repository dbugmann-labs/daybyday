## ADDED Requirements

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
