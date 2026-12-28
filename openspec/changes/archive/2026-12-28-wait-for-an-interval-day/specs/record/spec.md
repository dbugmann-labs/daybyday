## MODIFIED Requirements

### Requirement: A store that cannot be read is refused rather than emptied

Opening a store at a place holding something this app cannot read as a store SHALL be refused with
an error. The store MUST NOT answer with an empty history, overwrite, move or delete what is there,
or keep the part of it that could be read: the whole SHALL be refused and what is at that place left
unchanged. What this app cannot read as a store SHALL include content that is not a store at all, a
store written in a form later than the one this app knows, and a store holding something that could
not be a record: a date that names no day, a commitment on a date it is not due on — its schedule and the shift kept beside the record deciding
which —, a record against a commitment of another kind, a note whose text says nothing, an addition of an amount that is not above zero, a day
carrying no addition at all, a decline of a commitment on a weekly quota or one whose reason
says nothing, a day holding a decline beside any other record of its commitment, or a shift kept beside a record that could not be one: of a
commitment not every N days, one that took its due day from that record's own date, or put it on a
day other than that date, whatever week each lies in; of one every N
days, one whose two days are one day, or that put its due day on a day after that date.

A bound that a later change of its commitment can move SHALL be judged where a record is made and never
where it is read. So a number outside the range kept beside it SHALL be read, as the number it is, and so
SHALL a record of an every-N-days commitment beside a shift, however far apart that shift's two days lie,
its commitment counting from the day the shift put the due day on.

Every other rule a record is formed by SHALL be applied again to what comes off the place, and of a shift
kept beside a record exactly the ones its last case names; this capability SHALL add no other rule
there and drop none: a note SHALL NOT be read back more leniently than
it was written. Each addition SHALL be re-formed on its own, and no rule SHALL be applied across a
day. A store holding a day whose additions sum to more than this system can keep exactly SHALL be
read rather than refused, and that day SHALL answer whatever its additions come to. What a day's
additions may sum to SHALL be judged in the `day-screen` capability and never in this one, and no
rule of that kind SHALL be applied to what comes off the place.

#### Scenario: content that is not a store is refused and left as it was

- **WHEN** a store is opened at a place holding content that is not a store — a run of bytes that
  is not what the store writes
- **THEN** opening is refused with an error
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a store written in a later form than this app knows is refused

- **WHEN** a store is opened at a place holding a store written in a form one later than the form
  this app writes, holding no ticks
- **THEN** opening is refused with an error
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a store holding what could not be a tick is refused

- **WHEN** a store is opened at a place holding a store in the form this app writes, whose one tick
  is of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, on Tuesday 1 September 2026 — a date the commitment is not due on
- **THEN** opening is refused with an error
- **AND** a store at a place holding one tick on 30 February 2026, a date that names no day, is
  refused the same way
- **AND** the content at each place is byte-for-byte what it was before

#### Scenario: a store holding a number its commitment would refuse is refused

- **WHEN** a store is opened at a place holding a store in the form this app writes, whose one
  number is 70.5 for a commitment named "Weight" of the tick kind, on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, on Monday 31 August 2026 — a number against a
  commitment of another kind
- **THEN** opening is refused with an error
- **AND** a store at a place holding one number of 70.5 on Tuesday 1 September 2026, a date its
  commitment is not due on, against a commitment alike in every way but of the number kind with a range
  of 40 to 150, is refused the same way
- **AND** the content at each place is byte-for-byte what it was before

#### Scenario: a store holding a note that could not be a note is refused

- **WHEN** a store is opened at a place holding a store in the form this app writes, whose one note
  holds a text of three spaces, for a commitment named "Journal" of the note kind, on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, on Monday 31 August 2026 — a
  text that says nothing
- **THEN** opening is refused with an error
- **AND** a store at a place holding one note holding "Ran 8k." against a commitment alike in every
  way but of the tick kind is refused the same way
