# 1047. Every artifact has a budget, and condensing a spec is a Story

- Status: accepted
- Date: 2026-09-10
- Deciders: Diego Bugmann
- Amended: 2026-09-15 — decision 1's `tasks.md` budget gains the walk: one line per screenshot,
  outside the 80, the way a scenario is. ADR-1053 is the decision; this record only holds the
  number.
- Amended: 2026-09-13 — decision 7 widened by points 7–10. A covering Story also strengthens in
  place a shipped test that asserts less than its scenario, and proves a rewrite by mutation where
  the test was shown to survive one. It may widen an internal member for tests where no test can
  observe a rule from outside, and may correct a scenario title already recorded false, moving its
  requirement by REMOVED plus ADDED. Decision 5's list reads one title rather than two. By
  `cover-commitment-rules` (#224).
- Amended: 2026-09-13 — decision 7 added: a rule that ships with no scenario is given exactly one,
  with the test named for it, by a **covering Story**, which accepts its tests green on arrival and
  fixes only what a red one shows. Decision 1's owed budget review stays with the first behaviour
  Story, now one neither editorial, pruning nor covering. By `cover-schedule-rules` (#221), the first
  covering Story.
- Amended: 2026-09-12 — the config's reach is corrected and a fourth enforcement place added. This
  record said `openspec/config.yaml` "reaches `/opsx:propose` and nothing else"; on 1.10.0 it also
  reaches `/opsx:update`, which fetches artifact rules while revising, and `operations.*.guidance`
  reaches `/opsx:apply` and `/opsx:archive`, both of which also receive `context`. Decision 1's
  "three places" is now four: `pnpm run check:config` asserts the file still parses the way the CLI
  parses it, because two ways of breaking it cost an artifact its whole ruleset while every other
  signal stays green. `design.md` gains a Migration rule, inside the existing 150-line cap; no
  budget number moves. By `chore/openspec-config`.
- Amended: 2026-09-12 — decision 6 gains the discriminator that proves its condition 1: whether the
  divergence between a dropped test and its keeper reaches a predicate on a statement both of them
  execute. Condition 1's own clause is tightened with it, no longer reading a literal match of
  assertions as cover on its own. Decision 5's list of false titles reads two rather than three, the
  first having been dropped under decision 6. By `drop-duplicate-commitment-scenarios` (#216), the
  fourth pruning Story and the last one planned.
- Amended: 2026-09-11 — decision 6 added: a scenario another under the same requirement already
  asserts may be dropped, under four conditions, by a **pruning Story** that deletes exactly its
  test; decisions 2 and 5 no longer say dropping one is unauthorised. The budget review the entry
  below carries to "the first ordinary Story" is owed at the first **behaviour Story**, neither
  editorial nor pruning, and decision 1 says so. By `drop-duplicate-schedule-scenarios` (#211), the
  first pruning Story, whose G7 is not that review.
- Amended: 2026-09-11 — the budgets are confirmed unchanged. The review decision 1 promised is
  carried to the first ordinary Story's G7, because every Story written under them so far is
  editorial; what those four showed is recorded under decision 1, and none of it moves a cap.
  Decision 2's mechanism is corrected on `openspec` 1.10.0: REMOVED plus ADDED is refused under the
  same heading and accepted only under new ones, and a rename does not carry a dropped scenario
  past the archiver. At #199's close-out.
- Amended: 2026-09-10 — decision 5's list of scenario titles known to be false grows from two to
  three, the third being `day-screen`'s, and decision 2's untried split mechanism is tried and
  recorded as accepted. Both by `condense-day-screen-spec` (#201), the first editorial Story
  written under this record.

## Context

The five capability specs are 12,515 lines and the change folders have grown from 167 lines for the
first Story to 2,086 for the largest. `docs/research/2026-09-09-concise-specs.md` measured both and is
the plan this record decides; #199 tracks the work it lays out.

Two different causes were found. **Requirement prose is 35% of the specs' words and roughly two thirds
of it is rationale**, most of it already recorded in twenty-four ADRs, often near verbatim — the
two-places-to-be-wrong problem `docs/process.md` §1 exists to prevent. Worse, that prose hides rules:
about a hundred sentences that read as justification carry a rule a test asserts, and about twenty of
those have no scenario at all, so a trim by rhetorical shape passes every CI check and drops them
silently. **Change-folder growth is a reopening problem, not a template problem.** The two outliers
were each reopened for a second and third G4, and each reopening added history rather than replacing
text — pasted test sources, build recipes, run logs, red/green diaries, "what the Nth review pass
found" sections, one `design.md` § Context of 132 lines holding five successive measurements. What
OpenSpec 1.10.0 offers against this was read out of the installed package: `openspec/config.yaml`
takes `context`, injected into every artifact's instructions and into apply and archive alike;
`rules.<artifact>`, injected into that one artifact's; and `operations.apply` / `operations.archive`
guidance. Those instructions are what `/opsx:propose` and `/opsx:update` read while writing and
revising, and what `/opsx:apply` and `/opsx:archive` read while executing. Nothing in any of them is
enforced — the stock schema says "keep it concise" and the folders grew anyway.

## Decision

**1. Every change-folder artifact and every requirement's prose has a budget.**

- `proposal.md` at most 60 lines. No Swift declarations, test counts, tool versions, SHAs or Story
  history, and no accounting for documents the change leaves alone.
- `design.md` at most 150 lines, with `### The seam` always present under Decisions and written as
  **signature lines only** — no doc comments, no bodies. Context states each fact once at its current
  value.
- `tasks.md` one line per scenario — the title verbatim plus at most one clause — one line per
  walk screenshot where the Story reaches the shell (ADR-1053), and at most 80 lines for
  everything else together. Never a pasted source, transcript or log.
- **Requirement prose is 40 to 150 normative words**: SHALL/MUST sentences, no rationale, no
  alternatives, no bold sentences, no Story history, and **every rule a scenario tests stated as a
  SHALL/MUST sentence** rather than only as a consequence or a "so that".

**Where each is enforced, and it is four places, not one.** `openspec/config.yaml` tells
`spec-author` what to write, reaching `/opsx:propose` and `/opsx:update`.
`.claude/agents/reviewer.md` is the enforcement: the standards axis checks the budgets at G7 and
reports an overrun as a finding. `scripts/check-artifact-budgets.ts` is an **advisory lint** in
`pnpm run checks`, one warning line per overrun, **exit 0 always and not in CI**. Advisory is the
decision, not a stage on the way to binding: `docs/process.md` §12 calls this apparatus the ceiling
of what one person at 4–8h/week can carry, and a check refusing a merge over a word count is not
proportionate to one.

**The fourth place guards the first, and it does fail.** `scripts/check-config.ts` asserts the config
still says what it means to say, because the channel is silent when it breaks: an entry under
`rules.<artifact>` that YAML reads as a mapping rather than a string costs that artifact **every** rule
it has, and an artifact id matching no artifact costs the same, while `openspec validate --all
--strict` exits 0 and the CLI's only complaint reaches stderr inside a subagent. `spec-author` would
then draft under no budget at all with every signal green, which is not a word count and not a
judgement — so it exits 1. What it only *warns* about is drift between the numbers in
`scripts/lib/budgets.ts` and the wording of the rule stating them, since which copy is wrong is a
judgement and that is the line §12 draws. Both failure modes were reproduced against
`@fission-ai/openspec` 1.10.0 before the check was written.

**The caps are deliberately set below the current norm.** The six Stories archived on 2026-09-09 and
2026-09-10 had no reopening among them and still run 582–780 lines, `design.md` at 208–310 and
`tasks.md` at 235–342 — about twice these budgets, so it is the ordinary folder being trimmed and not
only the outliers. **Review the numbers after the first Stories written under them**, on evidence from
those folders rather than on the first overrun.

**The first Stories written under the budgets were the four editorial ones, and they are not the
review.** `proposal.md` and `tasks.md` held on all four. One `design.md` in four ran over,
`condense-commitment-spec`'s at 169 lines against 150, because § *Overruns the budget* and
§ *Open Questions* must each name every entry, and both lists grow with the spec rather than the
decision; without them the four files run 98 to 117. The requirements still over 150 words are
pre-budget prose kept whole by rule, spread so widely that twice the cap still leaves seventeen
over, so neither moves a number. The review is still owed at the G7 of the first **behaviour
Story**, one neither editorial, pruning nor covering; a pruning Story's G7 is not it either, because
its `design.md` is a list of drops, and nor is a covering Story's, whose `design.md` is a list of
rules. Measurements: `docs/research/2026-09-09-concise-specs.md`
§ *Outcome, 2026-09-11*.

**2. A spec may be condensed with no behaviour change, and the lane for that is a Story.** Rule 2 and
CI check 2 leave no other: `openspec/specs/` is written by `/opsx:archive` alone, and
`scripts/check-spec-containment.ts` fails any `chore/` branch touching a capability spec. An
**editorial Story** therefore has a change folder, a G4 and an archive like any other, and four
properties that make it unlike one: its delta **carries every requirement in full** — as
`## MODIFIED Requirements`, or as REMOVED plus ADDED where one requirement splits under decision 1
— every scenario title is unchanged, **no test changes**, and there is no seam, which `design.md`
says and explains. Rule 3's one-scenario loop is moot because there is no red.

**This is not folded into behaviour Stories.** Letting each requirement get concise the next time one
modifies it was the cheaper option, and was rejected because a MODIFIED block carries the whole
requirement: the rewrite would land inside a behaviour delta and G4 would read two kinds of change in
one diff.

**Dropping a scenario is not an editorial Story's to do; decision 6 is its lane.** The archiver's
`findMissingCurrentScenarios` throws when a MODIFIED block omits a scenario the current spec holds —
*"current spec contains scenario(s) not present in the modified block ... Refresh the change spec
before archiving"* — so a condensing Story keeps every title. **REMOVED plus ADDED under new
headings is accepted**, tried on a scratch OpenSpec root before the first Story planned on it:
`openspec validate --strict` and `openspec archive` both take it, and the added requirements land at
the end of the spec file rather than in the removed one's place. The same heading under both is
refused (*"Requirement present in both ADDED and REMOVED"*), and so is a RENAMED plus MODIFIED pair
that omits a scenario, because the scenario check follows the rename — both tried on 1.10.0 at
#199's close-out. A requirement too big for the prose budget can therefore be split, at the cost of
where it sits in the file.

**3. The schema is not forked.** A fork into `openspec/schemas/` copies instruction text that drifts
from upstream on every upgrade; `rules` and `context` suffice, and the one template gap is one rule.

**4. On a reopen, artifacts are edited in place.** No measurement chronologies, no "what review pass N
found" sections, no red/green diaries, no re-issued seam. Leaving every still-true section exactly as
it was, so a second G4 could be read as a diff, is what turned two reopenings into folders of 1,600
and 2,000 lines; the G4 diff is the PR's diff, and the PR already has one.

**5. One scenario title is false and is kept on purpose**, in `openspec/specs/day-screen/spec.md`.
The prose that says so today is rationale the condensing Story deletes, so the fact lives here:

- *a day screen returned to does not read its record again* — a screen that **is** keeping a record
  does read it again, which `add-commitment-editing` (#148) settled when a rename gave the record
  place a second writer. The test asserts the narrower thing that is still true: a screen that could
  not read its record is returned to after the bytes at the place are removed, and
  `#expect(screen.recordState == .unreadable)` still holds, with its one row still drawn — a screen
  not keeping a record does not start keeping one by being returned to.

It is kept because an editorial Story drops no scenario: the archiver refuses a dropped scenario
under a kept heading, and the only way to drop one is removing its requirement and adding it back
under a new heading, which moves the whole block to the bottom of the spec at archive time. Dropping
one is a pruning Story's, and only under decision 6's four conditions — which is how the title this
list carried first left it, dropped by `drop-duplicate-commitment-scenarios` (#216). Correcting one
is a covering Story's, under decision 7's point 10. That is how the second title left the list:
`cover-commitment-rules` (#224) corrected it to *a commitment stopped through a commitments screen is
kept until the day before the one the screen was handed*.

**6. A scenario another already asserts may be dropped, and the lane for that is a pruning Story.**
A **pruning Story** runs the ordinary pipeline and its gates and changes no behaviour, as an
editorial Story does, and is unlike one on each point decision 2 lists: a requirement that loses a
scenario is not carried in full, the dropped titles do not survive, its tests change, and `design.md`
names the seam its kept tests already attach at. It may drop a scenario only if all four hold:

1. a kept scenario **under the same requirement** asserts everything it asserts, and reaches it
   through the same code path shown in source; assertions that match literally are not by themselves
   that showing, which the paragraph after the four sets out;
2. it is not the only test named for a prohibition its requirement states as a MUST NOT — a title
   that merely says "not" names no such prohibition;
3. it is not the only scenario varying a clause of its requirement's rule;
4. it does not pin a date, week or year boundary.

**Condition 1 is proven by mutation**, and the question it asks is whether the divergence between a
dropped test and its keeper reaches a **predicate on a statement both tests execute**. A disjunction
or a boundary means each test pins its own arm of it and the cover is not there; an unconditional
statement, or a field the read path never reads, means the cover holds. Literal cover — the keeper's
own `#expect` asserting the same value — is not by itself enough, and a claim resting on several
guards rather than on one statement is the failure that withdrew three drops on #215. Stated by
`drop-duplicate-commitment-scenarios` (#216), where this test withdrew two candidates a full
verification had passed — one pinning its own arm of a disjunction, one a boundary.

The four are conjunctive, so resemblance is never enough. Each dropped scenario's test is deleted in
the same pull request and no test is added, and `design.md` lists every dropped title beside its
keeper and its test file. The mechanism is decision 2's: a requirement that loses a scenario is
REMOVED and ADDED under a heading reworded as little as keeps it true and distinct, carrying its prose
and every other scenario verbatim, and every in-spec reference to the old heading follows it in the
same delta. **Recorded here rather than in a record of its own**, so that one file holds every rule
for reducing a spec; widening *editorial Story* was refused, because every definition of that term
says no test changes. First applied by `drop-duplicate-schedule-scenarios` (#211).

**7. A rule that ships with no scenario is given one, and the lane for that is a covering Story.**
Neither lane above fits: an editorial Story changes no test, and a pruning Story adds none. A
**covering Story** runs the ordinary pipeline and its gates, carries every requirement it touches in
full as `## MODIFIED Requirements` under its unchanged heading save where point 10 moves one, and
names the seam its new tests attach at. It holds to these:

1. **Exactly one new scenario per uncovered rule**, never one shared by two, with the one test named
   for it.
2. **A rule is covered when some scenario would fail were the rule broken.** A scenario that only
   visits the case does not count. No mutation is required, save under point 8.
3. **A sentence that only defers to another requirement is covered when its target is.** It gets no
   scenario, and `design.md` names each one skipped.
4. **Its tests are accepted green on arrival.** A test red on arrival means the code breaks a rule
   that already ships, and that failing run is rule 3's red: the Story fixes only the code that makes
   that scenario pass, names the fix in `design.md` or the pull request, and G7 checks that nothing
   else moved. The Story stays a covering Story.
5. **A rule it covers may be reworded as little as keeps it true**, never a rule it cannot prove, with
   each rewording shown before and after in `design.md`. G7 checks that no rule was dropped or added.
6. **A rule nothing can prove keeps its place in the spec** — one the compiler enforces, one that
   binds a meaning or a consumer, or one no seam accepts — and the Story records it in one bullet of
   its own under `docs/open-questions.md` § *Known gaps*.
7. **A shipped test that asserts less than its scenario is strengthened in place**, under its
   unchanged title, because a rule whose only test cannot fail is not covered. Its body is
   rewritten. Its scenario's text changes only where it does not already name what would fail.
8. **A test shown to survive a mutant is proven by that mutant.** Its rewrite must redden under the
   mutation, run in a scratch copy (`pnpm run kit -- --copy`), never the worktree. The diff and the red run go in the pull request,
   and the reviewer re-runs the mutation at G7.
9. **Where no test can observe a rule from outside, the Story may widen an internal member for
   tests**, and only after a test-only observable has failed. It is reached through `@testable`, with
   no public API and no behaviour change. `design.md` names each member, and G7 checks those members
   and any red's fix are the only other `src/` changes.
10. **A scenario title already recorded false may be corrected.** OpenSpec 1.10.0 refuses a scenario
    rename inside MODIFIED, so the requirement holding it is REMOVED and ADDED under a heading
    reworded as little as keeps it distinct. It carries its prose and every other scenario verbatim,
    and decision 5's list follows.

Point 4 was settled against stopping for a Story of its own, because the spec is what ships; a
behaviour Story's label was refused for the fix, because it would pull decision 1's budget review
into an incidental change. Point 5 was settled against byte-identical prose. First applied by
`cover-schedule-rules` (#221). Points 7–10 were added by `cover-commitment-rules` (#224). Point 9 was
settled against allowing no seam at all, and point 10 against keeping a known-false title.

## Consequences

- **A pruning Story's deleted tests are nobody's check but G7's.** `pnpm run check:scenarios` reads
  scenario → test only, so a test left behind after its scenario is dropped passes for ever; the
  reviewer compares `design.md`'s list against the diff, and the Story's own gates search for each
  dropped title and read the test count off a run.
- **The reviewer gains a checklist item that can be counted**, and an editorial Story gives it a
  fidelity axis it does not otherwise have: the survey's *Rules at risk* list, not the delta's
  scenario list. `design.md` § The seam loses its doc comments, which `tasks.md` re-issued anyway.
- **Nothing here can fail a build**, so an over-budget artifact merges if the reviewer and the human
  let it. The cost of this rule is a warning nobody reads; the cost of the other is a blocked Story.
- **Many requirements rewritten from pre-budget prose exceed 150 words honestly** — the ones
  carrying four record kinds' worth of rules. Split them, or say in `design.md` which are over and why.
- **G4 on a condensing Story is not a 45–90 minute read.** The delta is a whole file, so the read is
  `git diff --no-index` against the current spec — hours for a large capability, not §12's 45–90.

## Alternatives considered

**Fork the schema and rewrite the templates.** Rejected above: it buys the seam section and inherits a
permanent merge cost on every upgrade.

**A binding lint in CI.** Rejected: it blocks a merge on prose length, which `docs/process.md` §12
forbids adding to the check list, and the numbers are a first guess.

**Do not rewrite the existing specs at all**, applying the rules to new deltas only. Rejected under
decision 2: the rewrite would then happen inside behaviour Stories' deltas.

**Rewrite `grill.md` and the ADRs to the same budgets.** Refused: `grill.md`'s length is the
interview's, and ADRs are where the rationale being cut is supposed to go — condensing adds to them.
