## ADDED Requirements

### Requirement: A Meals screen changes a meal where it stands, and does not count its own name as one in use

A Meals screen SHALL change a meal it lists, selected or not, to a typed name and link, each read as a new
meal's is; a link that says nothing SHALL leave the meal with none. The meal SHALL keep its identity, its
group and its place in both orders. The change SHALL be kept at the meal place before the screen reports it kept.

A change SHALL be refused, and nothing written, wherever adding a meal of that name and link would be, for the
same reason and in the same order, but the meal's own name SHALL NOT count as one in use. A change of a meal
the screen does not list, which nothing else refuses, SHALL be refused as not kept. A change to the name and
link the meal has SHALL ask for no change: it SHALL write nothing and SHALL NOT be refused.

#### Scenario: a meal changed through a Meals screen keeps its identity, its group and its place in both orders

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", "Risotto", "Ofengemüse" and "Pizza",
  added in that order, with "Pizza" and then "Risotto" selected, and "Pizza" is changed through it to the name
  " Pizza Margherita " with the link " example.com/pizza "
- **THEN** it is not refused
- **AND** the selected ones are "Pizza Margherita" with the link "example.com/pizza" and then "Risotto", and the
  others "Lasagne" and then "Ofengemüse"
- **AND** "Pizza Margherita" has the identity "Pizza" had
- **AND** once "Lasagne" is changed to the name "Lasagne verde" with no link, the others are "Lasagne verde"
  and then "Ofengemüse"
- **AND** once "Pizza Margherita" is taken back, the others are "Lasagne verde", "Ofengemüse" and then "Pizza
  Margherita"
- **AND** a Meals screen opened afterwards at that meal place gives back the same two groups

#### Scenario: a change of a meal's link alone adds it, changes it or takes it away

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne" with no link and "Risotto" with the link
  "example.com/risotto", and "Lasagne" is changed through it to the name "Lasagne" with the link
  "example.com/lasagne"
- **THEN** it is not refused, and "Lasagne" has that link and opens the address "https://example.com/lasagne"
- **AND** once "Risotto" is changed to the name "Risotto" with the link "example.org/risotto", it has that link
- **AND** once "Risotto" is changed to that name with a link of blank space alone, it has no link and opens
  nothing
- **AND** a Meals screen opened afterwards at that meal place lists the same

#### Scenario: a change of the capitals of a meal's own name is kept, and another meal's name is refused

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", not selected, and "Risotto", selected,
  and "Lasagne" is changed through it to the name "LASAGNE" with no link
- **THEN** it is not refused, and the only one of the others is "LASAGNE"
- **AND** a change of "LASAGNE" to the name " risotto " is refused as a name already in use, naming "Risotto",
  and a change of "Risotto" to the name "lasagne" the same way, naming "LASAGNE"
- **AND** a Meals screen opened afterwards at that meal place lists "Risotto", selected, and "LASAGNE", not
  selected

#### Scenario: a change is refused for its name first and then for its link, and leaves the meal as it was

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne" with the link "example.com/lasagne" and
  "Risotto" with no link, and "Lasagne" is changed through it to a name of blank space alone with the link
  "focaccia rezept"
- **THEN** it is refused as a name that says nothing
- **AND** a change of "Lasagne" to the name "risotto" with that same link is refused as a name already in use,
  naming "Risotto"
- **AND** a change of "Lasagne" to the name "Lasagne verde" with that same link is refused as a link that is not
  a web address, and so is one to its own name with it
- **AND** the content at that meal place is byte-for-byte what it was before, and the screen lists "Lasagne"
  with the link "example.com/lasagne" and "Risotto"

#### Scenario: a change to the name and the link a meal has writes nothing and is not refused

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne" with the link "example.com/lasagne" and
  "Risotto" with no link; an empty name is added through it and refused; the place is then made so that it can
  be read from but not written to; and "Lasagne" is changed through it to the name " Lasagne " with the link
  " example.com/lasagne "
- **THEN** it is not refused
- **AND** a change of "Risotto" to the name "Risotto" with a link of blank space alone is not refused
- **AND** the screen lists both as before, and still tells a name that says nothing

#### Scenario: a change its place cannot take is refused as not kept, and the meal stays as it was

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne" and "Risotto", neither with a link, with
  "Risotto" selected; the place is then made so that it can be read from but not written to; and "Risotto" is
  changed through it to the name "Risotto verde" with the link "example.com/risotto"
