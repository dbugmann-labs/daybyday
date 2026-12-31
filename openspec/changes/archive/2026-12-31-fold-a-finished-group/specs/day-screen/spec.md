## ADDED Requirements

### Requirement: A day screen says which groups of its today are finished, and whether each stands open or folded

Asked about a group, a day screen SHALL answer that it is folded, that it stands open and can be folded,
or that folding is not offered. A group SHALL be finished where it is under a category and every row of it
has nothing left to do. Folding SHALL be offered for the finished groups of the today the screen was last
handed and for no other, whichever day the screen is showing.

A row SHALL have nothing left to do where it says its commitment is kept, where it is declined, where a
shift took its due day away, and where its commitment is on a weekly quota whose standing is at least what
the week owes. Every other row SHALL have something left to do: an open tick, a number or a note not
entered, a total short of its target, and a waiting row.

#### Scenario: a group is finished where every row is kept, declined, moved to another day or of a weekly quota already reached

- **WHEN** at places where nothing had been kept, on Thursday 8 October 2026, commitments kept from
  1 January 2026 and on a schedule listing all seven weekdays unless said otherwise are left so: under
  "Sport" "Gym" ticked and "Run", on a schedule listing Monday and Thursday, shifted to Friday 9 October
  2026; under "Rest" "Stretch" declined with the reason "Sore"; under "Body" "Weight", with a range of 40 to
  150, at 70.5, "Pulse", with no range, at 60, "Protein", with a target of 120, at 120 and "Water", with a
  target of 8, at 9; under "Evening" "Journal" holding the note "Calm"; under "Habits" "Yuno", on a weekly
  quota of 3 times a week, ticked on that Monday, Tuesday and Wednesday alone; and under "Pool" "Swim", on a
  weekly quota of 5 times a week, ticked on that day alone; and a day screen is opened there as of that day
- **THEN** each of its six groups is folded, "Yuno" saying "3/3x a week" and "Swim" "1/5x a week"
- **AND** a day screen opened as of Saturday 10 October 2026, at a record place where nothing has been kept, of
  a commitment "Dance" under "Fun" on a weekly quota of once a week, kept from that day, holds its group
  folded, "Dance" saying "0/0x a week"

#### Scenario: a group with one row left to do is not finished, whatever is left

- **WHEN** a day screen is opened as of Thursday 8 October 2026, at a record place holding a tick on that day
  for one commitment under each of seven categories, each category holding beside it one of these, with
  nothing recorded on that day but what is said: "Gym", open; "Weight", with no number; "Journal", with no
  note; "Protein", with a target of 120, at 30; "Yuno", on a weekly quota of 3 times a week, ticked on that
  Monday and Tuesday alone; "Contact lenses", every 14 days from Tuesday 22 September 2026, waiting since
  Tuesday 6 October 2026; and "Run", on a schedule listing Monday and Wednesday, whose due day on that
  Wednesday was shifted to that Thursday
- **THEN** folding is offered for none of the seven groups
- **AND** a day screen opened as of that day at the same roster place, and at a record place holding a run of
  bytes that is not what a record is written as, offers it for none either

#### Scenario: a group under no category is never folded, with every row of it kept

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding ticks on that day for
  "Creatine" and "Gym", of commitments "Creatine", under "Supplements", and "Gym", under no category, both on
  a schedule listing all seven weekdays and kept from 1 January 2026
- **THEN** the group under "Supplements" is folded, and folding is not offered for the other

#### Scenario: only the today's groups are folded, and the today's are said alike from the day beside it

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding ticks for "Creatine"
  on Sunday 30 and Monday 31 August 2026, of that commitment under "Supplements" on a schedule listing all
  seven weekdays, kept from 1 January 2026
- **THEN** its group is folded, and folding is not offered for the group of the day view it says of the day
  before
- **AND** once moved to the day before, folding is not offered for the group it then holds, and the group of
  the day view it says of the day after is folded, as its own is once it is moved there

### Requirement: A day screen folds its finished groups when it is opened, when the app is left and when it is shown on another day

A day screen SHALL fold every finished group of its today, and no other, at three moments: when it is
opened; when it is told that the app is left, with nothing open in front of the app; and when it is shown
on another day than the today it held, with nothing open. It SHALL do so whichever day it is showing. Told
that the app is left with something open, over the day or over another page, it SHALL fold none and leave
every group as it is. Shown on another day it SHALL carry over nothing folded before, and with something
open it SHALL hold every group of the new today open.

At no other moment SHALL a group fold unasked: not as the last row of it is done, and not as the app is
shown again on the same day.

