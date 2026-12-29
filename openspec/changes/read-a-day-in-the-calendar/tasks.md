**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5).
That includes a rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be
written as a test without changing its title, a carried test that has to be edited or turns red, and a Kit
signature that has to differ from `design.md` § *The seam*.

Rule 3 governs § 2 to § 6: take the next unticked box and write the one test named for it, its title the
scenario's verbatim, which `pnpm run check:scenarios` checks. Watch it fail, make it pass, then take the
next. A test that passes as written, on code an earlier box asked for, is a guard: prove it by breaking
the rule its box names, watching it fail, and putting the code back. Break nothing in this worktree while
another agent reads it: a copy is `pnpm run kit -- --copy <name>`. Every test reaches its look-back through
`CommitmentsScreen.lookBack(at:)`.

## 1. Before a rule is written

- [x] 1.1 From the repo root, `pnpm run check:scenarios` reports exactly this change's 18 new scenarios uncovered and no other, and `openspec validate read-a-day-in-the-calendar --strict` exits 0 on a branch rebased onto current `main`
- [x] 1.2 `ReadOut`, `readOut`, `readAloud`, `Source` and `dueDayMove(on:)` exist with the signatures in `design.md` § *The seam*, `readOut` answering nil and `readAloud` the day's `inWords` for now; `DayView.Row` takes its move and its words from `dueDayMove(on:)` alone; and every carried test passes unedited, *a look-back at a commitment with days away ahead is the same as one taken before they were said* among them, which a synthesised `==` on `Source` turns red

## 2. What a day was or held

- [x] 2.1 a month calendar reads out a tick's day as what it was, with its date — catches a quota's unkept day said as missed, or the date left to the shell
- [x] 2.2 a month calendar reads out a number's day as the number it holds, whatever its range is now — catches the number judged by, or looked up under, the newest era
- [x] 2.3 a month calendar reads out a total's day as its sum of its own era's target, reached or not — catches the newest target, a short day said as "missed", or "0 of 120"
- [x] 2.4 a month calendar reads out a note's day as the whole note, every line break kept — catches a note cut in the Kit, or "kept" said over it
- [x] 2.5 a month calendar reads out a due today as due today until it holds something — catches a today said as missed, or with no word at all
- [x] 2.6 a month calendar reads out no day the look-back does not count, a record there included — catches a record read off a stop, a gap or a day away

## 3. A declined day

- [x] 3.1 a month calendar reads out a declined day with its whole reason, and with none where none was given — catches a reason cut to one line, as the day screen's row cuts it
- [x] 3.2 a month calendar reads out neither a decline nor its reason on a day it says not due — catches a decline read off the record whatever the calendar says
- [x] 3.3 a month calendar reads out a decline made from a waiting row on the due day it declined — catches the reason said on the day it was typed

## 4. A moved due day

- [x] 4.1 a month calendar reads out a moved due day as where it went, and the day it landed on with where it came from — catches "not due" said beside "to", or "from" said in place of what the day held
- [x] 4.2 a month calendar reads out a waiting row kept later on the day it was due and on the day it was kept — catches a keeping's shift passed over
- [x] 4.3 a month calendar reads out a day a due day landed on and left again as where it went alone — catches both words said
- [x] 4.4 a month calendar reads out a due day that came back with where it came back from — catches "to" said of a day that is due
- [x] 4.5 a month calendar reads out a moved due day's other day with no year, counted or not — catches the look-back's own way of saying a day

## 5. Read aloud

- [x] 5.1 a month calendar says a day read out aloud as its own words and then what they leave out — catches the outcome or the date said twice, or "today" lost
- [x] 5.2 a month calendar says a moved due day aloud with where it went, and the day it landed on with where it came from — catches "not due" dropped from the day's own words

## 6. What a look-back is

- [x] 6.1 two look-backs that read out a day differently are not the same, and neither are their calendars — catches an equality of readings, or of commitments, which are equal by identity alone
- [x] 6.2 a look-back goes on reading its days out as they stood when it was asked for — catches a read-out taken from the screen's record at the tap

## 7. The shell (ADR-1019: no rule the Kit does not state)

