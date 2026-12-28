## ADDED Requirements

### Requirement: A graph's lowest and highest are said for whichever of its days are shown

The **days shown** SHALL be any run of consecutive days a graph is asked for, its first and its last
included, wherever among the graph's days that run lies. A day shown that the graph does not say,
before its first day or after its last, SHALL count for nothing and SHALL NOT be refused. Where a
day shown holds a point, a point on a day not shown SHALL move neither the lowest nor the highest a
number commitment's graph says. Where no day shown holds one, a number commitment's graph whose
newest era declares no short range SHALL take both from every point it says.

#### Scenario: a number commitment's graph says the lowest and the highest of the points on the days shown

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 January 2026, whose days take a number between 60 and 90, holding 85 on 28 January
  2026, 76.2 on 29 January 2026, 80 on 28 February 2026, 74.9 on 1 March 2026 and 73.6 on 31 March
  2026 and no number on any other day, as of 31 March 2026
- **THEN** with 1 March 2026 through 31 March 2026 shown, its graph says the lowest "73.6" and the
  highest "74.9"
- **AND** with 29 January 2026 through 28 February 2026 shown, the lowest "76.2" and the highest
  "80"
- **AND** with every one of its days shown, the lowest "73.6" and the highest "85"

#### Scenario: a number commitment's graph with no point on the days shown says the lowest and the highest of every point it says

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 January 2026, whose days take a number between 60 and 90, holding 78 on 5 January 2026
  and 74 on 20 March 2026 and no number on any other day, as of 31 May 2026
- **THEN** with 1 February 2026 through 3 March 2026 shown, its graph says the lowest "74" and the
  highest "78"
- **AND** with 1 May 2026 through 31 May 2026 shown, it says the same two

#### Scenario: a number commitment's graph keeps a short range whole on days shown that hold no point

- **WHEN** a look-back is asked for at a commitment named "Mood" on a schedule listing every day,
  kept from 1 January 2026, whose days take a number between 1 and 10, holding 6 on 2 January 2026
  and no number on any other day, as of 31 March 2026
- **THEN** with 1 March 2026 through 31 March 2026 shown, its graph says the lowest "1" and the
  highest "10"
- **AND** with 1 January 2026 through 31 January 2026 shown, it says the same two

#### Scenario: a number commitment's graph with fewer days than are shown says the lowest and the highest of the points it has

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 22 March 2026, whose days take a number and declare no range, holding 74.9 on 22 March
  2026 and 73.6 on 31 March 2026, as of 31 March 2026
- **THEN** with 1 March 2026 through 31 March 2026 shown, its graph says the lowest "73.6" and the
  highest "74.9"
- **AND** with 22 March 2026 through 21 April 2026 shown, it says the same two

## MODIFIED Requirements

### Requirement: A number commitment's graph says the lowest and the highest its values run between

A number commitment's graph SHALL say a lowest and a highest value for the days shown, each as a
value and said in words, and SHALL say no value between them. Where the newest era of the chain
declares a short range, one its number entry is chosen from, the lowest SHALL be that range's lowest
and the highest SHALL be its highest; where a point on a day shown says a value below that lowest or
above that highest, that value SHALL take the bound's place. Where the newest era declares any other
range, or none, the lowest SHALL be the least value any point on a day shown says and the highest
SHALL be the greatest, and neither SHALL be taken from the range. Neither SHALL be rounded, and
neither SHALL be taken from a trend point.

#### Scenario: a number commitment's graph runs between the range its newest era declares

- **WHEN** a look-back is asked for at a commitment named "Mood" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number between 1 and 10, holding 6 on 1 March 2026 and 7
  on 2 March 2026, as of 2 March 2026
- **THEN** with every one of its days shown, its graph says the lowest "1" and the highest "10"
- **AND** alike with a range of 0 to 10, it says the lowest "0" and the highest "10"

#### Scenario: a number commitment's graph with a range too wide to pick from runs between the values its points say

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number between 60 and 90, holding 74.9 on 1 March 2026
  and 73.6 on 2 March 2026, as of 2 March 2026
- **THEN** with every one of its days shown, its graph says the lowest "73.6" and the highest "74.9"
- **AND** alike with a range of 1 to 12 and holding 6 and 7, it says the lowest "6" and the highest
  "7"
- **AND** alike with a range of 0.5 to 5 and holding 2 and 3, it says the lowest "2" and the highest
  "3"
- **AND** a look-back at a commitment named "Mood" on a schedule listing every day, whose earlier era
  from 1 March 2026 until 3 March 2026 took a number between 1 and 10 and whose newest takes one
  between 1 and 20 from 4 March 2026, holding 6 on 2 March 2026 and 7 on 4 March 2026, as of 4 March
  2026, says with every one of its days shown the lowest "6" and the highest "7"

#### Scenario: a number commitment's graph with no range runs between the values its points say

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number and declare no range, holding 72.5 on 1 March
  2026, 70.8 on 2 March 2026 and 71 on 3 March 2026, as of 3 March 2026
- **THEN** with every one of its days shown, its graph says the lowest "70.8" and the highest "72.5"

#### Scenario: a number commitment's graph with one point says that value as its lowest and its highest

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number and declare no range, holding 72.5 on 2 March
  2026, as of 3 March 2026
- **THEN** with every one of its days shown, its graph says the lowest "72.5" and the highest "72.5"

