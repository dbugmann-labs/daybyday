## ADDED Requirements

### Requirement: A Meals screen moves a meal within its group, before the one it is given or to the end

A Meals screen SHALL move a meal it lists within the group it stands in, given the meal of that group it is to
stand before, or none where it is to stand last there. A move of a selected meal SHALL change the order of the
selected ones alone, and a move of any other the order of the whole list alone. In the whole list the moved meal
SHALL be put immediately before the one given or, where it is to stand last, immediately after the last other
meal that is not selected.

Every other meal SHALL keep its place among the rest in both orders, a selected one standing unseen in the whole
list included. A move SHALL change no meal's identity, name, link or group. It SHALL be kept at the meal place
before the screen reports it kept.

#### Scenario: a selected meal moved stands before the one it is given or last of the selected ones, and the whole list stays as it was

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", "Risotto", "Ofengemüse" and "Pizza",
  added in that order, with "Lasagne", "Pizza" and "Risotto" selected in that order, and "Risotto" is moved
  through it before "Lasagne"
- **THEN** it is not refused
- **AND** the selected ones are "Risotto", "Lasagne" and then "Pizza", and the only one of the others is
  "Ofengemüse"
- **AND** once "Risotto" is moved before "Pizza", the selected ones are "Lasagne", "Risotto" and then "Pizza"
- **AND** once "Lasagne" is moved to the end, they are "Risotto", "Pizza" and then "Lasagne"
- **AND** a Meals screen opened afterwards at that meal place gives back the same two groups
- **AND** once "Ofengemüse" is selected, it stands last of the selected ones
- **AND** once all four are taken back, the others are "Lasagne", "Risotto", "Ofengemüse" and then "Pizza"

#### Scenario: a meal moved among the others stands before the one it is given or last of them, and the selected ones stay as they were

- **WHEN** a Meals screen is opened at a meal place holding "Chili", "Focaccia", "Lasagne", "Risotto" and "Pizza"
  with the link "example.com/pizza", added in that order, with "Focaccia" and then "Chili" selected, and "Pizza"
  is moved through it before "Lasagne"
- **THEN** it is not refused
- **AND** the others are "Pizza", "Lasagne" and then "Risotto", and the selected ones "Focaccia" and then "Chili"
- **AND** "Pizza" has the identity and the link it had before
- **AND** once "Pizza" is moved before "Risotto", the others are "Lasagne", "Pizza" and then "Risotto"
- **AND** once "Lasagne" is moved to the end, they are "Pizza", "Risotto" and then "Lasagne"
- **AND** a Meals screen opened afterwards at that meal place gives back the same two groups
- **AND** the name "Ofengemüse" with no link added then stands last of the others

#### Scenario: a selected meal passed unseen by a move stands, once taken back, where it stood among the ones not moved

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", "Risotto", "Ofengemüse", "Pizza" and
  "Focaccia", added in that order, with "Risotto" and "Focaccia" selected, and "Pizza" is moved through it
  before "Ofengemüse"
- **THEN** the others are "Lasagne", "Pizza" and then "Ofengemüse"
- **AND** once "Risotto" and "Focaccia" are taken back, the others are "Lasagne", "Risotto", "Pizza",
  "Ofengemüse" and then "Focaccia"
- **AND** a screen alike in every way through which "Lasagne" is moved to the end instead gives back as the others
  "Ofengemüse", "Pizza" and then "Lasagne", and once those two are taken back "Risotto", "Ofengemüse", "Pizza",
  "Lasagne" and then "Focaccia"

### Requirement: A move to where a meal stands, or out of its group, asks for no change

A move of a meal before itself, before the one that already follows it in its group, or to the end where it is
the last of its group SHALL ask for no change, whether or not a selected meal stands unseen between the two in the
whole list. So SHALL a move of a meal the screen does not list, and one before a meal it does not list or one of
the other group: a move SHALL neither select a meal nor take one back. A move that asks for no change SHALL write
nothing, SHALL leave both orders as they were, SHALL NOT be refused, and SHALL NOT end what the screen tells. A
move that the meal place cannot keep SHALL be refused as not kept, and the meal SHALL stay where it was in both
orders.

#### Scenario: a move to where a meal already stands changes nothing and writes nothing

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", "Risotto", "Ofengemüse", "Pizza" and
  "Focaccia", added in that order, with "Risotto" and then "Focaccia" selected; a name of blank space alone is
  added through it and refused; the content at that place is read; and "Lasagne" is moved before "Ofengemüse"
- **THEN** it is not refused
- **AND** neither is a move of "Lasagne" before itself, nor of "Pizza" to the end, nor of "Risotto" before
  "Focaccia", nor of "Focaccia" to the end
- **AND** the selected ones are still "Risotto" and then "Focaccia", and the others "Lasagne", "Ofengemüse" and
  then "Pizza"
- **AND** the content at that meal place is byte-for-byte what was read
- **AND** the screen still tells a name that says nothing

#### Scenario: a move of a meal a Meals screen does not list, or before one outside its group, changes nothing and writes nothing

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", "Risotto" and "Ofengemüse", with "Risotto"
  selected; the content at that place is read; and "Lasagne" is moved through it before "Risotto"
- **THEN** it is not refused, and the only selected one is still "Risotto"
- **AND** a move of "Risotto" before "Lasagne" is not refused, and "Risotto" is still selected
- **AND** neither is a move of "Lasagne" before a meal that another Meals screen lists at another place refused,
  nor one of that meal before "Ofengemüse" or to the end