- [x] 7.1 A day read out is tapped and marked, its bubble stands and is drawn, and every tap does, as `design.md` § *The bubble*, § *The taps* and § *The tapped day* have it; a day with no read-out takes no tap
- [x] 7.2 A tap on a day, opening a page and scrolling it evaluate neither `LookBackView.body` nor a month's card again, and form no read-out but the tapped day's, read off a `Self._logChanges()` and a print that are not committed
- [x] 7.3 The graph's points, its picker and "Trend", the month lines, the note cards and the back button each take one tap as before, a bubble open or not, by a UI test that is not committed
- [x] 7.4 At the largest accessibility text size on a 375 pt phone the pill holds both digits, the bubble keeps inside the cards' edges, and its date and reason wrap centred; read off a run on this worktree's own simulator, its text size put back after
- [x] 7.5 The tapped day's label is `readAloud`, it is said to be selected, and the bubble is no element of its own, read off the page by a UI test that is not committed
- [x] 7.6 `git diff --stat origin/main... -- src/DayByDay/` lists `LookBackMonths.swift` and `LookBackView.swift` alone; the app target builds for the simulator, and `WalkthroughUITests` passes unedited

## 8. The records

- [x] 8.1 `git diff --stat origin/main... -- openspec/specs/` reports nothing (rule 2), and `CONTEXT.md` is as this folder's PR left it and has not been edited since G4

## 9. The gates and the archive handover

- [x] 9.1 `openspec validate read-a-day-in-the-calendar --strict` exits 0, and `pnpm run checks` is clean
- [x] 9.2 `pnpm run verify` is green, and `pnpm run kit -- --all` passes with 19 more tests than `origin/main` reports, eighteen of them scenarios and one for the reviewer's finding, both counts read off runs
- [x] 9.3 **G7** — the reviewer's findings are answered, and the PR is rebased onto current `main`
- [x] 9.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, once every other box is ticked and the walk comment's URL is in W.9. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `look-back` alone moves, gaining five requirements and 18 scenarios and changing one sentence in each of four requirements. **Any other drift is a stop and a report, never a hand-edit**: the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.

## The walk

A fresh install, walked on the simulator, light only; `pnpm run walk` uninstalls the app, so every record is
typed on the day screen, on past days reached by its day picker. "The month" is the present one where three
of its weeks are over, and the one before it otherwise, opened by its line. "Gym" (Monday, Wednesday,
Saturday) and "Weight" (every day, 40 to 150) are on the day-one roster since 4 September 2026. Two are made
first on the commitments screen, kept from the first of the month before: "Protein", every day, a total of
120, and "Journal", every day, a note.

In the month's third week and before it, so that a bubble has room above: decline Gym on its Wednesday
through the row's long press, reason "Sore knee"; move Gym's Monday to the Tuesday after it by the same menu,
and tick it on that Tuesday. Add 60 and 35 to Protein, clear Weight's field and type 72.5, and write eight
short lines in Journal, each on one day of that week.

- [x] W.1 Gym's page, the declined Wednesday tapped: "declined", "Sore knee" and the date in a bubble above the day, the number and its dash on a dark pill, and the month's other marks as they were.
- [x] W.2 The same visit, the Monday tapped: "to Tue …" and the date, one bubble and one pill on the page.
- [x] W.3 The same visit, the Tuesday tapped: "kept", "from Mon …" and the date, over a green circle on the pill.
- [x] W.4 The same visit, the 1st of the month tapped: what it was and its date in a bubble under the day, inside the card's edges.
- [x] W.5 Protein's page, the day typed on tapped: "95 of 120" over a ring on the pill.
- [x] W.6 Weight's page, the day typed on tapped: "72.5", with the graph above it as it was.
- [x] W.7 Journal's page, the day written on tapped: six lines of the note, the sixth ending in "…", and the date, with no word "kept".
- [x] W.8 `phone:` On Gym's page, tap quickly from day to day with the thumb, the first and last columns too, then scroll with a bubble open: each tap meets the day it means, and the bubble goes with the page.
- [x] W.9 **The handover**: W.1 to W.7 on the final build are posted to the PR with `pnpm run walk -- --post-only <pr>` before hand-back, never with `gh pr comment --attach`, and this box is ticked on that comment's URL. https://github.com/dbugmann-labs/daybyday/pull/474#issuecomment-8181076276