#### Scenario: a group whose last row is done stands open until the app is left, and is folded once it is shown again

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of
  commitments "Creatine" and "Magnesium" under "Supplements" on a schedule listing all seven weekdays, kept
  from 1 January 2026, and both are ticked, one after the other
- **THEN** folding is not offered for their group after the first, and it stands open after the second
- **AND** once the app is left with nothing open and shown again as of that Monday, it is folded
- **AND** a day screen opened and ticked the same way, moved to the day before, left and shown again, says the
  group of the day view it says of the day after is folded

#### Scenario: the app shown again without having been left folds no group

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of a
  commitment "Creatine" under "Supplements" on a schedule listing all seven weekdays, kept from 1 January
  2026; it is ticked; and the app is shown again as of that Monday with nothing open
- **THEN** its group stands open

#### Scenario: a day screen opened folds a finished group that the one before it held open

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding a tick on that day for
  "Creatine", under "Supplements" on a schedule listing all seven weekdays, kept from 1 January 2026; its
  group is unfolded; and another day screen is opened at the same places as of that day
- **THEN** the group stands open on the first and is folded on the second

#### Scenario: an app left with something open folds no group, nor once that is closed

- **WHEN** a day screen is opened as of Monday 31 August 2026, at places where nothing has been kept, of a
  commitment "Creatine" under "Supplements" on a schedule listing all seven weekdays, kept from 1 January
  2026; it is ticked; and the app is left with something open over the day and shown again as of that Monday
  with the same still open
- **THEN** its group stands open, and still does once the app is shown again with nothing open, not having
  been left in between
- **AND** it still does once the app is left with something open over another page and shown again, and is
  folded once the app is left with nothing open

#### Scenario: a day screen shown on a later day folds the groups finished on that day and no other

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding ticks on that day for
  "Creatine", under "Supplements" on a schedule listing all seven weekdays, and "Yuno", under "Habits" on a
  weekly quota of once a week, both kept from 1 January 2026; the group under "Habits" is unfolded; and the app,
  not having been left, is shown as of Tuesday 1 September 2026 with nothing open
- **THEN** the group under "Habits" is folded, "Yuno" saying "1/1x a week" and not kept, and folding is not
  offered for the one under "Supplements"
- **AND** once moved to the day before, folding is offered for neither of that day's groups
- **AND** once back on that Tuesday and "Creatine" ticked there, the group under "Supplements" stands open

#### Scenario: a day screen shown on a later day with something open holds that day's groups open

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding a tick on that day for
  "Yuno", under "Habits" on a weekly quota of once a week, kept from 1 January 2026, and the app is shown as of
  Tuesday 1 September 2026 with something open over the day
- **THEN** folding is not offered for the group of the Monday it still shows, and the group of the day view it
  says of the day after stands open
- **AND** that group is folded once the app is left with nothing open

### Requirement: A day screen folds and unfolds a finished group when asked

Asked to turn a group of the day view it is showing, a day screen SHALL fold it where it stands open and
unfold it where it is folded, at once and touching no other group. It SHALL do nothing where folding is not
offered for that group, or where the day view it is showing does not hold it.

A finished group SHALL stay as it was last left, folded or open, while the screen is moved to another day,
returned to, and shown again on the same day, until the next of the moments at which finished groups are
folded unasked. Folding SHALL change neither the day view nor anything at any place: what is folded is kept
nowhere.

#### Scenario: a folded group is unfolded when asked and folded when asked again, and nothing is kept of it

- **WHEN** a day screen is opened as of Monday 31 August 2026, with a copy place whose directory is given, at a
  record place holding ticks on that day for "Creatine", under "Supplements", and "Gym", under "Sport", both on
  a schedule listing all seven weekdays and kept from 1 January 2026, and the group under "Supplements" is
  turned
- **THEN** it stands open and the one under "Sport" is still folded, and turned again it is folded
- **AND** after each turn the day view is the same day view, holding both groups with their rows
- **AND** the content at every place is byte-for-byte what it was, and no copy has been written

#### Scenario: a group folded and one unfolded by hand stand as they were after another day and another tab, until the app is left

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding a tick on that day for
  "Gym", of commitments "Creatine", under "Supplements", and "Gym", under "Sport", both on a schedule listing
  all seven weekdays and kept from 1 January 2026; the group under "Sport" is unfolded; "Creatine" is ticked and
  its group folded; and the screen is moved to the day before, sent back to today, returned to, and shown again
  as of that Monday
- **THEN** the group under "Supplements" is folded and the one under "Sport" stands open after each of the four
- **AND** once the app is left with nothing open, both are folded