- **AND** the others are still "Lasagne" and then "Ofengemüse"
- **AND** the content at that meal place is byte-for-byte what was read
- **AND** once a run of bytes that is not what meals are written as stands at that place and the screen is shown
  again, a move of "Ofengemüse" before "Lasagne", both as they were listed before, is not refused, and those
  bytes still stand there

#### Scenario: a move its place cannot keep is refused as not kept, and the meal stays where it was

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", "Risotto", "Ofengemüse" and "Pizza", with
  "Pizza" and then "Risotto" selected; the place is then made so that it can be read from but not written to; and
  "Risotto" is moved through it before "Pizza"
- **THEN** it is refused as not kept, and the selected ones are still "Pizza" and then "Risotto"
- **AND** a move of "Ofengemüse" before "Lasagne" is refused as not kept, and the others are still "Lasagne" and
  then "Ofengemüse"
- **AND** a Meals screen opened afterwards at that place gives back the same two groups

## RENAMED Requirements

- FROM: `### Requirement: The selected meals stand in the order they were selected, and the others in the order of the whole list`
- TO: `### Requirement: A Meals screen gives back the selected meals and the others, each in an order of their own`

## MODIFIED Requirements

### Requirement: A Meals screen gives back the selected meals and the others, each in an order of their own

A Meals screen SHALL give back its meals in two groups, the selected ones and the others, every meal in
exactly one. The selected ones SHALL stand in the order they were selected, and the others in the order of the
whole list, which SHALL be the order the meals were added in, each but for the moves made in it. Selecting a
meal SHALL put it last among the selected ones. Neither selecting nor taking back SHALL change the order of the
whole list, so a meal taken back SHALL stand in the place it holds there. Both orders SHALL be kept at the meal
place, and each selecting and taking back SHALL be kept there before the screen gives it back.

#### Scenario: meals selected stand in the order they were selected, and the others in the order they were added

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", "Risotto", "Ofengemüse" and "Pizza",
  added in that order and none selected, and "Ofengemüse" and then "Lasagne" are selected through it
- **THEN** neither is refused
- **AND** the selected ones are "Ofengemüse" and then "Lasagne", and the others "Risotto" and then "Pizza"
- **AND** a Meals screen opened afterwards at that meal place gives back the same two groups

#### Scenario: a meal taken back stands where it stood in the whole list, and selected again it is last

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", "Risotto", "Ofengemüse" and "Pizza",
  added in that order, with "Pizza", "Risotto" and "Lasagne" selected in that order, and "Risotto" is taken
  back through it
- **THEN** it is not refused
- **AND** the selected ones are "Pizza" and then "Lasagne", and the others "Risotto" and then "Ofengemüse"
- **AND** once "Pizza" is taken back too, the others are "Risotto", "Ofengemüse" and then "Pizza"
- **AND** once "Risotto" is selected again, the selected ones are "Lasagne" and then "Risotto"
- **AND** a Meals screen opened afterwards at that meal place gives back the same two groups

### Requirement: What a Meals screen tells lasts until a field is edited, the next ask, the sheet closing or the screen being shown again

A Meals screen SHALL hold the refusal of the last add, change, confirmed deletion, selecting, taking back or move
made through it until a field of the meal sheet is told edited, until the next of those six that is kept or
refused, until the meal sheet is told closed, or until the screen is shown again, and SHALL then hold none;
nothing else SHALL end it, asking for a deletion or cancelling one included. An ask that is kept SHALL end it, and
one that is refused SHALL replace it.

#### Scenario: what a Meals screen tells ends when a field is edited, the sheet closes, the next ask is kept or the screen is shown again

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", an empty name is added through it and
  refused, and a field of the meal sheet is then told edited
- **THEN** before the field is told edited it tells a name that says nothing, and afterwards it tells nothing
- **AND** the same refusal ended instead by the meal sheet being told closed leaves it telling nothing, and so
  does the screen being shown again
- **AND** the same refusal followed by the name "Focaccia" with the link "focaccia rezept" leaves it telling a
  link that is not a web address
- **AND** the same refusal followed by the name "Pizza" with no link leaves it telling nothing, and so does the
  same refusal followed by "Lasagne" selected

#### Scenario: what a Meals screen tells of a change or a deletion ends with the next one that is kept, and not with a question

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne" and "Risotto", "Lasagne" is changed
  through it to an empty name and refused, and it is then asked to delete "Risotto" and the deletion is
  cancelled
- **THEN** it still tells a name that says nothing
- **AND** once "Lasagne" is changed to the name "Lasagne verde" with no link it tells nothing
- **AND** the same refusal followed by the deletion of "Risotto", confirmed, leaves it telling nothing
- **AND** once the place is made so that it can be read from but not written to, a deletion of "Lasagne verde",
  confirmed, leaves it telling a meal not kept, and a field of the meal sheet told edited leaves it telling
  nothing

#### Scenario: a move that cannot be kept is what a Meals screen then tells, and one that is kept leaves it telling nothing

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne" and "Risotto"; an empty name is added
  through it and refused; the place is then made so that it can be read from but not written to; and "Risotto" is
  moved before "Lasagne"
- **THEN** it tells a meal not kept
- **AND** once the place can be written to again, that same move leaves it telling nothing
- **AND** an empty name added and refused, followed by "Lasagne" moved before "Risotto", leaves it telling nothing
