## ADDED Requirements

### Requirement: A happening store never writes over what it has not read

A happening store SHALL make every change, to a happening or to an occurrence, on what its place holds
when the change is asked, read again where something else has written there since, and SHALL answer
from then on what it then kept. Where what is there cannot be read as happenings this version writes,
the store SHALL refuse the change as one that could not be kept, SHALL leave the place as it was and
SHALL go on answering what it answered. Where nothing is at the place, the store SHALL make the change
on what it holds.

#### Scenario: an occurrence and a happening kept through two happening stores open at one place are both kept

- **WHEN** a happening named "Kopfweh" is kept through a happening store; a second store is opened at
  that place and notes an occurrence of "Kopfweh" on Monday 31 August 2026 with no time and no note;
  and a happening named "Augenmigräne" is then kept through the first
- **THEN** a store opened afterwards at that place answers "Kopfweh" and "Augenmigräne", in that order,
  and that one occurrence
- **AND** the first store answers the same

#### Scenario: a happening store refuses a change where something else has written what it cannot read

- **WHEN** a happening named "Kopfweh" is kept through a happening store; what is at its place is then
  replaced by a run of bytes that is not what happenings are written as; and a happening named
  "Augenmigräne" is asked of it
- **THEN** it refuses the happening, naming its place as one that could not be written
- **AND** the content at that place is byte-for-byte that run of bytes
- **AND** the store still answers "Kopfweh" alone

#### Scenario: a happening store whose place has gone keeps the next change on what it holds

- **WHEN** a happening named "Kopfweh" is kept through a happening store; what is at its place is taken
  away; and a happening named "Augenmigräne" is then kept through it
- **THEN** a store opened afterwards at that place answers both, in that order