- **AND** a store at a place holding one note holding "Ran 8k." on Tuesday 1 September 2026, a date
  its commitment is not due on, is refused the same way
- **AND** the content at each place is byte-for-byte what it was before

#### Scenario: a store holding what could not be an addition is refused

- **WHEN** a store is opened at a place holding a store in the form this app writes, whose one day
  of additions holds an amount of 0, for a commitment named "Protein" of the total kind with a
  target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, on
  Monday 31 August 2026 — an amount that is not above zero
- **THEN** opening is refused with an error
- **AND** a store at a place holding a day of additions holding -30 is refused the same way
- **AND** a store at a place holding one addition of 30 against a commitment alike in every way but
  of the tick kind is refused the same way
- **AND** a store at a place holding one addition of 30 on Tuesday 1 September 2026, a date its
  commitment is not due on, is refused the same way
- **AND** a store at a place holding a day carrying no addition at all is refused the same way
- **AND** the content at each place is byte-for-byte what it was before

#### Scenario: a store holding a day whose additions sum past what can be kept exactly is read rather than refused

- **WHEN** a store is opened at a place holding a store in the form this app writes, whose one day
  holds an addition of a whole number of thirty-eight nines and then an addition of 0.5 — two
  amounts each of which is an addition, and a day no person using this app could have made, because
  their exact sum needs thirty-nine significant digits — for a commitment named "Protein" of the
  total kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from 1
  January 2026, on Monday 31 August 2026
- **THEN** it opens without error
- **AND** it answers that the commitment was kept on that date, its day's sum being far past 120
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a store holding a tick against a commitment of another kind, or a note of other blank space, is refused

- **WHEN** a store is opened at a place holding a store in the form this app writes, whose one tick
  is of a commitment named "Weight" of the number kind with no range, on a schedule listing Monday,
  Wednesday and Saturday, kept from 1 January 2026, on Monday 31 August 2026 — a record against a
  commitment of another kind
- **THEN** opening is refused with an error
- **AND** a store at a place holding one note of three line breaks, for a commitment named "Journal"
  of the note kind on that same schedule and kept from that same day, on that same date, is refused
  the same way
- **AND** so is one holding a note of a tab followed by a line break, and one holding a note of one
  no-break space
- **AND** the content at each place is byte-for-byte what it was before

#### Scenario: a store holding a day whose later addition is not above zero is refused

- **WHEN** a store is opened at a place holding a store in the form this app writes, whose one day
  holds an addition of 30 and then an addition of 0, for a commitment named "Protein" of the total
  kind with a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, on Monday 31 August 2026
- **THEN** opening is refused with an error
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a store holding a record beside a shift that could not be one is refused

- **WHEN** a store is opened at a place holding a store in the form this app writes, whose one tick
  is of a commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from
  1 January 2026, on Tuesday 1 September 2026, kept beside a shift from Tuesday 1 September 2026
  itself
- **THEN** opening is refused with an error
- **AND** the content at each place is byte-for-byte what it was before
- **AND** a store at a place holding that tick kept beside a shift from Monday 31 August 2026 opens
  without error, and answers that "Gym" was kept on Tuesday 1 September 2026
- **AND** a store at a place holding a tick of a commitment named "Pool" on a schedule listing
  Friday, kept from 1 January 2026, on Monday 7 September 2026, kept beside a shift from Friday
  4 September 2026 — a day of the week before — opens without error, and answers that "Pool" was
  kept on Monday 7 September 2026

#### Scenario: a store holding a record beside an every-N-days shift that could not be one is refused

- **WHEN** a store is opened at a place holding a store in the form this app writes, whose one tick
  is of a commitment named "Nails" on a schedule of every 4 days starting on Thursday 6 August 2026,
  kept from that day, on Thursday 3 September 2026, kept beside a shift from Friday 4 September to
  Saturday 5 September 2026 — a day after the one ticked
