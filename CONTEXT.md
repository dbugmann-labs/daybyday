# CONTEXT

The project's shared vocabulary, and the principles that judge a product decision. Agents read
this so that spec wording, test names and issue titles all use the same words for the same
things. Maintained by the `grill` skill as domain understanding develops — add a term when you
catch yourself explaining it twice, one term per thing. Product definition began 2026-08-24; the
first domain terms were agreed on 2026-08-28 with `EPIC: Daily commitments` (#1).

## Process vocabulary

**Epic** — a body of work spanning several capabilities. A GitHub issue of type `Epic`, with no
anchor on disk; pure coordination.

**Feature** — one capability. A GitHub issue of type `Feature`, one-to-one with
`openspec/specs/<capability>/spec.md`. The **spec** lives forever; the **issue** closes when no
open Story remains under it and reopens when a new one is cut, so that `open` keeps one meaning
across all three levels. `docs/agents/issue-tracker.md` § *Closing the hierarchy*.

**Story** — one unit of implementable work. A GitHub issue of type `Task`, one-to-one with an
OpenSpec change, a branch and a pull request.

**Want** — one thing the owner has said the application should let them do, in their own
words, before anyone has agreed to build it. An entry in `docs/backlog.md`, written by
`/atlas idea`. A want is not a requirement: it is evidence of what was asked for, and it is
deliberately never paraphrased into spec wording, because the paraphrase is what a later grill
would have to argue against.

**Backlog** — `docs/backlog.md`, the wants and nothing else. Not a plan, not an order of work,
and not a place anything is implemented from. An entry leaves it only through a grooming pass.

**Grooming** — the pass `/atlas backlog` runs over the backlog: sweep for the commitments and
lifecycle verbs that have no want against them at all, cluster the wants by the capability they
would land in, propose a promotion, a merge, a split or a drop for each, grill the cluster you
take forward, and stop at G1. The sweep comes first and is the only step in the process that
asks what is *missing* rather than whether what is present is coherent. It is a stop, not a gate — no marker, no CI check,
no G-number — and it adds exactly one stop in front of Stage 1 rather than a stage of its own.

**Grill** — the interview that settles a thing's edges before anything is written down as a
requirement. It runs twice, both times held by the conductor: over a cluster at Stage 1, and
over one Story at the top of Stage 4, where it closes by writing `grill.md` into the change
folder. It is not a stage and not a gate. `docs/process.md` § *The two grills*.

**Round** — one pass of a grill: the whole frontier asked at once through `AskUserQuestion`, each
question carrying the answer it recommends as its first option, then the frontier recomputed from
what comes back. A grill is rounds until
the frontier is empty. It is one of the three shapes the conductor prints, and the only one that
asks for answers rather than a decision. ADR-1012.

**Residual round** — the question that only becomes visible while the delta is being written,
raised by `spec-author` in `design.md` under `## Questions for you` and relayed as a stop. Named
for what it is: the leftover after the grill, not the grill itself.

**Layout round** — the last round of a Story grill whose diff reaches the shell: which of the
`designer`'s options the screen takes, asked from a **mockup** once `grill.md` exists, and
recorded there under `## Layout` with the option's wireframe. A change confined to one control
has none. ADR-1057.

**Mockup** — the drawing a screen is chosen from before it is built: two or three layouts as
phone screens in light and dark, on the seam's real strings and example figures marked as such,
drawn by `designer` and published as an artifact. A decision aid and never a requirement; the
repo keeps only the wireframe of the option chosen, in `grill.md` and in `design.md` § *What the
shell draws*. Agreed 2026-09-16, after the look-back page (#272) was first judged from its walk
pictures at G7 and sent back. ADR-1057.

**Change** — OpenSpec's unit of work: the folder `openspec/changes/<change-id>/` holding a
proposal, delta specs, a design and a task list, plus the `grill.md` the grill left. One change
is one Story.

**Delta spec** — the part of a change describing only what is changing, as `ADDED`, `MODIFIED`
or `REMOVED` requirements, rather than restating a whole spec.

**Capability** — a domain grouping of behaviour, one directory under `openspec/specs/`.

**Scenario** — a concrete Given/When/Then example proving a requirement. Each maps to exactly one
acceptance test of the same name. ADR-0005.

**Seam** — the public boundary a test observes behaviour at. Named in a change's `design.md`
before any test is written.

**G4** — the spec-approval gate. Nothing is implemented before it. `docs/process.md` §4.

**Editorial Story** — a Story whose delta carries every requirement in full and changes no
behaviour, no test and no scenario title, and which names no seam; the lane for condensing a
capability spec, because rule 2 and CI check 2 leave no other. Requirements arrive as MODIFIED,
except where one splits because it cannot reach the prose budget, which is REMOVED plus ADDED and
moves no scenario. Runs the ordinary pipeline and its gates. ADR-1047.

**Budget** — the line or word ceiling an artifact is written to: `proposal.md` 60 lines, `design.md`
150, `tasks.md` one line per scenario plus 80, a requirement's prose 40–150 normative words. Told to
`spec-author` by `openspec/config.yaml`, enforced by `reviewer` at G7, warned about by
`pnpm run check:budgets`. ADR-1047.

**Pruning Story** — a Story that drops scenarios another scenario under the same requirement
already asserts, deletes exactly their tests and adds none; it changes no behaviour and keeps its
seam. Unlike an *editorial Story*, its tests change. A scenario cannot leave a requirement whose
heading is kept, so each requirement that loses one is REMOVED and ADDED under a new heading. What
may be dropped is ADR-1047's to say. Runs the ordinary pipeline and its gates.

**Covering Story** — a Story that gives each **uncovered rule** of a capability that already ships a
scenario of its own, one scenario per rule, and adds the test named for it; it names the seam those
tests attach at and carries every requirement it touches in full. A rule is **covered** when some
scenario would fail were the rule broken — not when a scenario merely visits the case — and a
sentence that only defers to another requirement is covered when its target is. Its tests are
accepted green on arrival. Where one is red, the code breaks a rule that already ships, and the
Story fixes exactly that and nothing else. It may reword a rule it covers as little as keeps the
rule true, and each rewording is shown before and after. A rule nothing can prove — one the compiler
enforces, or an absence no WHEN/THEN can assert — keeps its place in the spec and is recorded under
*Known gaps*. The third lane beside the *editorial* and *pruning* Story. ADR-1047. Agreed
2026-09-12 at the seventh grooming pass and bounded 2026-09-13 at the grill of
`cover-schedule-rules` (#221).

**Amended 2026-09-13**, at the grill of `cover-commitment-rules` (#224). A covering Story also
strengthens, in place and under its title, a shipped test that asserts less than its scenario, since
a rule whose only test cannot fail is not covered. Where a test was shown to survive a mutant, its
rewrite is proven by that mutation reddening it. Where no test can observe a rule from outside, the
Story may add one internal, test-only seam rather than record the rule as a gap. And it may correct a
scenario title already recorded false, which moves the requirement holding it by REMOVED plus ADDED.

## Product principles

The rules a want is judged against. These are not backlog entries — they are what decides
whether one is any good, which is why they live here rather than in `docs/backlog.md`. The
first four were agreed 2026-08-28 with `EPIC: Daily commitments` (#1); each later one says when.

**Nothing congratulates you.** No streaks, no gamification, no celebration of a run of good
days. A row that has been ticked just goes quiet. This is not a stylistic preference: streaks
are the mechanic the owner abandoned other apps over, because breaking one is a reason to stop
using the app, and a product built on the durability of a record cannot afford that.

**Five percent of seven things, not all of one.** A thin version of every commitment beats a
deep version of a single one. A want that deepens something already thin is worth less than a
want that makes a new thing possible at all, and a Feature that proposes to do one thing
thoroughly is usually the wrong slice.

**An iPhone, in your hand.** Every one of the five daily visits happens with a phone in hand,
never at a laptop. A want whose interaction only makes sense on a large screen is not this
product's want. ADR-1001.

**Restore, not sync.** History survives moving to a new phone. Live synchronisation between two
devices is out of scope, and saying so is what keeps it out.

**Entered where you stand.** Every daily entry is made on the day screen, in the row, with as
little interaction as the value allows: a tick is one tap, a number is a few, a sentence is typed
there and not somewhere else. A want that puts a second screen into the daily visit is judged
against this and usually loses; a screen for *looking* is not a daily visit and is not what this
rules out. Agreed 2026-09-02 at the first grooming pass, from a want that turned out to be a rule
rather than a thing to build — "little interaction needed (e.g. just multiple buttons to add
things each day, without much navigation)".

## Domain vocabulary

**Commitment** — something you have decided you owe yourself on a recurring rhythm: the gym,
the monthly finances, watering the plants. It is defined once and recurs indefinitely. It is
deliberately not a *task*, which is completed once and then gone; not a *habit*, which fits
supplements but not finances; and not an *area*, a word tried first and dropped because it was
covering three unlike behaviours at once. It is made of four things and no others: a name, the
schedule it runs on, the day it is kept from, and the **kind** of record its days take. From that
day onwards it is due exactly when its schedule is, and it adds nothing of its own to that answer.
It carries no identifier: two commitments alike in all four are the same commitment, and telling
apart two a person deliberately kept separate is a property of whatever stores them, not of the
commitment.

**Amended 2026-09-06**, at the Feature grill that reopened `FEAT: record` (#53): the kind is the
fourth part, and until then there were three. ADR-1023 had refused a fourth part for *kept until*
because a tick embeds the whole commitment by value, so a part that changes re-keys every tick
already recorded. The kind does not change once a commitment is defined — changing it is what
changing a commitment is (B-014), not this — and every commitment defined before the kind existed
is of the plain kind, a tick, so nothing already recorded is re-keyed and nothing already kept reads
back differently. Where the kind lives was the one question this grill and the commitment's
lifecycle (B-029, a category) had in common, and it is answered here for both.

**Amended 2026-09-14**, at the Feature grill of B-049: the *task* a commitment was defined against
has a name, **one-off**, and one thing said of it above is no longer true of the thing built — it
is not gone once done. It stands on the day it was ticked, for good.

**Commitment name** — the words a person gave a commitment, and the only part of one that is
not a rule. It has to say something: a name that is empty, or made only of blank space, names
nothing and is refused, the same refusal that stops 30 February being a calendar date. Anything
else is a name — there is no length limit, no restricted script and no reserved word, because
the name is the owner's own words rather than the system's.

**Kept from** — the day a person began keeping a commitment, and the day from which it can be
owed: before it the commitment is not due, whatever its schedule says. It is what stops a
commitment written down today reading as missed on every matching day since 1583, because an
unticked due day is what a miss looks like. It is deliberately not the day the commitment was
entered into the app — someone who has kept the gym since June says June — and it is a floor
rather than a rhythm: it need not be a day the schedule is due on, and it does not move the
schedule to begin there. Distinct from a **start date**, which an every-N-days schedule carries
for a different job; a commitment can hold both, and they can disagree. A change naming a different
day kept from moves an every-N-days start date to that day; any other change leaves it where it
was. ADR-1013.

**Kept until** — the last day a commitment was kept: the other end of the window ADR-1013 opened and
deliberately left half-open. A commitment kept from one day and kept until another was kept on every
date from the first through the second, that second day included, and on no date after it. It is
inclusive because the day a person stops is a day they have already lived — a tick made that morning
has to stay visible on the day it was made, and only the next day is clear.

It is held by the **roster** and never by the commitment, which stays three things. A fourth part
would change a commitment's identity the moment it was stopped, and a tick embeds the whole
commitment by value — so every tick already recorded would be orphaned and the history would read
empty for that commitment on every day it was ever kept. Held one level up, stopping costs the
record nothing and every past day answers exactly as it did. A day once given does not move while
the commitment stays stopped: a commitment already stopped is not stopped again. What clears it is
the person **taking the commitment up again** — offering the roster the same commitment, which puts
it back in the place it was taken on in with its history intact, at the price of the days between
reading as kept once more. **Retiring** is the verb the code uses and **stopping keeping** is the
verb a person uses; they are one act, and the day it names is this one.
ADR-1023, agreed 2026-09-03 at the grill of `add-roster-retirement` (#102).

**Amended 2026-09-07**, at the grill of `add-roster-removal` (#145). The day is still inclusive and
still the roster's to judge, but the day a **commitments screen** hands when a person stops a
commitment is now the day *before* the one the screen was handed, so that the row leaves that day's
screen at once rather than lingering as though the stop had failed. The price, taken knowingly: a
tick made in the morning on a commitment stopped that afternoon is not drawn that day, though the
record stands and the row returns if the commitment is taken up again. A commitment defined and
stopped on the same day is one kept on no day at all, which the roster already accepts. ADR-1023 is
amended in place.

**Amended 2026-09-23**, at the grill of `stop-and-resume-as-eras` (#306), which takes the price
above back for the day that paid it. A stop made on a day that already holds a record of the
commitment — a tick, a number, a note or a total's addition — is kept until that day and not the day before, so what
was entered that morning stays drawn; a stop on a day holding nothing still leaves the screen at
once. The day, once given, does not move: taking the record away afterwards leaves it where it is.
And a resume no longer clears the day: it begins a new **era**, so the days between stay a **gap**
rather than reading as kept once more.

**Amended 2026-09-21**, at the G1 of the tenth grooming pass, which reopened `FEAT: commitment` (#26)
for B-058 and B-057. **A commitment is to have an identity of its own.** Two commitments are two
however alike their parts, one commitment stays itself through a rename or a rhythm change, and
its **eras** and every record against it hang off that identity rather than off its value. What a
roster refuses is then a **name** already in use by a commitment it keeps or has stopped, not a
value it already holds. The paragraph above says what shipped; the Stories under #26 say when each
sentence of it turns, and ADR-1023, 1030, 1035 and 1055 are amended in place as they do.

**Identity** — the part of a **commitment** that makes it that commitment and not another: given
when it is first defined, never derived from its other parts, never changed and never shown to a
person. Two commitments are the same commitment exactly when their identities are the same,
however alike or unalike their names, rhythms, days kept from and kinds; two defined separately are
two however alike every part is. A **roster** holds it, a **record** keys on it, and a **look-back**
reads a chain off it. Written 2026-09-22, while writing the delta of `give-a-commitment-an-identity`
(#303).

**Era** — one stretch of a commitment's life, on one rhythm and with one range or target, running
from a day it is **kept from** until the day before the next era begins. A commitment has one era
when it is defined and another whenever its rhythm, its range, its target or an interval's count
begins again; the roster holds each era as an entry carrying the commitment's **identity**, newest
first. The day a commitment is kept from is its earliest era's, the rhythm it runs on is its
newest era's, and its name and its kind reach every era alike. A **stop** and a **resume** are not
era boundaries here; #306 is where that is decided. Written 2026-09-22, while writing the delta of
`give-a-commitment-an-identity` (#303).

**Amended 2026-09-23**, at the grill of `stop-and-resume-as-eras` (#306), which decides it. A
**stop** ends the newest era on the day it is **kept until**, and a **resume** begins a new era
on the day it is made — never a day picked, and on the rhythm, range and target the stopped era
had; an interval's count begins again that day. The days between are a **gap**. An era a stop
would leave holding no day collapses, and the older era is the one stopped; a commitment whose only
era holds no day takes the resumed era as its first, and is kept from the day of the resume. A
resume on the day of the stop leaves no gap, and the two eras, being alike, are one again.

**Gap** — the days between the day a stopped **era** was kept until and the day the next era was
kept from. A commitment owes nothing on them and has no row on them, and a **look-back** counts
nothing there and draws them as it draws any day that is not due — a week wholly inside a gap is
still said, owing nothing, as a month with no due day is. A record already standing on a gap day
stays in the store and is shown nowhere. Pausing is a stop followed by a resume, and the gap is the
pause. Agreed 2026-09-23 at the grill of `stop-and-resume-as-eras` (#306).

**Amended 2026-12-28**, at the grill of `add-month-calendar` (#450). A **month calendar** does tell a gap
day from one that is not due: neither carries a mark, but the gap day's number is faded, as every day
the look-back does not count is.

**Days away** — a span of dates a person says, for commitments they pick, on which those
commitments owe nothing: a holiday said before it starts, or a sick week said after it, where
nothing is recorded on its days. Each commitment picked takes a **gap** over the span, stopped on
its first day and resumed the day after its last, so it means everything a gap means — no row, a
**weekly quota** owing for the days it keeps, an every-N-days count beginning again on the day
back — and it is the one way a stop and a resume are said for a day other than the one they are
made on. Either end can be moved and the span can be taken away, while no day it would give back
holds a record. A stopped commitment is not offered, and a commitment one of whose **shifts** has a
day inside the span is refused until the shift is undone. **One-offs**, **birthdays** and
**happenings** are not commitments and show on days away as on any other. Agreed 2026-10-11 at the
twenty-sixth grooming pass's Feature grill, for B-080.

**Amended 2026-10-12**, at the grill of `say-days-away` (#401). Days away are remembered as one
thing — a span over the commitments picked, with an optional name — listed on the **commitments
screen** until its last day passes and kept after it, so a copy carries it and the **day screen**
says on each of its days that the day is away, by the span's name or "Away". Each commitment picked
is kept until the day before the span's first day, not stopped on it. A stop or a delete for good
takes a commitment out of its spans, and a span left with none goes; a change to a commitment's
rhythm keeps them. Removing a span before it starts leaves every commitment as though it had never
been said.

**Amended 2026-10-13**, at the grill of `change-days-away` (#402). Days away can be said over days
already gone, however far back, and every span is listed — those not over earliest first, then the
past ones latest first — rather than only until its last day passes. Its days, its name and the
commitments picked can all be changed, and any span can be removed, begun or over; removing one
always leaves every commitment as though it had never been said, so its past days are owed again
and open to a record after the fact. Saying or changing a span is refused, naming the commitment
and the day, while it would put under days away a day already holding a record of a commitment
picked — save a first day that is today, which keeps that commitment through it as before. A
commitment changed while away keeps its new rhythm from the day back, wherever the day back moves.
A stop made once a span has begun no longer takes the commitment out of it: the span keeps it and
remembers that stop, and every stop and take-up of it made since or that the span's days come to
cover, wherever the span later moves, so removing, unticking or moving the span, in any order, never
makes it owe a day between a stop and its take-up, and a span moved back gives back what a move took.
A commitment taken up again while away is taken up on the day back, as a change made while away is,
and moves with it either way, but never to a day no later than the day after its stop: there it
keeps the day back it was taken up for. Settled at G7 the same day, and made one model at the next.

**Amended 2026-10-15**, at the eighth G7 of `change-days-away` (#402). Days away no longer take a
**gap**. A commitment's own life — its **eras**, stops and resumes as they were made — stays whole,
and days away are laid over it, hiding the days they cover, so saying, moving or removing them never
changes a commitment's eras and removing them gives back exactly the days they hid. A hidden day
still means what a gap day means — no row, a **weekly quota** owing only for the days left, an
every-N-days count beginning again on the day back — but days away are no longer how a stop and a
resume are said. A change, a stop or a resume made while away holds from the day it was made,
hidden until the day back, and nothing is remembered on the span. A day holding a record is never
hidden: its row shows under days away, and the day is away again once the record is taken back.
This replaces the gap of the first paragraph, "kept until the day before the span's first day" and
"keeps that commitment through it" of the amendments above, and the remembering of the last one.

**Amended 2026-10-15 again**, at the ninth G7 of `change-days-away` (#402). Moving days away never
takes a commitment out of them, stopped or not: a stopped one stays picked until it is unticked, and
the days after its stop owe nothing either way. Because days away said over past days begin an
every-N-days count again on another day, saying, moving or removing them is refused, naming the
commitment and the day, where a day already recorded on would fall off that count, as a change of
rhythm is — so removing days away can be refused.

**Resume** — the person's word, and the stopped row's swipe label, for **taking a stopped commitment
up again**, which is what the specs call it; the two name one act. A resume is made on the day it is
made and asks for nothing, and it begins a new **era** there unless no day would lie between it and
the stop, when it undoes the stop instead. A roster offered a stopped commitment again as itself,
with no day, does that same undo. Written 2026-09-23, while writing the delta of
`stop-and-resume-as-eras` (#306).

**Fold** — the one-time reading of a roster kept in the form before identities into commitments
with eras, done when the app first opens it after the upgrade and never again. What chains —
a removed entry of the same name and kind-sort kept until the day before the next's day kept
from, the nearest in the roster's order winning — folds as an era under the commitment in front
of it; a removed entry that nothing kept or stopped resembles by name and kind-sort is erased
with every record against it; one that resembles a kept or stopped commitment but does not
chain becomes a stopped commitment of its own. It is silent, it invents no name, and two
commitments it leaves with one name are the person's to tidy. Agreed 2026-09-22 at the grill of
`give-a-commitment-an-identity` (#303), on the Feature grill's answers of the day before.

**Collapse** — what becomes of an **era** that would hold no day: it is not one, and the roster
does not keep it. Whatever began it — a rhythm, a range or a target — an era replaced
on the day it began leaves nothing behind, and where the eras
either side of it are alike they are one era again, as though the change had never been made. A
commitment changed back on the day it was changed is the commitment it was that morning. A roster
already holding such an era, or two eras holding the same days, is mended silently whenever it is
read, the newer era keeping the days. Agreed 2026-09-23 at the grill of
`collapse-a-same-day-rhythm-change` (#305).

**Removed** — a commitment a person has got rid of for good: the roster still holds it, in the place
it was taken on in and with the day it was **kept until**, but it is shown in neither of the
**commitments screen**'s lists and is owed on no day after that one. It is the third state a roster
holds a commitment in, beside kept and stopped, and it differs from stopped in exactly one thing: it
has left the screen. Every past day up to the day it was kept until draws it exactly as a stopped
one is drawn, and every record against it stands, because the record is what the product exists to
keep and a removal is a fact about the roster and not about what was done. It is deliberately not
dropped from the roster: a roster that forgot it would lose those past rows, and would read as
holding nothing once the last one went, which is the moment **day one** is written. A removed kept
commitment is kept until the day before the screen was handed, as a stopped one now is; a removed
stopped one keeps the day it already had. Offering the roster the same commitment again takes it up
again, in its old place and with its history — the one way back, and since no list shows it, it is
reached by defining the commitment again exactly. **Removing** is the roster's verb and the spec's;
what the person reads is the **app shell**'s. Agreed 2026-09-07 at the grill of
`add-roster-removal` (#145).

**Amended 2026-09-09**, at the grill of `add-commitment-editing` (#148). The state now also holds a
commitment the roster **superseded** — one whose rhythm a person changed — and not only one they got
rid of. Everything the state means is unchanged and is exactly what supersession needs: the roster
keeps it in the place it was taken on in, with the day it was kept until; every past day draws it as
it always did; every record against it stands; and it shows in neither of the **commitments
screen**'s lists. What is widened is the word, which no longer covers one act only. The person
performs one of those acts and not the other, which is why **changing** is a verb of its own below
and why the app shell says nothing about removal when someone changes a commitment. Defining a
superseded commitment again exactly still takes it up again, in its old place and with its history —
the shipped way back, applied unchanged, and the honest answer to a person who has decided their old
rhythm was the right one.

**Amended 2026-09-21**, at the G1 that reopened `FEAT: commitment` (#26) for B-058 and B-057: **the
state is retired.** A roster is to hold a commitment in two states, kept and stopped, and a
commitment a person is done with is **deleted** rather than removed. Eras no longer need this
state either, because under an identity they are the one commitment's own history and not
removed commitments the roster happens to hold. Pausing is stopping and then resuming, and the
way back that this entry describes — defining the commitment again exactly — goes with the state.
The roster on the phone is folded once at the upgrade: entries this state holds that are eras of
something fold under it; those nothing kept or stopped resembles are erased with their records;
the rest become stopped. Until the Stories land, everything above is still what the app does.

**Amended 2026-09-22**, while writing the delta of `give-a-commitment-an-identity` (#303). The
state itself ships unchanged in that Story, but its **way back closes there**: defining a
commitment again exactly mints an **identity** of its own and so never finds the removed one, which
is unreachable from that Story until #304 replaces removal with deletion. The name a removed
commitment carries also stops standing against anything, so it can be used again at once.

**Amended 2026-09-23**, at the grill of `delete-a-commitment-for-good` (#304). What the state
still holds when that Story reaches the phone — commitments removed after the fold — is erased with
every record against it, as a deleted commitment is, because each was already confirmed by typing
its name back. A roster that erasure empties stays empty, as one emptied by deletion does.

**Deleted** — a commitment taken out for good, with everything it ever recorded: every era, its
place and category on the roster, and every tick, number, note and total against any of its eras,
all gone from the phone's stores in one act. Nothing holds it afterwards — no list, no past day,
no **look-back** — and nothing is the way back: the copy in Files follows every kept change, so
the next copy no longer holds it either. It is the one act in the product that makes a record
unrecoverable on the phone, which is why it is confirmed the way removal was, by typing the name
back, and why the sheet says the copy follows. It is a person's choice to lose a history, not the
app losing one, so *restore, not sync* is not failed. A roster emptied by deletion stays empty:
**day one** is not written back over a deliberate act. Distinct from **stopped**, which keeps
every day and is the way to pause; the **one-off**, removed outright since it shipped, is the
precedent. Agreed 2026-09-21 at the G1 that reopened `FEAT: commitment` (#26) for B-057.

**Amended 2026-09-23**, at the grill of `delete-a-commitment-for-good` (#304). The mark that a
roster was emptied on purpose travels in the copy, so restoring a copy of an emptied roster leaves
it empty and only a fresh install is given **day one**. Copies made on request are the person's and
a deletion does not reach them; the sheet promises only that the copy in Files follows.

**Emptied** — a roster that deleting has left holding no commitment, or that reading a stored
roster's removed commitments as deleted has left holding none. It holds nothing and is still not a
roster given nothing, which is the whole of the mark: **day one** is written only into a roster
holding nothing at all, so it is never written into an emptied one. The mark is part of the roster's
own form, so a copy carries it and a restore gives it back. Given a commitment, an emptied roster is
simply a roster holding that one. Settled 2026-09-23 while writing the delta of
`delete-a-commitment-for-good` (#304); ADR-1060.

**Changing a commitment** — giving one a different name, a different rhythm, or a different day it
is **kept from**, without losing what has been recorded against it. It is the person's verb, and it
covers three acts that the model carries in two different ways, because what a person means by
"change" is not one thing.

A **name** is not a rule: nothing is due or not due because of it, so a rename reaches the whole
history. Every record already made is rewritten to carry the new name, every one of them still forms,
and every past day redraws under the name the person now uses. Two rows for one commitment in a
week's view is what the alternative costs, and it is not a price worth paying to be literal about
what a screen said last month.

A **rhythm** is a rule, and changing it does not reach the past: the new rhythm decides today onward
and every day already lived answers exactly as it did. That is ADR-1013's promise, and a history
that rewrites itself is the one thing this product must not do. The roster carries it by
**superseding**.

The **kept-from day** is the exception, and it is one deliberately. It is neither a rule nor a label
but a claim about a person's own history — "I have kept this since June" — so correcting it corrects
the whole of that history rather than starting a new one. On a weekday set, a day of the month and a
weekly quota, moving it earlier widens the window and the days it opens become due as they always
should have been. On **every N days** it does more than widen: the kept-from day is that rhythm's
**start date**, so the grid moves with the day and the commitment lands on a different set of dates
than it did. Either way the same refusal applies — a change is refused where any day the commitment
has a record on is a day it would no longer be due on, whichever direction the day moved, because a
change that hides a day someone recorded against is not a correction. Superseding cannot serve here
at all — the new commitment would be kept from today and the June days would stay not-due, so the
likeliest reason anyone touches this field would achieve nothing.

A change is refused when it would produce a commitment the roster already holds, kept, stopped or
removed. Merging two histories is irreversible and throws away the fact that they were deliberately
kept apart; reaching a removed commitment's history through a spelling correction is too large a
thing to happen invisibly, and the way back stays the deliberate one. A **stopped** commitment can
only be renamed, because the other two parts decide dueness and it has no days left to decide.
Agreed 2026-09-09 at the grill of `add-commitment-editing` (#148).

**Superseding** — the roster's verb for what changing a rhythm does to the old commitment: it is
kept until the day before the one the screen was handed, marked **removed**, and the new commitment
is taken on in the place the old one held. It is the roster's act and never the commitment's, for
ADR-1023's reason reaching a third part — a record embeds the whole commitment by value, so a part
a person can change would orphan everything recorded against it the moment they changed it. Nothing
is re-keyed here: each past day answers against the value it was written against, because that value
is still in the roster. *Amended 2026-09-15, at the ninth grooming pass:* a changed **range** or
**target** supersedes too, exactly as a changed rhythm does — a range is part of what a commitment
is, and carrying records over under a narrower range would refuse them while a raised target would
silently un-keep past days. The kind itself still never changes.

The roster records **no link** between the superseded commitment and the one that replaced it.
Nothing reads one, and a surface with no reader is not a requirement. The cost is named rather than
hidden: one commitment's record across a change cannot be read as a single run, and once records
exist against both values that link cannot be reconstructed. The day the person changes on is the
new commitment's first, not the old one's last — the same choice #145 made for stopping, and the
same price: a record made that morning under the old rhythm is not drawn that day, though it stands.
Agreed 2026-09-09 at the grill of `add-commitment-editing` (#148).

**Corrected 2026-09-22**, while writing `give-a-commitment-an-identity` (#303)'s delta: an era now
carries the same **identity** as the commitment in front of it, so the roster does hold a link
after all, and a **look-back** reads the chain off it — "nothing reads one" no longer holds. The
rest of this entry stands.

**Corrected 2026-09-23**, while writing `collapse-a-same-day-rhythm-change` (#305)'s delta. A record
made that morning under the old rhythm no longer stands undrawn: since #303 a change that would leave
a recorded day not due is refused, and that one is, so untick-then-change is the way through. An era
replaced on the day it began is not kept at all — **Collapse**.

**Shift** — putting one **due** day of a commitment on another day that is not due, because the
commitment slipped: gym on Monday done on Tuesday. The day it came from stops being due and its
**row** says where the day went, offering no tick; the day it lands on is due, and is counted due in
a look-back in its place. It belongs to the shapes with named days — a weekday set, a day of the
month, every N days — and never to a **weekly quota**, every day of which is already due. A weekday
set or a day of the month is shifted to a day that is not one of its days, either in the same
**week** or between its own due days either side — so a Friday slipped to the Monday after — and
the rest of its rhythm is unchanged; an every-N-days day is shifted to a day between the due days
either side of it, and its count runs on from there. No shift lands on or leaves a day **days away**
hide, and an every-N-days one does not cross them either. It is made
from the row of the day being shifted, so a day already past is reached by paging back to it; a
ticked day is refused, and a shifted day may be shifted again, to its own date included. Not a
**move** — that word already means reordering a roster and paging a day view. Agreed 2026-10-06 at
the twenty-fifth grooming pass's Feature grill, for B-054; the reach past the week agreed
2026-10-23, for B-087.

**Amended 2026-10-07**, while writing the delta of `shift-a-due-day` (#392). A shift is part of the
commitment, carried by every era of it alike, and the day it lands on is due whichever era holds it
(ADR-1066). A stopped commitment's days shift as a kept one's do, within the era holding them. Any
record on the day refuses it, a total short of its target included, and a change of rhythm, day kept
from, range or target, and a stop, are refused while a shift has either day after today.

**Amended 2026-12-28**, while writing the delta of `wait-for-an-interval-day` (#446). A shift is one **a
person made** or one **a keeping made**: keeping a **waiting day** moves its due day to today, and the
roster holds which of the two each shift is, because unticking takes back a keeping's and leaves a
person's. A keeping's may take a due day on from the day a person's put it on; both then stand, the day
between them is not due, and its row says "to". Where today is the very day the person's had left, the due
day comes back to it: today is due and says "from", and the day it had been shifted to says "to". Once
something stands on a keeping's shift — a later era, and on every N days a later shift or record — unticking
leaves it and it is a person's from then on.

**Amended 2026-12-28**, while writing the delta of `read-a-day-in-the-calendar` (#451). A **look-back** says a
shift in one place: the **read-out** of the day it left, "to Wed 16 Dec", and of the day it landed on,
"from Tue 15 Dec". Its lines, counts, outcomes and graphs still say none.

**Amended 2027-01-01**, while writing the delta of `mark-a-moved-day` (#491). A look-back says a shift in a second
place, with no tap: on the day a shift took a due day from, the **month calendar** says which way that due day
**went**, **later** or **earlier**, and so does the **week screen**. Where a keeping took it on again, both days it left
say so. The day it landed on says it only in its read-out, as before.

**Free day** — a day a **shift** may put a due day on. For a weekday set or a day of the month, a
day held by the same **era**, that the era's rhythm is not due on and that no other shift has put a
due day on, lying in that due day's Monday-to-Sunday week or between the days its rhythm is due on
either side of it — those days, never where a shift moved one — whatever **days away** lie in
between; a day a shift already put there has the free days of the day it came from, and that day
too, but only where an era holding it is due on it by its rhythm, so undoing a shift never leaves
its due day on neither day. Otherwise a gap day, a day before the day kept from and a
day another era holds are never free. The day screen offers a row's free days, and only those. For
every N days, a day after the due day before it and before the one after it, held by the same era,
and never a day another shift took a due day from or put one on; a day a shift already put there has
the free days of the day it came from, that day included. No every-N-days day is free while anything
stands after the due day — a later shift, a later era, or a record on a later day — so a shift fixes
the latest slip and undoes nothing. Written 2026-10-07, while writing the delta of `shift-a-due-day`
(#392); the day it came from narrowed 2026-10-08, at its G7; every N days added 2026-10-08, while
writing the delta of `shift-an-interval-day` (#393); past the week for a weekday set or a day of the
month 2026-10-23, while writing the delta of `shift-a-day-across-weeks` (#433).

**Category** — the word a person put a commitment under: *supplements*, *sport*, whatever they
type. It is the owner's own word and never one the app names — no fixed menu holds the day-one
week, and the same argument that makes a **commitment name** the owner's rather than the system's
makes this one theirs too. A commitment has at most one, and having none is an ordinary state
rather than a gap: four lines of the day-one week are neither a supplement nor a habit. It is
judged for saying something and for nothing else, exactly as a name is — but unlike a name it is
optional, so a category of nothing but blank space is not refused, it *is* no category, and
emptying it is how one is taken off.

It is held by the **roster**, against each commitment, and never by the commitment, which stays
four things. This is ADR-1023's argument reaching a second part: a tick embeds the whole
commitment by value, so a fifth part a person can change would orphan every tick already
recorded the moment they changed it. ADR-1030 let the **kind** be a fourth part only because a
kind never changes — changing it is what changing a commitment is — and a category is the
opposite, a label a person is expected to move.

There is no list of categories anywhere. The categories that exist are exactly the words the
roster's commitments carry, which is why a commitments screen can **offer the ones in use** and
why a word whose last commitment lets it go simply stops existing. Offering them is not
decoration: a phone autocapitalises, so *Supplements* typed once and *supplements* the next time
would otherwise become two groups, silently — and the alternative, folding case when matching,
would have the app choose which of a person's spellings a heading shows. Agreed 2026-09-08 at
the grill of `add-commitment-category` (#147).

**Amended 2026-12-29**, at the grill of `fold-a-finished-group` (#453) and while writing its delta. The
rows a day view draws under one category are a **group**, and a group is **finished** when nothing is left
to do in any of its rows: each is kept, declined, moved to another day, or of a weekly goal already
reached. An open tick, a number or a note not entered, a total short of its target and a waiting row are
left to do. A finished group of today can be **folded** into one line, its category with a check, and
unfolded again by a tap; one that is not folded stands **open**. The **day screen** folds every finished
group of today when the app is opened, which is a launch or a coming back after the app was really left:
the Control Centre and a glance at a notification are neither, and nothing folds while a sheet or a
question is open. A group finished while a person ticks stays open until then, and one with something left
to do again stands open. Only today folds; rows under no category, birthdays, one-offs and happenings never
do. What is folded is kept nowhere, and it goes by the word: a category given another word is another group.

**Roster** — the commitments a person keeps, held as one ordered set: every commitment that has been
taken on, in the order it was taken on, and never two of the same one. It is the answer to "what do
I keep", the thing a day is drawn from, and the thing a commitment is eventually retired out of. It
is a **value**, like a history and unlike a store — but unlike a history it is not the same whatever
order things arrived in: two rosters holding the same commitments in the same order are the same
roster, and two holding them in a different order are not, because the order is one of the things a
roster holds.

It **refuses a commitment it already holds**, and says so rather than quietly doing nothing. A
commitment carries no identifier, so two alike in name, schedule and the day they are kept from are
the same commitment, and a roster holding both could not be told which of them to stop keeping or
which of them a screen was pointing at. That refusal is the only one it makes: it judges no name, no
schedule and no day — anything that is a commitment at all was already accepted when the commitment
was formed — it sets no limit on how many it holds, and it never asks what day it is. Saying so
matters because doing nothing silently is what a person cannot tell apart from having made a second
commitment.

**Amended 2026-09-03**, at the grill of `add-roster-retirement` (#102). A roster also holds, for each
commitment it has **stopped keeping**, the day that commitment was **kept until** — and so it does
two things it did not do before. It **reads back only what it has not stopped keeping**, because
"what do I keep" is what its list of commitments answers and a stopped commitment is hidden from
that; it still *holds* the stopped one, which is why it still has the place it was taken on in and
why offering that same commitment again **takes it up again** rather than adding a second copy or
being refused — so the refusal it makes on a duplicate is scoped to a commitment it is *keeping*.
And it **answers about a date**: asked what it had not stopped keeping on a calendar date, it gives,
in the order they were taken on, everything it has not stopped and everything whose kept-until day
is that date or later. It judges that date against a
kept-until day and against nothing else — never against a commitment's own day it is kept from,
never against a schedule — so the refusal on a duplicate is no longer the only one it makes, but the
rule that it never asks what day it is, and adds nothing to a commitment's own answer, is unchanged.

**Amended 2026-09-23**, while writing the delta of `stop-and-resume-as-eras` (#306). Offering a
stopped commitment again as itself still takes it up again as though it had never been stopped. A
**resume** from a day is the other way up again, and the one a person reaches: it puts a new era on
from that day, and the days since the stop are a **gap**.

The order is **the order they were taken on** and nothing the system worked out: not alphabetical,
which would be a rule about the owner's own words, and not by the day each is kept from, since day
one's commitments are all kept from one day and that order would leave them tied with the roster
choosing between them — the same reason a day view orders nothing of its own. Deliberately not the
**roster store** that keeps a roster across the app being closed, in the way a history is not the
record store that keeps it, and deliberately not a **list on a screen**, which may draw a roster in
whatever order it likes. Agreed 2026-09-03 at the grill of `add-commitment-roster` (#101).

**Amended 2026-09-07**, at the grill of `add-roster-removal` (#145). A roster also holds, for each
commitment it has **removed**, that it was removed — a third state beside kept and stopped. A removed
commitment is in nothing the roster reads back as kept or as stopped, is answered about a date
exactly as a stopped one is, and is taken up again by being offered again. The roster never lets a
commitment go: removing is a last state, not a departure, so a roster that has ever taken something
on never again holds nothing at all.

**Amended 2026-09-07**, at the grill of `add-roster-order` (#146). **The order is the one the person
set.** It is still one of the things a roster is, and two rosters holding the same commitments in a
different order are still not the same roster — what has changed is where the order comes from. The
order commitments were taken on is now only its initial value and the place a newly taken-on
commitment lands, rather than a rule the roster is bound to for ever. The old reasoning stands
against the *system* inventing an order: alphabetical would be a rule about the owner's own words,
and by the day each is kept from would leave day one's tied. Neither argues against the owner
choosing, and only they can, because the thing an order is for — which rows a thumb reaches without
scrolling — is not something a roster can work out. The order runs over everything the roster holds,
kept, stopped and removed alike, so a stopped commitment keeps the place it has and taking it up
again returns it there. What changes it is **moving** a commitment, and nothing else.

**Amended 2026-09-08**, at the grill of `add-commitment-category` (#147). A roster also holds, for
each commitment, the **category** it is under, or that it is under none. Like the day a commitment
was kept until and like the fact that one was removed, it is the roster's and not the commitment's,
so changing it re-keys nothing and two commitments alike in all four parts are still the same
commitment whatever they are filed under. A roster **changes a commitment's category**, and that is
a fifth act beside taking one on, stopping keeping one, removing one and moving one. It is offered
only on a commitment the roster is *keeping*: on a stopped or a removed one it is refused and said,
exactly as a move is, and a stopped commitment keeps the category it had until it is taken up again.
Taking one up again with a different category is the one place the two meet — the offered category
wins, because it is what the person just said.

**Move** — the roster's fourth act on a commitment, beside taking one on, stopping keeping one and
removing one: putting a commitment it is keeping at a place among the ones it is keeping. It is the
only thing that ever changes a **roster**'s order, and the only act a person performs on that order.
It takes a commitment and a place, never a date — a move records nothing about days, and the roster
goes on never asking what day it is. Only the commitment named moves: everything else the roster
holds stays exactly where it was, in the order it was in, which is what stopping and removing already
promise. Moving a commitment the roster is not keeping is refused and said, as every other change to
a roster is, and so is a place that is not one of the places there are. The person's gesture is a
drag on the **commitments screen**'s kept list, and that list is the only one it is offered on: a
stopped commitment's place is one it already has. Agreed 2026-09-07 at the grill of
`add-roster-order` (#146).

**Amended 2026-09-08**, at the grill of `add-commitment-category` (#147). It is still the only thing
that changes a roster's order, and it is no longer only a move: a move is asked for with a place
*inside a* **group**, so a commitment moved into another **category**'s group is put where it was
moved to *and* put under that category, and one moved among the commitments under no category is
moved and has its category cleared. The category field on the **commitments screen** remains the
other way to change one, and it changes no order — a commitment given a category is drawn in that
category's group while staying exactly where the roster holds it, so clearing the category draws it
back where it never stopped being. One thing a move of a *commitment* cannot do, and this was
deliberate as far as #147: it cannot lift a whole **group** above another, because every such move
joins the group it names, so moving a group's rows upward dissolves the group rather than moving it.
Setting the category back afterwards does it in two steps. **#168 answered that by giving a move a
second thing to take rather than by widening this one** — the amendment below, which is what that
clause used to say was a Story of its own.

**Corrected 2026-09-08**, at the second § 9.5 walkthrough of the same Story, and the amendment above
is written in terms of a *move* because of it. As first written it said a person delivers this by
**dragging** a row into another group's rows. **What a move is has not changed** — it still carries a
group and a place inside it, and the roster still moves and recategorises in one act — but **that
gesture does not exist**: a drag reorders within one group and no further, because `.onMove` names
one collection, and the hand-written drop that was to cross groups was built twice, walked on the
phone twice and given up. Refiling across groups is the **commitments screen**'s *Category* action on
the row. The correction is to the clause and not to the decision, which is why it is stamped here
rather than made quietly: the domain is the same and only what a person can *do* is narrower. The
gesture is a want again, and it is **B-041** (captured on `chore/backlog`, PR #178) — #168 turned out
not to need a drag layer at all, so it carries the want rather than delivering it.

**Amended 2026-09-08**, at the grill of `add-category-order` (#168). **A move takes either a
commitment or a group, and there is no third thing.** Moving a group is given the **category** naming
it and a place counted over the groups the roster is keeping *that are under a category*; it
relocates every commitment under that category — kept, stopped and removed alike — as one block,
keeping their order against each other; and it changes no category, no day and no commitment, because
every one of them travels under the word that named the group. Between the two, a move is still the
only thing that ever changes a roster's order. Four things follow, each a decision rather than a
detail. **A group's place stays derived** — nothing is stored for a group and ADR-1038's rule is
untouched — so stopping, removing or re-filing a group's *first* commitment can still shift the whole
group without anyone having moved it. **A scattered group comes back contiguous**, so a commitment
under another category that lay between two of its members ends up on one side of the whole group;
everything that stays keeps its order against everything else that stays, and nothing further is
promised. **The group of the commitments under no category is not one a move takes**: the reading rule
draws it last wherever its commitments sit and it shows no heading, so there is nothing to take hold
of and nowhere to put it, and no place puts any group after it. **A group lands where the person
aimed it, and a past date may in return disagree**: the place is counted over the groups a person can
see, and the block is put against the target group's first *kept* commitment, so today's list always
reads the way the tap asked; where a stopped or removed commitment under that target lies earlier in
the order, a date before the stop then draws those two groups the other way round. Why the block
carries the stopped and removed commitments where a commitment's move steps over them, and why it is
placed against a kept one, is **ADR-1044**; ADR-1037 is amended with it.

**Corrected 2026-09-09**, at the grill of `rework-commitment-row-actions` (#192), and this one
withdraws a clause rather than a decision. The 2026-09-08 correction above ends *"Refiling across
groups is the **commitments screen**'s *Category* action on the row"*, and **that action is gone**:
the row's swipe no longer offers it, and the screen no longer puts a commitment under a category at
all. **Refiling across groups is the category field on the change sheet**, which has written the
category since `add-commitment-editing` (#148) and offers the same words already in use. What a
move is has not changed again — it still takes either a commitment or a group, still carries a place,
and a row dragged within its own group still reorders and no further. Only the way a person refiles
without a drag has moved, from one gesture to a sheet. **B-041 is untouched by this and its
*Principle* line is now weaker**: it argued the drag-to-refile want loses because the row's *Category*
action already refiles in one tap, and refiling is now a swipe, a sheet, a field and a save. That is
the next grooming pass's to reweigh, not this Story's — `docs/backlog.md` lives on `chore/backlog`.

**Corrected 2026-12-28**, at `chore/drag-between-groups` (B-041, PR #464). **The gesture exists now**, which
takes back what the two corrections above say of a drag: in reorder mode a drag carries a commitment into any
group, or among the commitments under no category, and puts it under that group's category in the same act.
iOS 27's reorder container made it possible, where `.onMove` names one collection. What a move is has not
changed, and neither has a requirement: the screen has taken a commitment, a group and an offset since #147.
A drag starts with a press and hold, and outside reorder mode nothing can be dragged, within a group
included. The change sheet's category field stays the way to refile without a drag.

**Schedule** — the rule attached to a commitment that decides which days it is due on. Four
shapes are known to be needed: a set of weekdays, every N days, a day of the month, and N
times within a week on any days.

**Due** — a commitment is due on a day when that day's date satisfies its schedule and is not
earlier than the day the commitment is kept from. Whether a commitment is due is a question
asked *of a date*, not of the present moment. A schedule on its own is also said to be due on a
date, meaning only the first half of that: the rules in `schedule` answer for every date the
system supports, and the floor belongs to the commitment carrying one. Due says the day is one
the commitment runs on; it does not say the commitment is still owed. For three of the four
schedule shapes those two readings coincide. For a weekly quota they come apart, and telling them
apart needs ticks rather than a date — ADR-1015.

**Record** — what a day holds for a commitment: the durable fact that, on that calendar date,
the commitment was kept. It is keyed to the date and never to the time it was entered, there is
at most one per commitment per day, and it survives the app being closed and opened again —
durability is a property of the record, not of some store behind it, because a record a few
days old that cannot be reconstructed is the failure the product exists to remove. A tick is
the plain kind; a **number**, a **note** and a **total** are the other three, agreed 2026-09-06 at
the Feature grill that reopened `FEAT: record` (#53) for them. Whatever its kind, a record on a due
day is that commitment **kept** — a tick, a number or a note by being there at all, a total when its
sum has reached its target — and any record can be **taken back**, because a tap that cannot be
undone is a permanent false record: a tick, a number or a note leaves the day holding nothing, a
total loses its last addition. Agreed 2026-09-02 at the first grooming pass, with `FEAT: record`.

**Amended 2026-10-11**, at the twenty-sixth grooming pass's Feature grill: a record is no longer
only the fact that a commitment was kept. A **declined** day is a record too, the one record that
is never keeping, and it is still at most one per commitment per day.

**Tick** — to record that a due commitment was done, and the plain kind of record that
results. A tick is of a *due* commitment: a day on which the commitment is not due takes no
tick. The past is writable: a day other than today can be ticked.

**Waiting day** — a **due** day of an every-N-days or a day-of-the-month commitment that went by with
nothing recorded and has not been answered yet. Its **row** stands on today and says since when, until
the day is kept, **declined**, or the commitment's next due day comes; a commitment has at most one.
Keeping it from that row records it on today, which makes it a **shift** to today and a record in one
act. A weekday set and a **weekly quota** never wait: their next chance is days away at most. It is not
a **one-off**, which follows today for good because it has no next due day. Agreed 2026-12-27 at the
Feature grill of B-092, reversing the eighth grooming pass, which had declined a late row while a
restart was the way to put a slipped day right.

**Amended 2026-12-28**, at the grill of `wait-for-an-interval-day` (#446) and while writing its delta.
Unticking the day it was kept on, or taking away its number, its note or its total's last addition, puts
everything back and it waits again. Kept on its own page instead, it stays where it was and so does the
count. Declined from today's row, the decline is its own day's, the row leaves today, and the count does
not move; taken back there, it waits again. On a day a **shift** took a due day from, the waiting row
stands in place of the one saying where the day went, which is back once it is declined or kept on its own
page. It waits only while no later era has begun, and never while **days away** cover today. An every-N-days
one waits for fewer days than its interval, and only while no shift to or from a later day and no record on
a later day stands after it. A waiting day is worked out each time a day is drawn and never stored
(ADR-1070).

**Amended 2026-12-28 again**, at the grill of `wait-for-a-monthly-day` (#447) and while writing its delta.
One of a day-of-the-month commitment waits until its next due day comes, however far off, and nothing else of
that rhythm ends the wait. A due day hidden by **days away** never came, so the one before it waits on past
it. One a **shift** took to another day has come once the day it left or the day it landed on does,
whichever is first. Keeping a month's waiting day moves that due day and no other, and unticking puts it back
even once the next one is kept.

**Declined** — a **due** day a person chose not to keep, and said so: a record of its own, with an
optional short reason typed beside it. A declined day is still owed and still not **kept** — it is
what happened, not a day taken out of the rhythm — but it reads apart from a day nobody recorded,
on its row and, in time, in a **look-back**'s counts. A day is kept or declined, never both: keeping
a declined day replaces the decline, reason and all, and a decline taken back leaves the day holding
nothing. Every kind can be declined except a **weekly quota**'s, which owes no single day; a decline
is **offered** wherever a tick is. Agreed 2026-10-11 at the twenty-sixth grooming pass's Feature
grill, for B-079.

**Amended 2026-10-11**, while writing the delta of `decline-a-due-day` (#400). "Never both" runs one
way only: a decline is refused on a day holding any other record, a total's additions short of its
target included, and any other record made on a declined day replaces the decline, an addition short
of the target too. A decline is a record wherever one is asked of a day — it refuses a **shift**,
keeps a stopped commitment until its day, and is carried over and deleted with the rest — and its
reason is said on the row at rest. ADR-1068.

**Amended 2026-10-16**, at the grill of `count-declined-days` (#403): every kind's **look-back** says
how many days were declined, apart from its fractions — which still count a declined day owed and
not kept — and says nothing where none was. It says how many, never the reasons.

**Amended 2026-12-28**, while writing the delta of `read-a-day-in-the-calendar` (#451). A look-back says a
decline's reason too, whole, in the **read-out** of the declined day and nowhere else.

**History** — every tick there is, across all commitments and all days, held together so that
one question can be asked of it: was this commitment *kept* on this date? It answers from the ticks
it holds and from nothing else — a commitment it has never seen is simply not kept, and a day the
commitment is not due on is answered *not kept* rather than refused, because telling *not due* apart
from *missed* is the asker's job with the commitment's own answer beside it. It holds at most one
tick per commitment per day, so ticking a day twice is one tick, and it is a value: two histories
holding the same ticks are the same history, whatever order they were ticked in. Deliberately not
the **record store**, which is where a history survives the app being closed and is #56's to define.
Agreed 2026-09-02 at the grill of `add-tick-record` (#55). **Amended 2026-09-06** — a history holds
records of every kind, not ticks alone, and answers *kept* by each kind's own rule: a tick, a number
or a note by being there, a total by its sum having reached its target. Still at most one record per
commitment per day, still a value.

**Carrying over** — `record`'s verb for what a rename, or a corrected day **kept from**, does to
everything already recorded: every tick, number, note and addition of one commitment becomes a record
of another, on the day each was made for, and the first is left holding none. It moves what a record
is *of* and changes nothing a record *holds* — a number stays digit for digit, a note character for
character, a day's additions in the order they were made. It exists because a record embeds the whole
commitment by value, so this is the only way a person's history survives their correcting what they
call something.

It is **all of them or none**. Where any record could not be a record of the second commitment — a
date it is not due on, a kind whose record it does not take — nothing moves and the carry-over is
refused, because a record that could not have been made is not one this system will write and a
history that quietly dropped the ones that did not fit would be the false record the product exists to
remove. Carrying over is not **merging**: a history already holding a record of the second commitment
refuses too, since which of two records for one day survived would be a choice about somebody's
history that nothing here is entitled to make. Nothing to carry is not a refusal, which is what lets
the same ask be made twice safely. Deliberately not what a **rhythm** change does — that carries
nothing over at all and **supersedes** instead. Agreed 2026-09-09 while writing the delta of
`add-commitment-editing` (#148).

**Torn save** — a change that reached one of the two places it writes and not the other: records
carried over at the record place while the roster place still holds the commitment they were
carried from. It is what an app stopped between the two writes leaves, and what a second write that
fails leaves when putting the first back fails too. A torn save is **made whole as it was**: the
change did not happen, whichever way it was torn, because a change is kept before it is said and a
torn one was never said. Undoing one that a stop left behind happens the next time the places are
opened, and says nothing. Until it is undone nothing is drawn from those places or written over
them, and a day screen is **without its record**. Agreed 2026-09-14 at the grill of
`save-change-whole` (#249).

**Orphaned record** — a record of a commitment the roster holds in no state at all, kept, stopped or
removed. A torn save is one way to make one and not the only one, and nothing at the record place
says which, so every orphaned record is treated alike. Where exactly one commitment the roster holds
could be the one it was carried from, it is carried back to that one — all of that commitment's
orphaned records or none of them, as every carrying over is — and nothing is said. Where none could,
where more than one could, or where carrying back would put two records on one day, nothing moves
and the **commitments screen** says that records belong to no commitment for as long as any do,
because choosing between two histories is a judgement nothing here is entitled to make. Agreed
2026-09-14 at the grill of `save-change-whole` (#249).

**Save in progress** — what a change that carries records keeps beside the **record place** before
it writes anything: which commitment the records are carried from, and which they are carried to.
It is taken away once the roster place is written, so one still standing when the places are next
read is the only evidence of a **torn save**, and names exactly the carrying back that makes it
whole. Where the roster holds the commitment it names the records carried to, the save was not torn
and the save in progress is simply taken away. Deliberately not called a note, which is a record.
Agreed 2026-09-14 while writing the delta of `save-change-whole` (#249).

**Restore in progress** — what a **restore** keeps beside the **record place** before it writes
anything: what stood at the three places, and at the place a save in progress is kept, or that
nothing stood there. It is taken away once all three stores are written. One still standing when the
places are next opened means a restore was stopped before it was whole, and it is undone as it was:
the phone goes back to what it held before the restore began, and nothing is said, because a restore
is said only once it is whole. It is looked for before a **save in progress** is. One that cannot be
read or undone withholds all three places, so nothing is read from them and nothing is written over
them; a **day screen** returned to from a **commitments screen** that restored nothing, or from no
screen at all, keeps what it had already read and is left exactly as it was. Deliberately not a
**copy**: it is the phone's own bytes, kept for as long as one restore lasts, and nothing but
undoing that restore ever reads it. Agreed 2026-09-15 while writing the delta of
`restore-from-a-copy` (#267); ADR-1056.

**Untick** — to take a tick back, leaving the history as though that tick had never been: the
commitment is not kept on that day, every other tick stands, and nothing remembers that the tick was
ever there — an untick is not a record of its own. Taking back a tick that was never there is
nothing rather than an error. It exists because a tick is one tap on a phone, and a tap that cannot
be undone turns every mis-tap into a permanent false record. Proposed 2026-09-02 at the grill of
`add-tick-record` (#55) and settled by the owner the same day, in answer to its question round.
**Taking back** is the general verb, agreed 2026-09-06: a number and a note are taken back the same
way, a total loses its last addition, and untick is its name for a tick.

**Kind** — what a commitment's days take, and the fourth part of a commitment: a tick, a number, a
note or a total. It is set when the commitment is defined and is one of the four things that make
two commitments the same one. A row reads it to know what to offer before anything has been
recorded; the day-one week is nine ticks. Agreed 2026-09-06 at the Feature grill of `FEAT: record`
(#53).

**Amended 2026-09-10**, at the grill of `add-kind-to-commitments-screen` (#142). A **row** has read a
kind since #137, and a **commitments screen** now writes one: it is the fifth thing that screen
defines a commitment from, and the last part of a commitment that had no way of being set from a
phone. Nothing about what a kind *is* changes — it is still set when the commitment is defined, still
one of the four things that make two commitments the same one, and still not something a **change**
can touch, which is why a person who wants a different kind defines a different commitment and keeps
the one they had, with everything recorded against it.

**Number** — the kind of record that holds one decimal for the day: a weight, a mood. Entered once,
and entered again it is replaced, so there is still one record per commitment per day. It carries no
unit — the name says kilograms — and it keeps the day by being there. A commitment of this kind may
declare a **range**. Agreed 2026-09-06, same grill.

**Range** — the lowest and the highest a number commitment will take, both or neither, declared with
the commitment: mood is one to ten. A number outside it is refused rather than kept, the same refusal
that stops a tick on a day the commitment is not due. Without one, any number is a number. Agreed
2026-09-06, same grill.

**Number entry** — what a number commitment's row offers in a tick's place: the number a person gives
for that day, asked for one at a time, kept whole when it is committed and taken back when it is
committed empty. It is deliberately not a **number**, which is the record `record` holds — this is
the place one is made, the way a tick is made in the row. It says two things and no more: the range
its commitment declares, said for an empty field — "40–150" — so that a range is met before it
refuses anyone, and the number the day already holds, so that clearing a day is something a person
did rather than something a stray tap did. The number is reachable **only** through it: a row never
draws one. Committing something that is not a number keeps nothing and takes nothing back, because an
entry half typed must not erase the day it is being typed on. Agreed 2026-09-07 at the grill of
`add-number-entry` (#139).

**Amended 2026-09-08**, at the residual round of `add-note-record` (#140). "Committed empty" means
committed **blank**, and blank means what it means everywhere else in this system: whitespace in the
full sense, spaces, tabs and line breaks alike, decided by the one test this package uses for the
question (ADR-1039). A character that occupies no width is not blank space — a zero-width space is a
character like any other here, so an entry committed with one alone is *not a number* rather than a
take-back. It had been the reverse, and it was measurably how a paste of one invisible character
deleted the number a day held.

**Amended 2026-09-24**, at the Feature grill of B-032 and B-034. A number entry is **typed** or
**chosen**, and which is its commitment's: a commitment with a **short range** is chosen from it and
never typed, every other number is typed. A typed entry on a day that holds no number starts from its
**starting number**, which makes a third thing it can say; a chosen one starts with nothing chosen.
The range is still said "for an empty field" and only there — a field that opens on a starting number
does not say it, which the owner chose over the range being said whenever the entry is open.

**Short range** — a range whose bounds are both whole numbers and which holds eleven values or fewer:
mood's one to ten. A number commitment with one is **chosen** from it and never
typed; a range of 40 to 150, or one with a bound of 0.5, is not short and its number is typed. It is
a property of the range and not something a commitment declares, and it narrows only the entry: the
record still takes 5.5 on a range of one to ten, the row just does not offer it. Agreed 2026-09-24 at
the Feature grill of B-032 and B-034.

**Amended 2026-09-24**, at the grill of `choose-a-number-from-a-short-range` (#324). Choosing is two
taps, not one: the row at rest shows neither the day's number nor the values, a tap on it opens the
values over the screen, and a tap on a value keeps it and closes them. The owner reversed the one tap
on seeing it drawn — "I don't want to see the value or the value choices without clicking on it to
record it" — which also keeps a row from ever drawing the number.

**Clear** — a chosen number entry's way of taking its day's number back: a control of its own beside
the values, drawn only while the day holds a number, and never a second tap on the chosen value, which
does nothing. It is the take-back of a chosen entry as committing blank is of a typed one, and on a
day holding no number it writes nothing. Named 2026-09-24 while writing the delta of
`choose-a-number-from-a-short-range` (#324), from its grill's settled answers 1 to 3.

**Starting number** — what a typed number entry starts from on a day that holds no number: the latest
number its commitment holds on a date before that day, from any era, however far back. Not the latest
ever, since a record carries a date and no time, and entering last Tuesday must not start from today.
It is a suggestion until it is committed: committed unchanged it is recorded, and cancelled it records
nothing. A total entry has none. Agreed 2026-09-24 at the Feature grill of B-032 and B-034.

**Amended 2026-09-24**, at the grill of `start-a-number-from-the-last-one` (#325). A number the
entry would refuse is not a starting number: where the latest earlier one lies outside the range
the day's era declares — as it can after a range change — the entry has none and opens empty,
saying the range, and never reaches further back for one that fits. Nothing says which day a
starting number came from, and a starting number cleared from the field leaves it empty, so the
range is said again.

**Note entry** — what a note commitment's row offers in a tick's place: the note a person gives for
that day, kept once it is committed and taken back when it is committed blank. It is deliberately
not a **note**, which is the record `record` holds — this is the place one is made, the way a tick is
made in the row. It says **one** thing and no more: the note the day already holds, or *no note*.
That is one fewer than a **number entry** says, and the difference is the kind's own: a number
commitment may declare a **range**, so its entry has a bound to teach before it refuses anyone,
while a note commitment declares nothing at all and there is nothing a note entry could teach and
nothing it will refuse a person for. The note is reachable **only** through it: a row never says
one. Committing something blank is the **take-back** and never a refusal, because there is no such
thing as a text a note entry rejects. Agreed 2026-09-08 at the grill of `add-note-record` (#140).

**Note** — the kind of record that holds a short text for the day: two or three sentences,
deliberately not an essay. Typed in the row and nowhere else (*Entered where you stand*). It keeps
the day by being there. Agreed 2026-09-06, same grill.

**Amended 2026-09-08**, at the grill of `add-note-record` (#140). "Short" describes what a row's
field invites, not what `record` refuses. A note has **no length limit and no restricted script**,
and no character the system reserves — it is judged exactly as a **commitment name** is, because it
is the owner's own words, and it may hold a line break. A note that is **empty or holds only blank
space is not a note** and is refused where it is formed, the same refusal that stops a name of only
blank space naming anything; blank space means whitespace in the full sense, spaces, tabs and line
breaks alike, and it is decided by the one test this package uses for the question everywhere
(ADR-1039). Blank space around a **committed** note is disregarded before it is kept, because
tidying what a person typed belongs where they typed it; everything between the first and last
character that is not blank space is kept exactly, line breaks included.

**Total** — the kind of record that grows across a day: the additions made to it, in the order they
were made, whose sum is the day's total. Protein after each meal; a supplement taken twice. Still
one record per commitment per day — the record is the additions, and the total is derived and never
stored. Taking back removes the last addition. It keeps the day when its sum has reached the
commitment's **target**; additions past the target are allowed and change nothing about kept. Agreed
2026-09-06, same grill — the owner chose accumulation over a number typed once, and a target over
kept-on-first-addition, against the recommendation both times.

**Amended 2026-09-08**, at the grill of `add-total-record` (#141). The thing added is an
**addition** and it must be **above zero**. A day's sum is capped where every other decimal in
this system is: at **thirty-eight significant digits**, so an addition that would take the sum past
it is refused and the day's additions stand. That is not the type's own ceiling, which is 137
orders of magnitude further out and unreachable — it is where a `Decimal` sum silently stops being
the sum, truncating rather than rounding, measured on this toolchain at that grill. A total whose
sum quietly stops equalling what was added is a false record, which is what this product exists to
remove; the cap also makes the additions' *order* irrelevant to the sum, while it stays meaningful
for taking one back. A day with **no additions sums to zero**, not to nothing, and so does a day of
any other kind asked the same question — the sum of no additions really is zero, whatever the
commitment. A row says the **true** sum once it has passed the target — "150 of 120" — because
showing 120 of 120 would be the app editing a person's record down to look tidy. There is no way to
clear a whole day in one act: repeated take-back is the only way back.

**Target** — the sum a total has to reach for its day to be kept, declared with a commitment of that
kind and required by it: 120 grams, two doses. A total without a target is not a total — a number
you only want to watch is a number. It is within one day and never across days, which is what keeps
it on the right side of *Nothing congratulates you*. Agreed 2026-09-06, same grill.

**Addition** — one thing added to a total's day, and the record `record` actually holds: a
commitment, a calendar date and one decimal **above zero**. Zero and below are refused where the
record is formed, the same refusal that stops a number outside its range — a negative addition
would be a second way back, competing with the take-back that already exists. A day holds many, in
the order they were made, and the day's **total** is their sum, derived and never stored. It is
deliberately not the **total**, which is the *kind*: an addition is what a person makes, and a
total is what a day has. Agreed 2026-09-08 at the grill of `add-total-record` (#141).

**Total entry** — what a total commitment's row offers in a tick's place: one **addition** for that
day. It is deliberately not an **addition**, which is the record `record` holds — this is the place
one is made, the way a tick is made in the row. It says **two** things: the day's sum so far and
the commitment's **target**, so the row can say *so far of target*; and unlike a **number entry**
its field opens **empty** every time, because a commit is an addition rather than a replacement and
a field opening on 90 committed unread would make the day 180. It is the first entry whose value is
for reading rather than for editing. It teaches nothing before it refuses — "above zero" is the
same rule for every total there will ever be, where a range is a bound one commitment declares —
and committing something **blank keeps nothing and takes nothing back**, which is where it parts
from the other two entries: their blank commit is the take-back, and a total's take-back removes
only the *last* addition, so the same gesture would silently delete something a person would have
to remember to miss. Agreed 2026-09-08, same grill.

**Amended 2026-09-30**, while writing the delta of `add-usual-amounts` (#365), on its grill's settled
answers. A total entry says a third thing: the **usual amounts** its commitment declares, smallest
first, each offered as one tap beside the field. A tap is an addition exactly as a typed amount is,
and closes the entry as a commit does; the field still opens empty, and a blank commit still keeps
nothing. The entry is a half-height sheet over the day rather than an alert.

**Usual amount** — an amount a total commitment declares as one it is often added by, with a name
if the person gives it one: *Müesli*, 35. Its **total entry** offers each as one tap, beside the
field and never in its place, so an amount that is not usual is still typed. Tapped, it is an
**addition** like any typed one — the day keeps the 35 and never the name, and *Take back last*
undoes it the same way. It belongs to the whole commitment, the way its name does and its
**target** does not, so changing one puts no new **era** on it. A total's alone: a number replaces
its day rather than adding to it, and its repeats are the **starting number**'s and the **short
range**'s already. Agreed 2026-09-30 at the Feature grill of B-071.

**Store** — where a value survives the app being closed and opened again: kept at a *place* the app
names, so that whatever opens a store at that place next holds the same value. A change is kept the
moment it is made — there is no separate moment at which a store is saved, because the app can be
stopped without warning and a change waiting to be saved is exactly what the product promises not to
lose. A store never holds more than is kept at its place, and never answers with less than is there:
what it cannot read it refuses whole, rather than opening empty over the top of it, and it persists
exactly what the value is and nothing it invented. A store is the one thing here that is not itself
a value: two handles on one place are two views of one file. Deliberately not a backup and not a
sync: carrying a store to a new phone is B-009's, and a store's only part in it is to be one thing at
one place that a backup can carry.

**Amended 2026-09-04**, at the grill of `add-roster-store` (#103). A store was the record's alone
until there were two; what is written above is what both have in common, and the two below are what
each keeps. They are independent of each other, at places of their own, so that taking on a
commitment does not rewrite a history.

**Amended 2026-09-06**, at `add-commitment-kind` (#137), the first change to move a store's shape
while a file already existed on a phone, and again the same day at `add-number-record` (#138), the
first to leave two earlier forms behind it. A store's file carries the **form** it was written in,
and a store reads exactly the forms this app has written: the one it writes now and **every** form
before it. A later form is refused whole, because its shape is one this build cannot know; a form
number no build ever wrote is refused as content that is not a store at all. Reading an earlier form
changes nothing at the place — a store writes when a change is kept and at no other moment, so the
file stays in the form it was in until the next change is kept there, and is then written whole in
the current form. Each form is read **as the shape that form has** rather than leniently: the file
says which form it is before anything else is read, so a file carrying what its form has no place
for, or missing what its form always writes, is content this app never wrote and is refused like any
other. ADR-1031.

**Amended 2026-09-14**, at the grill of `save-change-whole` (#249). A change is no longer the only
moment anything is written at a place: undoing a **torn save** and carrying back an **orphaned
record** write when the places are opened. Both put a history back to what it was and invent
nothing, so what a store persists is still exactly a value it was given.

**Amended 2026-09-15**, at the grill of B-009, `FEAT: restore`. Carrying a store to a new phone is a
**copy**'s, and a store's part in it is what it was: one thing at one place, whose contents a copy
takes whole and a **restore** puts back whole.

**Record store** — the store that keeps a **history**: every record added and not since taken back,
keyed to the calendar date and never to the moment of entry. Agreed 2026-09-02 at the grill of
`add-record-store` (#56), where this was the whole of **Store**. **Amended 2026-09-06** at
`add-number-record` (#138): it keeps ticks and numbers, not ticks alone, and a number is kept as its
commitment, its date and the number itself — read back digit for digit, because a weight shortened on
the way to disk is a different weight.

**Roster store** — the store that keeps a **roster**: every commitment taken on, in the order it was
taken on, and against each one the roster has stopped keeping, the day it was **kept until**. It
keeps the stopped ones because a roster does — they are what makes taking a commitment up again
different from adding a second one, and what lets a past day answer about a commitment no longer
kept. Order is one of the things a roster is, so a roster store keeps the order it was given rather
than one of its own — unlike a record store, which is free to write ticks in whatever order makes
its file stable, because a history is the same history whatever order its ticks arrived in. Agreed
2026-09-04 at the grill of `add-roster-store` (#103).

**Amended 2026-09-07**, at the grill of `add-roster-removal` (#145). A roster store also keeps,
against each commitment the roster has **removed**, that it was removed — beside the day it was kept
until, which a removed commitment keeps.

**Amended 2026-09-07**, at the grill of `add-roster-order` (#146). What it keeps is still the order
the roster holds and never one of its own — but that order is now the person's rather than a record
of when things were taken on, so a store that reordered would be overwriting a decision rather than
merely sorting. It keeps it the way it always has, as the order the commitments are written in, so
nothing about what is stored changes and a roster written before this reads back with its taken-on
order as the order its owner starts from.

**Amended 2026-09-08**, at the grill of `add-commitment-category` (#147). A roster store also keeps,
against each commitment, the **category** it is under. A roster written before a commitment had one
reads back with every commitment under none, in the way one written before a commitment carried a
**kind** reads back as the plain kind: nothing already kept reads back differently, and no category
is invented for it.

**Day one** — the commitments a fresh install begins with, before anyone has defined one: the
owner's own week, quoted in `docs/backlog.md` § *What day one looks like*. It is written into a
roster that holds nothing at all, and only then — a roster emptied by stopping every commitment
still holds them, so it is not day one again and is never written over. Day one is the app's, not
the engine's: it is content the product ships with rather than something a store could invent, and
what a **roster store** holds is only ever what it was given. Agreed 2026-09-04 at the grill of
`add-roster-store` (#103).

**Day** — the unit the product is organised around. The landing screen is one day, and every
record is keyed to a date rather than to the time it was entered.

**Offered** — a control is offered when the screen can honour it, and a screen draws as a target
only what it offers. The way back to today has nowhere to go on a day screen already showing today;
a row for a day that has not arrived has no record it can take. Neither is drawn as something to
tap — though the row itself stays, because it still says what that day will ask of you, and only
its tap goes. This is **one rule and not two**, agreed 2026-09-08 at the Feature grill that
reopened `FEAT: day-screen` (#27), and it is the **product's** rule rather than one screen's: every
control added anywhere after it is judged by the same sentence instead of re-arguing it.

**What bounds it is what the screen holds the answer to.** A day screen was handed a **today**, so
it knows whether it is showing that day; a **row** knows whether its date has arrived. Neither
knows it has reached the first or the last supported calendar date, so the chevrons at those two
ends stay drawn. That is not an exception grudgingly made to the rule — it is the rule read
carefully, and it is the decision `add-screen-navigation` (#93) already took when it refused
`canShowPreviousDay` on the ground that it would answer true on every day anyone will ever look at.
The chevrons left on 2026-09-28 with `add-week-strip` (#346), and the reading stands. The **week
strip** reads it the same way: a strip day is offered where the screen can show it, so the day being
shown is not a target, and nor is a day past an end of the calendar, which the strip does know of
because it holds no date there. A day before anything was **kept from** is a target like any other,
since `reach-any-past-day` (#419).

**Amended 2027-01-01**, by `chore/lift-the-day-head`. The way back to today has no control of its own on
the day screen: it is a second tap on the **Day** tab, and the *Today* button is gone. The tab is drawn
on every day and the rule still holds, since it always has something to do: where the way back is not
offered, a second tap scrolls the list to its top. ADR-1045.

**Day view** — what one calendar date asks of you and what you did about it: the commitments due
on that date, each with whether it is kept, in the order it was handed them. Like due-ness, it is a
question asked *of a date* rather than of the present moment, so it answers for every date the
system supports and not only for today. It orders nothing of its own — a commitment carries no
identifier and no day it was written down, so any order a day view invented would be a rule about
names, which are the owner's words and not the system's. It counts nothing: it says of each
commitment that it is kept or not, never how many days in a row, and a commitment that has been
ticked stays in the view and goes quiet rather than leaving it. Deliberately not the **screen** that
draws one, in the way a history is not the store that keeps it. Agreed 2026-09-02 at the second
grooming pass, with `FEAT: day-screen` (#27).

It is **handed** its commitments and holds no list of its own: it shows a row for each one it was
given that is due, in that order, and combines none of them — the same commitment handed over twice
has two rows, because deciding otherwise would be deciding something about identity that no
capability has given a day view to decide. It is also an **answer, not a window**: it reports a
history as that history stood when the view was made, so a tick made afterwards is seen by the next
day view rather than by this one. A commitment on a **weekly quota** is due every day (ADR-1015), so
it has a row every day of its week, unticked on the days it was not done; whether the week's quota
has been met is not something a day view works out for itself — its row asks the history for the
commitment's **standing** and says it — and a met one is never hidden (agreed 2026-09-14, at the
eighth grooming pass). Settled 2026-09-02 at the grill of `add-day-view` (#70).

It **is what it holds** — the rows and the date, and nothing of what it was handed: two day views a
reader could not tell apart are the same day view, even where one was offered a commitment that was
not due on the date or read a history holding a tick it never looked up. What was offered is the
caller's to remember; the day view keeps the answer. Corrected 2026-09-02 at #70's G7, where the
requirement had claimed identity followed the arguments.

**Amended 2026-09-08**, at the grill of `add-commitment-category` (#147). A day view draws its rows
in **groups**, one per **category**: a group sits where its first commitment sits in the person's
order, and the commitments under no category come last, under no heading. It is not a rule the day
view invented — the order is still the person's, read off the roster, and grouping by anything the
system worked out was refused for the reason it has always been refused. A group whose commitments
are none of them due is not drawn at all, because a day view shows what a date asks of you and an
empty heading would be a claim about the day rather than about what a person keeps. A day view still
changes nothing: the groups are drawn, and the gesture that sets a category is the **commitments
screen**'s.

**Corrected 2026-09-08**, while the delta of #147 was being written. The amendment above first
called the grouping *"the one ordering it makes that is not the order it was handed"*, and a day view
makes none: it is **handed** its commitments already in groups, by the **roster** that holds both the
order and the categories, and draws them in the order it was handed them. Placing a group is the
roster's rule and so is putting the uncategorised last; the day view's own contribution is the one
thing about a date — a group with nothing due is not drawn. That leaves *"a day view orders nothing
of its own"* true without an exception, which is what ADR-1038 records and what let the requirement
saying so stay out of #147's delta entirely.

**Amended 2026-09-14**, at the Feature grill that minted `one-off`: a day view also draws the
**one-offs** standing on its date, as one more group after every group of commitments, headed
*One-offs*, and draws no such group where none stands there. Rows still come only from what it was
handed — the one-offs are handed to it too — and it still orders nothing of its own.

**Amended 2026-09-14**, at the grill of `make-one-off-on-day-screen` (#244). The One-offs group is
drawn on **every** date wherever one-offs are being kept, holding the **one-off entry** last and no
rows where none stands there; "draws no such group where none stands" above is withdrawn. Where
one-offs cannot be read, still no group is drawn.

**Amended 2026-09-28**, by `chore/one-off-bar` (ADR-1063). The One-offs group no longer holds the
**one-off entry**: "holding the one-off entry last" above is withdrawn, and the entry is a bar at the
foot of the day screen instead. The group still holds the one-off rows standing on its date, and a
day view still holds it, holding no rows, where none stands there; but the day screen draws it only
where it holds at least one row, since the bar is now the offer, so "drawn on **every** date" above
is withdrawn for the drawing and stands for what a day view holds.

**Amended 2026-09-24**, at the Feature grill of B-059, `FEAT: birthday` (#322). A day view also
draws the **birthdays** falling on its date as one group, headed *Birthdays*, before every group of
commitments — and only while the person has turned birthdays on.

**Amended 2026-12-29**, while writing the delta of `fold-a-finished-group` (#453). A day view holds every
row of a **finished** group whether the group stands open or is **folded**: a kept commitment stays in the
view, and so does one whose weekly goal is met, as said above. What is folded is the **day screen**'s to
know, beside the day view, and it takes a whole group off the screen and never a single row.

**Row** — one commitment's line in a day view: its name, the **rhythm in words** it runs on, whether
it is kept, and the place a tick is made. Ticking belongs to the row and therefore to `day-screen`:
`record` says what a tick is and what a history answers and knows nothing of a row, of a date being
displayed or of an order. A row for a date later than today is shown and refuses the tick — a day
that has not arrived cannot have been kept, and `record` hands that judgement to the screen by name,
since it never consults the present moment. Agreed 2026-09-02, the same pass.

**Amended 2026-09-06**, at the grill of `add-rhythm-in-words` (#144). A row also says the **rhythm in
words** its commitment runs on, on every row and always — not only where two rows would otherwise
read alike, and whether or not the commitment is kept or the row offers a tick at all. The words are
asked of the commitment the row already holds, exactly as its name is, so what a row *is* has not
changed: still the commitment, the date, and whether it is kept.

What it **offers** is one tick, and it is the tick of its own commitment on its own day view's date
— a row is a commitment on a date and so is a tick, so there is nothing left for anyone to supply
and nothing for the row to choose. The same tick makes the record and takes it back; which of the
two a tap means is read off whether the row already says it is kept, and the row itself neither adds
nor removes anything, because that is `record`'s. It offers nothing at all when its date is later
than the day it is asked on, whether or not something already says it is kept — the refusal is about
the day, not about what is recorded on it. A row is therefore **a commitment's line on a date**: two
rows for the same commitment saying the same thing on two different days are not the same row,
because they tick different days and neither can stand in for the other. Settled 2026-09-03 at the
grill of `add-tick-from-row` (#71); the refusal's second half — that a future row refuses whether or
not it is already kept — was put to the owner as that grill's question round and answered by him the
same day.

**Amended 2026-09-07**, at the grill of `add-number-entry` (#139). A row offers **a tick or a number
entry**, according to the **kind** its commitment declares, and never both — a tick row offers the
tick, a number row offers the entry, and a note or a total row offers neither until there is a record
for what those days take. Which of the two it offers is the only thing a row says about its kind: it
says its name, its rhythm and whether the day was kept in exactly the same way either way, and **it
never says the number**. The day that has not arrived refuses both, word for word and for the same
reason. What a row **is** grows by the number the history holds for it, because two rows of one
number commitment on one date holding 70.5 and 71 offer different entries and neither can stand in
for the other — the argument the date already carried, applied to the third thing a row is.

**Amended 2026-09-08**, at the grill of `add-note-record` (#140). A row offers **a tick, a number
entry or a note entry**, according to the **kind** its commitment declares, and never more than one;
a total row offers none of the three until there is a record for what its days take. It says neither
the number nor the note: which of them it offers stays the only thing a row says about its kind, and
it says its name, its rhythm and whether the day was kept in exactly the same way whichever it is.
What a row **is** grows by the note the history holds for it, for the same reason it grew by the
number — two rows of one note commitment on one date holding different notes offer different entries
and neither can stand in for the other. Not saying the note matters more than not saying the number
did: a note is the one record long enough that drawing it in the daily list would change what the
list is for.

**Amended 2026-09-08**, at the grill of `add-total-record` (#141). A row offers **a tick, a number
entry, a note entry or a total entry**, according to the **kind** its commitment declares, and
never more than one; there is no longer a kind whose row offers nothing. The total's row is the one
that offers a **second** thing besides — taking back its last addition — and it offers that only
where the day holds an addition to take back, which it reads off the sum being above zero. Every
other kind's take-back is the same gesture as its record: a tick's tap, an entry committed blank. A
total's is not, because a blank commit would delete the last addition silently, so it is its own
act and the only row affordance in this system that appears and disappears with what the day holds.
What a row **is** grows by the day's sum, for the third time and for the reason it grew by the
number and by the note. It still never *draws* the sum itself: that reaches a person through the
**total entry**, the way the number and the note reach one through theirs.

**Amended 2026-09-14**, at the grill of `say-standing-in-quota-row` (#236). A row on a **weekly
quota** says its **standing** inside its rhythm in words — "0/3x a week" on a week with nothing kept
yet, "4/3x a week" past the quota — on every day of the week, a day that has not arrived included,
and whatever its commitment's kind. What a row **is** grows by that standing, on a weekly quota's row
and only there: two rows alike in commitment, date and what the day holds, saying different
standings, are different rows, and a row on any other schedule holds no standing at all, so no two
rows differ by something no reader can see. The count is the whole of how a met quota says so; a row
carries no separate met state, since nothing here congratulates anyone.

**Amended 2026-10-12**, while writing the delta of `say-the-last-addition` (#413), on its grill's
settled answers. A total row's **take-back** says what it will remove before it is tapped — "Take
back last (35)" — the amount of the day's last **addition**, said as the sum is and never by a
**usual amount**'s name. What a row **is** grows by that last addition, for the reason it grew by
the sum: two total rows whose days sum alike but end in different amounts say different words, so
they are different rows. It is the one addition a row holds; the ones before it stay the history's.

**Amended 2026-12-27**, while writing the delta of `quiet-the-rhythm` (#445). "On every row and always"
is now what a row *says* and no longer what a day screen *draws*. Until the **rhythm switch** is turned
on, the screen draws a row's words only where they are news: a weekly quota's standing, and the day a
**shift** brought its due day from or took it to. Every other row is drawn by its name alone. What a row
**is** has not changed, so turning the switch makes no row a different row.

**Amended 2026-12-28**, at the grill of `wait-for-an-interval-day` (#446). The row of a **waiting day**
says "since Thu 24 Dec" in its rhythm's place, switch on or off, and carries a small clock after those
words, read aloud as "Waiting", where a quota's "!" is read "Needed today"; no row carries both. What a
row **is** grows by the day it waits since. It stands on today, in its commitment's own place, and what
it offers is today's: the tick or the entry of its commitment on today.

**Amended 2026-12-29**, while writing the delta of `open-a-page-from-its-row` (#452). A long press on the row
opens a menu, on every row of the day shown, in every state and on every day: first what can be done with its
day, its **shift** and its **decline**, and last, under a line, "Look back", the way to its **look-back**. A
kept row's menu and a **weekly quota**'s hold that alone, so a long press ticks no row any more. A day screen
without its record offers none. A **one-off**'s long press still offers its removal and nothing else.

**Today** — the day a screen is being looked at on, and the only thing in the system that does not
come from the calendar. It is always handed in and never asked for: nothing in the rule engine reads
a clock, a time zone or a locale (ADR-1004), so *today* arrives as an argument at the moment a
question needs it and is not kept by anything that answers a question. Deliberately not the **date a
day view is of** — that
is what a person is looking at, and it may be any day the system supports — and confusing the two is
what would let a screen offer a tick for a day that has not happened. It is a fact about the device
rather than about the record, which is why the record refuses to consult it and the row asks for it
by name. Agreed 2026-09-03, the same grill.

**Amended 2026-09-03**, at the third grooming pass's Feature grill. A **day screen** does keep one:
it is handed a *today* when the app is shown and holds it until the app is shown again, so that a
screen a person is looking at cannot move onto a different day underneath them. What has not changed
is that nothing ever *asks* for it — the day screen is handed its today by the shell that read the
device's clock, exactly as every other question is, and no clock is read while a day is being looked
at.

**Amended 2026-09-04**, at the grill of `add-screen-navigation` (#93). A day screen keeps a *today*
**and** a day it is showing, and they are two things. They coincided only while a screen could be on
no day but today; once it can be moved, the day being looked at is one the person chose and the
today is still the fact about the device the shell handed over. Every question the screen asks *as
of* a day — whether a row offers its tick, whether the screen **offers** the way back to today — is
asked as of the today, and never as of the day being shown, which is the whole of what § *Today*
above warned about. **The day title is no longer one of them.** It said *Today* on the one day it
was asked as of until `shorten-day-title` (#182) took that word out; it is now read off the day
being shown alone, and whether that day is the today is the offered answer's to give.

**Day navigation** — going from one day view to the day view of the day before it or the day after
it, one calendar day at a time. It is a question about a date and about nothing else: it never asks
what day it is, so a person moves onto a day that has not arrived as readily as onto one long past,
and a row on such a day refusing its tick is the row's rule rather than navigation's. It steps
whatever the day it lands on holds — a day nothing is due on is a day like any other, since a day
view with no rows is already an answer, and skipping one would be the app deciding which days are
worth looking at. It carries nothing across: what it gives is the day view that would have been
formed on that date from the commitments and the history it is handed *at the moment of the move*,
and it must be handed both because a day view holds neither. There is no day before the first date
the system supports and none after the last, so moving that way gives nothing at all rather than the
day it started on — a caller that wanted to stay where it is already has it. Agreed 2026-09-03 at
the grill of `add-day-navigation` (#72).

**Amended 2026-09-04**, at the grill of `add-screen-navigation` (#93). A **day screen** navigates
too, and the same sentence describes it: one calendar day at a time, onto a day that has not arrived
as readily as onto one long past, as far back and as far forward as the calendar goes, with the
screen adding no bound of its own. The two differences are that a day screen is handed nothing —
it already holds the commitments and the store — and that where a day view *gives nothing* at the
ends of the calendar, a day screen **stays exactly as it is**, because a screen is not a value and
staying put is an answer it can give. A day screen also moves **straight back to today**, which a
day view has no way to do: it holds no today to go back to.

**Amended 2026-09-08**, at the Feature grill that reopened `FEAT: day-screen` (#27). A day screen
is also moved by a **horizontal swipe** — left onto the next day, right onto the previous one,
beside the chevrons rather than instead of them — and that gesture is the screen's permanently: no
row on a day screen may ever take a swipe action, which is the opposite of the **commitments
screen**, where a row swipe is how a commitment is stopped, resumed and removed. The swipe itself
decides nothing and is the **app shell**'s, since it calls the same two acts the chevrons already
call; what is decided, and what a later want for a day-screen row affordance has to read first, is
who owns the gesture. ADR-1042. **A day change draws no motion**: chevron, swipe and `Today` alike
replace the day where it stands. Motion played once the finger is already off was built against
this screen and tried on a phone on 2026-09-09, and it was rejected there — an acknowledgement that
arrives after the gesture is over leaves the drag itself reading as unresponsive, which is worse
than replacing instantly. What is owed instead is a day screen that **pages under the finger**, the
day being dragged toward already drawn and moving with the thumb; that needs the kit to answer the
day either side of the one being shown without moving onto it, which is a requirement and so a
Story rather than a chore. Two constraints outlive all of it. Whatever moves is **the whole day and
never its rows**, since the shell identifies a day-screen row by its position — anything animating
this list reads that first. And the `Today` button never animates: it is a button, so it
acknowledges its own press, and it is a jump of arbitrary distance that no one-day slide could
describe honestly. ADR-1043.

**Amended 2026-09-10**, at the grill of `add-adjacent-day-views` (#184). The day change **pages under
the finger**: the day being dragged toward is already drawn and moves with the thumb, a release short
of the threshold settles it back and changes nothing at all, and a release past it carries the day
the rest of the way. A **chevron** plays that same settle, in the same direction — leftwards onto the
next day, rightwards onto the previous — because a tap has no *during* and one move drawn two
different ways depending on how it was asked for is the worse outcome. What pages is **the day's
rows**; the chevrons, the weekday, the **day picker** and the `Today` button are a fixed row of
controls above them, which is the home-screen model the owner named: the icons travel, the dock
stays. The `Today` button and the day picker both go on **replacing where they stand**, however near
the day picked, since a control that can jump any distance must not sometimes slide. A person who has
asked for less motion keeps the tracking and loses the played half: the drag still follows the
finger, and the settle at release, like a chevron tap, becomes an instant change. The two constraints
above are unchanged — the whole day moves and never its rows, and `Today` never animates. What makes
any of it possible is the **adjacent day view** below. ADR-1043.

**Amended 2026-09-28**, at the grill of `add-week-strip` (#346). The chevrons are gone and the swipe
stays: the **week strip** is what depicts it now, and a tap on one of its days is a day move like the
others — it commits a focused field for departure first and replaces the day where it stands. The
head does not move with a swipe; a swipe that carries the day into another week redraws the strip in
place once the day lands. ADR-1042, amended the same day.

**Amended 2027-01-01**, by `chore/lift-the-day-head`. The `Today` button is gone: a day screen moves
straight back to today on a second tap on the **Day** tab. It still replaces the day where it stands,
because it is a jump of any distance. ADR-1043 and ADR-1045, amended the same day.

**Adjacent day view** — the day view of the day before or the day after the one a **day screen** is
showing, answered without moving onto it. There is none past either end of the calendar. It is formed
exactly as the shown day's is, from the screen's record and from the commitments its **roster** had
not stopped keeping *on that adjacent day*, so it is what the screen would hold had it been moved
there — a commitment stopped yesterday has a row on the page arriving from the left and none on the
day being stood on, which is what makes what is seen arriving what is got when it lands. A day screen
draws nothing and acts on nothing through it: every tick, number, note and addition is still made on
the day being shown. It is one day either side and never a run of them, and asking for it moves
nothing, reads nothing and ends nothing the screen is telling on a row. Agreed 2026-09-10 at the
grill of `add-adjacent-day-views` (#184).

**Day picker** — the control a day screen offers for reaching a day without stepping through every
day between: a person picks the day and the screen shows it. It is **its own control**, beside the
chevrons and the `Today` button rather than in place of either, and never the **day title**; and it
is deliberately not a calendar month grid, because a grid is a look-back view and Epic #1 excludes
those by name. It is always drawn. Forward it reaches to the last date the system supports, so there
is always another day to pick and there is nothing for it to be **offered** or not offered about —
the one way it differs from the `Today` button beside it. Distinct from the **commitments screen**'s
date picker, which picks the day a commitment is **kept from**: that one picks a date to define a
commitment, this one picks a day to look at, and they are never the same control. Agreed 2026-09-09
at the grill of `add-day-picker` (#176). **Since 2027-01-01 there is no `Today` button** for it to stand
beside: tapping the Day tab again is the way back to today (ADR-1045 decision 13), and the picker
stands beside the chevrons alone.

**Amended 2026-09-09**, at the grill of `shorten-day-title` (#182). The picker sits **between the
chevrons**, and it is **what says the date** — the day of the month, the month and the year the day
screen is showing. It is still its own control and still not the **day title**, but the sentence
above saying it sits beside the title rather than where the title's date was no longer holds: the
title kept only its weekday, and the date it gave up is the picker's. Two things follow and are part
of the amendment. The date is drawn by the platform, so it is said in **the device's** words and not
the app's — the one place in this app where that is true, taken deliberately and at the cost that
nothing the app owns can state which date is on screen. And the picker is now the answer anything
asks when it needs to know *which* day a screen is showing, which is the day its **reach** opens on.

**Amended 2026-09-28**, by `chore/day-as-title` (PR #345) and at the grooming pass for B-065. The
picker is opened from the **date row** under the day's name, which says the date and takes the tap,
and it is **a month calendar**. The sentence above calling it deliberately not a calendar month
grid is withdrawn, and so is its reason: Epic #1 excludes graphs and per-area detail pages, and
names no grid. A grid that only reaches a day and marks no day kept or missed is not a look-back.
The date is the app's to say again, "25 September 2026" and "Today, 25 September 2026" on the
**today**, in fixed British English words, so the half of the amendment above about the device's
words no longer holds.

**Amended 2026-10-13**, at the grill of `reach-any-past-day` (#419). The picker reaches back to the
calendar's first day, 1 January 1583, as **day navigation** does, whatever the **roster** holds, and
it opens on the day being shown. No pick is refused. It marks no day: it is the stock graphical
control, which cannot, and the earliest day anything was **kept from** is the **week strip**'s to
mark. ADR-1048, amended the same day.

**Reach** — what a day screen says about its **day picker**, as one answer rather than as two dates
anything outside could have worked out: the day the picker opens on, which is the day being shown,
and the earliest day it reaches. The earliest is the earliest day anything on the **roster** has been
**kept from** — every commitment the roster holds, the ones stopped and the ones **removed**
included, because their days still hold records and a floor that rose when you retired something
would put a day you actually kept out of reach — or the day being shown, whichever is earlier, so
that a person who stepped below it can always get back to where they were. Where there is nothing to
take an earliest day from, which is a roster that cannot be read rather than a first launch, it is
the **today** the screen was handed. **A reach bounds the control and never the screen**: **day
navigation** still steps as far back and as far forward as the calendar goes and adds no bound of its
own, and a reach that rises above the day being shown — a commitment edited, a roster read again —
leaves that day showing, because a reach never moves a person off the day they are looking at. It is
answered from what the screen holds, in the way § *Offered* above says the way back to today is.
Agreed 2026-09-09 at the grill of `add-day-picker` (#176).

**Retired 2026-10-13**, at the B-082 grooming pass and the grill of `reach-any-past-day` (#419). With
the floor gone, a reach could only ever say "opens on the day shown, reaches the calendar's start",
so the word names nothing and no new term replaces it. The **day picker** and the **week strip**
reach every day the calendar holds. The earliest day anything on the roster was kept from survives
only as the strip's mark, which is described under § *Week strip* and has no name of its own.
ADR-1048, amended the same day.

**Date row** — the line under the day's name on a day screen that says the date being shown, in
the app's own words: "28 September 2026", with *Today* in front on the **today** and on no other day,
which is how the head says whether this is today. A tap on it opens the **day picker**.
It says the month and the year, which nothing else on the head does. Named 2026-09-28, at the grill
of `add-week-strip` (#346), for what `chore/day-as-title` (PR #345) drew.

**Week strip** — the seven days of a **week** that a day screen draws under the day's name, for
reaching any of them in one tap. A tap shows that day, as the **day picker** would. It marks two
things and nothing else: which of the seven is the day being shown, and which is the **today**. It
says nothing about how any day went, whether kept, missed or due, because seven days in a row is the
shape a streak is drawn in (§ *Product principles*, *Nothing congratulates you*). It holds the week
the shown day lies in. It can be paged to the week before or after without moving the shown day, and
a paged week marks no day as shown. Any move of the day, whether a swipe, the day picker, the way back
to today or a tap on the strip, brings it back to the shown day's week. When it lands, the chevrons leave, and
the strip is what shows the day swipe. Agreed 2026-09-28 at the grooming pass for B-065; how far back
it pages, and what it does with a day before the **reach**, are for that Story's grill.

**Amended 2026-09-28**, at the grill of `add-week-strip` (#346). Each day is said by a single letter,
"M T W T F S S", over its day of the month. A day earlier than the **reach** is drawn faded and takes
no tap, as a row that offers nothing does, so the strip is seven days at every week; the day being
shown is not a target either, having nowhere to go. A tap replaces the day where it stands, with no
slide, as *Today* and the day picker do. Past either end of the calendar, in the week of 1 January
1583 and the week of 31 December 9999, a day keeps its letter and holds no date. How far the strip
pages is still `page-the-week-strip`'s (#347).

**Amended 2026-09-28**, at the grill of `page-the-week-strip` (#347), and again at its G7 the same
day, once the owner had paged it on the phone. **A page moves the day**: the B-065 pass's "without
moving the shown day" and "a paged week marks no day as shown" are withdrawn, so the strip only ever
holds the shown day's week and there is no paged state to come back from. A page is a day move like
the others, left to the week after and right to the week before, and **it keeps the weekday**: a
Wednesday pages to the Wednesday before or after, the **today** included. Where that weekday is
earlier than the **reach**, it lands on the reach's earliest day instead, and past the calendar's
last day on that day; it pages back as far as the week holding the reach's earliest day and forward
as far as the calendar goes. It is made two ways: a swipe on the strip, which slides the strip under
the finger, and a **chevron** either side of the strip, which is drawn faded and takes no tap where a page
would do nothing. While the strip slides, the week coming in marks no day as shown, only the today;
the rows are replaced where they stand once it lands, and under the day swipe on the rows the strip
still redraws in place. The chevrons #346 took off the head come back here as the week's, not the
day's: they page weeks, never step one day.

**Amended 2026-10-12**, while writing the delta of `say-days-away` (#401). The strip marks a third
thing: each day inside **days away**, by a small dot under its number, as that Story's grill chose.
It says the person said the day owes nothing, never how a day went, so it is not a streak's mark.

**Amended 2026-10-13**, at the grill of `reach-any-past-day` (#419). No day is faded for being early.
Every day that holds a date takes a tap, except the day being shown, and a page back keeps its
weekday as far as the calendar goes, landing on 1 January 1583 where the weekday would fall before
it. The sentences above about a day earlier than the **reach** are withdrawn. The strip marks a
fourth thing: the earliest day anything on the **roster** is **kept from**, stopped commitments
counting and deleted ones not, by a short dash under its number in the dot's slot. The dash is grey,
or inside the capsule in its text colour where that day is shown. It is drawn wherever that day
falls, a future day included, and on the week sliding in as well as the week shown. Where the
roster answers no day, nothing is marked. It says where tracking began, never how a day went, and
VoiceOver says nothing of it. It never shares a day with the days-away dot, because days away lie
after a commitment's first day.

**Day screen** — the day view a person is actually looking at, together with what it takes to answer
and to keep an answer: the **record store** it reads a history from and writes a tick back to, the
**roster store** it reads its commitments from, and the
**today** it was handed when the app was shown. It is what `day-screen` is the capability of, and it
is the first thing in the product that is not a value — a day view is what it holds, and holding one
is what a day screen does.

Deliberately not the **day view**, which is an answer and holds neither a store nor a today, and
deliberately not the **app shell**, which draws a day screen and decides nothing. The line between
the last two is the one that matters: everything a day screen does could be wrong in a way a test
would catch — which day it opened on, whether a tick was kept, what it does when the store will not
open — so it lives behind the seam in `DayByDayKit` with the rest of the requirements, and what is
left in `src/DayByDay` is a SwiftUI body and the clock reading that hands it a today. Agreed
2026-09-03 at the third grooming pass's Feature grill.

**Amended 2026-09-04**, at the grill of `add-screen-navigation` (#93). A day screen holds **two**
days, not one: the **today** it was handed, and the **day it is showing**, which starts as the today
and is what navigation moves. It steps one calendar day either way and straight back to today, and a
step with nowhere to go leaves it as it was rather than saying so. It **keeps the day it is showing
when the app is shown again**, so a day being filled in is not lost to a glance at another app —
except where it is showing today, in which case it follows onto the new day, which is what a morning
visit landing on the morning rather than on the night before requires. That exception needs no state
of its own: it is a comparison of the two days the screen already holds, and stepping back onto
today re-arms it.

It **keeps a change before it says so**: a tick made on a day screen is kept at the record's place
first, and only then does the day view say the commitment is kept — the day view is formed again
from the record as it then stands rather than the one being held being altered. What a person reads
is therefore never ahead of what is on the disk, and a change that could not be kept is refused,
reported and left out of the day view entirely. **Reported** means told on the row that was
tapped, under its name, and it stays said until the app is **shown** again or a tick on any row
is kept — the same lifetime a day screen **without its record** has, so there is one rule for how
long the screen says something is wrong rather than two. Every refused tick is told the same way:
a tick refused on a record that could be read has no cause a person can act on differently, which
is the reasoning ADR-1021 already applied to a record that could not be opened. Agreed 2026-09-03
at the fourth grooming pass's Feature grill, for B-027. It is not the tick's owner: which tick a tap means
is the row's answer and what a tick is and where it is held are `record`'s, and a day screen adds
nothing to either.

**Amended 2026-09-06**, at the grill of `add-refused-tick-notice` (#100). The notice has **three
ends, not two**: the app being shown again, a change reaching the record's place, and **the day the
screen is showing changing**. The third is new — a notice is about a tap on a row of the day you
were on, and a day you have moved away from has no row to say it under; a move with nowhere to go
is not one of them, because that leaves a day screen exactly as it was and the person has not left
the day they tapped on. The second is widened from a tick made to **any change that lands**,
a take-back included, since the notice means the place would not take your change. There is **at
most one notice on a screen**, on the row tapped last, because one refusal is one event. It is
silent where there was **no tick to refuse**: a tap on a screen that is not keeping a record, whose
own statement already says more, and a tap on a row for a day that has **not arrived**, which offers
no tick at all. And it is **not** what the screen says about **keeping a record** — that answer is
about whether the store opened at its place and is formed again only on being shown, so a refused
write does not change it.

**Amended 2026-09-07**, at the grill of `add-number-entry` (#139). A notice **may name a cause, and
does exactly where a person can act on that cause differently** — which is ADR-1021's own test, not a
departure from it. Two causes are named and no others: a value committed in a **number entry** that is
not a number, and a number outside the **range** its commitment declares, told by naming the bounds.
Every refusal by the place still names nothing, because "try again" is the whole of what anyone can
do about one; it is false for the other two, which are refused for ever however often they are
committed. The words are the package's own (ADR-1022) and the lifetime is untouched — still three
ends, still at most one notice per screen. **Closing an entry without committing it is not a fourth
end**: nothing was asked of the screen, so nothing about it changed. ADR-1036.

**Amended 2026-09-04**, at the grill of `add-roster-store` (#103). A day screen holds **two stores**,
at two places, and reports on each separately. It holds **no list of commitments**: it asks its roster
what it had not stopped keeping **on the day it is showing**, every time it forms a day view, which is
the only way the day a commitment was **kept until** can be seen at all — without it a past day would
draw today's list. The commitments it is *handed* are **day one**, and they are what it takes on when
the roster it read holds nothing at all; from then on what it draws is the roster's answer. A day
screen **without its roster** is the sibling of the one below and is not the same thing: it draws its
day and no rows, because what a date asks of a person is exactly what a roster answers, and it writes
nothing over what it could not read.

**Amended 2026-09-04**, at `add-commitments-screen` (#104). Being **shown** is no longer the only
moment a day screen opens its **roster place**: being **returned to** is the other, and it is the
person walking back from the **commitments screen** rather than the app coming in front of them.
The two are not the same moment and being returned to does three things fewer — it takes no new
today, it moves no day, and it does not read the record, so what a screen says about a record it
could not read goes on being said for exactly as long as it did before, until the app is shown
again. It exists because the roster place has a second writer; without it a commitment defined on
the other screen would not be drawn until the app had been backgrounded and brought back. Day one
and an unreadable roster behave on the way back exactly as they do at either other moment: being
returned to adds no rule of its own.

A day screen **without its record** is one whose store would not open. It is still a day screen: it
draws the day, because what a date asks of a person needs no record to answer, and it says that it
is keeping none. It takes no tick at all — not into memory, not to be kept later — because a tick
shown as made and not kept is exactly the record this product exists not to lose, and it leaves what
is at the place untouched for a person or a later version of the app to recover. The condition lasts
only until the app is shown again, since being shown opens the store afresh.

Every way a store can refuse to open is answered the same way here, but one of them is **named**: a
record **written by a later version of DayByDay**. That record is whole and it is the app that is
behind, so the person's answer is to update the app and leave the file completely alone — where a
screen saying only that something is wrong with the record invites deleting it, which is the loss
this product exists to prevent. No other reason leaves a person anything different to do, so no
other reason is told apart. ADR-1021, settled by the owner at the Feature grill on 2026-09-03 and
sharpened by them on the same day on `add-day-screen`'s question round; recorded by
`add-day-screen` (#91).

**Amended 2026-09-15**, at the grill of B-009, `FEAT: restore`. A day screen without its record now
says one thing more: that a **copy** can be **restored**, and where. It still keeps nothing, still
touches nothing at the place, and still says nothing on a fresh install, where there is nothing to
restore and a line would be a nag.

**Amended 2026-12-28**, while writing the delta of `move-to-tabs` (#448). The day screen is the
**Day** tab, beside **Lists**. Coming back to it is choosing that tab, and closing **Settings**:
leaving a page under Lists is not, since the menu stands under it. A day moved to is kept while the
app is shown again on the same day and no longer: on a later day the screen shows the new today,
unless something is open over it, when it stays on its day so that what is typed there is kept on
that day. ADR-1026. What it keeps is always kept on what its places then hold, a page under Lists
being able to write there while this screen is open. ADR-1071.

**Amended 2026-12-29**, at the grill of `add-week-screen` (#454). The **Week** tab stands between **Day** and
**Lists**, and coming back from it is the same choosing of a tab. The **week screen** writes nothing, so
nothing on this screen has to reckon with it.

**Commitments screen** — where a person manages what they keep, rather than what a day asks of
them: the list of the commitments the roster is keeping, the form that defines a new one from a
name, a rhythm and the day it is kept from, and the way to stop keeping one. Beside that list it
shows **what they have stopped**, which is the only way the roster's rule that offering a stopped
commitment again *takes it up* can be reached from a phone — a person who had to retype a name,
rebuild a rhythm and match a kept-from day exactly would in practice be making a different
commitment. Both lists are in the order the roster took its commitments on, and an entry is a name
and the **rhythm in words**: saying a rhythm in words is a rule about how a **schedule** is said and
belongs to that capability, whichever screen reads it — and since 2026-09-06 this screen does, in
both lists, and until 2026-09-09 in the form's live preview too, which `add-commitment-editing`
(#148, merged as #188) took out (B-036).

It is the second thing in the product that is not a value, and the first that **refuses something
the engine accepts**: a weekday set with no days in it is a legal schedule, due on nothing, and a
commitment made on one is a commitment a person would never see again. That refusal is the
screen's own and not the rule engine's, which goes on accepting the value. Deliberately not the
**day screen**, which is one day and what it asks of you; the two share a **roster place** and are
each other's only writer, which is why a day screen returned to reads its roster again rather than
drawing the list it opened with. Agreed 2026-09-04 at the grill of `add-commitments-screen` (#104).

**Amended 2026-09-06**, at `add-commitments-screen`'s third review pass. A commitments screen also
keeps a **refused change**, so that how long a person is told about one is this capability's answer
rather than whatever happens to be drawing the screen.

**Amended 2026-09-06**, at the grill of `add-rhythm-in-words` (#144). An entry in either list is a
name **and the rhythm in words**, and the form says in words the rhythm it is building as it is
built. Neither the kind its days take nor the day it is kept from is said. Two commitments alike in
name are therefore told apart when their rhythms differ and not when they do not, which is as far as
a screen can go without judging what the roster accepts.

**Amended 2026-09-07**, at the grill of `add-roster-removal` (#145). A commitments screen also
**removes** a commitment, from either list, and it is the one change the screen makes only after the
person has typed the commitment's name back — exactly as it was given, surrounding blank space
aside. Until the name matches there is nothing to confirm, and nothing is refused or said: the match
is the whole of the check. A removed commitment is in neither list. Stopping through this screen now
keeps a commitment until the day **before** the one the screen was handed, and removing a kept one
does the same; see **Kept until**.

**Amended 2026-09-07**, at the grill of `add-roster-order` (#146). A commitments screen also
**moves** a commitment, and this is where the order a **day screen** draws in is set. It is offered
on the kept list alone, because a stopped commitment already has its place; a move it will not make
is the fifth kind of **refused change**, and a commitment dropped back where it already was is not
one of them — that is a move the screen makes, whose result is the roster it already had, and it
neither writes anything nor answers a notice already standing.

**Amended 2026-09-08**, at the grill of `add-commitment-category` (#147). A commitments screen also
**gives a commitment a category and takes one off**, on the form that defines one and on the kept
list afterwards, and it **offers the categories already in use** rather than asking for the word
twice. Its kept list is drawn in groups, placed as a **day view** places them — a group where its
first commitment sits, the uncategorised last and unheaded — while the stopped list stays one flat
list, since it is not what a person reads daily. Its **move** now carries a second meaning: a row
moved into another group is moved *and* recategorised, and one moved among the uncategorised has
its category cleared. A category it will not change is a **refused change** like every other, and
the categories it offers are read off the roster it is drawing, so a word its last commitment lets
go is gone from the form as well.

**Corrected 2026-09-08**, at the § 9.5 walkthrough of the same Story, replacing a paragraph written
after its residual round that said a commitments screen answers *the group a drop would join* while
a drag is live. **A drop carries the group it landed in**, and the offset it carries is counted over
the entries drawn in that group rather than over the whole list the screen draws. The rule it
replaces — a drop on the seam between two groups joins the one below — was tried on the phone and
failed on the case it was cheapest about: over a flat list the place after a group's last row and
the place before the next group's first are one offset, so the end of a group was unreachable and a
row could not be appended to one at all. Counting inside the group gives those two places one offset
each. There is then no seam between groups for a drop to be ambiguous about, so the screen answers
nothing extra about where a drag would land: what a person sees is the group they are dragging in,
which the **app shell** draws as a section and which cannot move with the row.

**Corrected again 2026-09-08**, at the second walkthrough, and this one is about the gesture and not
about the screen; the amendment above reads *move* where it first read *drag*. A commitments screen
still moves a commitment by being given a commitment, a group and an offset counted inside that
group, and it still puts one under a category; both are what its requirements say and both are
tested. **What a person does with them is narrower than was written.**
A drag on the kept list reorders a row **within its own group** and no further, because `.onMove`
names one collection and a group is a section; **refiling across groups is the row's *Category*
action**, which is offered on the kept list beside *Stop* and *Remove*. The drag that was to cross
groups was specified, built, walked on the phone, rebuilt and walked again, and given up
(`add-commitment-category`'s `grill.md` § *Settled* 27). It is a want again — **B-041** — and it is
not #168's: that Story turned out to need no drag layer, so the want is captured rather than carried.

**Amended 2026-09-08**, at the grill of `add-category-order` (#168). A commitments screen also
**moves a group among the groups it draws**, and that is where the order the groups are drawn in —
here and on a **day screen** — is set. It is given the category naming the group and a place counted
over the groups it draws that are under a category, and it hands that place to the roster untouched:
unlike a row's move, whose place is counted inside one group and has to be turned into a place in the
roster's order here, a group's place is the same number at both. A group it draws none of — the group
of the commitments under no category among them — and a place those groups do not have each ask for
no change, so it does nothing and says nothing; one it could not keep is the **seventh** kind of
**refused change**, and the first to name a **category** rather than a commitment, because a person
tapped a heading and naming one of the rows under it would point at something they did not touch.
Its stopped list is drawn in the roster's new order afterwards, since a stopped commitment under the
moved category travels with the group like every other. What a person taps is *Move up* and *Move
down* in Edit mode, which is the **app shell**'s and carries no requirement: up and down are
derivable from a place and not the reverse.

**Amended 2026-09-09**, at `add-commitment-editing` (#148). A commitments screen also **changes** a
commitment, on either of its lists, from the same four things it defines one from — and that is why
they are four rather than five: **one form defines and changes**, reached by a `+` in the toolbar for
one and from a row for the other, drawn as a sheet so the list stays behind it. Which of the two acts
under **changing a commitment** a save performs is worked out from the four and never asked: the
screen carries the records over and replaces the roster's entry for a name or a day kept from, and
supersedes for a rhythm, and where a save asks for both it does the first and then the second. It is
the first screen to write at **two places in one act** — the record place before the roster place, so
that a second write that fails can be repaired by asking for the same change again — and a change it
could not keep is told the same way whichever of the two would not take it. A change is the **eighth**
kind of **refused change** and names the commitment that was tapped rather than the one it would have
produced, which does not exist. It carries two refusals nothing before it could produce: a change a
**stopped** commitment does not take, which is anything but a rename, and a day already recorded on
that the change would leave not due. A commitment on neither list asks for no change, so a **removed**
one is unreachable here without a refusal of its own. What the screen says about a commitment, so a
form can start from what it is, is its name, its rhythm, its day kept from, its category and whether
the last two can be changed at all — and no words a person reads, as ever. The **live rhythm preview
under the form is gone** (B-036), and the sentence about it in the 2026-09-06 amendment above is
withdrawn: a rhythm is still said in words on both lists and on a day screen's rows, and no longer for
a rhythm nobody has committed to.

**Amended 2026-09-09**, at the grill of `rework-commitment-row-actions` (#192), and it takes
something away. **A commitments screen no longer puts a commitment under a category**: the act, the
row's *Category* swipe and the sheet behind it are all withdrawn, and a **change** is the only thing
on this screen that writes a category **without a drag**. A move still carries one, exactly as
§ *Move* above says — a row dropped into another group is put under that group's category — so what
went is the act that wrote a category on its own. What survives is the **offering** — the categories
the commitments it keeps are under, each once, in the order it draws its groups, none from the
stopped list — which the change sheet now reads, and which is a requirement of its own rather than
half of another. So the 2026-09-08 correction above is wrong where it says refiling across groups is
the row's *Category* action offered beside *Stop* and *Remove*: it is the change sheet's category
field, reached the same way any change is. One consequence is accepted knowingly: a **stopped**
commitment's category becomes changeable, which `put` always refused, because a change may alter a
stopped commitment's name and category and now nothing else on this screen refuses it.

**Corrected 2026-12-28** (B-041, PR #464): a drag on the kept list crosses groups, so the second 2026-09-08
correction above no longer holds where it says a row is reordered within its own group and no further. See
§ *Move*.

**Amended 2026-09-10**, at the grill of `add-kind-to-commitments-screen` (#142). A commitments screen
defines a commitment from **five** things: a name, a rhythm, the day it is kept from, a category and
the **kind** its days take, all four kinds offered and the **tick** offered for a new one. The
2026-09-09 amendment's reasoning that they are "four rather than five" is withdrawn — one form still
serves both acts, and what a **change** does with the fifth field is *show* it and never ask about it,
because a kind never changes. What the screen says a commitment is made of now includes the kind,
with the **range** or the **target** that kind carries, so a sheet opened on "Mood" reads Number, 1 to
10 rather than a form that has quietly shed two fields. This is also the first screen field a person
types a **number** into that the **app shell** does not form for them: a range end and a target arrive
as text, exactly as typed, and the screen judges them — deliberately unlike three of the four
rhythms, whose number the shell has already made, and deliberately like a **number entry** on a day
screen's row. Two refusals come with it, *a range that is not a range* and *a target that is not a
target*, each collapsing three ways to fail for ADR-1021's reason; neither is a new **kind** of
refused change, so the seven below stand. ADR-1046.

**Amended 2026-09-15**, at the grill of `look-back-at-a-tick` (#272). A commitments screen also
**answers a look-back** at a commitment on either of its lists, and an entry's **tap is the door to
it**. The tap was taken away on 2026-09-09 at `rework-commitment-row-actions` (#192) because it
opened the change sheet, which mutates; what is restored is not that, but what a tap on a list entry
under a navigation stack means — looking. The swipes stay the doors for acting, unchanged: Edit
leading, Stop, Remove and Resume trailing. The screen is the one place in the kit that holds a
roster, a record and a **today** together, which is why the look-back is its answer rather than a
second screen's; it answers none at a commitment on neither list, and none at all while it cannot
read either place.

**The kinds of refused change are counted in one place and numbered nowhere.**
Withdrawing the category kind renumbers every kind after it, so the ordinals above are withdrawn with
it: a **group move** is a refused change that names a **category** rather than a commitment — the
only one that does — and a **change** is a refused change that names the commitment tapped rather
than the one it would have produced. Neither is *the seventh* or *the eighth* any more, and no
requirement states a kind's position. The archived change folders that cite one keep their ordinals
and go on describing the specs they were written against.

**Amended 2026-09-15**, at the grill of `make-a-copy` (#266). A commitments screen also holds the way
a history leaves the phone: beside its two lists, in a place of its own, it offers a **copy** on
request — the first of the three things `FEAT: restore` (#264) puts there, with **restore** and the
**copy place** to follow. A copy it cannot make is a **refused change** like any other, replacing the
one held and naming the store that would not read; a copy it has made leaves nothing on the screen,
because the screen cannot know whether the share sheet kept it.

**Amended 2026-09-29**, at the grooming pass for B-067. The **copy**, the **copy place**, the
**take-out**, the **restore** and the **birthday** switch leave this screen for **Settings** when that
lands, and the commitments screen becomes the roster alone: its two lists and what is done to them.
What moves is where these are drawn, not what they do. A commitments screen still makes, takes out and
restores a copy exactly as above; it is only drawn from Settings.

**Amended 2026-10-02**, while the delta of `add-happening` (#375) was written. A commitments screen
also holds the **happenings**, in a section of its own below its two lists, where one is made and
renamed on a sheet of one field. Its two lists are still the roster alone: nothing done to a happening
reaches the roster's places, writes a **copy**, or ends or replaces a **refused change** or a **sheet
refusal**, and what a happening's sheet tells is a third thing beside both, ended as a sheet refusal
is — by its field edited, the next ask, the sheet closing or the app being shown.

**Amended 2026-12-28**, while writing the delta of `move-to-tabs` (#448). One commitments screen
stands behind three pages under **Lists**, drawn each on its own: Commitments with its two lists,
**Happenings** and **Days away**, neither of the last two any longer below the lists. "On the
commitments screen" said of a happening or of days away now means their page. It is no longer
rebuilt at every visit: a page stays open while a person is on the **day screen**, and when they
come back it is **returned to**, reading its places again and going on saying whatever it said. What
it keeps is judged and kept on what its places hold at that moment, whichever screen wrote them.
ADR-1071.

**Refused change** — the change a screen was asked for last and would not make: which change it was,
the commitment it was asked about where there is one, and why it was refused. A screen keeps at most
one, because one refusal is one event and the ask a person is waiting on an answer for is the one
they just made; asking for another change replaces it. It lasts until the app is **shown** again or
until a change reaches the place the screen writes at, and nothing else ends it — in particular no
clock, since nothing here reads one. It is deliberately **not the words a person reads**: a refused
change is a fact about what happened, and the sentence said for each one is the **app shell**'s, the
same division the roster state already runs on. Named at `add-commitments-screen` (#104), 2026-09-06,
where three unwritten lifetimes in a SwiftUI view were what it replaced.

It is the **commitments screen**'s word, and the **day screen** has its own for the neighbouring
thing: the *notice* `add-refused-tick-notice` (#100) landed, amended onto **Row** above. They share a
lifetime and differ in what they carry, deliberately. A notice is told **on a row**, names no cause
because a refused tick leaves a person one thing to do (ADR-1021), and ends on a third condition a
commitments screen has no equivalent of — the day being shown changing. A refused change names
**which change and why**, because the commitments screen's five refusals are five different things
to do. Two words for two things, not one thing twice; if a third screen wants the same shape, that is
the point at which one word should replace both.

**Amended 2026-09-15**, at the grill of `place-sheet-refusals` (#261). On the **commitment sheet** a
refused change is told **under the field it is about** — the name, the weekday chips, the rhythm's
number, the range row, the target — and **at the foot of the form** where it is
about the whole change: already kept, a place that could not be written, records already under that,
or both the rhythm and the kept-from day moved at once. What is told under a field ends when that
field is edited and not when another is; the foot ends on the next save; and closing the sheet ends
whatever it told, so a sheet opened again tells nothing. One is told at a time on a sheet, the one
asked last. That is a third end condition the refused change on the lists has
never had, and it is the shape the day screen's one-off entry already has; whether it is the refused
change gaining a place or a second thing beside it — the point above at which one word should
replace both — is the delta's to say. The words a person reads are still the **app shell**'s.

**Sheet refusal** — the delta's answer to that, and a second thing beside the refused change rather
than a place added to it: the refusal a **commitment sheet** is telling and which of its fields —
the name, the rhythm, the day kept from, the range, the target — it is about,
about *no* field being what puts it at the foot of the form. A screen tells one at a time. Two
values, because the refused change belongs to the two lists as much as to the sheet, and a name
typed on a sheet must not end a refusal told beside a row; the **day screen** already divides its
*notice* from what it tells under a one-off name field for the same reason. Named at
`place-sheet-refusals` (#261), 2026-09-15.

**Record place** — the one place a day screen keeps its record at, and the only thing about the
record that is a day screen's to choose. It is a file inside the directory the platform reserves for
an application's own supporting data, in a directory of this app's own, and it is the same place
every time it is asked for, because the app opened again has to read what the app before it wrote.
It is deliberately not the caches directory, which the system empties when it is short of space, nor
the temporary directory, which no backup carries. The choice lands here because it lands nowhere
else: a **store** keeps a history at whatever place it is given and cannot refuse a bad one from
where it sits, and the **app shell** decides nothing. Agreed 2026-09-03 at the grill of
`add-day-screen` (#91).

**Roster place** — the one place a day screen keeps its roster at, chosen exactly as the **record
place** is and for the same reasons: a file in a directory of this app's own inside the platform's
application-support directory, the same place every time it is asked for, and never the caches
directory the system empties nor the temporary directory no backup carries. It is deliberately **not
the record place**: two values kept independently need two files, so that taking on a commitment
never rewrites a history and one file that will not open never takes the other down with it. The
choice lands on the day screen because it lands nowhere else — a **roster store** keeps a roster at
whatever place it is given and cannot refuse a bad one from where it sits, and the **app shell**
decides nothing. Agreed 2026-09-04 at the grill of `add-roster-store` (#103).

**One-off place** — the one place a day screen keeps its **one-offs** at, chosen exactly as the
**record place** and the **roster place** are, and a file of its own beside both, so that a one-off
file that will not open never takes the record or the roster down with it. A day screen that cannot
read it draws its commitments as ever, draws no *One-offs* group, says it is keeping no one-offs and
leaves what is there untouched, naming a file written by a later version as the record does
(ADR-1021). A one-off change shares the day screen's one **notice**: a refused one replaces a notice
on any row, and one that lands ends it. It does not move the earliest day the **week strip** marks, which stays the roster's.
Agreed 2026-09-14 at the grill of `draw-one-offs-on-day-screen` (#243).

**Birthday place** — the one place a day screen keeps its **birthday** ticks at, the **birthday
store**'s file, chosen exactly as the **one-off place** is and a file of its own beside the other
three and beside the birthday switch's, so that ticks that will not open never take a record, a
roster or the one-offs down with them. It is read when the day screen is opened and when the app is
shown again, whether or not birthdays are on, and never written but by a tick. A day screen that
cannot read it still draws the day's birthdays, every one unticked, keeps no tick, and says why in one
line, naming a file written by a later version as the other three do. Agreed 2026-09-24 while
writing the delta of `draw-birthdays-on-day-screen` (#328).

**Amended 2026-09-24**, while writing the delta of `carry-birthdays-in-a-copy` (#329). A **restore**
writes it too, whole or not at all, so a day screen returned to from a commitments screen that
restored a copy reads it again, and "never written but by a tick" above is withdrawn. The commitments
screen and the **copy place** read it where the day screen keeps it: a screen given no birthday place
keeps its ticks in the file of that name beside its **record place**, which in the app is this one.

**Happening place** — the one place the **happenings** are kept at, the **happening store**'s file,
chosen exactly as the other four are and a file of its own beside them, so a happening file that will
not open never takes a record, a roster, the one-offs or the birthday ticks down with it. A
commitments screen that cannot read it lists no happening and says why, naming a file written by a
later version as the others do; it makes and renames none, leaves what is there untouched, and keeps
its commitments as ever. Agreed 2026-10-02 while writing the delta of `add-happening` (#375).

**Amended 2026-10-04**, while writing the delta of `carry-happenings-in-a-copy` (#380). A **restore**
writes it too, whole or not at all, and a torn restore is undone there with the other four. The
**copy place** reads it where the screens keep it, beside the **record place**. It is named last of
the five wherever stores are named, and read on its own merits where a torn save or restore cannot
be undone. A **day screen** that cannot read it says that a copy can be restored.

**Present-idea place** — the one place the **present ideas** are kept at, the **present-idea
store**'s file, a file of its own beside the other five, so an idea file that will not open never
takes a record, a roster, the one-offs, the birthday ticks or the happenings down with it. The
**Birthdays screen** reads it when it is opened and when the app is shown again, whether or not
birthdays are on, and writes it only when an idea is added. A Birthdays screen that cannot read it
still lists every birthday, with no count, adds no idea, leaves what is there untouched, and says why
in one line, naming a file written by a later version as the others do. Agreed 2026-10-13 while
writing the delta of `add-present-idea` (#408).

**Amended 2026-10-13**, at the grill of `carry-present-ideas-in-a-copy` (#410). It is written by
every change a person keeps to an idea — added, changed, deleted, marked given or the mark taken
back — and each writes a copy at the **copy place**. A **restore** writes it too, whole or not at
all, and a torn restore is undone there with the rest; a **take-out** carries its file. A Birthdays
screen that cannot read it says that a copy can be restored, except where the file was written by a
later version; a person's page does not. The **copy place** reads it beside the **record place**, as
a torn restore is undone there; it is named last of the six wherever stores are named, and read on
its own merits where a torn save or restore cannot be undone. Added while writing the delta.

**Meal place** — the one place the **meals** are kept at, the **meal store**'s file, a file of its own
beside the other six, so a meal file that will not open takes nothing else down with it. The **Meals
screen** reads it when it is opened and when the app is shown again, and is all that writes it. A Meals
screen that cannot read it lists no meal, adds none, leaves what is there untouched, and says why in one
line, naming a file written by a later version as the others do. Agreed 2026-12-29 while writing the
delta of `add-meal` (#456).

**Amended 2026-12-30**, while writing the delta of `carry-meals-in-a-copy` (#459). A **restore** writes it
as well, and leaves it alone where the **copy** says nothing of meals. The **copy place** reads it beside
the **record place**, a torn restore is undone there, and a **take-out** carries its file; it is named last of
the seven wherever stores are named. A Meals screen that cannot read it says that a copy can be restored,
except where the file was written by a later version.

**Copy** — one file holding what the **record store**, the **roster store** and the one-off store
hold at one moment, written for a person to keep somewhere the phone is not: their own files,
another device, a folder they chose. It is the whole of a history and never part of one — a record
without its roster is numbers with no names. It is deliberately **not a backup** in the platform's
sense, which this app does not lean on for a phone it never reached through a store, and **not a
sync**, because nothing ever reads a copy back except a **restore** the person asked for. The app
writes one whenever the person asks, and writes one on its own at the **copy place** every time a
change is kept, so that copy is at most one change behind; it is one file overwritten whole, a
mirror of now and never of yesterday — *restore, not undo*, since taking a record back is what a
mistake gets. Agreed 2026-09-15 at the grill of B-009, `FEAT: restore`; the copy the app writes on
its own was the owner's call against the recommendation to start by hand alone.

**Amended 2026-09-15**, at the grill of `make-a-copy` (#266). A copy holds what the app *reads* from
the three stores, written in the form the app writes now — never the files as they lie, so a torn
save is undone before a copy is taken and a copy of an earlier-form store is a current-form copy. It
carries a form of its own, and the **moment** it was made, which no store carries and none will: a
copy is the one thing here that knows when. It is taken whole or not at all — a store that cannot be
read refuses the copy, and what leaves the phone then is a take-out of the file as it stands, which
is `take-out-an-unreadable-store` (#270) — and a copy of nothing is still a copy, since putting it
back empties the phone and says so. The one a person asks for leaves through the share sheet under a
name that says when it was made, as a file of its own kind, and leaves no trace behind on the phone.

**Amended 2026-09-16**, at the grill of `copy-on-every-change` (#268). The copy written on the app's
own follows a change the person kept, from either screen, a restore included — never a repair the
app makes on opening, which puts back what the copy already mirrors. It is a consequence of the
change and never a condition of it: a copy that cannot be made refuses no change, and the next kept
change tries again. A copy the person asks for is not the last copy the **commitments screen** speaks
of; that line is about the **copy place** alone.

**Amended 2026-09-21**, while the delta of `take-out-an-unreadable-store` (#270) was being written. A
copy refused over a store, and a copy the app stopped making on its own, each say which of two things
is so about the store they name: it could not be read, or it was written by a later version of the
app. One file then carries one cause wherever it is spoken of, rather than *must not be deleted* on
one screen and *could not be read* on another — the reading of a later-form store the **day screen**
and the **roster** line have had all along.

**Amended 2026-09-24**, at the Feature grill of B-059, `FEAT: birthday` (#322). A copy also holds
what the app reads from the store that keeps **birthday** ticks, so the fourth store is carried like
the three before it.

**Amended 2026-09-24**, at the grill of `carry-birthdays-in-a-copy` (#329). The ticks are carried
whatever the birthday switch says, since turning it off forgets nothing; ticks that cannot be read
refuse the copy, even while birthdays are off, and are named as the person's **birthday ticks**. A
tick made or taken back is a change kept, so the copy at the **copy place** follows it. A copy made
before copies carried ticks holds none, and restoring it takes the phone's ticks away, like
everything else it does not hold.

**Amended 2026-12-30**, while writing the delta of `carry-meals-in-a-copy` (#459). A copy also holds the
**meals**, in the order of the whole list, and the **selected** ones in theirs, and is refused whole where they
cannot be read. A copy made before copies held meals **says nothing of them**, which is not the same as holding
none: it is the one store an older copy is not read as holding empty. Meals that contradict each other make a
damaged copy.

**Moment** — when something happened, said to the minute: a **calendar date**, an hour of that day
and a minute of that hour, in the reckoning of the phone it was formed on. It is the only thing here
that knows a time of day, and it exists because a **copy** carries one; no **store** holds a moment
and none will. Like a **today**, it is read from a clock at the edge of the app and handed in, never
read inside the engine, so the rule engine still speaks calendar dates alone (ADR-1004). An hour
outside the twenty-four or a minute outside the sixty forms no moment, exactly as an impossible
date forms no calendar date. Agreed 2026-09-15, while the delta of `make-a-copy` (#266) was being
written; ADR-1054.

**Amended 2026-10-02**, at the Feature grill of B-076. "No store holds a moment and none will" is
withdrawn: an **occurrence** of a **happening** is a moment, held in the happening's store, because the
owner asked for the time of day an eye migraine came. Nothing else changes — a moment is still read at
the edge of the app, and the rule engine still speaks calendar dates alone, since nothing that is due
ever holds one.

**Time of day** — an hour of a day and a minute of that hour, with no date: what a person sets on the
sheet that notes an **occurrence**, and what an occurrence holds beside its **calendar date** where
it holds a time at all. A **moment** is a date with a time of day; a time of day alone is not one,
and none is formed from an hour outside the twenty-four or a minute outside the sixty. Agreed
2026-10-02 while writing the delta of `note-occurrence-on-day-screen` (#376).

**Copy place** — the one folder a person picked, once, for the app to write its **copy** at on its
own. It is chosen by the person and never named by the app, because it has to be a place that
outlives the phone, and no such place is the app's to name. While there is none, the app copies only
when asked. When it can no longer be written at — the folder gone, the write refused — that is said
on the **commitments screen**, next to when the last copy was made, and nowhere else: the **day
screen** stays quiet, because a stopped copy is looked after where things are looked after and not
nagged about where days are entered. Agreed 2026-09-15 at the grill of B-009, `FEAT: restore`.

**Amended 2026-09-16**, at the grill of `copy-on-every-change` (#268). The copy the app writes there
is one file of a fixed name, and a copy is written the moment the folder is picked, so the line has
something to say at once. A folder picked that already holds a copy — the old phone's, on a new
phone — asks to **restore** it first, and only then becomes the copy place, or is replaced by this
phone's on the person's say; one holding a copy that cannot be read is refused as the copy place
until it is moved. The line names the folder, and says what the last attempt did and when — the
last copy made, or stopped since when and why: the folder cannot be reached, cannot be written, or
a store cannot be read — and only an attempt finds out, never the screen being shown. A person can
forget the copy place, after which the app copies only when asked again; a place picked in another's
stead leaves the old folder's file as it is. A folder on the phone itself is allowed, and nothing is
said about it.

**Amended 2026-09-16**, while the delta of `copy-on-every-change` (#268) was being written. The copy
place is the app's first **setting**: something the app keeps for itself, at a place of its own,
beside the three places rather than among them. The folder, the last copy made there and any stop
are all of it, and they last across the app being closed. No **copy** holds any of it and a
**restore** replaces none of it, because it says where this phone copies to and not what this phone
keeps. The **birthday** switch is the second, on the same terms (amended 2026-09-24, #327).

**Amended 2026-09-29**, at the grooming pass for B-067. Once **Settings** lands, the copy place is
said there, next to when the last copy was made, and nowhere else. The commitments screen no longer
says it.

**Restore** — putting a **copy** back: the record, the roster and the one-offs the phone holds become
what the copy holds, whole, and what was there goes — said before it does, and never merged, since a
merge is sync under another name. It is the answer to a new phone and to a store that cannot be read
alike, and it lives on the **commitments screen**, where a person looks after what they keep; a
**day screen** whose store cannot be read says that a copy can be restored and where, and no more. A
store that cannot be read is also a person's to take **out** of the phone as it stands, by the same
means a copy leaves it, because "left for a person to recover" is empty when no person can reach
it. Agreed 2026-09-15 at the grill of B-009, `FEAT: restore`, under `EPIC: Restore` — opened rather
than `EPIC: Daily commitments` (#1) amended, the owner's decision: #1's exclusion of restore was a
scope statement that still reads true.

**Amended 2026-09-15**, at the grill of `restore-from-a-copy` (#267). What is said first is the
copy's **moment**, and what the phone keeps, has stopped and holds as one-offs against what the copy
does — or, where a store here cannot be read, that what is there goes unread; one tap then puts it
back. A restore is offered whatever the phone's stores hold, readable or not, and a copy of nothing
empties the phone. A copy written in earlier forms is put back in the forms the app writes now. A
restore is whole or nothing: a phone is never left holding part of a copy, and the app makes no copy
of what goes, since saying it first is the safeguard. A restore that cannot be made leaves the phone
as it was and is a **refused change**, for one of four reasons told apart: a file that is **not a
copy** — it does not read as a copy's form and moment at all; a **damaged copy** — it does, and
something inside it does not read; a copy **from a later version** of the app, its own form or any
store's within it; or a store that could not be written. Once it is made, both screens show what the
copy holds at once, and the commitments screen says which copy was put back.

**Amended 2026-09-24**, at the grill of `carry-birthdays-in-a-copy` (#329). A restore puts back the
**birthday** ticks with the rest. What it says first counts none of them, as it counts nothing of the
record, and names them only where the phone's cannot be read. A **day screen** whose birthday ticks
cannot be read says that a copy can be restored, exactly while it is saying those ticks could not
be read.

**Amended 2026-09-29**, at the grooming pass for B-067. A restore moves to **Settings** when that
lands, not the commitments screen, and a **day screen** whose store cannot be read names Settings as
where. That sentence is the one thing the move changes in what the app says.

**Amended 2026-12-30**, while writing the delta of `carry-meals-in-a-copy` (#459). A restore puts back the
**meals** too, and counts them, selected or not, for the copy and for the phone. It has one exception to *what
was there goes*, the owner's decision of 2026-12-29: a copy that says nothing of meals leaves the phone's as
they are, readable or not, and the restore says so before it is made. A new copy that holds no meals leaves
none.

**Take-out** — the files of the three places leaving the phone exactly as they lie, bytes and
names untouched, through the same share sheet a **copy** leaves by. It is offered on the
**commitments screen** only while a store cannot be read — or was written by a later version of the
app — because that is when a copy is refused and the readable files would otherwise be trapped
behind it until a **restore** overwrote them all. It is not a copy: nothing is read, nothing is
undone or brought to the current form, and a save or restore in progress goes out beside the stores,
since the half-written file is what a person recovering the rest needs. It reads the files and
changes nothing at the places, and it leaves nothing on the screen afterwards, for the same reason a
copy does not. A file the phone will not hand over at all makes the take-out a **refused change**
that names the store, and nothing finer. Agreed 2026-09-21 at the grill of
`take-out-an-unreadable-store` (#270).

**Amended 2026-09-24**, at the grill of `carry-birthdays-in-a-copy` (#329). The **birthday place**
is the fourth whose file goes out, and ticks that cannot be read offer the take-out as the other
three stores do.

**Amended 2026-09-29**, at the grooming pass for B-067. The take-out is offered on **Settings** once
that lands, still only while a store cannot be read.

**Amended 2026-12-30**, while writing the delta of `carry-meals-in-a-copy` (#459). It is the files of all
seven places, the **meal place**'s the last of them. Meals that cannot be read offer it as the other stores
do, and still do after a restore of a copy that says nothing of meals.

**Lists** — the tab beside **Day**, and the menu it opens on: Commitments, Birthdays while they are
on, Happenings, Days away, and **Settings** in a card of its own. Every screen but the **day
screen** is reached from it. It keeps the page it was left on while a person is on Day, and tapped
again it goes back to the menu. Not a list of anything: the word names the place where the lists
are. Agreed 2026-12-27 at the Feature grill of B-095 and drawn on 2026-12-28 at the grill of
`move-to-tabs` (#448), where Happenings and Days away became pages of their own.

**Amended 2026-12-29**, at the grill of `add-meal` (#456). The menu's first card ends with a further
row, Meals, after Days away: the way to the **Meals screen**, and the only one.

**Amended 2026-12-29**, at the grill of `add-week-screen` (#454). It is the last of three tabs, after
**Day** and **Week**. The **week screen** is a tab of its own and is not reached from it.

**Settings** — the screen where the app keeps its settings: the things it holds for itself and changes
only when the person does. The **copy place** is the first and the **birthday** switch the second.
Beside them are the acts that belong with the copy place, making a **copy**, the **take-out** and the
**restore**, and one line saying which version of the app this is. It is reached from the day screen,
beside the commitments screen, and from nowhere else. Here the word means this screen: the phone's
own Settings app is *the phone's Settings*, never plain Settings. Agreed 2026-09-29 at the grooming
pass for B-067, which moves these off the commitments screen so that screen is the roster alone. How
the screen is drawn is for that Story's grill.

**Amended 2026-12-27**, while writing the delta of `quiet-the-rhythm` (#445). The **rhythm switch** is
the third setting, after the copy place and the birthday switch.

**Amended 2026-12-28**, while writing the delta of `move-to-tabs` (#448). Settings is reached from
its row on **Lists**, in a card of its own, and from nowhere else. It is still a sheet and holds
what it held.

**Rhythm switch** — the **setting** that brings back the **rhythm in words** on every **row** of the day
screen. Off, which it is until a person turns it on, a row says only what is news. It reaches the day
screen and nothing else: the **commitments screen**, its change sheet and a **look-back** say the rhythm
either way. Like the **birthday** switch it is kept across the app being closed, is in no **copy**, and
is left as it was by a **restore**. Agreed 2026-12-27 at the grill of `quiet-the-rhythm` (#445): the
owner wanted the quiet row, and to be able to turn the rhythm on "if I want it added again".

**Shown** — the moment the app comes in front of a person: opened from nothing, or brought back from
behind whatever was in front of it. It is the only moment a day screen is handed a **today**, and so
the only moment the day it holds can change — nothing else moves a day screen onto another day, and
in particular time passing does not, so a screen someone is reading cannot turn over underneath
them. It is also when the record is read again, which is what lets a screen that opened **without
its record** start keeping one without the app being force-quit. Deliberately a fact about the app
rather than about the clock: being shown does not tell a day screen what day it is, it is the moment
at which a day screen is *told*. Agreed 2026-09-03, the same grill.

**Amended 2026-09-04**, at the grill of `add-screen-navigation` (#93). Being shown is no longer the
only moment the day a screen shows can change — navigation is the other, and it is the person's
rather than the app's. What being shown still does unconditionally is hand over a new **today** and
read the record again. Whether it also moves the day being shown depends on where the screen is: on
today it follows, and on any other day it stays, because the day a person navigated to is one they
chose and time passing is not a reason to take it away.

**Amended 2026-12-28**, while writing the delta of `move-to-tabs` (#448). Which day is shown turns
on the day and no longer on where the screen was: on a later day than the last the screen moves onto
the new **today**, whichever day it was on and whichever tab was open, and the app stands on Day. On
the same day everything stands where it was. A sheet, a question or a popover still open holds both
the page and, on Day, the day under it. The app staying in front past midnight is still not being
shown.

**Amended 2026-12-29**, while writing the delta of `open-a-page-from-its-row` (#452). A **look-back** opened
from a **row** stands on the Day tab, and is a page like those under **Lists**: on a later day it is gone and
the day screen shows today, and with a sheet or a question open over it the page stays and only the day under
it moves on.

**Day title** — what a day view says its day is, and so what a day screen says the day it is showing
is: the day said as a weekday, a day of the month, a month and a year — "Monday 31 August 2026" —
with *Today* said in front of it on the one day the question is asked as of. Like every other
question here it is asked *of a date*, and the day it is asked as of decides that one word and
nothing else, so no other day is named in words and a past day's title reads tomorrow exactly as it
does now. It is read off the date and off nothing a day view holds — not the rows, not whether any
of them says its commitment is kept, not how many there are — so a day view with no rows says its
day exactly as one with seven does, and a day screen that can keep no record says its day exactly as
one that can. The words are the app's own and fixed: they are not the device's language, region or
locale, because a day title that changed with the phone would be a sentence no scenario could state,
and the day title is nothing but its words. ADR-1022. Agreed 2026-09-03 at the grill of
`add-screen-date` (#92); the two halves of the form that were preferences rather than facts —
*Today* in front of the date rather than in place of it, and the year said whatever year it is asked
in — were put to the owner as that grill's question round and answered by him the same day.

**Amended 2026-09-09**, at the grill of `shorten-day-title` (#182). A day title is **the name of the
weekday and nothing else** — "Wed" — in the three-letter form `schedule` already says a rhythm's
weekdays in, so the app carries one abbreviation rule rather than two. No day of the month, no
month, no year, and no *Today* in front of it. It is therefore **no longer asked as of a day**: the
day it was asked as of decided the word *Today* and nothing else, and with that word gone nothing is
left for it to decide, so a day title is the same words whatever day the question is asked on and
two dates sharing a weekday have the same title however far apart they are. What a day title can no
longer do is say *which* day is being shown or whether that day is the **today**; those are the
**day picker**'s and the **offered** way back to today's, and a caller wanting either asks for it by
name. Everything else about the term stands, the sentence above about the words being the app's own
included — it is seven weekday names that are fixed here now rather than nineteen names and a form.
The **date** is no longer the app's to say at all: the day picker beside the title renders it, in
whatever words the device uses, which is the half of ADR-1022 this Story reverses and the reason
nothing the app owns can state which date is on screen. ADR-1022, amended the same day.

**Amended 2026-09-28**, by `chore/day-as-title` (PR #345). The day screen no longer draws the day
title. What it draws under the bar is the weekday in full, "Friday", and under that the **date
row**, which says the date in the app's own words again: § *Day picker*, amended the same day. The
day title is still the kit's answer, and its words are unchanged.

**One-off** — something owed once, on a date, and never again: a form to send back by Friday, a
call to make on the 20th. It is a **name** and a **calendar date** and nothing else — no rhythm, no
day it is kept from, no kind and no category — and it takes a tick. Deliberately not a
**commitment**, which has been defined against it since 2026-08-28: a commitment recurs and the
roster never lets one go, whereas a one-off is done once, and one added by mistake is removed
outright, as though the day had never held it. It **stands on exactly one day at a time**: its
date, until that day has passed with the one-off undone; then **today**, wherever today has got to,
until it is ticked; then the day it was ticked, for good. Its tick therefore records the day it was
done, and its date says what it was owed on — so its row says that date where it is not the day
shown, in the place a commitment's row says its rhythm in words, and that is a fact rather than a
reproach. A **day view** draws the one-offs standing on its date as one more group, after every
group of commitments, headed *One-offs* — the one heading in a day that is the system's word and
not the person's — and draws no such group where none stands there. A one-off is made on the day
screen, on any day that screen can show, and can be renamed; its date is never changed, because
removing one and adding it to another day is two taps. Its **store** is its own, beside the roster
and the record, so `record` goes on holding only what a commitment's days take. Agreed 2026-09-14
at the Feature grill of B-049, which grooms cluster C of the eighth pass; the capability is
`one-off`, and it is the first under an Epic other than #1.

**Amended 2026-09-14**, at the grill of `draw-one-offs-on-day-screen` (#243). What a row says in the
rhythm's place is **how late it is, in days** — "3 days late", "1 day late", "400 days late", never
weeks or a date — and it says it only while the one-off is **undone**. An undone one-off stands on
its date or on today, so the count is only ever said on the today and is that today less its date.
A one-off ticked late says nothing there on the day it was ticked: its row goes quiet like every
ticked row, and the sentence above saying a row shows the date wherever it is not the day shown is
withdrawn. The owner chose the count against a recommended "Owed Fri 25 Sep", told it sits near the
counting *Nothing congratulates you* refuses; it stays a fact because it counts a debt still open and
vanishes the moment it is paid. The group's rows are ordered **by the date owed, earliest first**,
and two owed on one date keep the order they were added in — a rule about dates and never names. Its
tick is the one-off's own and records the **today**, so a one-off done on a day the app was not
opened is ticked as done on the day it was ticked. Taking a tick back is offered wherever a ticked
row is drawn, a past day included, and the row then leaves that day for today.

**Amended 2026-09-14**, at the grill of `make-one-off-on-day-screen` (#244). A one-off is made through
the **one-off entry**, on the day being shown and only that day: on today or a later day it is made
undone, and on a past day it is made **already done on that day**, since one made undone there would
stand on today at once and leave the day it was made on. It is renamed from its row by a **tap on its
name** — the rest of the row stays its tick — and removed by a **long press**, never a swipe, which
ADR-1042 keeps for the day; both on any one-off row, done or not, and a row offering no tick still
renames. *Corrected 2026-09-15 at that Story's phone check, where it first read "renamed and removed by
a long press".*
Removal asks for no confirmation, and a rename committed blank **is** a removal. A rename keeps the
date and, where the one-off is done, the day it was done; one that would make a one-off already held,
alike in name and date, is refused and its cause named, as an add is. The screen trims blank space
around a typed name before it is added or renamed; the one-off still keeps exactly what it is given.
A rename also keeps the one-off's **place** among those owed on its date, since it is one act and not
a removal and an add. The sentence above that no *One-offs* group is drawn where none stands is
withdrawn, as it is under **Day view**.

**Amended 2026-09-24**, at the grill of `put-done-one-offs-last` (#340). The group's order is no
longer by the date owed alone: every **undone** one-off stands above every **done** one. The undone
keep the order above — earliest owed first, one date's in the order they were added — and the done
are **newest tick first**, so a one-off ticked moves to just below the last one still owed. A
one-off made already done on a past day is ticked as it is made. A tick taken back returns the
one-off to its place among the undone, and ticked again it is the newest. A rename keeps a done
one-off's place among the done. "Newest" is the order ticks were made in and never a time of day,
which no store holds; a one-off ticked before that order was kept is older than every tick made
since, and such ones stand among themselves by the date owed. A **copy** carries the order.

That order is the **tick order**, in the spec's words: the order one-offs were made done in, kept by
the one-offs and by the one-off store, and nothing else — two holders alike in every one-off differ
where their tick orders do. A one-off row also gives back a **key**, the same for the rows of one
one-off on one date whether it is done or not, and never the one-off itself; it is how the day
screen follows a row that a tick moves.

**Birthday** — a person's birthday as the phone's own calendar knows it, on the day it falls each
year: a name, the day, and the age where the calendar holds the year. It is not the app's — it is
read from the phone's birthday calendars, through the one permission that reading a calendar takes,
and the app never writes one, never adds one and never chooses who is on it: who has a birthday is
decided in the phone's contacts and accounts, and an unwanted row is a birthday nobody ticks. It is
neither a **commitment** nor a **one-off**: it recurs, it is nobody's to owe, and it stands on its
day only — a birthday whose day has passed untouched is unticked on that day and follows nobody
forward. A **day view** draws the birthdays on its date as one more group, headed *Birthdays*,
before every group of commitments — the second heading that is the system's word — and draws no
such group where none falls there or where the person has not turned birthdays on: they are read
only behind a **switch** on the commitments screen, off until turned on, which is where the app
asks for the calendar and where it says so when the phone refuses. A birthday takes a **tick**, and
the tick is the app's while the birthday is the calendar's: it says what the calendar says now, so a
renamed contact renames the row and a deleted contact takes the ticked row with it — the owner's
call against keeping the row as it was ticked, made knowing it is the one record here that can go
without a deliberate act. Its ticks are kept in a store of their own, carried in a **copy** like
everything else, and kept when the switch is turned off, which draws nothing and forgets nothing.
Agreed 2026-09-24 at the Feature grill of B-059, which groomed cluster H of the eleventh pass; the
capability is `birthday`, under `EPIC: Birthdays` (#321).

**Amended 2026-09-24**, at the grill of `add-birthday` (#326). A birthday's name and age are the
calendar's own words for that year's occurrence, kept verbatim — nothing is parsed out of them and
nothing composed. Its tick is held against the contact and the **day** it falls on, never the words,
so a rename keeps it and each year's birthday takes its own (ADR-1062). A deleted contact takes its
*row* and not its tick: the tick is kept unseen until it is taken back, and returns with a contact
put back, so "the one record here that can go without a deliberate act" above is withdrawn — the
row goes, the record does not. Whether birthdays are on is the phone's own setting and never kept.

**Amended 2026-09-24**, at the grill of `turn-birthdays-on` (#327). "Never kept" above meant never
in the **birthday store** and never in a **copy**; the switch's state is the app's second
**setting**, after the copy place, and lasts across the app being closed. The switch is on only
while the phone gives the app full calendar access: turned on, it asks, and if the phone refuses —
at the prompt, later in Settings, or because Screen Time restricts it — it turns itself off, and
turning it on again takes the person's hand after access is given back. Whenever the phone refuses,
one line says so beside the switch, whoever refused, with a way to Settings; that is the
**refused line**. The app reads no birthday until the switch is on.

**Amended 2026-09-29**, at the grooming pass for B-067. Once **Settings** lands, the switch and its
**refused line** are there rather than on the commitments screen. The refused line's "way to
Settings" means *the phone's Settings*, and now that the line sits inside the app's own Settings it
has to say which one it means. How it says so is for that Story's grill.

**Birthday store** — the store that keeps **birthday** ticks, each a contact and a day and nothing
else: no words, no name and not whether birthdays are turned on. It is the fourth store, beside the
**record store**, the **roster store** and the one-off store, at a place of its own, and it keeps a
tick until it is taken back whatever the calendar hands. Agreed 2026-09-24 while writing the delta
of `add-birthday` (#326).

**Birthdays screen** — the screen that lists everyone the phone's birthday calendars hand, soonest
first from today and round the year, so that it is where a **birthday** is seen coming: the day
screen still draws a birthday on its day only, and nothing here notifies. It is reached from the
**day screen**, and only from there, and it is not drawn at all while birthdays are off, when what
it would list is kept and nothing is shown. It finds a person by name: what is typed is looked for
anywhere in a line's words, whatever the capitals and accents, and never in the ideas. It is where a
person's **present ideas** are kept and read, and the only place: a birthday row on its day stays a
name and a tick. Agreed 2026-10-12 at the Feature grill of B-078, cluster B of the twenty-sixth
pass; it reads the birthday calendar, so it is the `birthday` capability's (#322). Amended
2026-10-14 at the grooming grill of B-084 and B-085: the way in moved off the **commitments
screen**, which is for keeping commitments and not for looking.

**Amended 2026-12-28**, while writing the delta of `move-to-tabs` (#448). It is reached from its row
on **Lists**, which is there exactly while birthdays are on, and no longer from the day screen.

**Present idea** — something a person might be given, kept against someone the phone's birthday
calendars hand: a short text, and a link if there is one. It is typed and read on the **Birthdays
screen** and nowhere else, and it is neither a **record** nor a **note**: it belongs to no day. It
can be changed, deleted, and marked given, and the mark taken back; a given idea is kept, so the
list also says what was given, but not when. It is held against the contact the way a birthday tick
is (ADR-1062), so a deleted contact's ideas are kept unseen and come back with the contact, and a
restore onto a phone where the contact is not the same matches nobody, as a tick does. It is carried
in a **copy**, and kept unseen while birthdays are off. Agreed 2026-10-12 at the Feature grill of
B-078; the capability is `present-idea`, under `EPIC: Birthdays` (#321).

**Present-idea store** — the store that keeps **present ideas**, each against a contact and in the
order it was added, and nothing else: no birthday's words, no day and nothing another store holds.
It is the sixth store, at a place of its own, and it is in no **copy** until
`carry-present-ideas-in-a-copy` (#410). It refuses whole what it cannot read, as the other five do.
Agreed 2026-10-13 while writing the delta of `add-present-idea` (#408).

**Amended 2026-10-13**, at the grill of `carry-present-ideas-in-a-copy` (#410). A **copy** now holds
the present ideas, every one the store holds whether or not it is seen, and is refused whole where the
**present-idea place** cannot be read, as for the other five; a **restore** puts them back and counts
them, given and not given together, and a copy made before copies held them restores as holding none.

**Meal** — something a person cooks: a name and, if they add one, a link to where the recipe is. It
belongs to no day and is neither a **record** nor a **commitment**: the app never asks when it is
cooked and keeps no date for it. It holds no ingredients and no steps. It stands on the **Meals screen**
and nowhere else, can be changed and deleted, and is put in order by hand. Agreed 2026-12-27 at the
Feature grill of B-096, thinner than the one drawn on 2026-10-18; the capability is `meal`.

**Amended 2026-12-29**, at the grill of `add-meal` (#456). Its link is kept as it was typed and opens
with https:// in front where it names neither http nor https; what counts as a link is what counts for
a **present idea**. No two meals have one name, whatever the capitals. It carries an identity from its
first form, as a **happening** does (ADR-1065), given once and never shown.

**Selected** — of a **meal**: moved to the top of the Meals screen because a person means to buy for it
and cook it in the next days. Selecting is one act and taking it back is another; neither keeps a date.
Agreed 2026-10-18, confirmed 2026-12-27.

**Amended 2026-12-29**, at the grill of `add-meal` (#456). The selected meals have an order of their
own: a meal newly selected goes to its end. That order never moves a meal in the whole list, so one
taken back stands where it stood there.

**Amended 2026-12-30**, while writing the delta of `reorder-meals` (#458). A person can put the selected
meals in another order by hand, and it is still that order alone which changes. While a meal is selected the
others can be moved past the place it holds in the whole list: taken back, it stands where it stood among
those that were not moved.

**Meals screen** — the screen listing the **meals** in two groups, the **selected** ones first, each in
the order the person put them. Agreed 2026-12-27 at the Feature grill of B-096.

**Amended 2026-12-29**, while writing the delta of `change-or-delete-meal` (#457). A meal is changed and
deleted there, in either group. A changed meal keeps its identity and stands where it stood in both orders;
its own name is no name another meal has, so its capitals alone can change. A deletion is asked about first,
with the meal's name and nothing to type back, since a meal holds no history: it goes from both orders at
once, and its name is free again.

**Amended 2026-12-30**, while writing the delta of `reorder-meals` (#458). A meal is moved there by a drag
in reorder mode, within the group it stands in, before another meal of that group or to its end. A drag never
selects a meal and never takes one back. In the whole list a move passes the **selected** meals standing
unseen in it, as a **roster**'s **Move** passes the commitments that are stopped (ADR-1037).

**Meal store** — the store that keeps the **meals**: each one's identity, name and link, in the order of
the whole list, and beside them the **selected** ones in theirs. It is the seventh store, at a place of
its own, and it is in no **copy** until `carry-meals-in-a-copy` (#459); a **restore** made before that
leaves it as it is. It refuses whole what it cannot read, as the other six do, and meals that contradict
each other are such. Agreed 2026-12-29 while writing the delta of `add-meal` (#456).

**Amended 2026-12-30**, while writing the delta of `carry-meals-in-a-copy` (#459). A **copy** now holds what it
holds, and refuses a copy's meals for whatever would make the store refuse its own file. Every change a person
keeps to a meal writes a copy at the **copy place**.

**Happening store** — the store that keeps the **happenings**: each one's identity and name, in the
order they were made, and nothing another store holds. It is the fifth store, at a place of its own,
and it is in no **copy** until `carry-happenings-in-a-copy` (#380). Agreed 2026-10-02 while writing
the delta of `add-happening` (#375).

**Amended 2026-10-02**, while writing the delta of `note-occurrence-on-day-screen` (#376). It also
keeps every **occurrence**, keyed to its happening's identity, in the order noted, in a second form;
a store in the first form is read as holding none, and a build that knows only the first refuses the
second as written by a later version rather than dropping what it cannot read.

**Amended 2026-10-04**, at the grill of `carry-happenings-in-a-copy` (#380). A **copy** now holds the
happenings and their occurrences, and is refused whole where the **happening place** cannot be read,
as for the other four; a **restore** puts them back and counts them, and a copy made before copies
held them restores as holding none. Every change a person keeps to a happening or an occurrence
writes a copy at the **copy place**, and a **take-out** carries the happening place's file.

**One-off entry** — the line a **day view**'s One-offs group always ends with, where a person types a
new one-off's name in place, as in Apple Reminders; the toolbar's `+` brings it into focus. It is
deliberately not a **one-off**, which is what `one-off` holds — this is the place one is made, in the
way a **number entry** is the place a number is made — and it holds no one-off, which is why it is an
entry and not a row. What is typed is committed on Return and on the
green checkmark shown while any one-off name is being typed, either of which closes the keyboard once
the one-off is made (corrected 2026-09-15 at the phone check; Return first left a fresh entry focused),
while a refused one stays in the field; and on leaving
the field any other way, a change of day and the app leaving the screen included, in which case it is
made on the day it was typed on. Committed blank it makes nothing and says nothing. A refused add is
told **under the entry**, which keeps the typed text, naming the cause where a person can act on it —
a one-off of that name already on that day — and saying only *not saved* where a write failed. That
is not the screen's one **notice**, so the two can be told at once; it ends when the text is edited,
when the day changes and when the app is shown again, taking the text with it. A rename in a row's
field is told and ended the same way. It is not offered where one-offs cannot be read. Agreed
2026-09-14 at the grill of `make-one-off-on-day-screen` (#244). Only one field is ever told under at
a time — only one has focus, and leaving it commits it — so a refusal in one replaces what was told
under another; one told under a row also ends once that row is no longer drawn. Added while its
delta was written.

**Amended 2026-09-28**, by `chore/one-off-bar` (ADR-1063). The entry is no longer the line the
One-offs group ends with, and is no longer typed in place: it is a **bar pinned at the foot of the
day screen**, the way Messages pins its field, drawn on every day the entry is offered and on no
other. It is always in reach, sits above the keyboard, and is never scrolled to, so the toolbar's
`+` that brought it into focus is gone. Committing and what is told under it are unchanged — "under
the entry" is now under the bar's field — and a one-off it makes still appears as a row in the group.
A horizontal drag on the bar does not move the day.

**Amended 2026-12-24**, by `chore/one-off-bar-checkmark` (ADR-1063). While any one-off
name is being typed, a new one's or a row's, the bar carries a green checkmark right of its field,
where the button that notes a **happening** otherwise stands. It is the one checkmark now: the
toolbar's is gone, and this one commits exactly as that did.

**Happening** — something that comes to a person rather than something they owe: an eye migraine, a
bad night, a sick day. It is a **name** and nothing else — no rhythm, no day it is kept from, no kind
and no category — and a person may have several, each named by them. Deliberately not a
**commitment**: it is never due, so it is never kept and never missed, and a day it did not come on
says nothing. What it holds are its **occurrences**. A **day view** draws the happenings as a group
of their own, where a person both sees what came that day and notes that one did. A happening is
made, renamed, stopped and deleted from a section of its own on the **commitments screen**, which is
also where its look-back is reached from: **stopping** one takes it off the day screen and keeps
every occurrence, and **deleting** one removes it with them. Agreed 2026-10-02 at the Feature grill
of B-076, at the twenty-fourth grooming pass; the capability is `happening`, under an Epic of its own.

**Amended 2026-10-02**, while the delta of `add-happening` (#375) was written. A happening also
carries an **identity**, given when it is made and never shown, as a commitment's is: "a name and
nothing else" above is what a person gives and sees. A rename keeps it, and with it the happening's
place and its occurrences. Two happenings may not share a name, judged as the roster judges a
commitment's, and they stand in the order they were made, newest last. ADR-1065.

**Amended 2026-10-02**, at the Story grill of `note-occurrence-on-day-screen` (#376). A **day view**
does not draw the happenings as a group: "they don't sit anywhere really". A button on the day screen
opens the list of happenings, and one is picked there to note an occurrence on the day shown; the
button is drawn only where one can be noted — on today or a past day, while at least one happening
exists and the happenings can be read. What came that day is drawn as a row of its own only on a day
something came, its times inline, and it is not due, so a day it alone is drawn on still says
nothing is due.

**Amended 2026-10-03**, at the Story grill of `stop-or-delete-happening` (#379). A **stopped**
happening is no longer offered for noting on any day, past ones included — a stop has no day, and
backfilling is resuming, noting and stopping again. Everything else about it stands: its
**happening rows** still draw on the days it came and still open its occurrences to be changed or
taken back, its look-back is still reached, it can still be renamed, and its name still refuses a
second happening's. Stopping is confirmed, as a commitment's stop is; **resuming** is one tap and
returns it to its place in the order made. **Deleting** is confirmed by typing its name back, as a
commitment's deletion is, and the sheet says how many occurrences go with it.

**Amended 2026-12-28**, while writing the delta of `move-to-tabs` (#448). Its section is a page of
its own under **Lists**, *Happenings*, where a new one is made with the plus; its look-back is
reached from there.

**Occurrence** — one time a **happening** came: a **moment**, or a **calendar date** alone where its
time is left blank, and an optional note. A day may hold several occurrences of one happening, each counted
on its own, which makes it the first thing the app keeps that is not one per day. An occurrence is
noted on today or on a past day and never on a day that has not arrived; noted on today its time
starts at the current one. Its time and its note can be changed, and it can be **taken back**;
moving it to another day is taking it back and noting it there. A happening's look-back says its
occurrences newest first, each with its day, its time and its note, and counts them per calendar
month, a month with none included. Agreed 2026-10-02 with **happening**.

**Amended 2026-10-02**, while writing the delta of `change-or-take-back-occurrence` (#377). An
occurrence has no identity, and needs none: one is changed or taken back by being alike to it, and
of two alike — which nothing can tell apart — the earliest noted is the one acted on. A change gives
it a new time and a new note, either of which may be none, and keeps its happening, its day and its
place in the order noted; it is bounded at now on today, as noting is. Taking one back has no bound.

**Happening row** — a **day view**'s row for one **happening** on a date it came: its name and the
times its occurrences there came, "Kopfweh · 09:10, 18:40, no time" — each time on the twenty-four-
hour clock, earliest first, then "no time" for each occurrence that holds none, every occurrence said
once however many are alike. It says no note, it is not due, and a happening that did not come on a
date has no row there; the rows stand in the order the happenings were made, together in one card
with no heading at the foot of the day. Agreed 2026-10-02 at the grill of
`note-occurrence-on-day-screen` (#376), and named while its delta was written.

**Amended 2026-10-02**, at the Story grill of `change-or-take-back-occurrence` (#377). A tap on the
row reaches its occurrences there: one alone opens to be changed or **taken back**, and several are
listed first, each with its time and its note, in the order the row says them. Taking one back asks
before it is done, a note or none.

**Calendar date** — a year, a month of that year and a day of that month: the argument every
due-ness question is asked about. It carries no clock, no time zone and no locale, and a
combination that names no day — 30 February — is not one. Its year runs from 1583 to 9999
inclusive: the weekday comes from a calendar that is Julian before the Gregorian reform of
15 October 1582, and 1583 is the first year that is Gregorian throughout. Drawing the bound at a
whole year refuses the tail of 1582 as well, which is a trade taken knowingly. Deliberately not
an instant; ADR-1004.

**Weekday set** — the first of the four schedule shapes: the days of the week a commitment runs
on, as a set. "Gym Mon/Wed/Sat" is one. Membership is the whole rule, so a set of all seven is
due every day and an empty set is due on none.

**Every N days** — the second of the four schedule shapes: an interval of a whole number of days,
counted from a start date. "Contact lenses every 14 days" is one. The interval counts calendar days
and nothing else, so it drifts across weekdays and months rather than lining up with either, and the
leap day of a leap year counts as a day like any other. A commitment on one is due on its start date
and on every date a whole number of intervals after it, and on no date before it. An interval of one
day is legal and means every day — a weekday set of all seven says the same thing, and two rules
having the same effect is not a contradiction.

**Start date** — the day an every-N-days schedule begins counting from. It is the only thing a
schedule carries that the calendar does not supply: a weekday set and a day of the month are
functions of the calendar alone, and an interval is not — it needs a reference point of its own.
`isDue(on:)` is still pure for this shape, exactly as for the other two: the start date is part of
the schedule value, not something the rule reaches outside itself for. It is a calendar date, so it
names a day that exists inside the supported years, and it is fixed: it is not the last tick, so no
tick moves it and no past day's answer changes once given. Distinct from the day a commitment is
**kept from**: the start date sets which dates the rhythm lands on, the kept-from day suppresses
landings earlier than itself, and an interval commitment carries both. On every commitment a
commitments screen makes they are the same day, defining and **changing a commitment** alike — a
change that moves the kept-from day moves the start date with it, so one date on the form answers for
both and the two never disagree on anything the app itself formed.

**Day of the month** — the third of the four schedule shapes: a single day number a commitment
runs on in every month. "Finances every 25th" is one. A month too short to hold the number is due
on its last day rather than skipped, so a commitment on the 31st comes due once in February too,
and every month has exactly one due date.

**Weekly quota** — the fourth and last of the schedule shapes: a number of times a commitment is
owed within a week, on any days of it. "Reading 3x a week" is one. It is the only shape that
constrains *how many times* rather than *which days*, so it runs on every day of every week and its
number says nothing about which of them. That number is one to seven: a day holds at most one
record of a commitment, so a week holds at most seven, and a quota of seven means one on each
day — which a weekday set of all seven and an interval of one day also mean, and three rules having
the same effect is not a contradiction. Whether a week's quota has been met is not something the
schedule knows, because it is a fact about ticks rather than about a date; a quota of seven and a
quota of one are the same answer to `isDue(on:)`. Where a week begins is Monday, for everyone —
decided 2026-09-14 at the eighth grooming pass, for **standing**; no rule shape consults it, and the
**history** is what does.

**Week** — the seven days from a Monday through the following Sunday, the same on every phone
whatever its calendar setting, so a restored history reads the same wherever it lands. It is the
span a **weekly quota** is counted over, and nothing else consults it; since 2026-09-28 the **week
strip** does as well. Nothing happens when a week turns: an unmet quota leaves no record behind and
is carried into nothing, the next week starts at zero, and the week that turned stays readable by
looking back at its days. Agreed 2026-09-14 at the eighth grooming pass, for B-025.

**Amended 2026-09-16**, at the grill of `look-back-at-a-quota` (#273). A week is now said as well as
counted over: a **look-back** says one as the span of its seven days, "9–15 Mar 2026", "30 Mar – 5
Apr 2026" across a month and "29 Dec 2025 – 4 Jan 2026" across a year. That span is the one place in
the app a month's name is short, three letters where everything else says the month in full, because
two dates on one line is what the room buys. What a week *is* has not moved: Monday through Sunday,
whatever the phone's calendar setting says.

**Amended 2026-12-28**, while writing the delta of `read-a-day-in-the-calendar` (#451). A month is short in one
more place on a look-back: the other day of a moved due day, "to Wed 16 Dec", in the day screen's words.

**Amended 2026-12-31**, while writing the delta of `count-a-quota-by-the-month` (#490). A look-back says no week
any more, so its span is said by the **week screen** alone. A weekly quota is still owed by the week on the day
screen and the week screen; its look-back counts it by the calendar month.

**Part week** — a **week** a **weekly quota** holds on only some of its days: the week it is kept
from, the week it was kept until, a week a **gap** begins or ends in, and a week its rhythm changes
in. A part week owes the quota in proportion to the days held — the quota times those days, over
seven, rounded to the nearest whole number, which never falls on a half — and a week two quota eras
share owes each era's part of its own quota, summed and rounded once. The days held are the days the
commitment is kept on, those still to come included, so the week in progress is not a part week for
being in progress. A part week that rounds to nothing is still said, owing nothing. The **look-back**
and a row's **standing** owe the same number, and both count the kept days of the week that a weekly
quota era holds, whichever of them it is; a day another kind of era holds counts in that era's unit. Agreed 2026-09-23 at the grill of `stop-and-resume-as-eras` (#306), replacing the rule
that a part week owed the whole quota.

**Amended 2026-12-31**, while writing the delta of `count-a-quota-by-the-month` (#490). It is the **week
screen**'s figure and a row's standing that owe the same number; a **look-back** says no week.

**Standing** — how many days of its **week** a commitment has been kept, counted through a date.
The **history** answers it for every commitment whatever its schedule, and consults none; it is a
**weekly quota**'s **row** that shows it, where "1/3x a week" is a standing of one against a quota
of three. It is a fact about kept days rather than about a rule, and it is asked *of a date*:
Wednesday's standing counts the week's days through Wednesday, whenever their records were entered,
and does not move when Thursday is ticked. It is the count and never a cap: a fourth kept day
against a quota of three is a standing of four. A **row** on a weekly quota says its standing inside
its **rhythm in words**, on the day screen only — the commitments screen goes on saying "3x a week" —
and a met quota's row stays, says so, and still offers a tick. Agreed 2026-09-14 at the eighth
grooming pass, for B-025: the owner chose the kept count over what the week still asks, told which
side of *nothing congratulates you* it sits on.

**Amended 2026-09-23**, while writing the delta of `stop-and-resume-as-eras` (#306). A quota row's
standing counts the days of its week, through its date, that one of the commitment's weekly-quota
**eras** holds and a record keeps — a day kept before a stop in that week included, a **gap** day never
— and says it against what the week owes, "1/2x a week" in a **part week**. The history's own
standing is unchanged; the row no longer reads it.

**Slack** — the days left in a **weekly quota**'s **week**, today included, beyond what the week still
owes once its **standing** is counted. A quota with no slack cannot be met without today. A row on a
weekly quota carries a mark when its quota has no slack, on **today**'s day screen only and only while
today is unticked; a week that can no longer be met at all says nothing beyond its standing. The mark
warns and never rewards, and counts nothing across weeks — the pressure side of the mechanic streaks
run on, accepted against *nothing congratulates you* for that reason. Agreed 2026-10-06 at the
twenty-fifth grooming pass's Feature grill, for B-073.

**Amended 2026-10-12**, at the grill of `say-days-away` (#401). The days left count only days the
commitment is kept on, so a **gap** later in the week — **days away** said ahead — is not a day left.

**Rhythm** — a person's word for the schedule a commitment runs on, and the shape a **commitments
screen** offers them to build one from: one of the four schedule shapes carrying nothing the
calendar does not supply. It is deliberately not a **schedule**, and the difference is one thing: an
every-N-days rhythm holds an interval and no **start date**, because the day the commitment is
**kept from** is that start date whenever a commitments screen forms it. That keeps a phone form to
one date field and makes it impossible to write the screen so that the two dates disagree; the model
goes on holding them apart, so anything that forms a commitment another way can still give them
different days. A rhythm is not stored and never held by a commitment: it exists
between a person's taps and the commitment they make, and what is kept is the schedule it named.
Agreed 2026-09-04 while writing the delta of `add-commitments-screen` (#104). **Amended
2026-09-06:** three of the four shapes are a number, and a rhythm carries that number exactly as
the person gave it — a day of the month of 32 is a rhythm, and it is refused when the screen is
asked to define on it. A rhythm is what was *said*, not what the system could make of it, so
nothing judges it on the way in and one place judges it at the end. That is what lets the screen
report a refusal the value makes rather than a shell swallowing it in silence. **Amended
2026-09-06**, at `add-rhythm-in-words` (#144): a rhythm does say itself in words, for the form's
preview — the words of the schedule it names, and nothing at all where its number names no schedule
— so "not read back" was only ever true of its payload, which is still unreadable from outside the
package (ADR-1034). **Amended 2026-09-09**, at `add-commitment-editing` (#148, merged as #188),
and it takes that back: the form's preview went (B-036) and `Rhythm.inWords` with it, so a rhythm
once more says nothing in words. What a person reads is said by the **schedule** it named, once a
roster holds one.

**Rhythm in words** — the sentence a **schedule** is said in, so that a person can read what rhythm
a commitment runs on wherever its name is: "Mon, Wed, Sat", "Every 14 days", "The 25th",
"3x a week". It is the package's own English and no locale's, as the **day title** is, and it says
the shape and its number and nothing else — no start date, since on every commitment a commitments
screen makes that is the day it is **kept from**, and no clamp for a short month. Two surfaces
read it: an entry on the **commitments screen**, which is a name and its rhythm in words and
nothing else, in both lists; and a **row** on a day screen, on every row, always. A third — the
form's live preview of the **rhythm** being built, which said nothing for a number the calendar
will not take — went on 2026-09-09 at `add-commitment-editing` (#148, merged as #188; B-036), and
no rhythm is said in words before a roster holds its schedule. "Every day" is what all seven weekdays and an interval of
one both say, because they are the same rhythm; a quota of seven is still "7x a week", because a
quota is any days; and a weekday set with no days says "No day", because it is a legal schedule a
roster can hold. On a day-screen **row**, and there alone, a weekly quota's words carry the
commitment's **standing** — "1/3x a week" — since 2026-09-14. Agreed 2026-09-06 at the grill of
`add-rhythm-in-words` (#144). **Amended 2026-09-14**, at the grill of `say-standing-in-quota-row`
(#236): the words with a standing are still the schedule's own English and composed nowhere else. A
schedule can be said *given a count*: a weekly quota says the count before its words, as the number
it was given and judging none, and every other shape says its plain words and ignores the count.
**Amended 2026-12-27**, while writing the delta of `quiet-the-rhythm` (#445): a day screen draws a row's
words "on every row, always" only while the **rhythm switch** is on; see **Row**.

**Rule engine** — the pure logic that answers whether a commitment is due, with no UI and no
storage under it. It lives in the `DayByDayKit` Swift package and is driven from the terminal by
`swift test`.

**App shell** — the part of the app that decides nothing: the target, the project file and the
SwiftUI body that draws what `DayByDayKit` already answers. It is what is left over once
everything with a requirement is behind the seam, and the test of whether something belongs in it
is whether that thing could be wrong in a way a test would catch — an order, a formatting rule, a
refusal, a place a store is opened at, all fail that test and owe a Story. That is why the shell
has no G4 of its own, and it is the only part of the app that never does. Agreed 2026-09-02 with
ADR-1019.

**Corrected 2026-09-07**, at the grill of `add-roster-order` (#146), where this entry was found
still describing ADR-1019 as it stood before its own 2026-09-04 amendment. Shell work is a chore and
takes a `chore/` branch **except** where it exists only to make a Story usable, in which case it may
ride that Story's branch — the immediate consumer of the Story landing in the same PR, introducing
no behaviour the kit does not specify, and named as its own section in that change's `tasks.md`.
All three conditions must hold. What the shell may *contain* is unchanged and is the sentence above.

**Look-back** — one commitment seen on its own, over everything since the day it was kept from:
the page reached from a commitment on the **commitments screen**, kept or stopped alike, visited
deliberately and never as part of a daily visit, that shows and enters nothing. What it shows
follows the commitment's **kind**. A tick's page counts kept days out of due days per calendar
month, "11/12", counted through today or through the day it was **kept until**, so a month in
progress owes nothing yet; a tick on a **weekly quota** is counted per **week** against its quota
instead, "2/3", which is its **standing**. A number's page draws its numbers as a line over dates;
a total's page draws its day sums as a line with the target across; a note's page is the notes
themselves, newest first. Deliberately not the **history**, which answers and draws nothing, and
not an *area*, the word dropped 2026-08-28 that B-007 was captured in. A fraction on this page is
never a percentage and is never shown on the day screen: ADR-1045 draws that line, amended for it.
Agreed 2026-09-15 at the ninth grooming pass, for B-007; B-011 was dropped at the same grill,
because everything the day screen could add was either that streak or a prefill.

**Amended 2026-09-15**, at the grill of `look-back-at-a-tick` (#272), which built the page. A
look-back is reached by an **entry's tap** on the commitments screen, kept or stopped alike, and it
is answered for a commitment of **any** kind — the four later Stories fill in what each kind's page
shows, and until then a page that is not a tick's lists nothing. It says the commitment's name, the
rhythm in words and the dates at its head, because the page is the one place a date is worth reading
and nothing on it competes for the top. Its months run **unbroken** from the day kept from to the
last day it counts, a month with no due day among them, since the list is calendar time read
downward and a skipped month looks like a defect. Beside them it says one **whole** — a single
fraction across everything since the day kept from — which is the owner's call, put against the
recommendation twice and reaffirmed, and which ADR-1045 is amended for. It reads a commitment's
**eras** as one chain, and says a line in words wherever one gives way to the next. A weekly quota's
months, and a whole over a chain holding one, say nothing yet: a quota is due every day, so the
day's fraction is the wrong answer and the week's is #273's.

**Amended 2026-09-16**, at the grill of `look-back-at-a-quota` (#273), which answers that last
sentence and replaces it. A **weekly quota** era's page lists its **weeks**, newest first, each
saying its span and the days of it that were kept out of the quota, "2/3" — the week's **standing**,
and never capped, so "4/3" is a count and not a defect. A part week counts against the whole quota:
the week kept from, the week in progress and the week a stopped commitment was kept until are each
owed the same three, because the week is the unit the quota is owed in and nothing is scaled when
one turns. A chain that mixes kinds of **era** lists each in its own unit, a weekday set's months
beside a quota's weeks, with the line where the rhythm changed between them; a week two quota eras
share is said once and judged by the newer, since two quotas do not sum. And the **whole** sums
every line the page says, a month's due days and a week's quota alike, so a chain holding a quota
says one again.

**Amended 2026-09-23**, at the grill of `stop-and-resume-as-eras` (#306). Two sentences above no
longer hold. A part week no longer owes the whole quota, and a week two quota eras share is no
longer judged by the newer: each is a **part week** and owes that entry's number. A chain's eras
can now have a **gap** between them, which the page counts nothing in and draws as it draws days
that are not due, its weeks and months said unbroken through it.

**Amended 2026-09-17**, at the grill of `look-back-at-a-number` (#274), which answers what a
number's page draws. It draws a **graph** and no fraction of any kind: no line, no whole and no
figure beside it, because a kept-out-of-due fraction answers the tick page's question and the latest
number is the day screen's. The newest month is in view when the page opens, at a fixed scale that
scrolls sideways, with a picker offering a month, three months, a year and all; nothing is
remembered between visits, so every opening starts the same. An **era** boundary is a vertical rule
on the graph rather than a row between rows, saying exactly what the rhythm-changed line says — the
newer era's rhythm in words and its day — and the trace runs unbroken across it. A page with no
number yet draws its head and says so. What a total's page draws is #275's and what a note's page
draws is #276's; until then each says nothing at all.

**Amended 2026-09-21**, at the grill of `say-nothing-where-the-rhythm-changed` (#300), which takes
three sentences above out: the line said "wherever one gives way to the next", the one between a
weekday set's months and a quota's weeks, and the vertical rule on a number's graph. Nothing stands
between two **eras** now. The months and the weeks run on unbroken, in the one newest-first order
they were already in, and so does the graph's trace; no line, no rule, no wordless mark and no gap,
whatever ended the older era — a rhythm change, or a range or a target changed
on the sheet. The mark had been the designer's recommendation at #272, on the reasoning that a
reader who sees the counts shift with no word for it sees a defect; the owner read the shipped page
and called it clutter, breaking the run of the page for something its head already says. The head
is where a rhythm is said, and now the only place: the newest era's rhythm in words, and the
earliest era's day **kept from**.

**Amended 2026-09-23**, at the grill of `look-back-at-a-total` (#275), which answers what a total's
page draws. It draws a **graph** of its day sums with a **target rule** across, read exactly as a
number's graph is read — the newest month in view, the same picker, the same sideways scroll — and
no fraction of any kind: no line and no whole, although a total's day can be kept, because the rule
already says which days reached it. Unlike a number's, its points are marked **kept** or not, the
owner's call against the recommendation that the rule was enough. A page with nothing added yet
draws its head and says "Nothing added yet." — no graph and no rule. What a note's page draws is
#276's.

**Amended 2026-09-23**, at the grill of `look-back-at-a-note` (#276), which answers that last
sentence. A note's page lists the **notes** themselves, newest first, each under its day said the
way every look-back says a day, "14 March 2026"; a day that holds no note is nothing on it, due or
not, because a list of the days nothing was written on is a list of misses. A note is **folded** to
its first two lines as written, line breaks and all, and one that runs longer is cut there and
**opens** in place when tapped, the rest of the page moving down under it; several may be open at
once and none stays open between visits. A note that fits is not tappable, since nothing more would
show. A heading over the notes says how many there are, "38 notes" — a **count**, never a fraction
and never out of the due days, the owner's call against the recommendation that the list's length
already says it. A page with no note yet draws its head, no count, and says "No note yet." Opening a
note enters nothing: a note is still changed only in its row on the day screen.

**Amended 2026-10-03**, at the grill of `add-happening-look-back` (#378). A look-back is answered for
a **happening** as well as a commitment. It is reached by tapping the happening's row on the
commitments screen. Its head says the happening's name and "since" the day of its earliest
**occurrence**; there is no rhythm or kept-from day to say. It gives one **count** across everything,
"14 times", and counts per calendar month, newest first, from the month of the earliest occurrence
through the current one, a month with none included. It lists the occurrences newest first, latest
time first within a day and those with no time after them, with each note folded as a note page
folds it. A happening with nothing noted says its name and "Nothing noted yet.", with no months and
no count.

**Amended 2026-10-14**, at the grooming grill of B-083. A number's page and a total's page each say
one **average** as well as their graph, which takes out "no figure beside it" for a number's page:
the reason given was that the latest number is the day screen's, and an average is not the latest
number. Neither page gains a line or a whole. The picker that chooses a month, three months, a year
or all now decides what the page says as well as what is in view, because the average is of the days
in view; it still remembers nothing between visits.

**Amended 2026-10-14**, at the grill of `say-an-average` (#424). "In view" is the span's newest
days, not wherever the graph has been scrolled: a month is the newest thirty-one days ending on the
last day the look-back counts, and scrolling sideways changes nothing the page says.

**Amended 2026-12-28**, at the grill of `add-month-calendar` (#450). A commitment's page of every kind now
says its months, each a **month calendar**: under the lines' heading on a tick's and a quota's page, below
the graph and its **average** on a number's and a total's, above the notes on a note's. Three sentences
above change with it. A quota's weeks stand inside their month, and so do a mixed chain's, so its lines
run month by month rather than by whichever counted day is later. A page with no number, nothing added or
no note yet still says its words, and has its months beside them. And a due day a note was not written on
is **missed** in the calendar, though still nothing among the notes. A number's, a total's and a note's
months are a name alone, with no fraction. A happening's page is as it was.

**Amended 2026-12-28**, while writing the delta of `move-to-tabs` (#448). A happening's is reached
from the Happenings page under **Lists**. A look-back can now stay open while the person ticks or
shifts something on the day screen, so it reads the commitment as the roster holds it when it is
drawn, not as it was when the page was opened.

**Amended 2026-12-28**, at the grill of `read-a-day-in-the-calendar` (#451). A day of a month calendar can
be tapped on every commitment's page and says what it was or held, its **read-out**. The page still enters
nothing, and nothing on it leads to the day.

**Amended 2026-12-29**, while writing the delta of `open-a-page-from-its-row` (#452). A commitment's page is
reached from its **row** on the **day screen** too, by a long press and "Look back", and then stands on the
Day tab. It says what it says from Commitments, as of today whichever day the row was on. That it enters
nothing now holds for a day and no longer for the commitment: a pencil on the page, from both ways in, opens
the sheet that changes it, and what is saved shows on the page at once. Closing that sheet on Day is coming
back to the day screen, as choosing its tab is. One page can stand on Day and another under **Lists**. A page
goes once its commitment is **deleted**, or once a **copy** without it is **restored**; one that was stopped
keeps its page. A happening's page is as it was, and has no pencil.

**Amended 2026-12-31**, at the grill of `count-a-quota-by-the-month` (#490). A **weekly quota**'s page counts by
the calendar month, as every other tick's does, and says no week: every sentence above on a quota's weeks and
their lines no longer holds. A month says the days kept in it out of the quota in proportion to its days, so five
times a week is 22 in a month of thirty-one days; the month in progress owes up to and including today. Each day
adds its era's quota, over seven, and the month is rounded once; a **gap** and **days away** add nothing, and the
count is still never capped. A month a quota shares with another rhythm says one count of both. The **whole** is
owed for all the quota's days at once and rounded once, so it can differ from the sum of the month lines.

**Amended 2027-01-01**, at the grill of `add-happening-month-calendar` (#492). "A happening's page is as it was",
said twice above, no longer holds for its months: each is a **month calendar** now, its line still saying how
often the **happening** came in it, "3 times". The count of all of them and the list of its **occurrences**, newest
first, stay under the months. It still has no pencil, and nothing is entered on it.

**Graph** — what a number commitment's **look-back** draws: one unbroken trace through its
**points**, a point for each day that holds a number, over a dates axis running from the day it is
**kept from** through today or through the day it was **kept until**. The days between two points
are joined across, and a day holding no number is nothing at all on the graph — no gap, no break
and no mark. That is deliberate: a number stands only on a due day, so a day with no number is
either a day the rhythm never named or a due day nothing was entered on, and nothing tells those
apart; a trace that broke at each one would be the gap-punishing mark ADR-1045 forbids, and a weight
logged three times a week is still one trend. Its values axis is the **range** the newest era
declares, widened where an older era's number falls outside it, and the numbers themselves where no
range is declared — fitting the numbers instead would turn 6, 7, 7, 6 into a mountain range. It is
one axis for the whole graph and not for the days in view, so the trace does not reshape under the
thumb. Deliberately not a **line**, which on this page is a row of text: a month line, a week line,
the rhythm-changed line. Agreed 2026-09-17 at the grill of `look-back-at-a-number` (#274).

**Amended 2026-09-21**, at the grill of `say-nothing-where-the-rhythm-changed` (#300), which
replaces that last sentence and the vertical rule it names. A **line** on this page is a month line
or a week line, those two and no third; the graph draws nothing where one **era** gives way to the
next, and its trace crosses a boundary the way it crosses any two days that hold a number.

**Amended 2026-12-31**, while writing the delta of `count-a-quota-by-the-month` (#490). A **line** is a month
line and nothing else: the week lines are gone.

**Amended 2026-09-23**, at the grill of `look-back-at-a-total` (#275). A total commitment's
look-back draws a graph too, one point for each day holding an **addition**, at that day's sum; a
day with none is nothing on it, as a day with no number is. Each point is marked **kept** where its
sum reached the **target** of the era holding its day, and is said as that sum of that target —
"150 of 120" — the words the day screen's row uses. Its values axis runs from zero to whichever is
greater, the highest sum or the highest target, because a sum is an amount and its heights should
compare honestly, and the **target rule** must stay in view.

**Amended 2026-12-27**, at the grill of `fit-the-number-graph` (#449), which takes back "one axis for
the whole graph and not for the days in view", and the **range** as a number's values axis with it. A
number's values axis fits the numbers on the **days shown**, and moves once a scroll has come to rest
rather than under the thumb. A **short range** keeps its whole axis on whatever days are shown,
because its ends mean something, so mood's 6, 7, 7, 6 is still no mountain range. The owner chose this
knowing that one kilo then looks taller over a calm month than over a year. A total's axis is as it
was.

**Days shown** — the days of a **graph** on screen: as many as the picked **span** holds, the newest of
them on opening and after every change of span, and from there wherever the graph has been scrolled to.
A number's graph says its lowest and its highest for them, and where no day of them holds a number,
for every number it has. Not the span, which says how many days and always ends on the newest: the
**average** is of the span and stays put as the graph scrolls. Not a **stretch**, which is the
**target rule**'s. Named 2026-12-27 while writing the delta of `fit-the-number-graph` (#449).

**Trend** — a second trace a number commitment's **graph** can draw over its own: for a day, the
average of the numbers held in the seven calendar days ending on it, so a daily wobble evens out and
the months still bend. It says which way the number has been going and stops at the last day the
graph counts — never a forecast. It crosses an **era** boundary and a gap the way the graph's trace
does, because a new range does not change what a kilogram means. A number's alone: a **total**'s
daily sum swings with the day rather than drifting, and its **target rule** already says what matters.
Shown only when the person turns it on with a switch on the **look-back**, which opens off on every
visit and remembers nothing, as the span does. Not a **line**, which on this page is a row of text.
Agreed 2026-09-30 at the grooming grill of B-070.

**Amended 2026-10-01**, at the grill of `add-number-trend` (#369). A trend stands only where the
graph has a **point**, one trend point on each, so it invents nothing on a day nothing was entered;
each averages the points the graph has in the seven days ending on its day, however few, so the
first is its own number and one number is a trend. A number the record holds for a day of a **gap**
is no point, and no trend point takes it in. It is never said as a number, only drawn.

**Average** — the one figure a number or a total commitment's **look-back** says for where it
usually sits: the values of the **points** its **graph** has among the span's newest days, summed
and divided by how many they are, and said to one decimal place. It takes in only what the graph draws as a point, so a day holding no
number and a total's day with no **addition** are not zeros, and it crosses an **era** boundary the
way the graph's trace does, because a new range or target does not change what a value means. Said
in words, never drawn. Not the **trend**, which is a moving average drawn over the graph, one per
point; the average is one figure for the whole span in view. A tick's, a quota's and a note's pages
have none. Agreed 2026-10-14 at the grooming grill of B-083.

**Span** — what the picker on a number's or a total's **look-back** chooses: a month, the newest
thirty-one days of its **graph**; three months, the newest ninety-two; a year, the newest 366; or
all, every day the graph has. It decides which days the graph opens on and which **points** its
**average** takes in, and it is the same span for both, ending on the last day the look-back counts
whatever has been scrolled. Opened at a month on every visit and remembering nothing. Not the dates
a **days away** covers, which are that thing's own and nothing a look-back reads. Agreed 2026-10-14
in writing the delta of `say-an-average` (#424), on the grill's answer that "in view" is the span's
newest days.

**Target rule** — the horizontal mark across a total commitment's **graph** at the **target** each
day was owed, running the whole dates axis, days with no point included, and labelled with that target. It follows the era
holding each day, so it steps where a target changed: the step is the target, not a mark of the
**era** boundary, and a boundary where only the rhythm changed draws nothing. Each run of days owed
one target is a **stretch** of the rule, and a rule with no step is one stretch. Called a rule because a
**line** on the look-back is a row of text. Agreed 2026-09-23 at the grill of
`look-back-at-a-total` (#275).

**Month calendar** — one calendar month of one commitment, drawn on its **look-back** under the letters
M T W T F S S, each day with its **outcome**. A look-back has one for every month since the day the
commitment is **kept from**, newest first, and each holds the lines of its month: the month line, where
the page says one, and each week line whose **last counted day** falls in that month, so a week two
months share is said once and the running week stands in the newest. On the page each is a line that opens where it is: the newest stands open on
every visit, any number can, and nothing is remembered. Nothing in one takes a tap but its month's line,
and it adds nothing up that the page does not already say. Not the **day picker**, which is a month grid
too but only reaches a day and marks none, and not the **week strip**, which reaches a day and never says
how one went. Agreed 2026-12-27 at the Feature grill of B-094, and settled 2026-12-28 at the grill of
`add-month-calendar` (#450).

**Amended 2026-12-28**, at the grill of `read-a-day-in-the-calendar` (#451). "Nothing in one takes a tap but
its month's line" no longer holds: each day the look-back counts takes one too, and is then **read out** at
the day itself. A faded day takes none.

**Amended 2026-12-31**, while writing the delta of `count-a-quota-by-the-month` (#490). A month calendar holds its
month line and no week line, so no week is placed in a month any more.

**Amended 2027-01-01**, at the grill of `add-happening-month-calendar` (#492). A **happening** has one too, for each
month its **look-back** counts. Its days have no **outcome**, since a happening is not kept: a day it came on has a
mark in the text's colour, with the number in it where it came more than once, and only such a day takes a tap. A day
**still to come**, after today and with no **occurrence**, is the only one faded; the days before the earliest
occurrence are not, because a happening is not kept from a day.

**Outcome** — what a day was for a commitment, in one of four words. **Kept**: its record keeps it.
**Declined**: it holds a **decline**. **Missed**: it was **due**, is over, and is neither, a total short of
its target and a due day of a number or a note holding nothing included. **Not due**: anything else the
look-back counts, an unkept day of a **weekly quota** among them, since a quota owes no single day; § *Due*
calls such a day due, and here it is not. Two kinds of day have none: a today still due, until it is kept,
declined or over, and a day nothing counts, which is one before the day kept from, after a stop, in a
**gap**, under **days away** or after today. Drawn by shape before colour: a filled green circle, a hollow
ring, a dash, and no mark. Outcomes agree with the look-back's fractions on every day but a today still
due, which a fraction counts. Named 2026-12-28 while writing the delta of `add-month-calendar` (#450); the
**week screen** says the same four.

**Amended 2027-01-01**, at the grill of `mark-a-moved-day` (#491). A day that a **shift** took a due day from is not
due, and is the one such day with a sign: a grey arrow, pointing right where the due day went later and left where it
went earlier. It is no fifth outcome, its words stay "not due", and a day after today has it too, faded, with no
outcome.

**Read-out** — what a **month calendar** says of one day a person taps: the day's **outcome** or what its
record holds, and its date. A number says its value, a total its sum of its target, short of it or not, a
note its words, a declined day its reason, and a day a **shift** touched where the due day went or came from;
a today still due says "due today". Only a day the look-back counts has one. It stands in a bubble at the
day, one on a page at a time, put away by a second tap or a tap on an empty place, and nothing is remembered
between visits. A note is cut there after six lines, being whole below the calendar; a reason never is. Not
the bubble of a **graph**'s point, which it looks like and leaves alone. Named 2026-12-28 while writing the
delta of `read-a-day-in-the-calendar` (#451).

**Amended 2027-01-01**, at the grill of `add-happening-month-calendar` (#492). On a **happening**'s page it is the
day's **occurrences**, each with its time and its note, earliest first and those with no time last: the order of a
**happening row**, and the opposite of the list under the months. A note is cut there after two lines, as the list
folds it, and is whole in the list.

**Week screen** — every **commitment** against the seven days of one **week**, Monday to Sunday, each
day kept, missed, declined or not due. It is paged a week at a time and shows no more than one, and a
day on it is a way to that day. A screen for looking: it enters nothing, and says no total, percentage
or run. It differs from a **look-back**, which is one commitment over everything, and from the **week
strip**, which marks no day kept or missed. Agreed 2026-12-27 at the Feature grill of B-093; the
capability is `week`.

**Amended 2026-12-29**, at the grill of `add-week-screen` (#454). It is the **Week** tab, between
**Day** and **Lists**. A day on it has the **outcome** the **month calendar** says, or none, for the
same reasons and never by a rule of its own; only a day **not due** looks different, a small faint dot,
since no number stands in its place. A commitment has a **row** in a week that counts a day of it, under
the group the day screen shows it in on the last such day, and a **weekly quota** says its figure of that
week, "4/5". Its pages run from the week the earliest commitment began in to the **present week**, the one
today lies in, and to none after it. It keeps the week shown while a person is on another tab.

**Amended 2026-12-30**, at the grill of `open-a-day-from-the-week` (#455). Each of its seven days is a way to
that day: a tap anywhere in the day's column, on its letter and number or on any commitment's mark, stands
the app on the **Day** tab on that day, from the top of its list, as a tap on the **week strip** does. A mark
leads to the day it stands under and to nothing about its commitment. The week screen still enters nothing and
keeps its week; a name, a heading and the empty part of the table take no tap.

**Amended 2027-01-01**, at the grill of `mark-a-moved-day` (#491). A day a **shift** took a due day from has the arrow
the month calendar has, in place of the faint dot, and one still to come has it faded, where the other days to come are
empty. It says so of a day in a month that has no calendar yet as well.

**Amended 2027-01-01**, at the grill of `show-happenings-in-the-week` (#493). At its foot, headed "Happenings", it has
a **happening line** for each **happening** that came in the week, a **stopped** one among them, in the order they were
made: a mark on each day it came, with the number where it came more than once, and after the name how often it came that
week, "3x". A happening that did not come has no line, for it was not owed. It is no row and has no **outcome**, and is
not the **happening row** of a **day view**, which says times. That figure is the one total the week screen says beside a
weekly quota's. Its pages run back to the earliest **occurrence** where that lies before every commitment began.
**One-offs** and **birthdays** stay off it.

**Era** — one commitment's span of being kept on one rhythm: from the day it is kept from through
the day it was kept until, or through today while it is still kept. A **rhythm change** ends
one era and begins the next by **superseding** — the old commitment held
removed with a day kept until, the new one kept from the next day — and the roster holds no link
between them. To a person the eras are one commitment, and a **look-back** reads them as one
**chain** by resemblance: behind a commitment stands the removed commitment of the same name and the
same kind whose day kept until is the day before this one's day kept from, and behind that one the
same again, the nearest in the roster's own order winning where more than one answers. Nothing is
recorded, deliberately — ADR-1055 has why, and the two readings it gets wrong. An era the roster has
taken up again is kept rather than removed, and ends a chain there. Agreed 2026-09-15 at the grill of
`look-back-at-a-tick` (#272).

**Amended 2026-09-16**, at the grill of `change-range-and-target` (#262). A **range** or a **target**
changed on the sheet ends an era too, by **superseding** as the ninth grooming pass decided, so an era
is one commitment's span on one rhythm *and* one range or target. To a person it is still one
commitment, and the chain follows it: resemblance is on the name and the kind's **sort** — a number
behind a number, a total behind a total — and never on the range or the target the kind carries,
because a page saying Mood began on the day its range was narrowed is the commitment started over
in the one place anyone would look. What each kind's page draws across such a boundary is that
page's own Story.

**Superseded 2026-09-22** by the **Era** entry written at `give-a-commitment-an-identity` (#303),
which is the one to read: an era carries the commitment's own **identity**, the roster holds the
link, and resemblance survives only as the **fold**'s rule. Marked while writing the delta of
`collapse-a-same-day-rhythm-change` (#305).