#### Scenario: asked to fold a group that is not finished, one under no category or one of another day, a day screen changes nothing

- **WHEN** a day screen is opened as of Monday 31 August 2026, at a record place holding ticks for "Creatine" on
  Sunday 30 and Monday 31 August 2026 and for "Journaling" on that Monday, of commitments "Creatine", under
  "Supplements", "Gym", under "Sport", and "Journaling", under no category, all on a schedule listing all seven
  weekdays and kept from 1 January 2026; and the groups of "Gym" and "Journaling" and the group under
  "Supplements" of the day view it says of the day before are each turned
- **THEN** folding is offered for none of the three, and the group under "Supplements" is still folded
- **AND** once "Gym" is ticked, the group under "Sport" stands open
- **AND** once moved to the day before, turning the group under "Supplements" of the day view it says of the day
  after leaves that group folded

### Requirement: A folded group with something left to do in it again stands open, and stays open once nothing is left

Whatever leaves something to do in a folded group of the today, on this day or another, on this screen or, once
it is returned to, on another over the same places, SHALL leave that group open with folding not offered. Once
nothing is left to do in it again it SHALL stand open, as any group finished while the screen is open does,
whether its last row was done or went from it.

A group is its category. A folded group SHALL stay folded while it is finished, whichever rows it gains or
loses and whatever a commitment in it is renamed to; a group under a word that no folded group was under
SHALL stand open. After a restore the same SHALL hold of what the restored copy makes of each group.

#### Scenario: a folded group left short by a tick taken back on another day stands open, and still does once the tick is made again

- **WHEN** a day screen is opened as of Tuesday 1 September 2026, at a record place holding a tick for "Yuno" on
  Monday 31 August 2026, of that commitment under "Habits" on a weekly quota of once a week, kept from 1 January
  2026; it is moved to the day before; and the tick there is taken back
- **THEN** folding is not offered for the group of the day view it says of the day after, "Yuno" there saying
  "0/1x a week"
- **AND** once the tick is made again, that group stands open, and still does once the screen is moved there

#### Scenario: a commitment put into a folded group opens it where its day is open, and leaves it folded where its day is kept

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at a record place holding
  ticks on that day for "Creatine", under "Supplements", "Gym", under "Sport", and "Run", under no category, all
  on a schedule listing all seven weekdays and kept from 1 January 2026; on the commitments screen "Magnesium", on
  that schedule, is defined under "Supplements" and "Run" is put under "Sport"; and the day screen is returned to
- **THEN** folding is not offered for the group under "Supplements", and the one under "Sport", now holding "Run"
  too, is folded
- **AND** once "Magnesium" is ticked, the group under "Supplements" stands open

#### Scenario: a group whose only row left to do is deleted, stopped or put under days away is finished and stands open

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at places where nothing had
  been kept but ticks on that day for "Creatine", "Gym" and "Read", of commitments "Creatine" and "Magnesium" under
  "Supplements", "Gym" and "Run" under "Sport", and "Read" and "Write" under "Evening", all on a schedule listing all
  seven weekdays and kept from 1 January 2026; on the commitments screen "Magnesium" is deleted, "Run" is stopped and
  days away on that day are said over "Write"; and the day screen is returned to
- **THEN** each of the three groups holds one row and stands open

#### Scenario: a folded group stays folded when a commitment in it is renamed, and stands open under another word

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at a record place holding ticks
  on that day for "Creatine", under "Supplements", and "Gym", under "Sport", both on a schedule listing all seven
  weekdays and kept from 1 January 2026; on the commitments screen "Creatine" is renamed "Creatine 5 g" and the
  category of "Gym" is changed to "Training"; and the day screen is returned to
- **THEN** the group under "Supplements" is folded, holding "Creatine 5 g", and the one under "Training" stands open

#### Scenario: after a restore a folded group stands open where the copy leaves something to do in it, and a group the copy finishes stands open too

- **WHEN** a day screen and a commitments screen are opened as of Monday 31 August 2026, at a record place holding ticks
  on that day for "Gym" and "Read", of commitments "Creatine", under "Supplements", "Gym", under "Sport", and "Read",
  under "Evening", all on a schedule listing all seven weekdays and kept from 1 January 2026; a copy is made;
  "Creatine" is ticked and "Gym" unticked on the day screen, and the app is left with nothing open and shown again as
  of that Monday; the commitments screen restores that copy; and the day screen is returned to from it
- **THEN** folding is not offered for the group under "Supplements", folded until then
- **AND** the group under "Sport" stands open and the one under "Evening" is still folded
- **AND** once "Creatine" is ticked, the group under "Supplements" stands open