- **THEN** opening is refused with an error
- **AND** a store at a place holding a tick of a commitment named "Gym" on a schedule listing
  Monday, Wednesday and Saturday, kept from 1 January 2026, on Wednesday 2 September 2026, kept
  beside a shift from Monday 31 August to Tuesday 1 September 2026, is refused the same way
- **AND** the content at each place is byte-for-byte what it was before
- **AND** a store at a place holding the tick of "Nails" on Friday 4 September 2026 kept beside a
  shift from Sunday 30 August to Monday 31 August 2026 opens without error, and answers that
  "Nails" was kept on that day

#### Scenario: a store holding what could not be a decline is refused

- **WHEN** a store is opened at a place holding a store in the form this app writes, whose one decline
  is of a commitment named "Yuno" on a weekly quota of 2 times a week, kept from 1 January 2026, on
  Monday 31 August 2026
- **THEN** opening is refused with an error
- **AND** a store at a place holding one decline of a commitment named "Magnesium" on a schedule
  listing Monday, Wednesday and Saturday, kept from 1 January 2026, on Tuesday 1 September 2026, a
  date it is not due on, is refused the same way
- **AND** so is one holding a decline of "Magnesium" on Monday 31 August 2026 whose reason is three
  spaces, and one holding both a decline and a tick of "Magnesium" on that date
- **AND** the content at each place is byte-for-byte what it was before

#### Scenario: a store holding a number outside the range kept beside it is read rather than refused

- **WHEN** a store is opened at a place holding a store in the form this app writes, whose records are a
  number of 180 for a commitment named "Weight" of the number kind with a range of 40 to 150 and a tick
  of one named "Gym", both on schedules listing Monday, Wednesday and Saturday, kept from 1 January 2026,
  on Monday 31 August 2026
- **THEN** it opens without error, and the content at that place is byte-for-byte what it was before
- **AND** its history answers 180 for "Weight" and keeps "Gym" on that day
- **AND** once a tick of "Gym" on Wednesday 2 September 2026 is kept there, a store opened there again
  answers the same of that Monday

#### Scenario: a store holding a record beside a shift as long as its interval is read rather than refused

- **WHEN** a store is opened at a place holding a store in the form this app writes, whose four
  records are a tick of a commitment named "Contact lenses" on a schedule of every 7 days starting on
  Thursday 10 September 2026, kept from that day, on that day, kept beside a shift from Tuesday
  1 September 2026 — nine days apart; a decline of a commitment named "Bed sheets" on a schedule of
  every 2 days starting on that Thursday, kept from that day, on that day, kept beside a shift from
  Monday 7 September 2026 — three days apart; a tick of one named "Nails" on a schedule of every 4 days
  starting on Thursday 6 August 2026, kept from that day, on Friday 4 September 2026, kept beside a shift
  from Wednesday 26 August to Monday 31 August 2026 — five days apart; and a tick of one named "Creatine"
  on a schedule of every day starting on that 6 August, kept from that day, on Sunday 30 August 2026
- **THEN** it opens without error, and the content at that place is byte-for-byte what it was before
- **AND** its history keeps "Contact lenses" on Thursday 10 September, "Nails" on Friday 4 September and
  "Creatine" on Sunday 30 August 2026, and holds the decline of "Bed sheets" on Thursday 10 September 2026
- **AND** once a tick of "Creatine" on Thursday 3 September 2026 is kept there, the content at that place
  holds none of Wednesday 26 August, Tuesday 1 and Monday 7 September 2026, and a store opened there again
  answers the same of all four
- **AND** a store at a place holding that tick of "Contact lenses" kept beside a shift from Thursday
  10 September 2026 itself is refused with an error

### Requirement: A store persists each kind of record as exactly what it is

