**Anything that fails or surprises is a stop and a report, never a workaround** (`AGENTS.md` rule 5): a
rebase conflict in this folder or in `openspec/specs/`, a scenario that cannot be written as a test without
changing its title, a carried test that has to be edited or turns red, a file under
`src/DayByDayKit/Sources/` that has to change, or a rule of #452, #453 or #477 that
`design.md` § *Opening the day* contradicts.

One pass, and it stops before § 5: 5.3 is the review's. Rule 3 governs § 2: one test at a time, the scenario's title
verbatim. The Kit already does what both ask, so each is green when first written. It is then shown red with every
wrong implementation its box names, one at a time and never committed, and is listed in the PR body with them.

## 1. Before a line is written

- [x] 1.1 `open-a-page-from-its-row` (#452), `fold-a-finished-group` (#453) and PR #477 are merged, and the branch is rebased onto the `main` that holds them; a conflict in `CONTEXT.md` or ADR-1045 keeps both texts
- [x] 1.2 From the repo root, `pnpm run check:scenarios` reports exactly the two titles boxed in § 2 uncovered and no other
- [x] 1.3 The two tests go in one new file, `src/DayByDayKit/Tests/DayByDayKitTests/WeekWayToADayTests.swift`; every place a test opens is a fresh temporary one, never a default

## 2. The way to a day

- [x] 2.1 the day under a commitment's mark is the day the day screen then stands on, drawn from what its places then hold — red with `DayScreen.returnedTo()` reading nothing again, and with a week's marks formed one day off its days
- [x] 2.2 each of the seven days of a week is a way to that day, one before anything was kept and one to come among them — red with `DayScreen.showDay(_:)` refusing a day before the earliest commitment's, and refusing one after today

## 3. The shell

- [x] 3.1 A touch on a head or a mark opens the day of its column as `design.md` § *One touch for a whole column* says, by one recognizer on the heads and one on each row of marks, on the page shown alone; names, headings and the empty table take none
- [x] 3.2 The column under a resting finger is shaded as § *The column under a finger* says
- [x] 3.3 One function opens the day, in the order § *Opening the day* gives; the week strip, the day picker and "Today" do what they did
- [x] 3.4 VoiceOver reads each of the seven heads once, as a button, and each mark once in the words it had, and an action on either opens its day, checked by a test that is not committed
- [x] 3.5 On this worktree's own simulator, by a test that is not committed: drags of 12, 40 and 220 pt begun on a mark, slow and fast, sideways and up and down, open no day, and the week still slides and scrolls; the second of two quick taps ticks nothing on Day
- [x] 3.6 `WalkthroughUITests` passes unedited, and the app target builds for the simulator with no new warning

## 4. The records

- [x] 4.1 `git diff --stat origin/main...` names nothing under `openspec/specs/` (rule 2) nor `src/DayByDayKit/Sources/`; ADR-1045 and `CONTEXT.md` are as this folder's PR left them and say what shipped

## The walk

A fresh install, light, on the real date, birthdays off. On Day, in the week before this one, tick most of what is due
on its Tuesday and leave its Thursday alone. Then scroll Day's list down and choose Week. On a Sunday nothing in the present week
is to come: W.4 then opens the Sunday, and its comment says so.

- [x] W.1 Week, on the week before the present one — green dots under Tuesday, rings under Thursday, and nothing that says a day can be tapped.
- [x] W.2 Day, after a tap on a ring under that Thursday — that Thursday is shown, its list from the top under a whole head, and no row is marked.
- [x] W.3 Week chosen again — the same week as in W.1.
- [x] W.4 Day, after a tap on the letter and number of a day to come in the present week — that day, its rows faded.
- [x] W.5 Week, on the present week, a finger resting on a mark of another day than today — its whole column shaded from the letter down, fainter than today's band. The picture is taken from a second thread while the test holds its press.
- [x] W.6 phone: on Week, swipes and scrolls begun on marks, slow and fast, and a touch that stops a coasting list open nothing; a tap with the thumb opens the day meant, and one more right after it ticks nothing.
- [x] W.7 **The handover** — W.1 to W.5, taken on the final build, are posted to the PR with `pnpm run walk -- --post-only <pr>`, never `gh pr comment --attach`, before hand-back, and the implementer ticks this on that comment's URL: https://github.com/dbugmann-labs/daybyday/pull/483#issuecomment-8254649342

## 5. The gates and the archive handover

- [x] 5.1 `openspec validate open-a-day-from-the-week --strict` exits 0, and `pnpm run checks` is clean, with no new budget warning
- [x] 5.2 `pnpm run verify` green, and `pnpm run kit -- --all` passing with two more tests than a run on `origin/main` reports, both read off runs
- [ ] 5.3 **G7** — the reviewer's findings answered, and the PR rebased onto current `main`
- [ ] 5.4 **The archive handover — `implementer` ticks this in its last commit before the archive**, on the evidence that every other box is ticked, W.6 by the conductor on the owner's word, and the walk comment's URL is in W.7. The janitor runs `/opsx:archive` itself, never a hand-applied version of the sync it prints, then reads the spec diff: `openspec/specs/week/spec.md` alone appears, with one requirement and two scenarios more, and no other capability moves. **Any other drift is a stop and a report, never a hand-edit**: the archive path is denied to every edit, so a box left unticked here cannot be reached afterwards.