- **THEN** it is refused as not kept
- **AND** the only selected one is still "Risotto", with no link, and the only one of the others "Lasagne"
- **AND** a Meals screen opened afterwards at that place gives back the same two groups

#### Scenario: a change of a meal a Meals screen does not list is refused as not kept and writes nothing

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", and "Risotto", which another Meals screen
  lists at another place, is changed through it to the name "Risotto verde" with no link
- **THEN** it is refused as not kept, and the screen lists "Lasagne" alone
- **AND** the content at that meal place is byte-for-byte what it was before
- **AND** once a run of bytes that is not what meals are written as stands at that place and the screen is shown
  again, a change of "Lasagne", as it was listed before, to the name "Lasagne verde" is refused as not kept,
  and those bytes still stand there

### Requirement: A Meals screen deletes a meal only once the deletion is confirmed

A Meals screen asked to delete a meal it lists SHALL change nothing but hold that meal awaiting deletion, in
place of any other, and asked about one it does not list SHALL leave none awaiting. A cancel SHALL leave none
awaiting and change nothing else, and the screen being shown again SHALL leave none awaiting.

A confirmed deletion SHALL leave none awaiting and SHALL take the meal out of both orders, every other meal
keeping its group and its place. It SHALL be kept at the meal place before the screen reports it kept. One the
place cannot keep SHALL be refused as not kept, and the meal SHALL stay in the group and at the place in it
where it was. A confirmation with nothing awaiting SHALL do nothing.

#### Scenario: asking to delete a meal changes nothing until it is confirmed, and a cancel changes nothing

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne" and "Risotto", with "Risotto" selected;
  the content at that place is read; and the screen is asked to delete "Risotto"
- **THEN** "Risotto" awaits deletion, and both groups are as they were
- **AND** asked to delete "Lasagne" next, "Lasagne" awaits deletion in its place
- **AND** once that is cancelled nothing awaits deletion, and a confirmation then does nothing
- **AND** asked to delete "Risotto" again and then shown again, nothing awaits deletion, and a confirmation then
  does nothing
- **AND** asked to delete "Risotto" again and then a meal that another Meals screen lists at another place,
  nothing awaits deletion, and a confirmation then does nothing
- **AND** both groups are as they were, and the content at that place is byte-for-byte what was read

#### Scenario: a confirmed deletion takes a meal out of both orders, and every other meal stays where it stood

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", "Risotto", "Ofengemüse" and "Pizza",
  added in that order, with "Pizza", "Lasagne" and "Risotto" selected in that order, and it is asked to delete
  "Lasagne" and the deletion is confirmed
- **THEN** it is not refused, and nothing awaits deletion
- **AND** the selected ones are "Pizza" and then "Risotto", and the only one of the others is "Ofengemüse"
- **AND** a Meals screen opened afterwards at that meal place gives back the same two groups
- **AND** once "Pizza" and "Risotto" are taken back, the others are "Risotto", "Ofengemüse" and then "Pizza"
- **AND** the name "Lasagne" with no link added then is not refused, and stands last of the others with an
  identity of its own, not the deleted one's
- **AND** once all four are deleted the same way the screen lists none, and one opened afterwards at that meal
  place lists none and says its meals are kept

#### Scenario: a deletion its place cannot keep is refused as not kept, and the meal stays where it was

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", "Risotto" and "Pizza", with "Pizza" and
  then "Lasagne" selected; the place is then made so that it can be read from but not written to; and the screen
  is asked to delete "Pizza" and the deletion is confirmed
- **THEN** it is refused as not kept, and nothing awaits deletion
- **AND** the selected ones are still "Pizza" and then "Lasagne", and the only one of the others "Risotto"
- **AND** a Meals screen opened afterwards at that place gives back the same two groups

## MODIFIED Requirements

### Requirement: What a Meals screen tells lasts until a field is edited, the next ask, the sheet closing or the screen being shown again

A Meals screen SHALL hold the refusal of the last add, change, confirmed deletion, selecting or taking back made
through it until a field of the meal sheet is told edited, until the next of those five that is kept or refused,
until the meal sheet is told closed, or until the screen is shown again, and SHALL then hold none; nothing else
SHALL end it, asking for a deletion or cancelling one included. An ask that is kept SHALL end it, and one that is
refused SHALL replace it.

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
