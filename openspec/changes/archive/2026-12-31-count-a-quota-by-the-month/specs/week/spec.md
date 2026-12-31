## ADDED Requirements

### Requirement: A week screen says its week as the span of its days, in short month names

A week screen SHALL say its week from the first through the last of its days that hold a date. Where both
fall in one calendar month it SHALL say the two days separated by an en dash with no space either side,
then that month's name and the year. Where they fall in different months it SHALL say each end as its day
and that month's name, separated by an en dash with a single space either side, and the year once after
the second end — or, where the two ends fall in different years, each end's own year after its own month.
The month names SHALL be the three-letter ones, "Jan" through "Dec", this package's own English, and SHALL
NOT follow the device's language, region, locale or calendar preferences.

#### Scenario: a week screen says a week inside one month, across two months and across two years

- **WHEN** a week screen is opened as of Sunday 13 September 2026, at places where nothing has been kept
- **THEN** it says its week as "7–13 Sep 2026"
- **AND** one opened as of Wednesday 2 September 2026 says "31 Aug – 6 Sep 2026"
- **AND** one opened as of Sunday 4 January 2026 says "29 Dec 2025 – 4 Jan 2026"

### Requirement: A week owes a weekly quota in proportion to the days it holds

A week SHALL owe, for each era of a commitment running on a weekly quota that holds a day of it,
that era's quota times the number of the week's days it holds, over seven; the parts SHALL be summed
and rounded once to the nearest whole number. An era SHALL hold every day from its day kept from
through the day it was kept until, and every day from its day kept from on where it carries no day
kept until, days after today included. No era SHALL hold a day of a gap, nor a day days away over the
commitment hide. What a week owes SHALL be the same number wherever it is said, a week screen's figure and
a day screen's row alike, and a week owing nothing SHALL still say its figure.

#### Scenario: a part week's figure rounds what the week owes to the nearest whole number

- **WHEN** a week screen is opened as of Sunday 8 March 2026 at places holding "Gym", on a schedule of 1
  time a week, kept from Tuesday 3 March 2026, whose days take a tick, kept on no day at all
- **THEN** its row says the figure "0/1"
- **AND** alike on a schedule of 3 times a week, one kept from Saturday 7 March 2026 says "0/1" and one kept
  from Sunday 8 March 2026 says "0/0"
- **AND** that last one, kept on 8 March 2026, says "1/0"

#### Scenario: a week a gap cuts says its figure out of the days its quota holds, days to come included

- **WHEN** a week screen is opened as of Thursday 5 March 2026 at places holding "Gym", whose days take a
  tick, on a schedule of three times a week from 1 January 2026 until Monday 2 March 2026 and on that
  schedule again from Thursday 5 March 2026, kept on 2 March 2026 and on 5 March 2026
- **THEN** its row says the figure "2/2"

#### Scenario: a week two weekly quotas share says its figure out of both their parts, rounded once

- **WHEN** a week screen is opened as of Sunday 8 March 2026 at places holding "Gym", whose days take a
  tick, on a schedule of three times a week from 23 February 2026 until 3 March 2026 and on one of five
  times a week from 4 March 2026, kept on 2 March 2026 and 5 March 2026
- **THEN** its row says the figure "2/4", and paged to the week before, "0/3"

## MODIFIED Requirements

### Requirement: A week screen shows one week, its seven days by letter and date

A **week screen** SHALL be opened on a today, over a record place and a roster place, and SHALL show one
week, Monday through Sunday. It SHALL say that week in words as the span of its days, and SHALL say
each of its seven days, Monday first, by its letter, "M", "T", "W", "T", "F", "S" and "S", and by its date.
It SHALL mark the today it was last handed and no other day. A day of the week that lies past either end of
the supported calendar SHALL keep its letter and hold no date, and the week SHALL then be said from the
first through the last of its days that hold one.

#### Scenario: a week screen says its week in words, and each day by its letter and its date

- **WHEN** a week screen is opened as of Thursday 24 December 2026, at places where nothing has been kept
- **THEN** it says its week as "21–27 Dec 2026", and its days, in order, as M 21, T 22, W 23, T 24, F 25,
  S 26 and S 27 December 2026
- **AND** it marks 24 December 2026 as today, and no other day
- **AND** one opened as of Friday 1 January 2027 says "28 Dec 2026 – 3 Jan 2027", its first day on
  28 December 2026 and its last on 3 January 2027

#### Scenario: a week at either end of the calendar holds seven letters, and no date past that end

- **WHEN** a week screen is opened as of Saturday 1 January 1583, at places where nothing has been kept
- **THEN** it says its week as "1–2 Jan 1583", says the seven letters, holds no date on the first five days,
  and holds 1 and 2 January 1583 on the last two
- **AND** one opened as of Friday 31 December 9999 says "27–31 Dec 9999" and holds no date on the last two
- **AND** neither offers another week
