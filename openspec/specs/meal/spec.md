# meal Specification

## Purpose
Describes the meals a person cooks — each a name, with a link to its recipe if they add one — and the Meals
screen, where they add them, select the ones they mean to cook in the next days and take them back.

## Requirements

### Requirement: A meal is a name, a link if it has one, and an identity of its own

A meal SHALL be made from a typed name and a typed link, each with the blank space at both ends trimmed
first, and SHALL hold the name, the link where it says anything, an identity, and nothing else: no
ingredients, no steps and no date. The name and the link SHALL otherwise be kept exactly as typed, with no
limit on their length. Whether a name or a link says nothing SHALL be judged exactly as a commitment's name
is judged. The identity SHALL be given when the meal is made, SHALL never be derived from its name or its
link, and SHALL stay the same however often the meal is selected, taken back or read again.

#### Scenario: a meal added from a name and a link holds both as typed, with the blank space around them trimmed

- **WHEN** a Meals screen is opened at a meal place where nothing has been kept, and the name " Chili sin
  Carne " with the link " Example.com/chili " is added through it
- **THEN** the meal it lists has the name "Chili sin Carne" and the link "Example.com/chili"
- **AND** one added from the name "Ofengemüse" with an empty link has no link, and neither has one added
  from the name "Pizza" with a link of blank space alone
- **AND** one added from a name of the letter "a" a thousand times over has all thousand letters

#### Scenario: a meal keeps its identity when it is selected, taken back and read again

- **WHEN** the names "Lasagne" and "Risotto", each with no link, are added through a Meals screen, and
  "Risotto" is selected
- **THEN** the two meals have different identities, and "Risotto" has the identity it was listed with before
- **AND** it has that identity once it is taken back
- **AND** both have the same identities on a Meals screen opened afterwards at that meal place

### Requirement: A meal's link is a web address, opened with https:// in front where it names no scheme

Whether a meal's link reads as a web address SHALL be judged exactly as a present idea's link is. A link that
names http or https, in any mix of capitals and small letters, SHALL open exactly the address it says, and one
that names neither SHALL open that address with "https://" in front. What the meal holds SHALL stay as it was
typed either way. A meal with no link SHALL open nothing.

#### Scenario: a meal's link opens with https:// in front where it names neither http nor https, and stays as typed

- **WHEN** the name "Risotto" with the link "example.com/risotto" is added through a Meals screen
- **THEN** that meal has the link "example.com/risotto", and opens the address "https://example.com/risotto"
- **AND** one added with the link "HTTP://Example.com/chili?for=4#top" has that link, and opens that same
  address
- **AND** one added with the link "https://example.com/lasagne" opens that same address
- **AND** one added with no link opens nothing

### Requirement: A Meals screen adds a meal last in the whole list and not selected, and refuses one it cannot take

A Meals screen SHALL add a meal at the end of the whole list, after every meal it holds, selected or not, and
SHALL NOT select it. The meal SHALL be kept at the screen's meal place before the screen reports it kept.
Adding SHALL be refused, and nothing written: as a name that says nothing; as a name already in use where a
meal the screen holds, selected or not, has a name differing from it at most in the case of its letters, naming
that meal's name as it is held; as a link that is not a web address, where the link says something and does not
read as one; and as not kept where the meal place cannot be written, in which case nothing SHALL be held.
Where both the name and the link are refused, the refusal given SHALL be the name's.

#### Scenario: a meal added through a Meals screen stands last and not selected, and is there when it is opened again

- **WHEN** the names "Lasagne" with no link and "Risotto" with the link "example.com/risotto" are added
  through a Meals screen in that order, "Risotto" is selected, and the name "Pizza" with no link is added
- **THEN** no add is refused
- **AND** the others are "Lasagne" and then "Pizza", and "Risotto" alone is selected
- **AND** once "Risotto" is taken back, the others are "Lasagne", "Risotto" and then "Pizza"
- **AND** a Meals screen opened afterwards at that meal place lists the same, "Risotto" with its link

#### Scenario: an add is refused for a name that says nothing, a name in use or a link that is not a web address, and writes nothing

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", not selected, and "Risotto", selected,
  and a name of blank space alone with an empty link is added through it
- **THEN** it is refused as a name that says nothing
- **AND** the name " LASAGNE " is refused as a name already in use, naming "Lasagne", and the name "risotto"
  the same way, naming "Risotto"
- **AND** the name "Focaccia" with the link "focaccia rezept" is refused as a link that is not a web address,
  and so it is with the links "focaccia", "ftp://example.com" and "anna@example.com"
- **AND** the content at that meal place is byte-for-byte what it was before, and the screen lists "Lasagne"
  and "Risotto" alone
- **AND** the name "Lasagne verde" is not refused

#### Scenario: an add whose name and link are both refused is refused for its name

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", and an empty name with the link
  "focaccia rezept" is added through it
- **THEN** it is refused as a name that says nothing
- **AND** the name "lasagne" with that same link is refused as a name already in use, naming "Lasagne"

#### Scenario: a meal its place cannot take is refused as not kept and is not listed

- **WHEN** a Meals screen is opened at a meal place where nothing can be written — a path beneath an existing
  ordinary file — and the name "Lasagne" with no link is added through it
- **THEN** it is refused as not kept
- **AND** the screen lists no meal

### Requirement: Selecting a meal already selected, or taking back one that is not, asks for no change

Selecting and taking back SHALL be two acts, never one that turns the other way. Selecting a meal that is
already selected, taking back one that is not selected, and either of them for a meal the screen does not list
SHALL ask for no change: it SHALL write nothing, SHALL leave both groups as they were, SHALL NOT be refused,
and SHALL NOT end what the screen tells. A selecting or a taking back that the meal place cannot keep SHALL be
refused as not kept, and the meal SHALL stay in the group and at the place in it where it was.