A store SHALL persist each record as exactly what it is and nothing else: its commitment whole but
for the shifts it carries, identity and kind included, its calendar date, the number, text or
amounts it carries, in the order they were made, and, beside a record on a day a shift put a due day
on, the day that shift took it from; beside a record of an every-N-days commitment on a later day
its count runs on to from such a day, both days of that shift; and beside no record any other
shift. Where the shift it would so keep beside a record of an every-N-days commitment is of two days
N or more apart, it SHALL keep none, and the day that shift put the due day on in place of the date
the schedule starts on. An identity SHALL be kept exactly as given
and MUST NOT be reissued on a write, and what a record is of SHALL be that identity and that date
and nothing else, never the shift kept beside it, so a record
read back is a record of the same commitment rather than of one alike to it. A record read back SHALL be the same record that was added: every schedule shape, any name,
any supported date, numbers and amounts digit for digit, notes character for character at every
length and in every script, blank space and line breaks included, each character in the very form
given. A store MUST NOT round or shorten a number or an amount, trim, re-spell or otherwise tidy a
note, or pass a date through an instant, a time zone or a locale. The order read back SHALL be the
order they were made in, which names the addition a take-back removes. A store SHALL keep the later
of two numbers or two notes given for one day, the number with its commitment as that later one was
formed against, its range included, hold every addition a day was given, and MUST NOT persist the
day's sum.

#### Scenario: ticks of commitments on every schedule shape are read back as the same ticks

- **WHEN** ticks are added to a store for one commitment on each schedule shape the system has — a
  commitment named "Gym" on a schedule listing Monday, Wednesday and Saturday, kept from 1 January
  2026, on Monday 31 August 2026; a commitment named "Finances" on a schedule on the 25th of the
  month, kept from 1 January 2026, on 25 September 2026; a commitment named "Plants" on a schedule
  of every 3 days starting on 25 August 2026, kept from 1 September 2026, on 3 September 2026; and a
  commitment named "Reading" on a weekly quota of 3 times a week, kept from 1 January 2026, on
  Monday 7 September 2026 — and a store is opened afterwards at the same place
- **THEN** the later store's history is the same as a history to which those same ticks were added
- **AND** it answers that each of the four commitments was kept on its date

#### Scenario: a commitment name is read back exactly, whatever it contains

- **WHEN** a tick is added to a store for a commitment whose name is "Zürich — „langer“ Lauf 🏃"
  followed by a line break and the word "Sonntags", on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 2026, on Monday 31 August 2026, and a store is opened afterwards at
  the same place
- **THEN** the later store's history answers that a commitment with exactly that name, schedule and
  kept-from day was kept on Monday 31 August 2026
- **AND** its history is the same as a history that tick was added to

#### Scenario: a tick in the first supported year and one in the last are read back unchanged

- **WHEN** ticks are added to a store for a commitment on a schedule listing Monday, Wednesday and
  Saturday, kept from 1 January 1583, on Monday 3 January 1583 and on Monday 27 December 9999, and a
  store is opened afterwards at the same place
- **THEN** the later store's history answers that the commitment was kept on both dates
- **AND** its history is the same as a history those two ticks were added to

#### Scenario: a number entered again is kept once by a store opened afterwards, as the later number

- **WHEN** a number of 70.5 and then a number of 71.2, both for a commitment named "Weight" of the
  number kind with a range of 40 to 150, on a schedule listing Monday, Wednesday and Saturday, kept
  from 1 January 2026, on Monday 31 August 2026, are added to a store, and a store is opened
  afterwards at the same place
- **THEN** the later store's history is the same as a history the second number alone was added to
- **AND** it answers that the commitment has 71.2 on Monday 31 August 2026

#### Scenario: a number is read back exactly as it was given, whatever its digits

- **WHEN** numbers of 70.5, 0.000001, -12.75, 0 and 98765432109876543210.5 are added to a store,
  each for a commitment of the number kind with no range named after the number it carries, all on a
  schedule listing Monday, Wednesday and Saturday and all kept from 1 January 2026, on Monday 31
  August 2026, and a store is opened afterwards at the same place
- **THEN** the later store's history answers each commitment with exactly the number it was given,
  neither rounded nor shortened
- **AND** its history is the same as a history those same numbers were added to

#### Scenario: a note written again is kept once by a store opened afterwards, as the later note

