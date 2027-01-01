## ADDED Requirements

### Requirement: Each day of a week screen that holds a date is a way to that day on the day screen

Every day of the week a week screen shows that holds a date SHALL be a way to that day on a day screen over
the same places: today, a day to come and one before anything on the roster is kept from among them, whatever
a row says of it and whether or not a place can be read. A day that holds no date SHALL be a way to none. A
mark SHALL be a way to the day it stands under, the one at its own place among the seven. A day screen shown
such a day, as *A day screen shows any day picked on its day picker* states, and then returned to SHALL stand
on that day and SHALL draw it from what its places then hold.

#### Scenario: the day under a commitment's mark is the day the day screen then stands on, drawn from what its places then hold

- **WHEN** a day screen opened as of Sunday 13 September 2026, at places holding "Gym" and "Run", each on a
  schedule listing every day, kept from 1 August 2026 and taking a tick, ticks Gym on Thursday 3 September
  2026 and goes back to today; a week screen is opened at those places as of that Sunday and paged to the
  week before; Run is deleted at the roster place by something else; and the day screen is shown the day under
  the one mark of Gym's row that says kept, and returned to
- **THEN** its day picker opens on Thursday 3 September 2026, and its day view holds one row, "Gym", which says
  it was kept
- **AND** shown the day under the mark after that one, and returned to, a tick on its one row is kept on Friday
  4 September 2026: the week screen, returned to, still says "31 Aug – 6 Sep 2026" and says Gym kept on 3 and 4
  September 2026 and missed on 5 September 2026

#### Scenario: each of the seven days of a week is a way to that day, one before anything was kept and one to come among them

- **WHEN** a day screen and a week screen are opened as of Wednesday 9 September 2026 at places holding "Gym", on
  a schedule listing every day, kept from Tuesday 8 September 2026, and the day screen is shown each of the seven
  days the week screen says, in turn, and returned to each time
- **THEN** its day picker opens on 7, 8, 9, 10, 11, 12 and 13 September 2026 in turn, and each time its week strip
  marks that day alone as shown
- **AND** its day view holds no row on 7 September 2026 and Gym's on each of the other six
- **AND** where the roster place holds a run of bytes that is not what a roster is written as, its day picker
  opens on the same seven days, and it holds no row on any
- **AND** of the seven days of a week screen opened as of Saturday 1 January 1583, the first five hold no date, and
  shown the last two the day screen's day picker opens on 1 and 2 January 1583
