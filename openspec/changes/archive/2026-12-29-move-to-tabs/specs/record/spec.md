## ADDED Requirements

### Requirement: A record store never writes over what it has not read

A record store SHALL make every change on the history its place holds when the change is asked, read
again where something else has written there since, and SHALL answer from then on the history it then
kept. Where what is there cannot be read as a record this version writes, the store SHALL refuse the
change as one that could not be kept. Handed a whole history to keep, it SHALL refuse it in the same
way where the place holds anything the store has not read. A store that refuses SHALL leave the place
as it was and go on answering what it answered. Where nothing is at the place, the store SHALL make
the change on the history it holds.

#### Scenario: records kept through two record stores open at one place are both kept

- **WHEN** two record stores are opened at one place where nothing has been kept; a tick for a
  commitment named "Gym" on Monday 31 August 2026 is kept through the first and one for a commitment
  named "Run" on that day through the second, both commitments on a schedule listing all seven
  weekdays and kept from 1 January 2026; and the "Gym" tick is then taken back through the first
- **THEN** a store opened afterwards at that place answers a record of "Run" on that day and none of
  "Gym"
- **AND** the first store answers the same history

#### Scenario: a record store refuses a change where something else has written what it cannot read

- **WHEN** a record store keeps a tick for a commitment named "Gym" on Monday 31 August 2026; what is
  at its place is then replaced by a run of bytes that is not what a record is written as; and a tick
  for a commitment named "Run" on that day is asked of it, both commitments on a schedule listing all
  seven weekdays and kept from 1 January 2026
- **THEN** it refuses the tick, naming its place as one that could not be written
- **AND** the content at that place is byte-for-byte that run of bytes
- **AND** the store still answers the "Gym" tick and no record of "Run"

#### Scenario: a whole history handed to a record store is refused where its place holds what it has not read

- **WHEN** two record stores are opened at one place where nothing has been kept; a tick for a
  commitment named "Gym" on a schedule listing all seven weekdays, kept from 1 January 2026, on
  Monday 31 August 2026 is kept through the second; and the first is handed a whole history holding
  nothing
- **THEN** the first refuses it, naming its place as one that could not be written
- **AND** the content at that place is byte-for-byte what the second wrote

#### Scenario: a record store whose place has gone keeps the next change on the history it holds

- **WHEN** a record store keeps a tick for a commitment named "Gym" on Monday 31 August 2026; what is
  at its place is taken away; and a tick for a commitment named "Run" on that day is then kept through
  it, both commitments on a schedule listing all seven weekdays and kept from 1 January 2026
- **THEN** a store opened afterwards at that place answers a record of each on that day