- **WHEN** a note holding "Ran 8k." and then a note holding "Ran 8k. Knee held up.", both for a
  commitment named "Journal" of the note kind, on a schedule listing Monday, Wednesday and Saturday,
  kept from 1 January 2026, on Monday 31 August 2026, are added to a store, and a store is opened
  afterwards at the same place
- **THEN** the later store's history is the same as a history the second note alone was added to
- **AND** it answers that the commitment has "Ran 8k. Knee held up." on Monday 31 August 2026

#### Scenario: a note is read back exactly as it was written, whatever it contains

- **WHEN** notes are added to a store for commitments of the note kind, all on a schedule listing
  Monday, Wednesday and Saturday and all kept from 1 January 2026, on Monday 31 August 2026, each
  commitment named after the note it carries, holding in turn: a note of three lines separated by
  line breaks; a note of one emoji made of several joined characters; a note in a right-to-left
  script; a note whose letters are written as a plain letter followed by a separate accent mark; a
  note beginning and ending with a space; and a note of a hundred thousand characters — and a store
  is opened afterwards at the same place
- **THEN** the later store's history answers each commitment with exactly the note it was given,
  character for character, neither shortened nor trimmed nor re-spelled
- **AND** the note whose letters were written as a plain letter followed by a separate accent mark
  reads back written that way still, rather than as the single accented letter that says the same
  thing
- **AND** its history is the same as a history those same notes were added to

#### Scenario: a day's additions are read back in the order they were made

- **WHEN** additions of 30, then 45, then 50 for a commitment named "Protein" of the total kind with
  a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026,
  on Monday 31 August 2026 are added to a store, and a store is opened afterwards at the same place
- **THEN** the later store's history is the same as a history those three additions were added to in
  that same order
- **AND** it answers that the commitment has added 125 on that date
- **AND** taking that day's last addition back on the later store leaves it answering 75, so the
  addition of 50 was the one the order named

#### Scenario: two additions alike in every way on one day are both read back

- **WHEN** additions of 30 and then 30 again for a commitment named "Protein" of the total kind with
  a target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026,
  on Monday 31 August 2026 are added to a store, and a store is opened afterwards at the same place
- **THEN** the later store's history answers that the commitment has added 60 on that date
- **AND** taking that day's last addition back on the later store leaves it answering 30 rather than
  zero

#### Scenario: an amount is read back exactly as it was given, whatever its digits

- **WHEN** additions of 0.000001, 30, 119.95 and a whole number of thirty-eight nines are added to a
  store, each for a commitment of the total kind with a target of 120 named after the amount it
  carries, all on a schedule listing Monday, Wednesday and Saturday and all kept from 1 January
  2026, on Monday 31 August 2026, and a store is opened afterwards at the same place
- **THEN** the later store's history answers each commitment with exactly the amount it was given,
  neither rounded nor shortened
- **AND** its history is the same as a history those same additions were added to

#### Scenario: a store keeps a day's additions at its place and never their sum

- **WHEN** additions of 31 and then 89.5 for a commitment named "Protein" of the total kind with a
  target of 120, on a schedule listing Monday, Wednesday and Saturday, kept from 1 January 2026, on
  Monday 31 August 2026 are added to a store
- **THEN** the content at that place holds 120.5, the day's sum, nowhere
- **AND** a store opened afterwards at the same place answers that the commitment has added 120.5 on
  that date
#### Scenario: a record is read back as a record of the same commitment rather than one alike to it

- **WHEN** a tick for a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, on Monday 31 August 2026 is added to a store, and a store is opened afterwards at
  the same place
- **THEN** the later store's history answers that that commitment was kept on Monday 31 August 2026
- **AND** it answers that a commitment formed on its own, alike in name, schedule, day kept from and
  kind, was not kept on it

#### Scenario: a record of an era is read back under the commitment whose era it is