#### Scenario: a number commitment's graph widens to hold a value outside its newest era's range

- **WHEN** a look-back is asked for at a commitment named "Mood" on a schedule listing every day,
  kept from 4 March 2026, whose days take a number between 1 and 5, whose earlier era ran on a schedule listing every day from 1 March 2026 until
  3 March 2026 taking a number between 1 and 10, the older era holding 8 on 2 March 2026 and
  the newer holding 4 on 4 March 2026, as of 4 March 2026
- **THEN** with every one of its days shown, its graph says the lowest "1" and the highest "8"

#### Scenario: a number commitment's graph widens a short range only while a point outside it is on a day shown

- **WHEN** a look-back is asked for at a commitment named "Mood" on a schedule listing every day,
  whose earlier era from 1 March 2026 until 31 March 2026 took a number between 1 and 10 and whose
  newest takes one between 1 and 5 from 1 April 2026, the older era holding 8 on 20 March 2026 and
  the newer holding 4 on 5 April 2026, as of 30 April 2026
- **THEN** with 1 April 2026 through 30 April 2026 shown, its graph says the lowest "1" and the
  highest "5"
- **AND** with 15 March 2026 through 14 April 2026 shown, the lowest "1" and the highest "8"

#### Scenario: a number commitment's graph takes neither its lowest nor its highest from its trend

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number and declare no range, holding 80 on 5 March 2026,
  70 on 8 March 2026 and 71 on 9 March 2026 and no number on any other day, as of 6 April 2026
- **THEN** with 7 March 2026 through 6 April 2026 shown, its graph says the lowest "70" and the
  highest "71"
- **AND** its trend point on 8 March 2026 is valued 75

### Requirement: A look-back says a number as its digits, in the app's own words

A look-back SHALL say a number as its digits and nothing else: the digits of its whole part, with no
separator between thousands, then — where it has a fraction — a full stop and the digits of that
fraction. A number below zero SHALL be said with a leading minus and no space after it. The digits
SHALL be the Western Arabic ones, 0 through 9, and a look-back SHALL NOT follow the device's
language, region, locale or calendar preferences in saying a number.

#### Scenario: a look-back says a number with a fraction as its digits either side of a full stop

- **WHEN** a look-back is asked for at a commitment named "Weight" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number and declare no range, holding 72.5 on 1 March
  2026 and 0.08 on 2 March 2026, as of 2 March 2026
- **THEN** its points say "72.5" and "0.08", and with every one of its days shown its graph says the
  lowest "0.08" and the highest "72.5"

#### Scenario: a look-back says a whole number with no separator between thousands

- **WHEN** a look-back is asked for at a commitment named "Steps" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number and declare no range, holding 100000 on 1 March
  2026, as of 1 March 2026
- **THEN** its one point says "100000"

#### Scenario: a look-back says a number below zero with a leading minus

- **WHEN** a look-back is asked for at a commitment named "Balance" on a schedule listing every day,
  kept from 1 March 2026, whose days take a number between -10 and 10, holding -3 on 1 March 2026,
  as of 1 March 2026
- **THEN** its one point says "-3", and with every one of its days shown its graph says the lowest
  "-3" and the highest "-3"

### Requirement: A total commitment's graph runs its values from zero to its greatest sum or target

A total commitment's graph SHALL say a lowest value of zero, and a highest value that is the
greatest of every sum its points say and every target its target rule says, each bound as a value
and said in words as a look-back says a number. It SHALL say no value between them. Neither bound
SHALL be taken from the least sum its points say, and the highest SHALL NOT be taken from the
newest era's target alone where an older era's target is greater. It SHALL say the same lowest and
the same highest whichever of its days are shown.

#### Scenario: a total commitment's graph runs from zero to its greatest sum where a sum passes every target

- **WHEN** a look-back is asked for at a commitment named "Protein" on a schedule listing every
  day, kept from 1 March 2026, whose days take a total with a target of 120, holding 150 on 1 March
  2026 and 87.5 on 3 March 2026 and no addition on any other day, as of 5 March 2026
- **THEN** its graph says the lowest "0" and the highest "150"

#### Scenario: a total commitment's graph runs from zero to its greatest target where every sum falls short

- **WHEN** a look-back is asked for at a commitment named "Protein" whose days take a total, whose
  earlier era ran on a schedule listing every day with a target of 120 from 1 March 2026 until 3
  March 2026 and whose newest runs on a schedule listing every day with a target of 100 from 4 March
  2026, the older era holding an addition of 30 on 2 March 2026 and the newer one of 40 on 5 March
  2026, as of 5 March 2026
- **THEN** its graph says the lowest "0" and the highest "120"

#### Scenario: a total commitment's graph says the same lowest and highest whichever of its days are shown

- **WHEN** a look-back is asked for at a commitment named "Protein" on a schedule listing every
  day, kept from 1 January 2026, whose days take a total with a target of 120, holding an addition of
  150 on 5 January 2026 and one of 40 on 20 March 2026 and no addition on any other day, as of 31
  March 2026
- **THEN** with 1 March 2026 through 31 March 2026 shown, its graph says the lowest "0" and the
  highest "150"
- **AND** with 1 February 2026 through 28 February 2026 shown, days holding no addition, and with
  every one of its days shown, it says the same two