#### Scenario: selecting a meal twice, or taking back one that is not selected, changes nothing and writes nothing

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", "Risotto" and "Pizza", with "Lasagne"
  and then "Risotto" selected; a name of blank space alone is added through it and refused; the content at that
  place is read; and "Lasagne", as it is listed, is selected again
- **THEN** it is not refused, and the selected ones are still "Lasagne" and then "Risotto"
- **AND** taking back "Pizza" is not refused, and "Pizza" is still the only one of the others
- **AND** selecting and taking back a meal that another Meals screen lists at another place are each not
  refused, and both groups are as they were
- **AND** the content at that meal place is byte-for-byte what was read
- **AND** the screen still tells a name that says nothing

#### Scenario: a selecting or a taking back that cannot be kept is refused as not kept, and the meal stays where it was

- **WHEN** a Meals screen is opened at a meal place holding "Lasagne", "Risotto" and "Pizza", with "Pizza" and
  then "Lasagne" selected; the place is then made so that it can be read from but not written to; and "Risotto"
  is selected through it
- **THEN** it is refused as not kept, and "Risotto" is still the only one of the others
- **AND** taking back "Pizza" is refused as not kept, and the selected ones are still "Pizza" and then
  "Lasagne"
- **AND** a Meals screen opened afterwards at that place gives back the same two groups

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

### Requirement: The app keeps meals at a place of its own

The app SHALL name the place meals are kept at: one file inside the directory belonging to this app within the
platform's application-support directory, the same place every time it is asked for, and never the caches
directory or the temporary directory. It SHALL be none of the places the record, the roster, the one-offs, the
birthday ticks, the happenings and the present ideas are kept at. A Meals screen opened where no meal has ever
been kept SHALL list none, SHALL say its meals are kept, and SHALL write nothing by being opened or shown.

#### Scenario: the meal place is a file of the app's own under Application Support, the same every time

- **WHEN** the place meals are kept at is asked for twice
- **THEN** the two are the same place
- **AND** it is one file inside a directory of this app's own within the platform's application-support
  directory, not inside the caches directory and not inside the temporary directory
- **AND** it is none of the places the record, the roster, the one-offs, the birthday ticks, the happenings and
  the present ideas are kept at

#### Scenario: a Meals screen opened where no meal has been kept lists none and writes nothing

- **WHEN** a Meals screen is opened at a meal place where nothing has ever been kept, and is then shown again
- **THEN** it lists no selected meal and no other, and says its meals are kept
- **AND** nothing stands at that meal place

### Requirement: A Meals screen that cannot read its meal place lists no meal, says so and adds none

A Meals screen whose meal place cannot be read SHALL list no meal, SHALL say that its meals are not kept, and
SHALL tell apart one cause, meals written by a later version of DayByDay, from every other. It MUST NOT write
over what is at the place or take it away, and MUST NOT list the part that could be read. Adding a meal through
it that nothing else refuses SHALL be refused as not kept. The condition SHALL last only until the screen is
shown again, since being shown reads the place afresh.

#### Scenario: a Meals screen that cannot read its meal place lists no meal and leaves the place as it was

- **WHEN** a run of bytes that is not what meals are written as is written at a meal place, a Meals screen is
  opened at it, and the name "Lasagne" with no link is added through it
- **THEN** it lists no meal and says its meals are not kept, for no cause it tells apart
- **AND** the add is refused as not kept
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a meal place written by a later version makes a Meals screen that says so

- **WHEN** meals written in a form one later than the form this app writes stand at a meal place, and a Meals
  screen is opened at it
- **THEN** it lists no meal and says its meals were written by a later version of DayByDay
- **AND** the name "Lasagne" added through it is refused as not kept
- **AND** the content at that place is byte-for-byte what it was before

#### Scenario: a Meals screen that could not read its meal place reads it again when it is shown

- **WHEN** a run of bytes that is not what meals are written as is written at a meal place; a Meals screen is
  opened at it; that content is replaced by "Lasagne" and "Risotto", with "Risotto" selected, as another Meals
  screen keeps them; and the first is shown again
- **THEN** its selected meal is "Risotto" and its other "Lasagne", and it says its meals are kept
- **AND** once that content is a run of such bytes again and the screen is shown again, it lists no meal and
  says its meals are not kept

### Requirement: Meals the app could not have kept are refused whole, and nothing in them is mended

What stands at a meal place SHALL be read as meals only where every meal in it could have been kept there: a
name that says something, a name and a link with no blank space at either end, a link that reads as a web
address, an identity that is one, no two meals with one identity, no two whose names differ at most in the case
of their letters, and, as the selected ones, only meals of the list and each once. Where anything in it is
otherwise, the place SHALL be one that cannot be read, and nothing in it SHALL be mended, dropped or guessed.

#### Scenario: meals that contradict themselves are refused whole and left as they were

- **WHEN** a meal place holds "Lasagne" and "Risotto" in the form this app writes, with the identity of a third
  meal among the selected ones, and a Meals screen is opened at it
- **THEN** it lists no meal and says its meals are not kept, for no cause it tells apart
- **AND** so it is where "Risotto" stands among the selected ones twice
- **AND** so it is where the second meal is named "LASAGNE", and where both meals have one identity
- **AND** so it is where the second meal's identity is not one, where its name is blank space alone or
  " Risotto ", and where its link is "focaccia rezept"
- **AND** the content at each place is byte-for-byte what it was before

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