- **WHEN** a tick for a commitment named "Gym" on a schedule listing all seven weekdays, kept from
  1 January 2026, on Monday 3 August 2026 is added to a store; a tick for a further era of that same
  commitment, on a schedule listing Tuesday and Thursday, kept from Monday 31 August 2026, on
  Tuesday 1 September 2026 is added to it; and a store is opened afterwards at the same place
- **THEN** the later store's history answers that the commitment was kept on Monday 3 August 2026
  and on Tuesday 1 September 2026, asked with either era
- **AND** its history is the same as a history those two ticks were added to

#### Scenario: a number corrected after its range is widened is kept with the range it was corrected under, and read back after the app is closed and opened again

- **WHEN** a day screen as of Monday 31 August 2026 holds a commitment named "Weight" of the number kind
  with a range of 40 to 150 and one named "Gym", both on schedules listing Monday, Wednesday and Saturday
  and kept from 1 January 2026; "Gym" is ticked, and 72 is entered on "Weight"; the range of "Weight" is
  changed to 40 to 200 on a commitments screen as of that day; and 180 is entered on its row
- **THEN** the change is not refused, and a store opened afterwards at that record place is not refused
- **AND** its history answers 180 for "Weight" and keeps "Gym" on Monday 31 August 2026
- **AND** the content at that record place holds a range of 40 to 200, and one of 40 to 150 nowhere

### Requirement: A store keeps a record on a day a shift put a due day on, and reads it back

A store SHALL keep a record of any kind on a day a shift of its commitment put a due day on, and
SHALL read it back, once the app is closed and opened again, as that record of that commitment on
that day, whatever shifts the commitment has made since and whatever rhythm it is on by then. It SHALL keep beside such a record the day
that shift took its due day from, a part first written at the seventh form, and no other shift, as
*A store persists each kind of record as exactly what it is* says, and SHALL read a history kept in
a form before it as holding none beside any record. Where the commitment is every N days and that
shift's two days are N or more apart, it SHALL keep no shift beside the record, and its commitment
starting on that day.

#### Scenario: records on a day a shift put a due day on are read back after the app is closed and opened again

- **WHEN** a roster holds a commitment named "Gym" of the tick kind and one named "Protein" of the
  total kind with a target of 120, both on a schedule listing Monday, Wednesday and Saturday and kept
  from 1 January 2026, each with its due day on Monday 31 August 2026 shifted to Tuesday 1 September
  2026; a tick for "Gym" and an addition of 35 for "Protein" on Tuesday 1 September 2026, each
  formed against the commitment that roster keeps, are kept at a record place; "Gym"'s due day on
  Wednesday 2 September 2026 is then shifted to Thursday 3 September 2026; and a store is opened
  afterwards at that record place
- **THEN** opening is not refused
- **AND** its history keeps "Gym" on Tuesday 1 September 2026, and has added 35 for "Protein" on that
  day
- **AND** the content at that record place holds Wednesday 2 September 2026, the later shift's day,
  nowhere

#### Scenario: a due day shifted to the day its rhythm is then shortened on is kept there, and read back after the app is closed and opened again

- **WHEN** a day screen as of Thursday 10 September 2026 holds a commitment named "Contact lenses" on
  a schedule of every 14 days starting on Tuesday 18 August 2026 and one named "Nails" on a schedule
  of every 4 days starting on Thursday 6 August 2026, each kept from the day it starts; "Nails" is
  ticked on its page of Monday 7 September 2026; the due day of "Contact lenses" on Tuesday
  1 September 2026 is shifted to the today; its rhythm is changed to every 7 days on a commitments
  screen as of that day; and its row is ticked on the today
- **THEN** the change is not refused, and that row says it is kept, and "from Tue 1 Sep"
- **AND** a store opened afterwards at that record place is not refused, and its history keeps
  "Contact lenses" on Thursday 10 and "Nails" on Monday 7 September 2026
- **AND** the content at that record place holds Tuesday 1 September 2026 nowhere
- **AND** a day screen opened again at both places says "to Thu 10 Sep" of "Contact lenses" on Tuesday
  1 September, and holds a row of it on Thursday 17 September 2026

#### Scenario: a due day of a weekday set shifted to the day its rhythm becomes every few days on is kept there, and read back after the app is closed and opened again

- **WHEN** a day screen as of Thursday 10 September 2026 holds a commitment named "Weight" of the
  number kind with no range on a schedule listing Monday, kept from Monday 3 August 2026; its due day
  on Monday 7 September 2026 is shifted to the today; its rhythm is changed to every 2 days on a
  commitments screen as of that day; and 72.5 is entered on its row of the today
- **THEN** the change is not refused, and that row says it is kept, and "from Mon 7 Sep"
- **AND** a store opened afterwards at that record place is not refused, and its history answers 72.5
  for "Weight" on Thursday 10 September 2026

#### Scenario: a waiting row kept, its rhythm then shortened, taken back and kept again, is read back after the app is closed and opened again

- **WHEN** a day screen as of Thursday 10 September 2026 holds a commitment named "Contact lenses" on
  a schedule of every 14 days starting on Tuesday 18 August 2026, kept from that day; its row, waiting
  since Tuesday 1 September 2026, is ticked; its rhythm is changed to every 7 days on a commitments
  screen as of that day; and its row of the today is ticked, which takes that tick back, and ticked again
- **THEN** a store opened afterwards at that record place is not refused, and its history keeps
  "Contact lenses" on Thursday 10 September 2026
- **AND** once that tick is taken back and the row is declined with the reason "Ran out", a store
  opened at that record place is not refused, and its history holds that decline on that day

### Requirement: A store keeps a record on a day an every-N-days count runs on to from a shift, and reads it back

A store SHALL keep a record of any kind on a day after the one a shift of an every-N-days
commitment put a due day on, where the count running on from that day makes it due, and SHALL read
it back, once the app is closed and opened again, as that record of that commitment on that day. It
SHALL keep beside such a record both days of that shift, the day it put the due day on being a part
first written at the eighth form, as *A store persists each kind of record as exactly what it is*
says, and SHALL read a history kept in a form before it as holding no such day beside any record.
Where those two days are N or more apart, it SHALL keep neither, and its commitment starting on the
day that shift put the due day on.

#### Scenario: records on every-N-days days a shifted count runs on to are read back after the app is closed and opened again

- **WHEN** a roster holds a commitment named "Nails" of the tick kind and one named "Protein" of the
  total kind with a target of 120, both on a schedule of every 4 days starting on Thursday 6 August
  2026 and kept from that day, each with its due day on Sunday 30 August 2026 shifted to Monday
  31 August 2026; a tick for "Nails" on Monday 31 August and on Friday 4 September 2026, and an
  addition of 35 for "Protein" on Friday 4 September 2026, each formed against the commitment that
  roster keeps, are kept at a record place; and a store is opened afterwards at that record place
- **THEN** opening is not refused
- **AND** its history keeps "Nails" on Monday 31 August and on Friday 4 September 2026, and has
  added 35 for "Protein" on Friday 4 September 2026

#### Scenario: a record on a day a count runs on to from a shift made under a longer rhythm is read back after the app is closed and opened again

- **WHEN** a day screen as of Thursday 10 September 2026 holds a commitment named "Contact lenses" on
  a schedule of every 14 days starting on Tuesday 18 August 2026, kept from that day; its due day on
  Tuesday 1 September 2026 is shifted to the today; on commitments screens as of that day its rhythm
  is changed to every 7 days, the day it is kept from to Thursday 10 September 2026, and then that day
  to Saturday 1 August 2026; and its row is ticked on a day screen opened as of Thursday 17 September
  2026
- **THEN** no change is refused, and that row says it is kept
- **AND** a store opened afterwards at that record place is not refused, and its history keeps
  "Contact lenses" on Thursday 17 September 2026
- **AND** the content at that record place holds Tuesday 1 September 2026 nowhere
